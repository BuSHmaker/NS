unit Kart;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, RxQuery,
  ExtCtrls, ComCtrls, frxClass, frxDBSet;

type
  TfmKart = class(TForm)
    quPrihod: TRxQuery;
    dsPrihod: TDataSource;
    dsRashod: TDataSource;
    quRashod: TRxQuery;
    quPrihodKol: TBCDField;
    quPrihodPrice: TBCDField;
    quPrihodName: TStringField;
    quPrihodDateNakl: TDateTimeField;
    quPrihodNameBuh: TStringField;
    quPrihodNaklNo: TIntegerField;
    quRashodkol: TBCDField;
    quRashodNaklNo: TIntegerField;
    quRashodPriceOut: TBCDField;
    quRashodDateNakl: TDateTimeField;
    quRashodNom: TIntegerField;
    quRashodNameBuh: TStringField;
    quRashodName: TStringField;
    quWork: TQuery;
    Panel1: TPanel;
    bbPrint: TBitBtn;
    bbClose: TBitBtn;
    Splitter1: TSplitter;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    RxDBGrid2: TRxDBGrid;
    PageControl2: TPageControl;
    TabSheet2: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    frxDBPrihod: TfrxDBDataset;
    frxDBRashod: TfrxDBDataset;
    quPrihodNom: TStringField;
    frxReport1: TfrxReport;
    procedure bbPrintClick(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid2TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid2DblClick(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure RxDBGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    KolOstatok:double;
    KolOstatokIn,KolOstatokOut:Currency;
    LastDatePere:TDate;
  end;

var
  fmKart: TfmKart;
  SearchString : string  ;
  procedure KartTovar(TovarNo:integer);
  procedure KartTovarPeriod(TovarNo:integer; DateBegin, DateEnd : TDate);

implementation

uses data, Tovar0, qrKart1, qrKart3, NaklR0, GetDate0;

{$R *.DFM}
procedure KartTovar(TovarNo:integer);
var
 RetTovar:TRetTovar;
 Period:TPeriodDate;
begin
//
fmKart:=TfmKart.Create(Application);
If dmDataModule.BlocKartochka = true Then
   begin

      If Data.CodeAccess <> 1 Then
   begin
    fmKart.RxDBGrid1.ReadOnly:=true;
    fmKart.RxDBGrid2.ReadOnly:=true;
    fmKart.RxDBGrid1.Options:=[dgTitles,dgIndicator,dgColLines,dgRowLines,dgConfirmDelete,dgCancelOnExit];
    fmKart.RxDBGrid2.Options:=[dgTitles,dgIndicator,dgColLines,dgRowLines,dgConfirmDelete,dgCancelOnExit];
   // dmDataModule.BlocKartochka:=false;
   end
      else
          begin
           fmKart.RxDBGrid1.ReadOnly:=false;
           fmKart.RxDBGrid2.ReadOnly:=false;
           fmKart.RxDBGrid1.Options:=[dgEditing, dgTitles,dgIndicator,dgColLines,dgRowLines,dgConfirmDelete,dgCancelOnExit];
           fmKart.RxDBGrid2.Options:=[dgEditing, dgTitles,dgIndicator,dgColLines,dgRowLines,dgConfirmDelete,dgCancelOnExit];
           dmDataModule.BlocKartochka:=false;
          end;
   end;


 if TovarNo=0 then
  begin
   RetTovar:=Tovar(True);
   TovarNo:=RetTovar.TovarNo;
  end;

 if TovarNo=0 then Exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 //fmKart:=TfmKart.Create(Application);
 try
 with fmKart do
  begin
   LastDatePere:=EncodeDate(2003,12,08);

   quWork.SQL.Clear;
   quWork.SQL.Add('select KolOst from Pereuchet where DatePere=:LastDatePere and SkladNo=1 and TovarNo=:TovarNo');
   quWork.ParamByName('LastDatePere').Asdate:=LastDatePere-1;
   quWork.ParamByName('TovarNo').AsSmallInt:=TovarNo;
   quWork.Open;
   KolOstatokIn:=quWork.FieldByName('KolOst').AsCurrency;
   KolOstatokOut:=KolOstatokIn;
   quWork.Close;
  end;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select SUM(Kol) Kol from Ostatok where TovarNo=:TovarNo and SkladNo=1');
 dmDataModule.quWork.ParamByName('TovarNo').AsInteger:=TovarNo;
 dmDataModule.quWork.Open;
 fmKart.KolOstatok:=dmDataModule.quWork.FieldByName('Kol').AsCurrency;
 dmDataModule.quWork.Close;

 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select NameTovar from Tovar where TovarNo=:TovarNo');
 dmDataModule.quWork.ParamByName('TovarNo').AsInteger:=TovarNo;
 dmDataModule.quWork.Open;
 fmKart.Caption:=dmDataModule.quWork.FieldByName('NameTovar').AsString;
 dmDataModule.quWork.Close;

 fmKart.quPrihod.ParamByName('TovarNo').AsInteger:=TovarNo;
 fmKart.quRashod.ParamByName('TovarNo').AsInteger:=TovarNo;
 fmKart.quRashod.ParamByName('DateBegin').AsDate:=Period[1];
 fmKart.quRashod.ParamByName('DateEnd').AsDate:=Period[2];
 fmKart.quPrihod.ParamByName('DateBegin').AsDate:=Period[1];
 fmKart.quPrihod.ParamByName('DateEnd').AsDate:=Period[2];
 Screen.Cursor:=crHourGlass;
 fmKart.quPrihod.Open;
 fmKart.quRashod.Open;
 fmKart.quPrihod.Last;
 fmKart.quRashod.Last;
 Screen.Cursor:=crDefault;
 fmKart.ShowModal;
 finally
 fmKart.quPrihod.Close;
 fmKart.quRashod.Close;
 dmDataModule.BlocKartochka:=false;
 fmKart.Free;
 end;
end;

procedure KartTovarPeriod(TovarNo:integer; DateBegin, DateEnd : TDate);
var
 RetTovar:TRetTovar;
begin
 if TovarNo=0 then
  begin
   RetTovar:=Tovar(True);
   TovarNo:=RetTovar.TovarNo;
  end;

 if TovarNo=0 then Exit;

 fmKart:=TfmKart.Create(Application);
 try
 with fmKart do
  begin
   LastDatePere:=EncodeDate(2003,12,08);
   quWork.SQL.Clear;
   quWork.SQL.Add('select KolOst from Pereuchet where DatePere=:LastDatePere and SkladNo=1 and TovarNo=:TovarNo');
   quWork.ParamByName('LastDatePere').Asdate:=LastDatePere-1;
   quWork.ParamByName('TovarNo').AsSmallInt:=TovarNo;
   quWork.Open;
   KolOstatokIn:=quWork.FieldByName('KolOst').AsCurrency;
   KolOstatokOut:=KolOstatokIn;
   quWork.Close;
  end;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select SUM(Kol) Kol from Ostatok where TovarNo=:TovarNo and SkladNo=1');
 dmDataModule.quWork.ParamByName('TovarNo').AsInteger:=TovarNo;
 dmDataModule.quWork.Open;
 fmKart.KolOstatok:=dmDataModule.quWork.FieldByName('Kol').AsCurrency;
 dmDataModule.quWork.Close;

 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select NameTovar from Tovar where TovarNo=:TovarNo');
 dmDataModule.quWork.ParamByName('TovarNo').AsInteger:=TovarNo;
 dmDataModule.quWork.Open;
 fmKart.Caption:=dmDataModule.quWork.FieldByName('NameTovar').AsString;
 dmDataModule.quWork.Close;

 fmKart.quPrihod.ParamByName('TovarNo').AsInteger:=TovarNo;
 fmKart.quRashod.ParamByName('TovarNo').AsInteger:=TovarNo;
 fmKart.quRashod.ParamByName('DateBegin').AsDate:=DateBegin;
 fmKart.quRashod.ParamByName('DateEnd').AsDate:=DateEnd;
 fmKart.quPrihod.ParamByName('DateBegin').AsDate:=DateBegin;
 fmKart.quPrihod.ParamByName('DateEnd').AsDate:=DateEnd;
 Screen.Cursor:=crHourGlass;
 fmKart.quPrihod.Open;
 fmKart.quRashod.Open;
 fmKart.quPrihod.Last;
 fmKart.quRashod.Last;
 Screen.Cursor:=crDefault;
 fmKart.ShowModal;
 finally
 fmKart.quPrihod.Close;
 fmKart.quRashod.Close;
 fmKart.Free;
 end;
end;

procedure TfmKart.bbPrintClick(Sender: TObject);
begin
// PrintKart;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'KartTovar.FR3');
 frxReport1.ShowReport(true);
end;

procedure TfmKart.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 NaklNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quPrihodNaklNo.AsInteger;
 quPrihod.Close;
 case ACol of
  0:quPrihod.MacroByName('_order').AsString:='DateNakl';
  1:quPrihod.MacroByName('_order').AsString:='NameBuh,DateNakl';
  2:quPrihod.MacroByName('_order').AsString:='Kol,DateNakl';
  3:quPrihod.MacroByName('_order').AsString:='Name,DateNakl';
  4:quPrihod.MacroByName('_order').AsString:='Nom,DateNakl';
  5:quPrihod.MacroByName('_order').AsString:='Price,DateNakl';
 end;
 quPrihod.Prepare;
 quPrihod.Open;
 quPrihod.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmKart.RxDBGrid2TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 NaklNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quRashodNaklNo.AsInteger;
 quRashod.Close;
 case ACol of
  0:quRashod.MacroByName('_order').AsString:='DateNakl';
  1:quRashod.MacroByName('_order').AsString:='NameBuh,DateNakl';
  2:quRashod.MacroByName('_order').AsString:='Kol,DateNakl';
  3:quRashod.MacroByName('_order').AsString:='Name,DateNakl';
  4:quRashod.MacroByName('_order').AsString:='Nom,DateNakl';
  5:quRashod.MacroByName('_order').AsString:='PriceOut,DateNakl';
 end;
 quRashod.Prepare;
 quRashod.Open;
 quRashod.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmKart.RxDBGrid2DblClick(Sender: TObject);
begin
 If dmDataModule.BlocKartochka = False Then 
 EditNaklREx(quRashodNaklNo.AsInteger);
end;

procedure TfmKart.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
if VarName='RepTitle' then
  Value:=fmKart.Caption;
if VarName='RepTitle2' then
  Value:=format('Остаток %s  %.3n',[DateToStr(fmKart.LastDatePere),fmKart.KolOstatokIn]);
if VarName='Ost' then
  Value:=format('%.2f',[fmKart.KolOstatokOut]);  
end;

procedure TfmKart.RxDBGrid2KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=quRashod.Locate(RxDBGrid2.Columns[RxDBGrid2.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid2.Columns[RxDBGrid2.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;

end;

procedure TfmKart.RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;

end;

end.
