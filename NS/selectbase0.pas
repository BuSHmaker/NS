unit selectbase0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, IniFiles, Buttons, ExtCtrls, DB, Grids, DBGridEh, DBTables;

type
  TfmSelectBase = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Database1: TDatabase;
    quBases: TQuery;
    quBasesDataBaseName: TStringField;
    quBasesOrganization: TStringField;
    quBasesDateUpdate: TDateTimeField;
    quBasesActual: TBooleanField;
    DBGridEh1: TDBGridEh;
    dsBases: TDataSource;
    procedure Database1BeforeConnect(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectBase: TfmSelectBase;
procedure SelectBase;
implementation

uses data;

{$R *.dfm}
procedure SelectBase;
Var ini:TIniFile;
    MultiBase : integer;
begin
  Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
   MultiBase := Ini.ReadInteger('Options','MultiBase',0);
  Ini.Free;
if MultiBase = 1 then
 begin
  fmSelectBase:= TfmSelectBase.Create(Application);
  try
   fmSelectBase.quBases.Open;
   if fmSelectBase.ShowModal = mrOk then
     begin
       Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
       Ini.WriteString('Options','AliasName',fmSelectBase.quBasesDataBaseName.AsString);
       Ini.Free;
     end;
  finally
   fmSelectBase.quBases.Close;
   fmSelectBase.Free;
  end;
 end;
end;
procedure TfmSelectBase.Database1BeforeConnect(Sender: TObject);
Var ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
 with Database1 do
  begin
    if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
    if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
    Params.Values['Server Name'] := Ini.ReadString('Options','Server','XEON');
    Params.Values['DATABASE NAME']:=Ini.ReadString('Options','AliasNameMultiSelect','master');
  end;
 Database1.Params.Add('USER NAME='+GetGL);
 Database1.Params.Add('PASSWORD=' +GetGP);
 ini.Free;
end;

end.
