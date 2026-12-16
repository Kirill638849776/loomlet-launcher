#define MyAppName "Loomlet Launcher"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Loomlet"
#define MyAppExeName "LoomletLauncher.exe"

[Setup]
AppId={{8F3A2C1D-4B5E-4A6F-9C7D-1E2F3A4B5C6D}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}

DefaultDirName=C:\loomlet
DisableDirPage=no
UsePreviousAppDir=no

DefaultGroupName={#MyAppName}
PrivilegesRequired=admin

Compression=lzma2/ultra64
SolidCompression=yes

DisableFinishedPage=no
RestartIfNeededByRun=no

OutputDir=Output
OutputBaseFilename=LoomletLauncher-Setup
WizardStyle=modern

MinVersion=10.0
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "LoomletLauncher.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "icon.ico"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\icon.ico"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\icon.ico"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: filesandordirs; Name: "{app}\files-gradle"

[Code]
function NeedRestart(): Boolean;
begin
  Result := True;
end;
