; Netice Sınav Windows kurulum programı (Inno Setup 6)
#define AppName "Netice Sınav"
#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif

[Setup]
AppId={{3B9E4D21-7C6A-4F58-A1D2-5E8F0C4B7A63}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=Netice
DefaultDirName={localappdata}\Programs\Netice Sinav
DefaultGroupName=Netice Sınav
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=..\..\build\installer
OutputBaseFilename=Netice-Sinav-Kurulum
SetupIconFile=..\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\netice_sinav.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "turkish"; MessagesFile: "compiler:Languages\Turkish.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "..\..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Netice Sınav"; Filename: "{app}\netice_sinav.exe"
Name: "{autodesktop}\Netice Sınav"; Filename: "{app}\netice_sinav.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\netice_sinav.exe"; Description: "{cm:LaunchProgram,Netice Sınav}"; Flags: nowait postinstall skipifsilent
