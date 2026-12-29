# PowerShell counterpart of bashrc. install.ps1 loads this from $PROFILE.

# Go to the C drive (same alias as in bashrc)
function cdrive { Set-Location C:\ }

# Prompt: green user@host, blue path, like the bash one
function prompt {
    $esc = [char]27
    $path = $ExecutionContext.SessionState.Path.CurrentLocation.Path
    if ($path -eq $HOME -or $path.StartsWith("$HOME\")) {
        $path = '~' + $path.Substring($HOME.Length)
    }
    "$esc[1;32m$env:USERNAME@$env:COMPUTERNAME$esc[0m:$esc[1;34m$path$esc[0m`$ "
}

# History and line editing, close to the bash defaults
if ((Get-Module PSReadLine) -and -not [Console]::IsInputRedirected) {
    Set-PSReadLineOption -HistoryNoDuplicates -MaximumHistoryCount 2000 -BellStyle None
    Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
    Set-PSReadLineKeyHandler -Key Ctrl+d -Function DeleteCharOrExit
}
