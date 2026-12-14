Write-Output "Welcome to TermSnake, TermSnake is like Snake, but in the Terminal with an 21x21 grid"
Write-Output "Just Play it with the normal Arrow Keys & Collect the Apples to grow"

Start-Sleep -Seconds 5
$apples = [System.Collections.Generic.List[object]]::new()
$apples.Add([PSCustomObject]@{X=11;Y=11})
$pos = [System.Collections.Generic.List[object]]::new()
$pos.Add([PSCustomObject]@{X=4;Y=5})
$pos.Add([PSCustomObject]@{X=3;Y=5})
$pos.Add([PSCustomObject]@{X=2;Y=5})
$direction = "right"

$active = $true

function main {
    do {
        clear
        for ($i = 0; $i -lt 21; $i++) {
            for ($j = 0; $j -lt 21; $j++) {
                if ($pos | Where-Object { $_.X -eq $j -and $_.Y -eq $i }) {
                    Write-Host "  " -BackgroundColor White -NoNewline
                } elseif ($apples | Where-Object { $_.X -eq $j -and $_.Y -eq $i }) {
                    Write-Host "  " -BackgroundColor Red -NoNewline
                } else {
                    Write-Host "  " -BackgroundColor Black -NoNewline
                }
            }
            Write-Host ""
        }

        $stopwatch = [System.Diagnostics.Stopwatch]::StartNew()
        while ($stopwatch.ElapsedMilliseconds -lt 250) {
            if ([Console]::KeyAvailable) {
                $key = [Console]::ReadKey($true).Key
                switch ($key) {
                    "UpArrow"    { $script:direction = "up" }
                    "DownArrow"  { $script:direction = "down" }
                    "LeftArrow"  { $script:direction = "left" }
                    "RightArrow" { $script:direction = "right" }
                }
            }
        }

        switch ($direction) {
            "up"    { $pos.Insert(0, [PSCustomObject]@{X=$pos[0].X; Y=$pos[0].Y-1}) }
            "down"  { $pos.Insert(0, [PSCustomObject]@{X=$pos[0].X; Y=$pos[0].Y+1}) }
            "left"  { $pos.Insert(0, [PSCustomObject]@{X=$pos[0].X-1; Y=$pos[0].Y}) }
            "right" { $pos.Insert(0, [PSCustomObject]@{X=$pos[0].X+1; Y=$pos[0].Y}) }
            default {}
        }

        if ($pos | Where-Object { $_.X -eq $apples[0].X -and $_.Y -eq $apples[0].Y }) {
            $apples[0].X = Get-Random -Minimum 0 -Maximum 21
            $apples[0].Y = Get-Random -Minimum 0 -Maximum 21
            while ($pos | Where-Object { $_.X -eq $apples[0].X -and $_.Y -eq $apples[0].Y }) {
                $apples[0].X = Get-Random -Minimum 0 -Maximum 21
                $apples[0].Y = Get-Random -Minimum 0 -Maximum 21
            }
        } else {
            $pos.RemoveAt($pos.Count - 1)
        }

        if ($pos | Where-Object { $_.X -lt 0 -or $_.Y -lt 0 -or $_.X -gt 20 -or $_.Y -gt 20 }) {
            $script:active = $false
        }
    } while ($active)
}

main
