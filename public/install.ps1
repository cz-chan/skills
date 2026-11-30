# Instala una skill de cz-chan/skills en el proyecto actual (Windows PowerShell 5.1+ / pwsh).
#   & ([scriptblock]::Create((irm https://skills.c12z.io/install.ps1))) <skill> [carpeta...] [-Link <carpeta>]
# <skill>: ruta dentro de skills/ ("code-mentor", "frontend/react-hooks").
# [carpeta...]: uno o mas destinos, por defecto .claude/skills. Si la skill ya existe, la reemplaza.
# -Link <carpeta>: ahi pone una junction a la copia de la primera carpeta (p. ej. .claude -> .agents),
#   asi hay una sola copia para todos los agentes. Junction y no symlink: no pide admin ni modo desarrollador.
#   Si no se puede enlazar, copia.
# Solo ASCII: irm puede decodificar el archivo con otro charset.
param(
	[Parameter(Mandatory)][string]$Skill,
	[string]$Link,
	[Parameter(ValueFromRemainingArguments)][string[]]$Dir = @(".claude/skills")
)
$ErrorActionPreference = "Stop"

$Repo = "cz-chan/skills"
$Branch = "main"

if ($Skill -match '\.\.' -or $Skill -match '^[/\\]') { throw "skill no valida: $Skill" }

$name = Split-Path $Skill -Leaf

# Borra un destino previo. Si es junction/symlink se borra solo el enlace: Remove-Item -Recurse
# sobre una junction en PowerShell 5.1 puede borrar tambien el contenido de su destino.
function Remove-Dest([string]$Path) {
	$item = Get-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue
	if (-not $item) { return }
	if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { $item.Delete() }
	else { Remove-Item -LiteralPath $Path -Recurse -Force }
}
# El tarball tiene raiz "skills-<rama>/skills/"; se quitan esas 2 mas los segmentos de categoria.
$strip = $Skill.Split('/').Count + 1

$tmp = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid())
New-Item -ItemType Directory $tmp | Out-Null
try {
	# Descarga a archivo: en PowerShell 5.1 el pipe entre programas corrompe datos binarios.
	$tgz = Join-Path $tmp "repo.tgz"
	Invoke-WebRequest "https://codeload.github.com/$Repo/tar.gz/$Branch" -OutFile $tgz -UseBasicParsing
	tar -xzf $tgz -C $tmp --strip-components=$strip "skills-$Branch/skills/$Skill" 2>$null
	$src = Join-Path $tmp $name
	if ($LASTEXITCODE -or -not (Test-Path (Join-Path $src "SKILL.md"))) { throw "skill no encontrada: $Skill" }

	# Quita credits y links del frontmatter (son para la web); metadata y el resto se quedan.
	$md = Join-Path $src "SKILL.md"
	$out = New-Object System.Collections.Generic.List[string]
	$fm = $false; $skip = $false; $i = 0
	foreach ($line in [IO.File]::ReadAllLines($md)) {
		$i++
		if ($i -eq 1 -and $line -eq '---') { $fm = $true; $out.Add($line); continue }
		if ($fm -and $line -eq '---') { $fm = $false; $skip = $false; $out.Add($line); continue }
		if ($fm -and $line -match '^(credits|links):') { $skip = $true; continue }
		if ($fm -and $skip -and $line -match '^[\s-]') { continue }
		$skip = $false; $out.Add($line)
	}
	[IO.File]::WriteAllText($md, ($out -join "`n") + "`n", (New-Object Text.UTF8Encoding $false))

	# Una sola descarga, copiada a cada destino. Copy en vez de Move: el temporal puede estar en otra unidad.
	foreach ($d in $Dir) {
		New-Item -ItemType Directory -Force $d | Out-Null
		$dest = Join-Path $d $name
		Remove-Dest $dest
		Copy-Item -Recurse $src $dest
		Write-Host "OK $name -> $dest"
	}

	if ($Link) {
		New-Item -ItemType Directory -Force $Link | Out-Null
		$dest = Join-Path $Link $name
		$real = (Resolve-Path -LiteralPath (Join-Path $Dir[0] $name)).Path
		Remove-Dest $dest
		try {
			New-Item -ItemType Junction -Path $dest -Target $real | Out-Null
			Write-Host "OK $name -> $dest (junction -> $real)"
		}
		catch {
			Copy-Item -Recurse $src $dest
			Write-Host "OK $name -> $dest (copia: no se pudo crear la junction)"
		}
	}
}
finally {
	Remove-Item -Recurse -Force $tmp
}
