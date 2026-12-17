# Cai Tro Ly AI tu GitHub Releases (chay bang lenh 1 dong trong README). Chi ky tu ASCII: chay duoc qua "irm | iex".
# Cai vao %LOCALAPPDATA%\Programs\TroLyAI, tao shortcut Desktop + Start Menu, mo app. Chay lai = cai lai / len ban moi.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch {}
$kho = 'haixom8bvip/tro-ly-ai'      # phat_hanh.ps1 thay bang chu-kho/ten-kho truoc khi day len
$ten = 'Tr' + [char]0x1EE3 + ' L' + [char]0x00FD + ' AI'      # "Tro Ly AI" co dau
$dich = Join-Path $env:LOCALAPPDATA 'Programs\TroLyAI'
$exe = Join-Path $dich 'TroLyAI.exe'

Write-Host ''
Write-Host "== Cai $ten ==" -ForegroundColor Cyan
$tin = Invoke-RestMethod "https://github.com/$kho/releases/latest/download/phien_ban.json" -Headers @{ 'Cache-Control' = 'no-cache' }
Write-Host ("Ban moi nhat: v{0}  ({1:N0} MB)" -f $tin.phien_ban, ($tin.kich_thuoc / 1MB))

if (Get-Process TroLyAI -ErrorAction SilentlyContinue) {
    Write-Host 'App dang mo - dong app lai roi chay lenh cai lan nua.' -ForegroundColor Yellow
    return
}
New-Item -ItemType Directory -Force $dich | Out-Null
$tam = "$exe.tai"
Write-Host 'Dang tai (vai phut tuy mang)...'
(New-Object Net.WebClient).DownloadFile($tin.tai, $tam)
$h = (Get-FileHash $tam -Algorithm SHA256).Hash.ToLower()
if ((Get-Item $tam).Length -ne [int64]$tin.kich_thuoc -or $h -ne $tin.sha256.ToLower()) {
    Remove-Item $tam -Force
    throw 'Tep tai ve bi loi (khong khop kiem tra) - chay lai lenh cai.'
}
Move-Item $tam $exe -Force

$sh = New-Object -ComObject WScript.Shell
$noi = @([Environment]::GetFolderPath('Desktop'), (Join-Path ([Environment]::GetFolderPath('StartMenu')) 'Programs'))
foreach ($p in $noi) {
    if (-not (Test-Path $p)) { continue }
    # WScript.Shell khong luu duoc ten co dau -> luu ten ASCII roi doi ten
    $tam_lnk = Join-Path $p 'TroLyAI_tam.lnk'; $that = Join-Path $p "$ten.lnk"
    $l = $sh.CreateShortcut($tam_lnk)
    $l.TargetPath = $exe; $l.WorkingDirectory = $dich; $l.IconLocation = "$exe,0"
    $l.Description = 'Tro Ly AI: viet kich ban, tao anh, tac vu tren may'
    $l.Save()
    if (Test-Path -LiteralPath $that) { Remove-Item -LiteralPath $that -Force }
    Rename-Item -LiteralPath $tam_lnk -NewName "$ten.lnk"
}
Write-Host "Xong! Da cai vao: $dich" -ForegroundColor Green
Write-Host "Shortcut '$ten' da co tren Desktop. App tu kiem tra ban moi moi lan mo."
Start-Process $exe
