#define MyAppName "Cromite (forked by JVN2012)"
#define MyAppVersion "129.0.6668.42"
#define MyAppPublisher "JVN2012 (Forked from The Cromite Authors)"
#define MyAppURL "https://github.com/Juanoto2012/cromite-windows"
#define MyAppExeName "chrome.exe"

[Setup]
AppId={{EE3C27B0-7199-4530-B6E6-B1BBC742AE12}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={autopf}\Cromite-JVN2012
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
DisableProgramGroupPage=yes
OutputDir=dist
OutputBaseFilename=cromite-jvn2012-setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "chrome-win\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
; Inyecta preferencias maestras (initial_preferences) para preconfigurar listas y branding
Source: "initial_preferences"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
