#requires -Version 7.4
# Bounded Windows C4.8 collector. No imports or launches on module load.
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
function Initialize-WindowCheck {
    if ('IW48Window' -as [type]) { return }
    Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public static class IW48Window {
    [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
    [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr h);
    [DllImport("kernel32.dll")] static extern IntPtr CreateToolhelp32Snapshot(uint flags, uint pid);
    [DllImport("kernel32.dll")] static extern bool CloseHandle(IntPtr handle);
    [StructLayout(LayoutKind.Sequential, CharSet=CharSet.Unicode)]
    struct Entry {
        public uint size,usage,id;
        public UIntPtr heap;
        public uint module,threads,parent;
        public int priority;
        public uint flags;
        [MarshalAs(UnmanagedType.ByValTStr, SizeConst=260)] public string name;
    }
    [DllImport("kernel32.dll",CharSet=CharSet.Unicode)] static extern bool Process32FirstW(IntPtr h, ref Entry e);
    [DllImport("kernel32.dll",CharSet=CharSet.Unicode)] static extern bool Process32NextW(IntPtr h, ref Entry e);
    [DllImport("kernel32.dll",CharSet=CharSet.Unicode,SetLastError=true)]
    static extern bool QueryFullProcessImageNameW(IntPtr h, uint flags, System.Text.StringBuilder s, ref int n);
    public static string Image(IntPtr h) {
        int n=32768;
        var s=new System.Text.StringBuilder(n);
        if (!QueryFullProcessImageNameW(h,0,s,ref n)) throw new System.ComponentModel.Win32Exception(Marshal.GetLastWin32Error());
        return s.ToString();
    }
    public static bool Owned(IntPtr hwnd, int id) {
        return hwnd!=IntPtr.Zero && IsWindowVisible(hwnd) && GetWindowThreadProcessId(hwnd,out uint pid)!=0 && pid==id;
    }
    public static int[] Children(int pid) {
        var kids=new System.Collections.Generic.List<int>();
        var h=CreateToolhelp32Snapshot(2,0);
        if(h==new IntPtr(-1)) throw new InvalidOperationException("Process snapshot unavailable");
        try {
            var e=new Entry{size=(uint)Marshal.SizeOf<Entry>()};
            if(!Process32FirstW(h,ref e)) throw new InvalidOperationException("Empty snapshot");
            do { if(e.parent==pid) kids.Add((int)e.id); } while(Process32NextW(h,ref e));
            return kids.ToArray();
        } finally { CloseHandle(h); }
    }
}
"@
}

function Read-LiveText([string]$Path) {
    if (![IO.File]::Exists($Path)) {return ''}
    $f=[IO.File]::Open($Path,'Open','Read','ReadWrite,Delete')
    try {
        if ($f.Length -gt 4194304) {throw 'Stream over review limit'}
        $reader=[IO.StreamReader]::new($f,[Text.UTF8Encoding]::new($false,$true))
        try {return $reader.ReadToEnd()} finally {$reader.Dispose()}
    } finally {$f.Dispose()}
}

function Get-Lines48([string]$Value) {
    $Value.TrimStart([char]0xfeff) -split '\r?\n' | Where-Object {$_.Length -gt 0}
}

function Test-GameplayTrace48([string]$Line,[string]$First) {
    if ($Line -ceq 'Wreckage cleanup blocked: Recover stored materials first.' -or
        $Line -cmatch '^C1R authorization: footprint_outside_power_coverage \| site [1-9][0-9]{0,19}$') {return $true}
    if ($Line -cmatch '^C1R physical (Storage|Press) connection: (InputPort|OutputPort) -> (@Node3D@[0-9]+|ConveyorStraight)$' -or
        $Line -cmatch '^Placement rotation: (0|180|270)\.0 degrees$' -or
        $Line -cmatch '^Placed object at \(-?[0-9]+\.0, 0\.0, -?[0-9]+\.0\) with rotation (0|90|180|270)\.0 degrees$') {return $true}
    if ($Line -cmatch '^I2B1-B GUARDED PLANNED: Press \| site [1-9][0-9]{0,19} \| 0% \| E execution disabled \| X cancel$'){return $true}
    if ($First -ceq 'PASS A: Exact opt-in startup scope, foreign and competing service denial' -and
        $Line -cmatch '^I2B1-A startup observation ') {
        $snap=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($Line)))
        if ($snap -cin '3462E83BEE12B18A9C7C0F8331D4EA99F432FEB5A180A1D836EFCA5B64C687E9',
                       '6922D90799EDCDA38207BFE95ABC21CBC04043C58026C6EBF1EA7C064221AAA1') {return $true}
    }
    if ($First -cin 'A. Actual configured production scene, direct startup and live authored enemy PASS',
                    'A. Exact direct production admission, default-off/hosted denial, unchanged F5 entry PASS') {
        if ($Line -cin 'I2B1-A: invalid_or_blocked_preview','I2B1-A: planned_busy',
                       'I2B1-A: press_demolished','I2B1-A: unsupported_blueprint_definition' -or
            $Line -cmatch '^I2B1-B GUARDED PLANNED: Press \| site [1-9][0-9]{0,19} \| 0% \| E/Ctrl\+E authorize \| X cancel$' -or
            $Line -cmatch '^Selected @Node3D@[0-9]+ at \(-?[0-9]+\.[0-9]+, 1\.0, -?[0-9]+\.[0-9]+\)$') {return $true}
    }
    # Only source-reviewed informational records. Never consume a test marker.
    if ($Line -cin @(
        'Camera controller initialized.',
        'Resource node initialized: Test Ore Deposit | Remaining: 500',
        'Placement mode enabled','Placement mode disabled','Cleared empty wreckage','Demolition mode enabled',
        'I2B1-A: press_requires_blueprint_mode_P','I2B1-A: storage_demolished',
        'BLUEPRINT MODE: PLAN (buildings + connected conveyors)','BLUEPRINT MODE: OFF',
        'Selected building: Test Storage','Selected building: Prototype Ammunition Press',
        'Selected building: Conveyor Belt','Extractor has no resource node',
        'SNAP TARGET | Free grid placement','Placement rotation: 90.0 degrees',
        'Placed object at (-4.0, 0.0, -1.0) with rotation 0.0 degrees',
        'I2B1-A: planned','I2B1-A: cancel_requested','I2B1-A: original site retired; slot available',
        'I2B1-A: authorization_requested','I2B1-A: authorization_denied'
    )) {return $true}
    if ($Line -cmatch '^I2B1-A startup observation ') {
        $digest=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($Line)))
        return $digest -ceq 'DA13E68884BD48A8E54094EC4DC12EB14B00124E5DDE7DE066848DA6CD4E410B'
    }
    return ($Line -cmatch '^C1R authorization: (approved|insufficient_stock) \| site [1-9][0-9]{0,19}$' -or
        $Line -cmatch '^C1R physical Storage connection: OutputPort -> @Node3D@[0-9]+$' -or
        $Line -cmatch '^I2B1-B GUARDED PLANNED: (Test Storage|Prototype Ammunition Press) \| site [1-9][0-9]{0,19} \| 0% \| E/Ctrl\+E authorize \| X cancel$')
}

