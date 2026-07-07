unit Kart;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, RxQuery,
  ExtCtrls, ComCtrls, frxClass, frxDBSet, ActnList, ToolWin, Mask, ToolEdit;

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
    quPrihodNom: TIntegerField;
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
    Splitter1: TSplitter;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    RxDBGrid2: TRxDBGrid;
    PageControl2: TPageControl;
    TabSheet2: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    frxDBPrihod: TfrxDBDataset;
    frxDBRashod: TfrxDBDataset;
    quOstatok: TRxQuery;
    quOstatokKol: TBCDField;
    frxReport1: TfrxReport;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acExit: TAction;
    acRefresh: TAction;
    acPrint: TAction;
    deBegin: TDateEdit;
    deEnd: TDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid2TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure acExitExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    KolOstatok:double;
    Title : string;
    KolOstatokIn,KolOstatokOut:Currency;
    LastDatePere:TDate;
    TovarNo : integer;
    BaseName : string;
  end;

var
  fmKart: TfmKart;
procedure KartTovarPeriod(PointNo:integer;BarCode:string; DateBegin, DateEnd : TDate);

implementation

uses  GetDate0, Data0;

{$R *.DFM}

procedure KartTovarPeriod(PointNo:integer;BarCode:string; DateBegin, DateEnd : TDate);
var
 Period:TPeriodDate;
 Tovar : TTovar;
begin

 if PointNo = -1 then Exit;
 if BarCode='' then Exit;

 if DateBegin = 0 then
   begin
    Period:=ZapDate(4);
    if Period[1]=0 then exit;
    DateBegin := Period[1];
    DateEnd   := Period[2];
   end;

 fmKart:=TfmKart.Create(Application);
 try
 with fmKart do
  begin
    Screen.Cursor:=crHourGlass;
    BaseName := GetPointBase(PointNo);
    Tovar := GetTovar(BaseName, BarCode);
    TovarNo := Tovar.No;
    fmKart.Caption:=  Tovar.Name + ' по филиалу '+GetPointName(PointNo);

    quOstatok.Close;
    quOstatok.MacroByName('Base').AsString := BaseName;
    quOstatok.ParamByName('TovarNo').AsInteger := TovarNo;
    quOstatok.Open;
    fmKart.KolOstatok := quOstatokKol.AsFloat;
    quOstatok.Close;
    deBegin.Date := DateBegin;
    deEnd.Date := DateEnd;
    acRefresh.Execute;

   Screen.Cursor:=crDefault;
   ShowModal;
  end;
 finally
 fmKart.quPrihod.Close;
 fmKart.quRashod.Close;
 fmKart.Free;
 end;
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

procedure TfmKart.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
if VarName='RepTitle' then
 begin
  if deBegin.Date <> deEnd.Date
      then Value:=fmKart.Caption +' за период с '+DateToStr(deBegin.Date)+' по '+DateToStr(deEnd.Date)
      else Value:=fmKart.Caption +' за '+DateToStr(deBegin.Date);
 end;
if VarName='RepTitle2' then
  Value:=format('“екущий остаток %.3n',[fmKart.KolOstatok]);
{if VarName='Ost' then
  Value:=format('%.2f',[fmKart.KolOstatokOut]);}
end;

procedure TfmKart.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmKart.acPrintExecute(Sender: TObject);
begin
 frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'KartTovar.FR3');
 frxReport1.ShowReport(true);
end;

procedure TfmKart.acRefreshExecute(Sender: TObject);
begin
    quRashod.Close;
    quRashod.MacroByName('Base').AsString := BaseName;
    quRashod.ParamByName('TovarNo').AsInteger:=TovarNo;
    quRashod.ParamByName('DateBegin').AsDate:=deBegin.Date;
    quRashod.ParamByName('DateEnd').AsDate:=deEnd.Date;
    quRashod.Open;
    quRashod.Last;

    quPrihod.Close;
    quPrihod.MacroByName('Base').AsString := BaseName;
    quPrihod.ParamByName('TovarNo').AsInteger:=TovarNo;
    quPrihod.ParamByName('DateBegin').AsDate:=deBegin.Date;
    quPrihod.ParamByName('DateEnd').AsDate:=deEnd.Date;
    quPrihod.Open;
    quPrihod.Last;
end;

end.
