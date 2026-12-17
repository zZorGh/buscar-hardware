# Lista SOLO los enlaces de una carpeta de marcadores (por defecto "Hardware")
# en Edge, Chrome, Brave u Opera. Solo lectura. Salida: perfil | carpeta | nombre | url
param([string]$Carpeta = 'Hardware')

$rutas = @(
    "$env:LOCALAPPDATA\Microsoft\Edge\User Data\*\Bookmarks",
    "$env:LOCALAPPDATA\Google\Chrome\User Data\*\Bookmarks",
    "$env:LOCALAPPDATA\BraveSoftware\Brave-Browser\User Data\*\Bookmarks",
    "$env:APPDATA\Opera Software\*\Bookmarks"
)

function Get-Enlaces($nodo, $ruta) {
    foreach ($hijo in $nodo.children) {
        if ($hijo.type -eq 'url') { "$ruta | $($hijo.name) | $($hijo.url)" }
        else { Get-Enlaces $hijo "$ruta/$($hijo.name)" }
    }
}

function Find-Carpeta($nodo) {
    if ($nodo.type -ne 'folder') { return }
    if ($nodo.name -eq $Carpeta) { Get-Enlaces $nodo $nodo.name; return }
    foreach ($hijo in $nodo.children) { Find-Carpeta $hijo }
}

$encontrado = $false
foreach ($archivo in Get-ChildItem -Path $rutas -ErrorAction SilentlyContinue) {
    $json = Get-Content $archivo.FullName -Raw -Encoding utf8 | ConvertFrom-Json
    $lineas = foreach ($raiz in $json.roots.PSObject.Properties.Value) { Find-Carpeta $raiz }
    if ($lineas) {
        $encontrado = $true
        "### $($archivo.FullName -replace '.*AppData\\','')"
        $lineas
    }
}
if (-not $encontrado) { "No se encontro una carpeta de marcadores llamada '$Carpeta'." }
