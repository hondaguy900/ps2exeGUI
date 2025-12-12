Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Create the main form
$form = New-Object System.Windows.Forms.Form
$form.Text = 'PS2EXE Converter'
$form.Size = New-Object System.Drawing.Size(600, 620)
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedDialog'
$form.MaximizeBox = $false

# PS1 Script File Label
$lblPS1 = New-Object System.Windows.Forms.Label
$lblPS1.Location = New-Object System.Drawing.Point(10, 20)
$lblPS1.Size = New-Object System.Drawing.Size(120, 20)
$lblPS1.Text = 'PS1 Script File:'
$form.Controls.Add($lblPS1)

# PS1 Script File TextBox
$txtPS1 = New-Object System.Windows.Forms.TextBox
$txtPS1.Location = New-Object System.Drawing.Point(130, 18)
$txtPS1.Size = New-Object System.Drawing.Size(350, 20)
$form.Controls.Add($txtPS1)

# PS1 Browse Button
$btnBrowsePS1 = New-Object System.Windows.Forms.Button
$btnBrowsePS1.Location = New-Object System.Drawing.Point(490, 16)
$btnBrowsePS1.Size = New-Object System.Drawing.Size(80, 25)
$btnBrowsePS1.Text = 'Browse...'
$btnBrowsePS1.Add_Click({
    $openFileDialog = New-Object System.Windows.Forms.OpenFileDialog
    $openFileDialog.Filter = 'PowerShell Scripts (*.ps1)|*.ps1|All Files (*.*)|*.*'
    $openFileDialog.Title = 'Select PowerShell Script'
    
    if ($openFileDialog.ShowDialog() -eq 'OK') {
        $txtPS1.Text = $openFileDialog.FileName
    }
})
$form.Controls.Add($btnBrowsePS1)

# ICO Icon File Label
$lblICO = New-Object System.Windows.Forms.Label
$lblICO.Location = New-Object System.Drawing.Point(10, 60)
$lblICO.Size = New-Object System.Drawing.Size(120, 20)
$lblICO.Text = 'ICO Icon File:'
$form.Controls.Add($lblICO)

# ICO Icon File TextBox
$txtICO = New-Object System.Windows.Forms.TextBox
$txtICO.Location = New-Object System.Drawing.Point(130, 58)
$txtICO.Size = New-Object System.Drawing.Size(350, 20)
$form.Controls.Add($txtICO)

# ICO Browse Button
$btnBrowseICO = New-Object System.Windows.Forms.Button
$btnBrowseICO.Location = New-Object System.Drawing.Point(490, 56)
$btnBrowseICO.Size = New-Object System.Drawing.Size(80, 25)
$btnBrowseICO.Text = 'Browse...'
$btnBrowseICO.Add_Click({
    $openFileDialog = New-Object System.Windows.Forms.OpenFileDialog
    $openFileDialog.Filter = 'Icon Files (*.ico)|*.ico|All Files (*.*)|*.*'
    $openFileDialog.Title = 'Select Icon File'
    
    if ($openFileDialog.ShowDialog() -eq 'OK') {
        $txtICO.Text = $openFileDialog.FileName
        $chkNoIcon.Checked = $false
    }
})
$form.Controls.Add($btnBrowseICO)

# No Icon CheckBox
$chkNoIcon = New-Object System.Windows.Forms.CheckBox
$chkNoIcon.Location = New-Object System.Drawing.Point(130, 85)
$chkNoIcon.Size = New-Object System.Drawing.Size(150, 20)
$chkNoIcon.Text = 'No Icon File'
$chkNoIcon.Add_CheckedChanged({
    if ($chkNoIcon.Checked) {
        $txtICO.Text = ''
        $txtICO.Enabled = $false
        $btnBrowseICO.Enabled = $false
    } else {
        $txtICO.Enabled = $true
        $btnBrowseICO.Enabled = $true
    }
})
$form.Controls.Add($chkNoIcon)

