
unit dmConnection;

interface

uses
  System.SysUtils, System.Classes, uConfig,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef,
  FireDAC.VCLUI.Wait, FireDAC.Comp.Client, Data.DB, FireDAC.Comp.UI;

type
  TDMConn = class(TDataModule)
    FDConnection: TFDConnection;
    FDPhysMySQLDriverLink: TFDPhysMySQLDriverLink;
    FDGUIxWaitCursor: TFDGUIxWaitCursor;
  private
    { Private declarations }
  public
    DBConfig: TDBConfig;
    procedure Connect;
  end;

var
  DMConn: TDMConn;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMConn.Connect;
var
  iniPath: string;
begin
  iniPath := ExtractFilePath(ParamStr(0)) + 'config.ini';
  DBConfig := TDBConfig.LoadFromIni(iniPath);

  if DBConfig.LibraryPath <> '' then
    FDPhysMySQLDriverLink.VendorLib := DBConfig.LibraryPath;

  FDConnection.Params.Clear;
  FDConnection.DriverName := 'MySQL';
  FDConnection.Params.Add('Server=' + DBConfig.Server);
  FDConnection.Params.Add('Port=' + DBConfig.Port.ToString);
  FDConnection.Params.Add('Database=' + DBConfig.Database);
  FDConnection.Params.Add('User_Name=' + DBConfig.Username);
  FDConnection.Params.Add('Password=' + DBConfig.Password);
  FDConnection.Params.Add('CharacterSet=utf8mb4');
  FDConnection.LoginPrompt := False;
  FDConnection.Connected := True;
end;

end.
