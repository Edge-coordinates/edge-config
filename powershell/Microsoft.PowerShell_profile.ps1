# functions modify

Remove-Item Alias:curl -ErrorAction SilentlyContinue

function curl {
    & "$HOME\scoop\apps\curl\current\bin\curl.exe" @args
}


if (Test-Path Alias:ls) {
    Remove-Item Alias:ls -Force
}

function ls {
    eza --icons @args
}

# oh-my-posh

oh-my-posh init pwsh --config "D:\config\edge\oh-my-posh\peru-catppuccin.omp.json" | Invoke-Expression

# --- Catppuccin Color Source -----------------------------------

Import-Module Catppuccin -ErrorAction SilentlyContinue

# 只在这里改主题风味
$FlavorName = 'Mocha'   # Latte | Frappe | Macchiato | Mocha
$Flavor = $Catppuccin[$FlavorName]

# --- PSReadLine ------------------------------------------------

if (Get-Module -ListAvailable PSReadLine) {
    Import-Module PSReadLine

    $PSReadLineColors = @{
        Command                = $Flavor.Blue.Foreground()
        Parameter              = $Flavor.Pink.Foreground()
        Operator               = $Flavor.Sky.Foreground()
        Variable               = $Flavor.Lavender.Foreground()
        String                 = $Flavor.Green.Foreground()
        Number                 = $Flavor.Peach.Foreground()
        Type                   = $Flavor.Yellow.Foreground()
        Comment                = $Flavor.Overlay0.Foreground()
        Keyword                = $Flavor.Mauve.Foreground()
        Error                  = $Flavor.Red.Foreground()

        InlinePrediction       = $Flavor.Overlay0.Foreground()
        ListPrediction         = $Flavor.Mauve.Foreground()
        ListPredictionSelected = $Flavor.Surface0.Background()

        Selection              = $Flavor.Surface0.Background()
    }

    Set-PSReadLineOption `
        -PredictionSource History `
        -PredictionViewStyle ListView `
        -Colors $PSReadLineColors
}

# --- PowerShell Formatting ------------------------------------

if ($PSStyle) {
    $PSStyle.Formatting.Error         = $Flavor.Red.Foreground()
    $PSStyle.Formatting.ErrorAccent   = $Flavor.Mauve.Foreground()
    $PSStyle.Formatting.Warning       = $Flavor.Peach.Foreground()
    $PSStyle.Formatting.Verbose       = $Flavor.Sky.Foreground()
    $PSStyle.Formatting.Debug         = $Flavor.Teal.Foreground()
    $PSStyle.Formatting.TableHeader   = $Flavor.Rosewater.Foreground()
}

# Write-Host "$($Flavor.Mauve.Foreground())Catppuccin theme loaded! Welcome back.$($PSStyle.Reset)"