# EXE Output File Label
$lblEXE = New-Object System.Windows.Forms.Label
$lblEXE.Location = New-Object System.Drawing.Point(10, 120)
$lblEXE.Size = New-Object System.Drawing.Size(120, 20)
$lblEXE.Text = 'EXE Output File:'
$form.Controls.Add($lblEXE)

# EXE Output File TextBox
$txtEXE = New-Object System.Windows.Forms.TextBox
$txtEXE.Location = New-Object System.Drawing.Point(130, 118)
$txtEXE.Size = New-Object System.Drawing.Size(350, 20)
$form.Controls.Add($txtEXE)

# EXE Browse Button
$btnBrowseEXE = New-Object System.Windows.Forms.Button
$btnBrowseEXE.Location = New-Object System.Drawing.Point(490, 116)
$btnBrowseEXE.Size = New-Object System.Drawing.Size(80, 25)
$btnBrowseEXE.Text = 'Browse...'
$btnBrowseEXE.Add_Click({
    $saveFileDialog = New-Object System.Windows.Forms.SaveFileDialog
    $saveFileDialog.Filter = 'Executable Files (*.exe)|*.exe|All Files (*.*)|*.*'
    $saveFileDialog.Title = 'Save EXE File As'
    $saveFileDialog.DefaultExt = 'exe'
    
    if ($saveFileDialog.ShowDialog() -eq 'OK') {
        $txtEXE.Text = $saveFileDialog.FileName
    }
})
$form.Controls.Add($btnBrowseEXE)

# File Description Label
$lblDescription = New-Object System.Windows.Forms.Label
$lblDescription.Location = New-Object System.Drawing.Point(10, 160)
$lblDescription.Size = New-Object System.Drawing.Size(120, 20)
$lblDescription.Text = 'File Description:'
$form.Controls.Add($lblDescription)

# File Description TextBox
$txtDescription = New-Object System.Windows.Forms.TextBox
$txtDescription.Location = New-Object System.Drawing.Point(130, 158)
$txtDescription.Size = New-Object System.Drawing.Size(440, 20)
$form.Controls.Add($txtDescription)

# Product Name Label
$lblProduct = New-Object System.Windows.Forms.Label
$lblProduct.Location = New-Object System.Drawing.Point(10, 190)
$lblProduct.Size = New-Object System.Drawing.Size(120, 20)
$lblProduct.Text = 'Product Name:'
$form.Controls.Add($lblProduct)

# Product Name TextBox
$txtProduct = New-Object System.Windows.Forms.TextBox
$txtProduct.Location = New-Object System.Drawing.Point(130, 188)
$txtProduct.Size = New-Object System.Drawing.Size(440, 20)
$form.Controls.Add($txtProduct)

# Copyright Label
$lblCopyright = New-Object System.Windows.Forms.Label
$lblCopyright.Location = New-Object System.Drawing.Point(10, 220)
$lblCopyright.Size = New-Object System.Drawing.Size(120, 20)
$lblCopyright.Text = 'Copyright:'
$form.Controls.Add($lblCopyright)

# Copyright TextBox
$txtCopyright = New-Object System.Windows.Forms.TextBox
$txtCopyright.Location = New-Object System.Drawing.Point(130, 218)
$txtCopyright.Size = New-Object System.Drawing.Size(440, 20)
$txtCopyright.Text = 'My Company'
$form.Controls.Add($txtCopyright)

# Version Label
$lblVersion = New-Object System.Windows.Forms.Label
$lblVersion.Location = New-Object System.Drawing.Point(10, 250)
$lblVersion.Size = New-Object System.Drawing.Size(120, 20)
$lblVersion.Text = 'Version:'
$form.Controls.Add($lblVersion)

# Version TextBox
$txtVersion = New-Object System.Windows.Forms.TextBox
$txtVersion.Location = New-Object System.Drawing.Point(130, 248)
$txtVersion.Size = New-Object System.Drawing.Size(120, 20)
$txtVersion.Text = '1.0.0.0'
$form.Controls.Add($txtVersion)

