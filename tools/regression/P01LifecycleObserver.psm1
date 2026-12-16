#requires -Version 7.4
# Passive preparation only. The future collector owns process handles, the
# monotonic clock, pipe readers and the append-only journal. No system I/O.
Set-StrictMode -Version Latest

function Get-P01LifecycleState {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][ValidatePattern('^capture-[a-f0-9]{32}$')][string]$RunId,
        [Parameter(Mandatory)][AllowEmptyCollection()][hashtable[]]$Events,
        [Parameter(Mandatory)][ValidateRange(0, [long]::MaxValue)][long]$ElapsedMs
    )

    $pins = @{
        Console = '2A12DF24D1545FF3924A1F40E8ED9F4EC7CE9B140814C1B566DCD2BDF7B79492'
        Engine = '975BF1D254B989EE12B64DF4D07DA692A31175F72424BAA180F1078BFC0D71B0'
    }
    $started = @{}
    $exits = @{}
    $closed = @{}
    $window = $false
    $fault = $false
    $last = -1L
    $completeAt = $null
    if ($RunId -cnotmatch '\Acapture-[a-f0-9]{32}\z') { throw 'Invalid attempt ID' }
    foreach ($eventRow in $Events) {
        if ($null -eq $eventRow -or $eventRow.RunId -isnot [string] -or
            $eventRow.RunId -cne $RunId -or $eventRow.Kind -isnot [string] -or
            ($eventRow.AtMs -isnot [long] -and $eventRow.AtMs -isnot [int]) -or
            $eventRow.AtMs -lt 0 -or $eventRow.AtMs -lt $last -or $eventRow.AtMs -gt $ElapsedMs) {
            throw 'Missing, mixed or unordered observer record'
        }
        $last = $eventRow.AtMs
        if ($eventRow.Kind -ceq 'Fault') { $fault = $true; continue }
        if ($eventRow.Kind -ceq 'Closed') {
            $stream = $eventRow.Stream
            if ($stream -isnot [string] -or $stream -cnotin 'stdout','stderr','engine' -or
                $closed.ContainsKey($stream) -or !$started.ContainsKey('Console') -or
                ($stream -ceq 'engine' -and !$exits.ContainsKey('Engine'))) {
                throw 'Invalid stream closure'
            }
            $closed[$stream] = $last
        } else {
            $role = $eventRow.Role
            if ($role -isnot [string] -or $role -cnotin 'Console','Engine' -or
                $eventRow.Pid -isnot [int] -or $eventRow.Pid -le 0 -or
                $eventRow.CreationFileTimeUtc -isnot [long] -or $eventRow.CreationFileTimeUtc -le 0) {
                throw 'Missing process identity'
            }
            if ($eventRow.Kind -ceq 'Start') {
                if ($started.ContainsKey($role) -or $eventRow.SHA256 -isnot [string] -or
                    $eventRow.SHA256 -cne $pins[$role]) { throw 'Unexpected executable or duplicate start' }
                if ($role -ceq 'Engine' -and (!$started.ContainsKey('Console') -or
                    $exits.ContainsKey('Console') -or $eventRow.Pid -eq $started.Console.Pid -or
                    $eventRow.ParentPid -isnot [int] -or $eventRow.ParentPid -ne $started.Console.Pid -or
                    $eventRow.CreationFileTimeUtc -lt $started.Console.CreationFileTimeUtc)) {
                    throw 'Unconfirmed engine lineage'
                }
                $started[$role] = $eventRow
            } else {
                if (!$started.ContainsKey($role) -or $exits.ContainsKey($role) -or
                    $started[$role].Pid -ne $eventRow.Pid -or
                    $started[$role].CreationFileTimeUtc -ne $eventRow.CreationFileTimeUtc) {
                    throw 'Unbound or stale process event'
                }
                if ($eventRow.Kind -ceq 'Window' -and $role -ceq 'Engine' -and
                    $eventRow.Hwnd -is [long] -and $eventRow.Hwnd -ne 0) {
                    $window = $true
                } elseif ($eventRow.Kind -ceq 'Exit' -and $eventRow.ExitCode -is [int]) {
                    $exits[$role] = $eventRow.ExitCode
                    if ($eventRow.ExitCode -ne 0) { $fault = $true }
                } else { throw 'Unrecognized process observation' }
            }
        }
        if ($exits.Count -eq 2 -and $closed.Count -eq 3) { $completeAt = $last }
    }

    $state = if (($null -eq $completeAt -and $ElapsedMs -ge 60000) -or
                 ($null -ne $completeAt -and $completeAt -ge 60000)) { 'TIMEOUT' }
             elseif ($fault) { 'FAULT' }
             elseif ($null -eq $completeAt) { 'PENDING' }
             elseif (!$window) { 'INDETERMINATE' }
             else { 'REVIEW' }

    [pscustomobject]@{
        RunId = $RunId
        State = $state
        ElapsedMs = $ElapsedMs
        AllClosedAtMs = $completeAt
        ExitCodes = $exits
        StreamsClosedAtMs = $closed
        EngineWindowObserved = $window
        FaultObserved = $fault
        VerifiedGameplaySections = 0
    }
}

Export-ModuleMember -Function Get-P01LifecycleState
