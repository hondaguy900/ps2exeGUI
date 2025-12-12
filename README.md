# PS2EXE Converter GUI

A user-friendly graphical interface for converting PowerShell scripts (.ps1) to executable files (.exe) using the PS2EXE module. Perfect for distributing PowerShell scripts as standalone executables.

## Features

### Core Functionality
- **Simple File Selection**: Browse for input PS1 scripts and output EXE locations
- **Icon Customization**: Add custom icons to your executables
- **Metadata Configuration**: Set file description, product name, copyright, and version
- **Compilation Options**: Full control over PS2EXE compilation parameters
- **Automatic Module Installation**: Prompts to install PS2EXE module if not present
- **Clean Interface**: Easy-to-use Windows Forms interface

### Compilation Options
- **Require Administrator**: Creates manifest requiring admin elevation
- **No Console Window**: Creates GUI-mode executable without console window
- **No Exit**: Keeps console window open on error for debugging
- **No Error Output**: Suppresses error messages
- **No Output**: Suppresses all console output
- **STA Mode**: Single-Threaded Apartment mode (required for GUI applications)
- **64-bit Only**: Compiles for 64-bit systems only

## Installation

### Prerequisites
- Windows OS with PowerShell 5.1 or higher
- .NET Framework (included with Windows)

### Required Module
The PS2EXE module will be automatically installed when you first convert a script. Alternatively, install it manually:
```powershell
Install-Module -Name ps2exe -Scope CurrentUser
```

### Download
```bash
git clone https://github.com/Hondaguy900/ps2exeGUI.git
cd ps2exeGUI
```

## Usage

### Quick Start

1. **Launch the GUI**:
```powershell
   .\ps2exeGUI.ps1
```

2. **Select your PowerShell script**:
   - Click "Browse..." next to "PS1 Script File"
   - Navigate to your .ps1 file

3. **Optional: Add an icon**:
   - Click "Browse..." next to "ICO Icon File"
   - Select your .ico file
   - Or check "No Icon File" to skip

4. **Specify output location**:
   - Click "Browse..." next to "EXE Output File"
   - Choose where to save your .exe

5. **Configure metadata** (optional):
   - File Description: Brief description of your application
   - Product Name: Name of your product/tool
   - Copyright: Copyright information
   - Version: Version number in format major.minor.build.revision

6. **Select compilation options**:
   - Check/uncheck options based on your needs
   - Recommended defaults are pre-selected

7. **Click "Convert"**:
   - The script will compile your PowerShell script to an executable
   - A success message will show the output location

### Compilation Options Explained

#### Require Administrator (manifest)
- **When to use**: Your script needs admin privileges (registry edits, system changes, etc.)
- **Effect**: Users will see UAC prompt when running the executable
- **Default**: Checked (most IT scripts need admin rights)

#### No Console Window (GUI mode)
- **When to use**: Creating a GUI application or background tool
- **Effect**: No console window appears when running
- **Default**: Unchecked (most scripts show console output)

#### No Exit (keep console open on error)
- **When to use**: Debugging scripts or when you want to see error messages
- **Effect**: Console stays open when script encounters errors
- **Default**: Unchecked

#### No Error Output (suppress errors)
- **When to use**: Production deployments where error messages aren't needed
- **Effect**: Error messages are hidden from users
- **Default**: Unchecked

#### No Output (suppress all output)
- **When to use**: Silent background processes
- **Effect**: All Write-Host and Write-Output messages are suppressed
- **Default**: Unchecked

#### STA Mode (required for GUI)
- **When to use**: Scripts with GUI components (Windows Forms, WPF) or COM objects
- **Effect**: Runs PowerShell in Single-Threaded Apartment mode
- **Default**: Checked (required for most GUI scripts)

#### 64-bit Only
- **When to use**: Script uses 64-bit specific features or you only target 64-bit systems
- **Effect**: EXE will only run on 64-bit Windows
- **Default**: Checked (most modern systems are 64-bit)

## Use Cases

### Example 1: IT Deployment Tool
Create a self-contained deployment executable:
- **Settings**: 
  - Require Administrator: ✓
  - No Console Window: ✗ (show progress)
  - STA Mode: ✓
  - 64-bit Only: ✓
- **Use**: Distribute as standalone tool to technicians

### Example 2: Silent Background Task
Create a background service executable:
- **Settings**:
  - Require Administrator: ✓
  - No Console Window: ✓
  - No Output: ✓
  - STA Mode: ✓
- **Use**: Run as scheduled task or startup script

### Example 3: GUI Application
Convert a Windows Forms script:
- **Settings**:
  - Require Administrator: ✗ (unless needed)
  - No Console Window: ✓
  - STA Mode: ✓
  - Custom Icon: ✓
- **Use**: Distribute as user-facing application

### Example 4: Diagnostic Tool
Create a troubleshooting executable:
- **Settings**:
  - Require Administrator: ✓
  - No Exit: ✓ (to review errors)
  - STA Mode: ✓
- **Use**: Give to users for local diagnostics

## Technical Details

### Built With
- **PowerShell**: Windows PowerShell 5.1+
- **Windows Forms**: .NET Framework System.Windows.Forms
- **PS2EXE Module**: MScholtes/PS2EXE for compilation

### How It Works