# Version Note Label
$lblVersionNote = New-Object System.Windows.Forms.Label
$lblVersionNote.Location = New-Object System.Drawing.Point(260, 250)
$lblVersionNote.Size = New-Object System.Drawing.Size(310, 20)
$lblVersionNote.Text = '(Format: major.minor.build.revision)'
$lblVersionNote.ForeColor = [System.Drawing.Color]::Gray
$form.Controls.Add($lblVersionNote)

# Options GroupBox
$grpOptions = New-Object System.Windows.Forms.GroupBox
$grpOptions.Location = New-Object System.Drawing.Point(10, 285)
$grpOptions.Size = New-Object System.Drawing.Size(560, 150)
$grpOptions.Text = 'Compilation Options'
$form.Controls.Add($grpOptions)

# requireAdmin CheckBox
$chkRequireAdmin = New-Object System.Windows.Forms.CheckBox
$chkRequireAdmin.Location = New-Object System.Drawing.Point(15, 25)
$chkRequireAdmin.Size = New-Object System.Drawing.Size(250, 20)
$chkRequireAdmin.Text = 'Require Administrator (manifest)'
$chkRequireAdmin.Checked = $true
$grpOptions.Controls.Add($chkRequireAdmin)

# noConsole CheckBox
$chkNoConsole = New-Object System.Windows.Forms.CheckBox
$chkNoConsole.Location = New-Object System.Drawing.Point(15, 50)
$chkNoConsole.Size = New-Object System.Drawing.Size(250, 20)
$chkNoConsole.Text = 'No Console Window (GUI mode)'
$grpOptions.Controls.Add($chkNoConsole)

# noExit CheckBox
$chkNoExit = New-Object System.Windows.Forms.CheckBox
$chkNoExit.Location = New-Object System.Drawing.Point(15, 75)
$chkNoExit.Size = New-Object System.Drawing.Size(250, 20)
$chkNoExit.Text = 'No Exit (keep console open on error)'
$grpOptions.Controls.Add($chkNoExit)

# noError CheckBox
$chkNoError = New-Object System.Windows.Forms.CheckBox
$chkNoError.Location = New-Object System.Drawing.Point(280, 25)
$chkNoError.Size = New-Object System.Drawing.Size(250, 20)
$chkNoError.Text = 'No Error Output (suppress errors)'
$grpOptions.Controls.Add($chkNoError)

# noOutput CheckBox
$chkNoOutput = New-Object System.Windows.Forms.CheckBox
$chkNoOutput.Location = New-Object System.Drawing.Point(280, 50)
$chkNoOutput.Size = New-Object System.Drawing.Size(250, 20)
$chkNoOutput.Text = 'No Output (suppress all output)'
$grpOptions.Controls.Add($chkNoOutput)

# STA CheckBox
$chkSTA = New-Object System.Windows.Forms.CheckBox
$chkSTA.Location = New-Object System.Drawing.Point(280, 75)
$chkSTA.Size = New-Object System.Drawing.Size(250, 20)
$chkSTA.Text = 'STA Mode (required for GUI)'
$chkSTA.Checked = $true
$grpOptions.Controls.Add($chkSTA)

# x64 CheckBox
$chkx64 = New-Object System.Windows.Forms.CheckBox
$chkx64.Location = New-Object System.Drawing.Point(15, 100)
$chkx64.Size = New-Object System.Drawing.Size(250, 20)
$chkx64.Text = '64-bit Only'
$chkx64.Checked = $true
$grpOptions.Controls.Add($chkx64)