function Test-RenderedTranscript([string]$Value,[string[]]$Expected) {
    $lines=@(Get-Lines48 $Value)
    if ($lines.Count -lt $Expected.Count+2 -or $lines[-1] -cne $Expected[-1]) {return $false}
    if ($lines[0] -cnotmatch '^Godot Engine v4\.6\.2\.stable\.official\.71f334935 - https://godotengine\.org$' -or
        $lines[1] -cnotmatch '^(D3D12|Direct3D 12) .*Forward\+.*Using Device #\d+: .*NVIDIA GeForce RTX 2080 Ti\s*$') {return $false}
    $pos=0
    for($i=2;$i -lt $lines.Count;$i++) {
        if ($pos -lt $Expected.Count -and [string]::Equals($lines[$i],$Expected[$pos],[StringComparison]::Ordinal)) {
            $pos++
        } elseif ($Expected[0] -ceq '===== INVENTORY TRANSFER TEST =====' -or $Expected[0] -ceq 'CONTROL DEBUG=true' -or $lines[$i] -cin $Expected -or !(Test-GameplayTrace48 $lines[$i] $Expected[0])) {return $false}
    }
    return $pos -eq $Expected.Count
}

function Invoke-ObservedGodot {
    [CmdletBinding()]
    param([string]$Console,[string]$Project,[string]$Destination,[string]$Scene,
          [ValidateSet('Probe','Import','Positive','Negative','Test')][string]$Mode,
          [int]$Seconds,[string[]]$Expected)
    Initialize-WindowCheck
    $engine=$Console.Replace('_console.exe','.exe')
    $pins=@('2A12DF24D1545FF3924A1F40E8ED9F4EC7CE9B140814C1B566DCD2BDF7B79492',
            '975BF1D254B989EE12B64DF4D07DA692A31175F72424BAA180F1078BFC0D71B0')
    if (([Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator) -or
        $Console -ine 'E:\Godot_v4.6.2-stable_win64_console.exe' -or
        (Get-FileHash -LiteralPath $Console).Hash -cne $pins[0] -or
        (Get-FileHash -LiteralPath $engine).Hash -cne $pins[1]) {throw 'Token or binary mismatch'}
    if ($Project -cnotmatch '^E:\\GameDev\\Industrial-Warfare-P01-Staging\\C48-[a-f0-9]{32}\\[A-Za-z0-9_-]+\\project$' -or
        $Destination -cnotmatch '^E:\\GameDev\\Industrial-Warfare-Regression-Evidence\\C48-[a-f0-9]{32}\\[A-Za-z0-9_-]+$' -or
        ($Mode -eq 'Test' -and ($Scene -cnotmatch '^res://tests/[a-zA-Z0-9_]+\.tscn$' -or !$Expected.Count))) {throw 'Unsafe target'}
    foreach($dir in $Project,$Destination) {
        $node=[IO.DirectoryInfo]::new($dir)
        while($node) {
            if(!$node.Exists -or ($node.Attributes -band [IO.FileAttributes]::ReparsePoint)){throw 'Unsafe parent'}
            $node=$node.Parent
        }
    }
    if (Get-Process -Name 'Godot*' -ErrorAction SilentlyContinue) {throw 'Another Godot process present'}
    $psi=[Diagnostics.ProcessStartInfo]::new($Console)
    $psi.WorkingDirectory=$Project
    $psi.UseShellExecute=$false
    $psi.RedirectStandardOutput=$true
    $psi.RedirectStandardError=$true
    $psi.CreateNoWindow=$true
    $root=Split-Path $Project
    $envMap=@{}
    foreach($key in 'APPDATA','LOCALAPPDATA','TEMP','TMP') {
        $path=Join-Path $root $key
        if (!(Test-Path -LiteralPath $path)) {New-Item -ItemType Directory -Path $path | Out-Null}
        if ((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {throw 'Redirect link'}
        $psi.Environment[$key]=$path
        $envMap[$key]=$path
    }
    $log=Join-Path $Destination 'engine.log'
    $stdout=Join-Path $Destination 'stdout.txt'
    $stderr=Join-Path $Destination 'stderr.txt'
    $journal=Join-Path $Destination 'observer.jsonl'
    if (@(Get-ChildItem -Force -LiteralPath $Destination).Count) {throw 'Attempt already used'}
    $argv=@('--path',$Project,'--log-file',$log)
    if($Mode -eq 'Import') {$argv+='--import'}
    elseif($Mode -eq 'Test') {$argv+=@('--scene',$Scene)}
    else {$argv+=@('--script','res://check.gd')}
    foreach($arg in $argv){$psi.ArgumentList.Add($arg)}
    $watch=[Diagnostics.Stopwatch]::new()
    function Write-Event48($kind,$info) {
        $event48=@{Kind=$kind;AtMs=$watch.ElapsedMilliseconds;UTC=[datetime]::UtcNow.ToString('o');Info=$info}
        [IO.File]::AppendAllText($journal,($event48 | ConvertTo-Json -Depth 6 -Compress)+[Environment]::NewLine)
    }
    Write-Event48 Setup @{Executable=$Console;Args=$argv;Directory=$Project;Environment=$envMap;Pins=$pins;Mode=$Mode;Limit=$Seconds}
    $outFile=[IO.FileStream]::new($stdout,'CreateNew','Write','Read',1,$true)
    $errFile=[IO.FileStream]::new($stderr,'CreateNew','Write','Read',1,$true)
    $helper=$null
    $hostImage=Join-Path ([Environment]::SystemDirectory) 'conhost.exe'
    $child=$null
    $hwnd=[IntPtr]::Zero
    $closeAt=$null
    $since=$null
    $stableText=$null
    $fault=$null
    $ended=@{}
    $deadline=[long]$Seconds*1000
    $start=[DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
    $watch.Start()
    $wrapper=[Diagnostics.Process]::Start($psi)
    $outTask=$wrapper.StandardOutput.BaseStream.CopyToAsync($outFile)
    $errTask=$wrapper.StandardError.BaseStream.CopyToAsync($errFile)
    $null=$wrapper.Handle
    Write-Event48 Console @{Id=$wrapper.Id;Born=$wrapper.StartTime.ToFileTimeUtc();Session=$wrapper.SessionId}
    while($true) {
        if ($watch.ElapsedMilliseconds -ge $deadline) {
            $fault='TIMEOUT'
            Write-Event48 TIMEOUT @{WrapperExited=$wrapper.HasExited;OutEOF=$outTask.IsCompleted;ErrEOF=$errTask.IsCompleted}
            break
        }
        try {
            if (!$child -and !$fault) {
                $kids=@([IW48Window]::Children($wrapper.Id))
                foreach($candidateId in $kids) {
                    if ($helper -and $candidateId -eq $helper.Id) {
                        if ($helper.HasExited){throw 'Console host identity lost'}
                        continue
                    }
                    $detail=[ordered]@{ExpectedImage=$engine;ObservedImage=$null;ModuleImage=$null
                        WrapperId=$wrapper.Id;WrapperImage=$null;ExpectedWrapper=$Console
                        WrapperBorn=$wrapper.StartTime.ToFileTimeUtc();WrapperSession=$wrapper.SessionId
                        ExpectedParent=$wrapper.Id;SnapshotParent=$wrapper.Id;SnapshotChildren=$kids
                        CandidateId=$candidateId;ObservedId=$null;Born=$null;Session=$null
                        WrapperAlive=$false;CandidateAlive=$false;Exception=$null}
                    try {
                        $candidate=[Diagnostics.Process]::GetProcessById($candidateId)
                        $handle=$candidate.Handle
                        $detail.ObservedId=$candidate.Id
                        $detail.Born=$candidate.StartTime.ToFileTimeUtc()
                        $detail.Session=$candidate.SessionId
                        $detail.WrapperImage=[IW48Window]::Image($wrapper.Handle)
                        $detail.ObservedImage=[IW48Window]::Image($handle)
                        try {$detail.ModuleImage=$candidate.MainModule.FileName}
                        catch {$detail.ModuleException=$_.Exception.ToString()}
                        $detail.ParentConfirmed=([IW48Window]::Children($wrapper.Id) -contains $candidateId)
                        $detail.WrapperAlive=!$wrapper.HasExited
                        $detail.CandidateAlive=!$candidate.HasExited
                        $isHost=$detail.ObservedImage -ieq $hostImage
                        $detail.Role=if($isHost){'ConsoleHost'}else{'EngineCandidate'}
                        $detail.ExpectedEngine=$engine
                        if($isHost){$detail.ExpectedImage=$hostImage}
                        $detail.Checks=[ordered]@{
                            WrapperImage=$detail.WrapperImage -ieq $Console
                            WrapperAlive=$detail.WrapperAlive
                            SameProcess=$detail.ObservedId -eq $candidateId
                            Alive=$detail.CandidateAlive
                            Parent=$detail.ParentConfirmed
                            Session=$detail.Session -eq $detail.WrapperSession
                            Creation=$detail.Born -ge $detail.WrapperBorn
                            Image=$detail.ObservedImage -ieq $detail.ExpectedImage
                            Module=$detail.ModuleImage -ieq $detail.ExpectedImage
                            UniqueRole=$(if($isHost){$null -eq $helper}else{$null -eq $child})
                        }
                        $detail.Failed=@($detail.Checks.Keys | Where-Object {!$detail.Checks[$_]})
                    } catch {
                        $detail.Exception=$_.Exception.ToString()
                        throw
                    } finally {Write-Event48 Candidate $detail}
                    if ($detail.Failed.Count) {
                        $fault='Rejected candidate: '+($detail.Failed -join ',')
                        Write-Event48 Fault $fault
                        continue
                    }
                    if ($isHost) {
                        $helper=$candidate
                        Write-Event48 ConsoleHost @{Id=$helper.Id;Born=$detail.Born;Image=$detail.ObservedImage}
                        continue
                    }
                    $child=$candidate
                    $birth=$detail.Born
                    Write-Event48 Engine @{Id=$child.Id;Parent=$wrapper.Id;Born=$birth;Image=$detail.ObservedImage;Session=$child.SessionId}
                }
            }
            if($child -and !$child.HasExited -and !$fault) {
                $child.Refresh()
                $win=$child.MainWindowHandle
                if ($win -ne $hwnd -and [IW48Window]::Owned($win,$child.Id)) {
                    $hwnd=$win
                    Write-Event48 Window @{Id=$child.Id;Handle=$hwnd.ToInt64()}
                }
                if($Mode -eq 'Test' -and $null -eq $closeAt -and $hwnd -ne [IntPtr]::Zero) {
                    $outText=Read-LiveText $stdout
                    if((Test-RenderedTranscript $outText $Expected) -and !$errFile.Length -and
                       $outText.Replace([string][char]13,'') -ceq (Read-LiveText $log).Replace([string][char]13,'') -and
                       (Test-RenderedTranscript (Read-LiveText $log) $Expected)) {
                        if ($null -eq $since -or $stableText -cne $outText){$stableText=$outText;$since=$watch.ElapsedMilliseconds;Write-Event48 CompleteOutput $since}
                        if ($watch.ElapsedMilliseconds-$since -ge 3000) {
                            $kids=@([IW48Window]::Children($wrapper.Id))
                            if($helper -and !$helper.HasExited -and [IW48Window]::Image($helper.Handle) -ieq $hostImage) {
                                $kids=@($kids | Where-Object {$_ -ne $helper.Id})
                            }
                            if($kids.Count -ne 1 -or $kids[0] -ne $child.Id -or
                               [IW48Window]::Image($child.Handle) -ine $engine -or [IW48Window]::Image($wrapper.Handle) -ine $Console -or [IW48Window]::Children($child.Id).Length -or
                               $child.HasExited -or $wrapper.HasExited -or $child.StartTime.ToFileTimeUtc() -ne $birth -or
                               $win -ne $hwnd -or ![IW48Window]::Owned($hwnd,$child.Id) -or !$child.Responding) {throw 'Close ownership or responsiveness lost'}
                            if ($errFile.Length -or $stableText -cne (Read-LiveText $stdout) -or !(Test-RenderedTranscript (Read-LiveText $stdout) $Expected) -or
                                !(Test-RenderedTranscript (Read-LiveText $log) $Expected)){throw 'Late output'}
                            $closeAt=$watch.ElapsedMilliseconds
                            if(!$child.CloseMainWindow()){throw 'Close request declined'}
                            Write-Event48 ControlledClose @{Id=$child.Id;Handle=$hwnd.ToInt64();At=$closeAt}
                        }
                    } else {$since=$null}
                }
            }
        } catch {
            $fault=$_.Exception.Message
            Write-Event48 Fault $fault
        }
        foreach($p in @($child,$wrapper)) {
            if ($p -and $p.HasExited -and !$ended.ContainsKey($p.Id)) {
                $ended[$p.Id]=$p.ExitCode
                Write-Event48 Exit @{Id=$p.Id;Code=$p.ExitCode;Time=$p.ExitTime.ToUniversalTime().ToString('o')}
            }
        }
        if ($wrapper.HasExited -and (!$child -or $child.HasExited) -and $outTask.IsCompleted -and $errTask.IsCompleted) {break}
        Start-Sleep -Milliseconds $(if(!$child){5}else{75})
    }
    if (!$outTask.IsCompleted -or !$errTask.IsCompleted) {throw "Incomplete streams $fault. Preserve partial files."}
    try {
        $outTask.GetAwaiter().GetResult() | Out-Null
        $errTask.GetAwaiter().GetResult() | Out-Null
    } finally {$outFile.Dispose();$errFile.Dispose()}
    Write-Event48 StreamsClosed @('stdout','stderr')
    $hashes=@{}
    foreach($path in $stdout,$stderr,$log) {
        $stream=[IO.File]::Open($path,'Open','Read','None')
        try {$hashes[[IO.Path]::GetFileName($path)]=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($stream))}
        finally {$stream.Dispose()}
    }
    $elapsed=$watch.ElapsedMilliseconds
    if ($elapsed -ge $deadline){$fault='TIMEOUT'}
    if (!$child -or !$child.HasExited -or !$wrapper.HasExited){throw "Unverified exit $fault"}
    $result=[ordered]@{Mode=$Mode;ConsolePid=$wrapper.Id;EnginePid=$child.Id;ConsoleCode=$wrapper.ExitCode;EngineCode=$child.ExitCode
        StartedUnixMs=$start;ClosedUnixMs=[DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds();DurationMs=$elapsed
        Window=$hwnd.ToInt64();SHA256=$hashes;Fault=$fault;CloseMs=$closeAt
        Termination=$(if($fault -eq 'TIMEOUT'){'Timeout'}elseif($null -ne $closeAt){'Controlled'}else{'Natural'})}
    Write-Event48 Final $result
    if ($fault -or $wrapper.ExitCode -ne 0 -or $child.ExitCode -ne 0 -or
        ($Mode -ne 'Import' -and $hwnd -eq [IntPtr]::Zero)){throw "Observation blocked: $fault or exit/window mismatch"}
    [pscustomobject]$result
}

Export-ModuleMember -Function Invoke-ObservedGodot,Test-RenderedTranscript,Initialize-WindowCheck
