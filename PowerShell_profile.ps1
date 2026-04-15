# Java Version Switcher Functions
function Set-Java($path) {
    if (Test-Path $path) {
        $env:JAVA_HOME = $path
        # Remove old JDK bin paths from PATH and add new one
        $activePath = $env:PATH -split ";" | Where-Object { $_ -notmatch "hotspot\\bin" -and $_ -notmatch "jdk" }
        $env:PATH = "$path\bin;" + ($activePath -join ";")
        Write-Host "Java Switched to: $path" -ForegroundColor Green
        java -version
    } else {
        Write-Error "Java Path not found: $path"
    }
}

function java8  { Set-Java "C:\Program Files\Eclipse Adoptium\jdk-8.0.482.8-hotspot" }
function java17 { Set-Java "C:\Program Files\Microsoft\jdk-17.0.18.8-hotspot" }
function java19 { Set-Java "C:\Program Files\Java\jdk-19" }
function java21 { Set-Java "C:\Program Files\Eclipse Adoptium\jdk-21.0.10.7-hotspot" }
function java25 { Set-Java "C:\Program Files\Eclipse Adoptium\jdk-25.0.2.10-hotspot" }

# Set Java 25 as default
java25
