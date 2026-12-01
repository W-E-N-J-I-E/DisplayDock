; 显示器切换器 / DisplayDock v1.0 安装包脚本（Inno Setup 6）
; 编译：ISCC.exe DisplayDock.iss
; 产物：..\dist\DisplayDock-Setup-1.0.exe

#define MyAppName "显示器切换器"
#define MyAppVersion "1.0"
#define MyAppPublisher "DisplayDock"
#define MyAppURL "https://github.com/W-E-N-J-I-E/DisplayDock"
#define MyAppExeName "DisplayDock.exe"
#define LangFile AddBackslash(SourcePath) + "ChineseSimplified.isl"

[Setup]
AppId={{8F3C2A6E-5B41-4C9D-9E7A-2D6B1F0C4A83}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
VersionInfoVersion=1.0.0.0
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription={#MyAppName} 安装程序
VersionInfoProductName={#MyAppName}
DefaultDirName={localappdata}\Programs\DisplayDock
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=DisplayDock-Setup-1.0
SetupIconFile=..\app.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppName} {#MyAppVersion}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no
AllowUNCPath=no
DisableWelcomePage=no

[Languages]
Name: "chinesesimplified"; MessagesFile: "{#LangFile}"

[Tasks]
Name: "desktopicon"; Description: "创建桌面快捷方式"; GroupDescription: "附加任务："
Name: "startupicon"; Description: "开机时自动启动（登录后常驻托盘）"; GroupDescription: "附加任务："; Flags: unchecked

[Files]
Source: "..\dist\DisplayDock.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\使用说明.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\安装说明.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\主界面.png"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{group}\使用说明"; Filename: "{app}\安装说明.txt"
Name: "{group}\卸载 {#MyAppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon
Name: "{userstartup}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: startupicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "立即运行 {#MyAppName}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: filesandordirs; Name: "{app}\logs"
Type: files; Name: "{app}\displaydock.json"