1. **GUI Creation**: Uses Windows Forms to create the interface
2. **Input Validation**: Checks file paths and required fields before conversion
3. **Module Check**: Verifies PS2EXE module is installed, prompts to install if missing
4. **Parameter Building**: Constructs PS2EXE command with selected options
5. **Compilation**: Invokes PS2EXE with configured parameters
6. **Result Display**: Shows success or error message

### PS2EXE Parameters Used

The GUI translates your selections into PS2EXE parameters:
```powershell
Invoke-ps2exe -inputFile "script.ps1" `
              -outputFile "output.exe" `
              -iconFile "icon.ico" `
              -title "My Tool" `
              -description "Tool Description" `
              -company "Company Name" `
              -product "Product Name" `
              -copyright "Copyright Info" `
              -version "1.0.0.0" `
              -requireAdmin `
              -noConsole `
              -noExit `
              -noError `
              -noOutput `
              -STA `
              -x64
```

### Version Format

Version numbers must follow the format: **major.minor.build.revision**
- Major: Significant changes (1.0.0.0 → 2.0.0.0)
- Minor: Feature additions (1.0.0.0 → 1.1.0.0)
- Build: Bug fixes (1.0.0.0 → 1.0.1.0)
- Revision: Tiny changes (1.0.0.0 → 1.0.0.1)

## Default Values

The GUI provides sensible defaults:
- **Version**: 1.0.0.0
- **Require Administrator**: Checked (most IT scripts need this)
- **STA Mode**: Checked (required for GUI applications)
- **64-bit Only**: Checked (most systems are 64-bit)

## Troubleshooting

### Common Issues

**"PS2EXE module is not installed"**
- Click "Yes" when prompted to install automatically
- Or manually install: `Install-Module -Name ps2exe -Scope CurrentUser`
- Restart PowerShell after installation

**"The specified PS1 file does not exist"**
- Verify the file path is correct
- Ensure the file has .ps1 extension
- Check you have read permissions for the file

**"The specified ICO file does not exist"**
- Verify the icon file path is correct
- Ensure the file is a valid .ico format
- Or check "No Icon File" to skip icon

**"Conversion failed"**
- Check the error message for specific issues
- Ensure your script has no syntax errors
- Try running the script directly in PowerShell first
- Verify all file paths are accessible

**"EXE won't run after conversion"**
- Check if antivirus is blocking it (common with PS2EXE)
- Try adding exception for the output folder
- Verify compilation options are appropriate
- Run as administrator if "Require Administrator" is checked

**"Script works in PowerShell but not as EXE"**
- Check for hardcoded paths that may not exist
- Verify script doesn't depend on PowerShell profile
- Ensure all required modules are embedded or available
- Test with verbose error handling enabled

## Creating Icons

### Quick Icon Creation

**From Image Files**:
1. Use online converters: ConvertICO, ICO Convert, etc.
2. Upload PNG/JPG (recommended 256x256 pixels)
3. Download .ico file
4. Use in PS2EXE GUI

**Professional Tools**:
- **IcoFX**: Full-featured icon editor
- **Paint.NET**: Free image editor with ICO support
- **GIMP**: Free with ICO plugin

**Icon Requirements**:
- Format: .ico
- Recommended sizes: 16x16, 32x32, 48x48, 256x256
- Can include multiple sizes in one .ico file

## Best Practices

### Before Converting
1. **Test Thoroughly**: Run script in PowerShell to ensure it works
2. **Error Handling**: Add proper try/catch blocks
3. **Path Handling**: Use relative paths or detect script location
4. **Dependencies**: Document any required modules or files
5. **Version Control**: Keep track of script versions

### During Conversion
1. **Meaningful Names**: Use descriptive output file names
2. **Complete Metadata**: Fill in all fields for professional appearance
3. **Appropriate Options**: Select options based on use case
4. **Custom Icons**: Use branded icons for professional look

### After Conversion
1. **Test the EXE**: Run on a clean system if possible
2. **Antivirus Scan**: Check for false positives
3. **Documentation**: Create user instructions
4. **Distribution**: Use secure channels for deployment

## Version History

### Current Version
- Full PS2EXE option support
- Automatic module installation
- Input validation and error handling
- Default values for common scenarios
- Clean, professional interface

## Credits

**Developer**: Hondaguy900  
**AI Assistant**: Claude (Anthropic)  
**PS2EXE Module**: MScholtes/PS2EXE

Created to simplify PowerShell script distribution for IT professionals. Built with extensive collaboration between human expertise and AI assistance (Claude by Anthropic).

## License

This project is available for use under standard open-source practices. Feel free to modify and distribute with attribution.

## Contributing

Contributions are welcome! Please feel free to submit pull requests or open issues for bugs and feature requests.

### Potential Enhancements
- Drag-and-drop file support
- Recent files list
- Batch conversion support
- Profile/preset system for common configurations
- Preview of generated command
- Integration with version control
- Digital signature support
- Built-in icon creator/editor

## Related Tools

- **PS2EXE**: The underlying conversion module
- **PSScriptAnalyzer**: Script quality checker
- **ISE Steroids**: Enhanced PowerShell ISE
- **Visual Studio Code**: Modern PowerShell development

## Support

For issues, questions, or suggestions:
- Open an issue on GitHub
- Include PowerShell version: `$PSVersionTable.PSVersion`
- Include PS2EXE version: `Get-Module ps2exe -ListAvailable`
- Provide error messages and steps to reproduce

---

**Perfect for**: IT professionals, system administrators, and PowerShell developers who need to distribute scripts as standalone executables to users without PowerShell knowledge.
