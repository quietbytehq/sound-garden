#define Version GetEnv("GARDEN_VERSION")
[Setup]
AppName=Sound Garden
AppPublisher=QuietByte
AppVersion={#Version}
DefaultDirName={localappdata}\Programs\Sound Garden
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=sound-garden-{#Version}-windows
LicenseFile=..\LICENSE
UninstallDisplayIcon={sys}\shell32.dll,14
[Files]
Source: "..\src\index.html"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"
Source: "..\NOTICE"; DestDir: "{app}"
[Icons]
Name: "{userprograms}\Sound Garden"; Filename: "{app}\index.html"