# Convert Button
$btnConvert = New-Object System.Windows.Forms.Button
$btnConvert.Location = New-Object System.Drawing.Point(370, 455)
$btnConvert.Size = New-Object System.Drawing.Size(100, 30)
$btnConvert.Text = 'Convert'
$btnConvert.Add_Click({
    # Validate inputs
    if ([string]::IsNullOrWhiteSpace($txtPS1.Text)) {
        [System.Windows.Forms.MessageBox]::Show('Please select a PS1 script file.', 'Validation Error', 'OK', 'Warning')
        return
    }
    
    if (-not (Test-Path $txtPS1.Text)) {
        [System.Windows.Forms.MessageBox]::Show('The specified PS1 file does not exist.', 'Validation Error', 'OK', 'Warning')
        return
    }
    
    if ([string]::IsNullOrWhiteSpace($txtEXE.Text)) {
        [System.Windows.Forms.MessageBox]::Show('Please specify an output EXE file.', 'Validation Error', 'OK', 'Warning')
        return
    }
    
    if (-not $chkNoIcon.Checked -and -not [string]::IsNullOrWhiteSpace($txtICO.Text)) {
        if (-not (Test-Path $txtICO.Text)) {
            [System.Windows.Forms.MessageBox]::Show('The specified ICO file does not exist.', 'Validation Error', 'OK', 'Warning')
            return
        }
    }
    
    # Check if PS2EXE module is installed
    if (-not (Get-Command Invoke-ps2exe -ErrorAction SilentlyContinue)) {
        $result = [System.Windows.Forms.MessageBox]::Show('PS2EXE module is not installed. Would you like to install it now?', 'Module Not Found', 'YesNo', 'Question')
        if ($result -eq 'Yes') {
            try {
                Install-Module -Name ps2exe -Scope CurrentUser -Force
                [System.Windows.Forms.MessageBox]::Show('PS2EXE module installed successfully.', 'Success', 'OK', 'Information')
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Failed to install PS2EXE module: $($_.Exception.Message)", 'Error', 'OK', 'Error')
                return
            }
        } else {
            return
        }
    }
    
    # Build PS2EXE command
    $ps2exeParams = @{
        inputFile = $txtPS1.Text
        outputFile = $txtEXE.Text
    }
    
    if (-not $chkNoIcon.Checked -and -not [string]::IsNullOrWhiteSpace($txtICO.Text)) {
        $ps2exeParams.iconFile = $txtICO.Text
    }
    
    if (-not [string]::IsNullOrWhiteSpace($txtTitle.Text)) {
        $ps2exeParams.title = $txtTitle.Text
    }
    
    if ($chkRequireAdmin.Checked) {
        $ps2exeParams.requireAdmin = $true
    }
    
    if ($chkNoConsole.Checked) {
        $ps2exeParams.noConsole = $true
    }
    
    if ($chkNoExit.Checked) {
        $ps2exeParams.noExit = $true
    }
    
    if ($chkNoError.Checked) {
        $ps2exeParams.noError = $true
    }
    
    if ($chkNoOutput.Checked) {
        $ps2exeParams.noOutput = $true
    }
    
    if ($chkSTA.Checked) {
        $ps2exeParams.STA = $true
    }
    
    if ($chkx64.Checked) {
        $ps2exeParams.x64 = $true
    }
    
    # Execute PS2EXE
    try {
        Invoke-ps2exe @ps2exeParams
        [System.Windows.Forms.MessageBox]::Show("Conversion completed successfully!`n`nOutput: $($txtEXE.Text)", 'Success', 'OK', 'Information')
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Conversion failed: $($_.Exception.Message)", 'Error', 'OK', 'Error')
    }
})
$form.Controls.Add($btnConvert)

# Close Button
$btnClose = New-Object System.Windows.Forms.Button
$btnClose.Location = New-Object System.Drawing.Point(480, 455)
$btnClose.Size = New-Object System.Drawing.Size(90, 30)
$btnClose.Text = 'Close'
$btnClose.Add_Click({
    $form.Close()
})
$form.Controls.Add($btnClose)

# Status Label
$lblStatus = New-Object System.Windows.Forms.Label
$lblStatus.Location = New-Object System.Drawing.Point(10, 500)
$lblStatus.Size = New-Object System.Drawing.Size(560, 40)
$lblStatus.Text = 'Ready to convert PowerShell scripts to EXE files.'
$lblStatus.ForeColor = [System.Drawing.Color]::DarkGray
$form.Controls.Add($lblStatus)

# Show the form
[void]$form.ShowDialog()