param(
    [string]$BaseUrl = "http://127.0.0.1:8000",
    [string]$Username = "pruebas-es4",
    [string]$Password = "Clave-Pruebas-2026"
)

$ErrorActionPreference = "Stop"
$tempDir = Join-Path $env:TEMP "catalogo-api-pruebas"
New-Item -ItemType Directory -Force -Path $tempDir | Out-Null

function Invoke-ApiRequest {
    param(
        [string]$Name,
        [int]$ExpectedStatus,
        [string[]]$Arguments
    )

    $responseFile = Join-Path $tempDir ("{0}.json" -f ([guid]::NewGuid()))
    $statusFile = Join-Path $tempDir "status.txt"
    $allArguments = @($Arguments) + @("-s", "-o", $responseFile, "-w", "%{http_code}")
    $actualStatus = [int](& curl.exe @allArguments)

    $result = "OK"
    if ($actualStatus -ne $ExpectedStatus) {
        $result = "FALLO"
    }

    Write-Host ("{0,-38} esperado={1} obtenido={2} {3}" -f $Name, $ExpectedStatus, $actualStatus, $result)

    if (Test-Path $responseFile) {
        Remove-Item $responseFile -Force
    }
}

$tokenBodyFile = Join-Path $tempDir "token-request.json"
@{ username = $Username; password = $Password } | ConvertTo-Json | Set-Content -Encoding ASCII $tokenBodyFile
$tokenFile = Join-Path $tempDir "token.json"
$tokenStatus = [int](& curl.exe -s -o $tokenFile -w "%{http_code}" -X POST "$BaseUrl/api/token/" -H "Content-Type: application/json" --data-binary "@$tokenBodyFile")
Write-Host ("{0,-38} esperado={1} obtenido={2} {3}" -f "Obtener token JWT", 200, $tokenStatus, $(if ($tokenStatus -eq 200) {"OK"} else {"FALLO"}))

if ($tokenStatus -ne 200) {
    throw "No fue posible obtener el token JWT."
}

$tokens = Get-Content $tokenFile -Raw | ConvertFrom-Json
$accessToken = $tokens.access
$refreshToken = $tokens.refresh

$refreshBodyFile = Join-Path $tempDir "refresh-request.json"
@{ refresh = $refreshToken } | ConvertTo-Json | Set-Content -Encoding ASCII $refreshBodyFile
$refreshFile = Join-Path $tempDir "refresh.json"
$refreshStatus = [int](& curl.exe -s -o $refreshFile -w "%{http_code}" -X POST "$BaseUrl/api/token/refresh/" -H "Content-Type: application/json" --data-binary "@$refreshBodyFile")
Write-Host ("{0,-38} esperado={1} obtenido={2} {3}" -f "Refrescar token JWT", 200, $refreshStatus, $(if ($refreshStatus -eq 200) {"OK"} else {"FALLO"}))

Invoke-ApiRequest "Listado publico" 200 @("-X", "GET", "$BaseUrl/api/productos/")

$listFile = Join-Path $tempDir "productos.json"
$listStatus = [int](& curl.exe -s -o $listFile -w "%{http_code}" "$BaseUrl/api/productos/")
$productos = Get-Content $listFile -Raw | ConvertFrom-Json
$firstId = $productos[0].id

Invoke-ApiRequest "Detalle existente" 200 @("-X", "GET", "$BaseUrl/api/productos/$firstId/")
Invoke-ApiRequest "Detalle inexistente" 404 @("-X", "GET", "$BaseUrl/api/productos/999999/")

$validBodyFile = Join-Path $tempDir "valid-request.json"
Set-Content -Encoding ASCII -Path $validBodyFile -Value '{"nombre":"Producto prueba ES4","categoria":"Herramientas","precio":12345,"stock":7}'
$validFile = Join-Path $tempDir "valid-product.json"
$validStatus = [int](& curl.exe -s -o $validFile -w "%{http_code}" -X POST "$BaseUrl/api/productos/" -H "Content-Type: application/json" -H "Authorization: Bearer $accessToken" --data-binary "@$validBodyFile")
Write-Host ("{0,-38} esperado={1} obtenido={2} {3}" -f "Creacion valida con JWT", 201, $validStatus, $(if ($validStatus -eq 201) {"OK"} else {"FALLO"}))
$created = Get-Content $validFile -Raw | ConvertFrom-Json

$invalidBodyFile = Join-Path $tempDir "invalid-request.json"
Set-Content -Encoding ASCII -Path $invalidBodyFile -Value '{"nombre":"ab","categoria":"x","precio":-1,"stock":-2}'
Invoke-ApiRequest "Creacion invalida con JWT" 400 @("-X", "POST", "$BaseUrl/api/productos/", "-H", "Content-Type: application/json", "-H", "Authorization: Bearer $accessToken", "--data-binary", "@$invalidBodyFile")

Invoke-ApiRequest "Escritura sin token" 401 @("-X", "POST", "$BaseUrl/api/productos/", "-H", "Content-Type: application/json", "--data-binary", '{"nombre":"Sin autorizacion","categoria":"Herramientas","precio":1000,"stock":1}')

if ($created -and $created.id) {
    $updateBodyFile = Join-Path $tempDir "update-request.json"
    Set-Content -Encoding ASCII -Path $updateBodyFile -Value '{"precio":13000,"stock":8}'
    Invoke-ApiRequest "Actualizacion parcial con JWT" 200 @("-X", "PATCH", "$BaseUrl/api/productos/$($created.id)/", "-H", "Content-Type: application/json", "-H", "Authorization: Bearer $accessToken", "--data-binary", "@$updateBodyFile")

    Invoke-ApiRequest "Eliminacion con JWT" 204 @("-X", "DELETE", "$BaseUrl/api/productos/$($created.id)/", "-H", "Authorization: Bearer $accessToken")
}

Remove-Item $tempDir -Recurse -Force
