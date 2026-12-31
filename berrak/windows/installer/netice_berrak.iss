; Netice Berrak Windows kurulum programı (Inno Setup 6)
#define AppName "Netice Berrak"
#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif

[Setup]
AppId={{A6D1F0B3-52C9-4E7B-9C18-7F3E0B6D42E5}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=Netice
DefaultDirName={localappdata}\Programs\Netice Berrak
DefaultGroupName=Netice Berrak
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=..\..\build\installer
OutputBaseFilename=Netice-Berrak-Kurulum
SetupIconFile=..\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\berrak.exe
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
Name: "{group}\Netice Berrak"; Filename: "{app}\berrak.exe"
Name: "{autodesktop}\Netice Berrak"; Filename: "{app}\berrak.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\berrak.exe"; Description: "{cm:LaunchProgram,Netice Berrak}"; Flags: nowait postinstall skipifsilent
