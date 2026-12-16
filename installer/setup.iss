[Setup]
AppName=Studentu Pazymiu Programa
AppVersion=3.0
AppPublisher=VU
DefaultDirName={commonpf}\VU\Ugne-Segzdaviciute
DefaultGroupName=VU\Ugne-Segzdaviciute
DisableProgramGroupPage=yes
OutputDir=.
OutputBaseFilename=setup
Compression=lzma
SolidCompression=yes
PrivilegesRequired=admin
UninstallDisplayIcon={app}\programa.exe
UninstallDisplayName=Studentu Pazymiu Programa
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Files]
Source: "programa.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "libgcc_s_seh-1.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "libstdc++-6.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "libwinpthread-1.dll"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{commondesktop}\Studentu programa"; Filename: "{app}\programa.exe"
Name: "{group}\Studentu programa"; Filename: "{app}\programa.exe"

[Run]
Filename: "{app}\programa.exe"; Description: "Paleisti programa"; Flags: nowait postinstall skipifsilent
