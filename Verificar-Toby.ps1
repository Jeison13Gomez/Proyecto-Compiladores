param(
    [string]$MpsPath = 'C:\Program Files\JetBrains\MPS 2026.2'
)

$ErrorActionPreference = 'Stop'
$mpsToby = (Resolve-Path -LiteralPath $MpsPath).Path
$javaToby = Join-Path $mpsToby 'jbr\bin\java.exe'
$javacToby = Join-Path $mpsToby 'jbr\bin\javac.exe'
$classpathMps = "$mpsToby\lib\*;$mpsToby\lib\ant\lib\*"
$buildToby = Join-Path $PSScriptRoot 'build'
$classesToby = Join-Path $buildToby 'verificacion'
$languageClass = Join-Path $PSScriptRoot 'languages\toby\classes_gen\co\compiladores\toby\Language.class'
if (-not (Test-Path -LiteralPath $languageClass)) {
    throw 'Abre el proyecto en MPS y ejecuta Rebuild Language sobre co.compiladores.toby.'
}
New-Item -ItemType Directory -Path $classesToby -Force | Out-Null
& $javacToby -encoding UTF-8 -cp $classpathMps -d $classesToby (Join-Path $PSScriptRoot 'tools\VerificarToby.java')
if ($LASTEXITCODE -ne 0) { throw 'No se pudo compilar la verificación.' }
$tobyArguments = @(
    "-Didea.home.path=$mpsToby", "-Didea.config.path=$buildToby\config",
    "-Didea.system.path=$buildToby\system", "-Didea.log.path=$buildToby\log",
    '-Djava.awt.headless=true', '-cp', "$classesToby;$classpathMps", 'VerificarToby', $PSScriptRoot
)
& $javaToby @tobyArguments
if ($LASTEXITCODE -ne 0) { throw 'Falló la verificación de Toby.' }
