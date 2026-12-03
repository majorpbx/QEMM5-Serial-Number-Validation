Function Generate-SerialNumber {
Param (
[Parameter(Mandatory=$False, ValueFromPipeline=$true)]
# [ValidateScript({Test-Path $_})]
[Switch]$CheckSerial
)

$CV = 9

$D1 = Get-Random -Minimum 0 -Maximum 9
$D2 = Get-Random -Minimum 0 -Maximum 9
$D3 = Get-Random -Minimum 0 -Maximum 9
$D5 = Get-Random -Minimum 0 -Maximum 9
$D6 = Get-Random -Minimum 0 -Maximum 9

$2Center = "-B6-","-XQ-" | Get-Random

$Result = $D1 + $D2 + $D3 + $D5 + $D6

If ($Result.ToString().Length -gt 2) {  }  # Do Nothing
ElseIf (($Result.ToString().Length -gt 1) -and ($Result.ToString().Length -eq 2) -and ($Result.ToString() -notmatch "-")) {

$X = $CV - [int][string]$Result.ToString()[1]

$RM = New-Object 'int[,]' (0..([math]::Floor($X/2))).Count,2

0..([math]::Floor($X/2)) | % { If ($_ -notmatch "-") { $RM[$($_),0] = $($_); $RM[$($_),1] = $($X - $_) } }

$RRow = Get-Random -Minimum 0 -Maximum $RM.GetLength(0)
$Col1 = Get-Random -Minimum 0 -Maximum 1

Switch ($Col1) {
                 0 { $Col2 = 1 }
                 1 { $Col2 = 0 }
}

If ($CheckSerial) {

QD-SerialCheck -SerialNumber "$($D1)$($D2)$($D3)$($2Center)$($RM[$RRow,$Col1])$($D5)$($D6)$($RM[$RRow,$Col2])"

} Else {

"$($D1)$($D2)$($D3)$($2Center)$($RM[$RRow,$Col1])$($D5)$($D6)$($RM[$RRow,$Col2])"

}

} Else {

$X = $CV - $Result

$RM = New-Object 'int[,]' (0..([math]::Floor($X/2))).Count,2

0..([math]::Floor($X/2)) | % { If ($_ -notmatch "-") { $RM[$($_),0] = $($_); $RM[$($_),1] = $($X - $_) } }

$RRow = Get-Random -Minimum 0 -Maximum $RM.GetLength(0)
$Col1 = Get-Random -Minimum 0 -Maximum 1

Switch ($Col1) {
                 0 { $Col2 = 1 }
                 1 { $Col2 = 0 }
}

If ($CheckSerial) {

QD-SerialCheck -SerialNumber "$($D1)$($D2)$($D3)$($2Center)$($RM[$RRow,$Col1])$($D5)$($D6)$($RM[$RRow,$Col2])"

} Else {

"$($D1)$($D2)$($D3)$($2Center)$($RM[$RRow,$Col1])$($D5)$($D6)$($RM[$RRow,$Col2])"

}

}

}
