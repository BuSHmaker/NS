unit GlobalNomForDoc0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, IniFiles;

type
  TfmGlobalNomForDoc = class(TForm)
    spGetGlobalNomForDoc: TStoredProc;
    dbDatabase1: TDatabase;
    procedure dbDatabase1BeforeConnect(Sender: TObject);
  private
    { Private declarations }
  public
//  function GetGlobalNomForDoc(TipDoc,Year,Month:integer):integer;

    { Public declarations }
  end;

var
  fmGlobalNomForDoc: TfmGlobalNomForDoc;
  function GetGlobalNomForDoc(TipDoc,Year,Month:integer):integer;

implementation
Uses data;

{$R *.dfm}
function GetGlobalNomForDoc(TipDoc,Year,Month:integer):integer;
begin
 fmGlobalNomForDoc:=  TfmGlobalNomForDoc.Create(Application);
 try
 with fmGlobalNomForDoc do
  begin
   try
   dbDatabase1.Connected:=true;
   except on E: Exception do
    begin
     Application.MessageBox(PChar('Проблемы настройки доступа к базе данных!!!'+CHR(13)+
        'Произведите соответсвующие настройки и запустите программу еще раз'+CHR(13)+ 'Ошибка: '+E.Message),'Внимание',MB_OK);
    GetGlobalNomForDoc := -1;    
    Exit;
    end;
   end;
   spGetGlobalNomForDoc.ParamByName('@TipDoc').AsInteger:=TipDoc;
   spGetGlobalNomForDoc.ParamByName('@Year').AsInteger:=Year;
   spGetGlobalNomForDoc.ParamByName('@Month').AsInteger:=Month;
   spGetGlobalNomForDoc.ExecProc;
   Result:=spGetGlobalNomForDoc.ParamByName('@nNewId').AsInteger;
  end;
 finally
 fmGlobalNomForDoc.spGetGlobalNomForDoc.Close;
 fmGlobalNomForDoc.dbDatabase1.Close;
 fmGlobalNomForDoc.Free;
 end;
end;
procedure TfmGlobalNomForDoc.dbDatabase1BeforeConnect(Sender: TObject);
Var ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 with dbDatabase1 do
  begin
   if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
   if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
   if Params.IndexOfName('USER NAME') <> -1 then Params.Delete(Params.IndexOfName('USER NAME'));
   if Params.IndexOfName('PASSWORD') <> -1 then Params.Delete(Params.IndexOfName('PASSWORD'));
   Params.Values['Server Name'] := Ini.ReadString('Options','RemouteServer','XEON');
   Params.Values['DATABASE NAME']:=Ini.ReadString('Options','RemouteBase','BIR_KH');
   Params.Add('USER NAME='+GetGL);
   Params.Add('PASSWORD=' +GetGP);
  end;
 ini.Free;
end;

end.
