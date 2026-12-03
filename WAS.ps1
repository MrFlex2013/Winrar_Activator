[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$FilePath = "$env:TEMP\WAS.cmd"

try {
    Invoke-WebRequest -Uri 'https://mrflex2013.github.io/Winrar_Activator/WAS.cmd' -UseBasicParsing -OutFile $FilePath
    Start-Process -FilePath $FilePath -Wait
} catch {
    Write-Error $_
} finally {
    if (Test-Path -LiteralPath $FilePath) {
        Remove-Item -LiteralPath $FilePath -Force
    }
}