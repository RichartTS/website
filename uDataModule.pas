unit uDataModule;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.SqlExpr, Data.SQLite,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, FireDAC.FMXUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, FMX.Forms;

type
  Tdm = class(TDataModule)
    FDConnection1: TFDConnection;
    FDQuery1: TFDQuery;
    FDTable1: TFDTable;
    FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink;
  private
    FDatabasePath: string;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure CreateTables;
    procedure SavePhoto(PhotoData: TBytes; Description: string);
    function GetDatabasePath: string;
  end;

var
  dm: Tdm;

implementation

{$R *.dfm}

uses
  System.IOUtils, Androidapi.JNI.Os, Androidapi.Helpers;

constructor Tdm.Create(AOwner: TComponent);
begin
  inherited;
  FDatabasePath := GetDatabasePath;
  FDConnection1.DriverName := 'SQLite';
  FDConnection1.Params.Add('Database=' + FDatabasePath);
  FDConnection1.LoginPrompt := False;
end;

destructor Tdm.Destroy;
begin
  if FDConnection1.Connected then
    FDConnection1.Close;
  inherited;
end;

function Tdm.GetDatabasePath: string;
var
  FilePath: string;
begin
  // Obtener el directorio de datos de la aplicación en Android
  FilePath := TPath.Combine(TPath.GetDocumentsPath, 'photos.db');
  Result := FilePath;
end;

procedure Tdm.CreateTables;
begin
  try
    if not FDConnection1.Connected then
      FDConnection1.Open;

    FDQuery1.SQL.Text := 
      'CREATE TABLE IF NOT EXISTS Photos (' +
      '  ID INTEGER PRIMARY KEY AUTOINCREMENT, ' +
      '  PhotoData BLOB NOT NULL, ' +
      '  Description TEXT, ' +
      '  DateCreated TIMESTAMP DEFAULT CURRENT_TIMESTAMP' +
      ')';
    FDQuery1.ExecSQL;
    
    FDQuery1.Close;
  except
    on E: Exception do
      raise Exception.Create('Error al crear tablas: ' + E.Message);
  end;
end;

procedure Tdm.SavePhoto(PhotoData: TBytes; Description: string);
begin
  try
    if not FDConnection1.Connected then
      FDConnection1.Open;

    FDQuery1.Close;
    FDQuery1.SQL.Text := 'INSERT INTO Photos (PhotoData, Description) VALUES (:PhotoData, :Description)';
    FDQuery1.ParamByName('PhotoData').AsBytes := PhotoData;
    FDQuery1.ParamByName('Description').AsString := Description;
    FDQuery1.ExecSQL;
    
    FDQuery1.Close;
  except
    on E: Exception do
      raise Exception.Create('Error al guardar foto: ' + E.Message);
  end;
end;

end.
