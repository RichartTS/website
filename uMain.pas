unit uMain;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, FMX.ScrollBox, FMX.Memo, FMX.Layouts, FMX.Media,
  FMX.MediaLibrary.Actions, FMX.Edit, FMX.Button, Data.SqlExpr, Data.SQLite,
  Data.FMTBcd, Data.DB, Datasnap.DBClient;

type
  TfrmMain = class(TForm)
    Layout1: TLayout;
    Label1: TLabel;
    Image1: TImage;
    ButtonTakePhoto: TButton;
    ButtonSave: TButton;
    EditDescription: TEdit;
    Label2: TLabel;
    MemoLog: TMemo;
    ActionList1: TActionList;
    TakePhotoFromCameraAction1: TTakePhotoFromCameraAction;
    procedure ButtonTakePhotoClick(Sender: TObject);
    procedure TakePhotoFromCameraAction1DidFinishTaking(Image: TBitmap);
    procedure ButtonSaveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FCurrentPhoto: TBitmap;
    procedure InitializeDatabase;
    function PhotoToBlob(Bitmap: TBitmap): TBytes;
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.fmx}

uses
  uDataModule;

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  FCurrentPhoto := nil;
  InitializeDatabase;
  MemoLog.Lines.Add('Aplicación iniciada. Base de datos lista.');
end;

procedure TfrmMain.InitializeDatabase;
begin
  // La base de datos se inicializa en el DataModule
  dm.CreateTables;
end;

procedure TfrmMain.ButtonTakePhotoClick(Sender: TObject);
begin
  try
    TakePhotoFromCameraAction1.Execute;
  except
    on E: Exception do
    begin
      MemoLog.Lines.Add('Error al tomar foto: ' + E.Message);
      ShowMessage('Error al tomar foto: ' + E.Message);
    end;
  end;
end;

procedure TfrmMain.TakePhotoFromCameraAction1DidFinishTaking(Image: TBitmap);
begin
  if Assigned(Image) then
  begin
    FCurrentPhoto := TBitmap.Create;
    FCurrentPhoto.Assign(Image);
    Image1.Bitmap.Assign(FCurrentPhoto);
    MemoLog.Lines.Add('Foto tomada exitosamente');
  end;
end;

function TfrmMain.PhotoToBlob(Bitmap: TBitmap): TBytes;
var
  Stream: TMemoryStream;
begin
  Result := nil;
  if not Assigned(Bitmap) then
    Exit;

  Stream := TMemoryStream.Create;
  try
    Bitmap.SaveToStream(Stream);
    Stream.Position := 0;
    SetLength(Result, Stream.Size);
    Stream.ReadBuffer(Result, Stream.Size);
  finally
    Stream.Free;
  end;
end;

procedure TfrmMain.ButtonSaveClick(Sender: TObject);
var
  PhotoBlob: TBytes;
  Description: string;
begin
  if not Assigned(FCurrentPhoto) then
  begin
    ShowMessage('Primero debe tomar una foto');
    MemoLog.Lines.Add('Intento de guardar sin foto');
    Exit;
  end;

  Description := EditDescription.Text;
  if Trim(Description) = '' then
    Description := 'Sin descripción';

  try
    PhotoBlob := PhotoToBlob(FCurrentPhoto);
    
    dm.SavePhoto(PhotoBlob, Description);
    
    MemoLog.Lines.Add('Foto guardada exitosamente en la base de datos');
    ShowMessage('Foto guardada exitosamente');
    
    // Limpiar para nueva foto
    FCurrentPhoto.Free;
    FCurrentPhoto := nil;
    Image1.Bitmap := nil;
    EditDescription.Text := '';
    
  except
    on E: Exception do
    begin
      MemoLog.Lines.Add('Error al guardar: ' + E.Message);
      ShowMessage('Error al guardar: ' + E.Message);
    end;
  end;
end;

end.
