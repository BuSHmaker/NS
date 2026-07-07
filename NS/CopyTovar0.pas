unit CopyTovar0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, IniFiles, SelectItem0, RxQuery, Grids, DBGrids,
  RXDBCtrl, StdCtrls, Buttons, ExtCtrls;

type
  TfmCopyTovar = class(TForm)
    quUnion: TQuery;
    dbDatabase1: TDatabase;
    quUnionPointName: TStringField;
    quUnionDataBaseName: TStringField;
    quUnionServerName: TStringField;
    paBottom: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    quTovar: TRxQuery;
    dsTovar: TDataSource;
    quTovarTovarNo: TSmallintField;
    quTovarNameTovar: TStringField;
    quTovarVidNo: TSmallintField;
    quTovarEdIzm: TStringField;
    quTovarMonVidNo: TSmallintField;
    quTovarLiters: TBCDField;
    quTovarNameCash: TStringField;
    quTovarKolPerPak: TBCDField;
    quTovarCompanyNo: TSmallintField;
    quTovarVidName: TStringField;
    quTovarCompanyName: TStringField;
    quTovarTip: TSmallintField;
    quTovarMonVidNoTobaco: TSmallintField;
    quTovarKolPerPakCigaret: TSmallintField;
    quTovarWeight: TBCDField;
    quTovarSpirt: TBooleanField;
    quTovarIsTobaco: TBooleanField;
    quTovarNotBuy: TBooleanField;
    quTovarPrice0: TBCDField;
    quTovarPrice1: TBCDField;
    quTovarPrice3: TBCDField;
    quTovarTipNDS: TSmallintField;
    quTovarTimeLife: TBCDField;
    quTovarBarCode: TStringField;
    quTovarMulyazh: TBooleanField;
    quTovarSertificat: TStringField;
    quTovarDateSertificat: TDateTimeField;
    quTovarKolPakOnTray: TSmallintField;
    quTovarMakeWeight: TBCDField;
    quTovarTovarGroupName: TStringField;
    quTovarTovarGroupNo: TIntegerField;
    quTovarVolume: TFloatField;
    quTovarNameTovarFull: TStringField;
    quTovarCodeUKT: TStringField;
    procedure dbDatabase1BeforeConnect(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmCopyTovar: TfmCopyTovar;
  procedure CopyTovar;

implementation
uses Data, IUtils;

{$R *.dfm}
procedure CopyTovar;
var
 PointName,  DataBaseName, ServerName : array of string;
 Ini:TIniFile;
 UnionBaseName : string;
 BaseCount, Count, i : integer;

begin
 ChDir(ExtractFilePath(ParamStr(0)));
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 UnionBaseName := INI.ReadString('Options','UnionBaseName','');
 if UnionBaseName = '' then
  begin
   ShowMessage('Не задана база Union в настройках программы');
   exit;
  end;

 fmCopyTovar:=  TfmCopyTovar.Create(Application);
 try
 with fmCopyTovar do
  begin
   try
   dbDatabase1.Connected:=true;
   except on E: Exception do
    begin
     Application.MessageBox(PChar('Проблемы настройки доступа к базе данных Union!!!'+CHR(13)+
        'Произведите соответсвующие настройки и запустите программу еще раз'+CHR(13)+ 'Ошибка: '+E.Message),'Внимание',MB_OK);
    Exit;
    end;
   end;
   quUnion.Open;
   BaseCount:=quUnion.RecordCount;
   SetLength(PointName,BaseCount);
   SetLength(DataBaseName,BaseCount);
   SetLength(ServerName,BaseCount);
   quUnion.First;
   Count:=0;
   while not quUnion.Eof do begin
    PointName[Count]:=     quUnion.FieldByName('PointName').AsString;
    DataBaseName[Count]:=  quUnion.FieldByName('DataBaseName').AsString;
    ServerName[Count]:=    quUnion.FieldByName('ServerName').AsString;
    quUnion.Next;
    inc(Count);
   end;

   i:=SelectItem('Копировать в базу ...', PointName);

{   quTovar.SQL.Clear;
   quTovar.SQL.Add('select Tovar.TovarNo,Tovar.NameTovar,Tovar.VidNo,Tovar.EdIzm,'+
                  ' Tovar.MonVidNo,Tovar.Liters,Tovar.NameCash,Tovar.KolPerPak,' +
                  ' Tovar.CompanyNo,VidTov.VidName,Company.CompanyName,Tovar.Tip,'+
                  ' Tovar.MonVidNoTobaco,Tovar.KolPerPakCigaret,Tovar.Weight,'+
                  ' VidTov.Spirt,VidTov.IsTobaco, Tovar.NotBuy,'+
                  ' Tovar.Price0,Tovar.Price1,Tovar.Price3,Tovar.TipNDS,'+
                  ' Tovar.TimeLife,Tovar.BarCode,Tovar.Mulyazh, Tovar.Sertificat,'+
                  ' Tovar.DateSertificat, KolPakOnTray, Tovar.MakeWeight,TovarGroup.TovarGroupName,'+
                  ' Tovar.TovarGroupNo, Tovar.Volume, Tovar.NameTovarFull, Tovar.CodeUKT '+
                  ' from Tovar left outer join VidTov on (VidTov.VidNo=Tovar.VidNo)'+
                  '   left outer join Company on (Company.CompanyNo=Tovar.CompanyNo)'+
                  '  left outer join TovarGroup on (TovarGroup.TovarGroupNo=Tovar.TovarGroupNo )'+
                  'order by %_order');}
   quTovar.MacroByName('_where').AsString:=' TovarNo not in (select TovarNo from ['+ServerName[i]+'].['+DataBaseName[i]+'].dbo.Tovar)';
   ShowMessage(' TovarNo not in (select TovarNo from ['+ServerName[i]+'].['+DataBaseName[i]+'].dbo.Tovar)');

   quTovar.Open;
   fmCopyTovar.ShowModal;


  end;
 finally
 fmCopyTovar.quUnion.Close;
 fmCopyTovar.dbDatabase1.Close;
 fmCopyTovar.quTovar.Close;
 fmCopyTovar.Free;
 Ini.Free;
 end;

end;

procedure TfmCopyTovar.dbDatabase1BeforeConnect(Sender: TObject);
Var ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 with dbDatabase1 do
  begin
   if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
   if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
   if Params.IndexOfName('USER NAME') <> -1 then Params.Delete(Params.IndexOfName('USER NAME'));
   if Params.IndexOfName('PASSWORD') <> -1 then Params.Delete(Params.IndexOfName('PASSWORD'));
   Params.Values['Server Name'] := Ini.ReadString('Options','Server','XEON');
   Params.Values['DATABASE NAME']:=Ini.ReadString('Options','UnionBaseName','');
   Params.Add('USER NAME='+GetGL);
   Params.Add('PASSWORD=' +GetGP);
  end;
 ini.Free;

end;

procedure TfmCopyTovar.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
 SelectRowInRxDBGridKeyDown(RxDBGrid1,Key, SearchString);

end;

procedure TfmCopyTovar.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if (Key in data.SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loPartialKey,loCaseInsensitive]);
   except
   Found:=False;
   end;
   if (not Found) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString) then
    begin
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';
end;

procedure TfmCopyTovar.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 TovarNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 TovarNo:=quTovarTovarNo.AsInteger;
 quTovar.Close;
 case ACol of
  0:quTovar.MacroByName('_order').AsString:='TovarNo';
  1:quTovar.MacroByName('_order').AsString:='VidName,NameTovar';
  2:quTovar.MacroByName('_order').AsString:='NameTovar';
  3:quTovar.MacroByName('_order').AsString:='EdIzm,NameTovar';
  4:quTovar.MacroByName('_order').AsString:='CompanyName,NameTovar';
  5:quTovar.MacroByName('_order').AsString:='KolPerPak,NameTovar';
  6:quTovar.MacroByName('_order').AsString:='Liters,NameTovar';
  7:quTovar.MacroByName('_order').AsString:='BarCode,NameTovar';
  8:quTovar.MacroByName('_order').AsString:='Sertificat';
  9:quTovar.MacroByName('_order').AsString:='Tovar.CodeUKT, NameTovar';
 end;
 quTovar.Prepare;
 quTovar.Open;
 quTovar.Locate('TovarNo',TovarNo,[]);
 Screen.Cursor:=crDefault;
end;

end.
