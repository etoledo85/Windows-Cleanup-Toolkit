# ----- Log In -----

$Server = Read-Host -Prompt 'Input your server name'
$User = Get-Credential  
$limitcache = (Get-Date).AddDays(-10)
$limitmonth = (Get-Date).AddDays(-30)
Enter-PSSession $Server  -Credential $User

#--------Count files---------------------------------------------------------------------------------------
#Function countfiles

#$tempfiles=Get-ChildItem -Path C:\Windows\Temp\ -Recurse | Measure-Object | %{$_.Count}
$tempfiles=Invoke-command -Computername $Server -Credential $User -ScriptBlock {Get-ChildItem -Path C:\Windows\Temp | Measure-Object | %{$_.Count}}
$logsfiles=Invoke-command -Computername $Server -Credential $User -ScriptBlock {Get-ChildItem -Path C:\Windows\CCM\Logs | Measure-Object | %{$_.Count}}
$dmpfiles=Invoke-command -Computername $Server -Credential $User -ScriptBlock {Get-ChildItem -Path C:\Windows\* -Include *.dmp | Measure-Object | %{$_.Count} | Where-Object { !$_.PSIsContainer -and $_.CreationTime -lt $Using:limitmonth }}
$repquefiles=Invoke-command -Computername $Server -Credential $User -ScriptBlock {Get-ChildItem -Path C:\ProgramData\Microsoft\Windows\WER\ReportQueue -Force | Measure-Object | %{$_.Count} | Where-Object {!$_.PSIsContainer -and $_.CreationTime -lt $Using:limitmonth }}
$cachefiles=Invoke-command -Computername $Server -Credential $User -ScriptBlock {Get-ChildItem -Path C:\Windows\ccmcache\ | Measure-Object | %{$_.Count} | Where-Object { !$_.PSIsContainer -and $_.LastWriteTime -lt $Using:limitmonth }}



Write-Host "Files in C:\Windows\CCM\Logs -> '$logsfiles'"
Write-Host "Files in C:\Windows\Temp -> '$tempfiles'"
Write-Host "Dmp files on C:\Windows older than 30 days -> '$dmpfiles'"
Write-Host "Files in C:\ProgramData\Microsoft\Windows\WER\ReportQueue older than 30 days -> '$repquefiles'"
Write-Host "Files in C:\Windows\ccmcache -> '$cachefiles'"


#--------Clear CCM Logs---------------------------------------------------------------------------------------

#Get-ChildItem -Path C:\Windows\CCM\Logs -Recurse | Measure-Object | %{$_.Count}
#Remove-Item -Path C:\Windows\CCM\Logs\* -Recurse -ErrorAction SilentlyContinue

#--------Clear Windows\Temp---------------------------------------------------------------------------------

#Get-ChildItem -Path C:\Windows\Temp -Recurse | Measure-Object | %{$_.Count}
#Remove-Item -Path C:\Windows\Temp\* -Recurse -ErrorAction SilentlyContinue

#---------Clear .dmp files older than 30 days-------------------------------------------------------------------
#$days = (Get-Date).AddDays(-30)
#Get-ChildItem -Path C:\Windows\CCM\Logs -Recurse | ? {
#  -not $_.PSIsContainer -and $_.LastWriteTime  -lt $days
#} | echo #| Remove-Item

#Get-ChildItem -Path C:\Windows\* -Include *.dmp | Measure-Object | %{$_.Count} | Where-Object { !$_.PSIsContainer -and $_.CreationTime -lt (Get-Date).AddDays(-30) }
#Remove-Item -Path C:\Windows\* -Include *.dmp -ErrorAction SilentlyContinue | Where-Object { !$_.PSIsContainer -and $_.CreationTime -lt (Get-Date).AddDays(-30) }

#----------Clear \ProgramData\Microsoft\Windows\WER\ReportQueue\ files older than 30 days -----------------------

#Get-ChildItem -Path C:\ProgramData\Microsoft\Windows\WER\ReportQueue | Measure-Object | %{$_.Count} | Where-Object { !$_.PSIsContainer -and $_.CreationTime -lt (Get-Date).AddDays(-30) }
#Remove-Item -Path C:\ProgramData\Microsoft\Windows\WER\ReportQueue\* -ErrorAction SilentlyContinue | Where-Object { !$_.PSIsContainer -and $_.CreationTime -lt (Get-Date).AddDays(-30) }

#-----------------------------------------------------------------------------------------------------------

$path  = 'C:\Windows\ccm\Logs\'
$days = (Get-Date).AddDays(-30)

Get-ChildItem $path | where-object {-not $_.PSIsContainer -and (new-timespan $_.LastWriteTime).days -ge 30} | Measure-Object | %{$_.Count} | echo

<#
Get-ChildItem $path -Recurse | ? {
  -not $_.PSIsContainer -and $_.LastWriteDate  -lt $days
} | echo #| Remove-Item 

 Get-ChildItem $path -Recurse | where-object {(new-timespan $_.LastWriteTime).days -ge 30} | Measure-Object | %{$_.Count} | echo


  Get-ChildItem $path | where-object {-not $_.PSIsContainer -and (new-timespan $_.LastWriteTime).days -ge 30} | Measure-Object | %{$_.Count} | echo #>

