unit Pereocenka0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, ComCtrls, ToolWin, Placemnt, StrUtils, ActnList;

type
  TfmPereocenka = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quOstatok: TRxQuery;
    Panel1: TPanel;
    dsOstatok: TDataSource;
    quOstatokNameTovar: TStringField;
    UpdateSQL1: TUpdateSQL;
    quOstatokTovarNo: TSmallintField;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    ProgressBar1: TProgressBar;
    quOstatokNacenka0: TFloatField;
    quOstatokNacenka1: TFloatField;
    quOstatokNacenka2: TFloatField;
    quOstatokNacenka3: TFloatField;
    quOstatokPrice0Old: TBCDField;
    quOstatokPrice1Old: TBCDField;
    quOstatokPrice2Old: TBCDField;
    quOstatokPrice3Old: TBCDField;
    quOstatokPrice0New: TBCDField;
    quOstatokPrice1New: TBCDField;
    quOstatokPrice2New: TBCDField;
    quOstatokPrice3New: TBCDField;
    quOstatokAvgPriceIn: TBCDField;
    quOstatokPercent1: TBCDField;
    quOstatokPercent2: TBCDField;
    quOstatokLastPriceIn: TBCDField;
    quUpdateOstatok: TQuery;
    quInsertPereocenka: TQuery;
    quWork: TQuery;
    quOstatokPrice4Old: TBCDField;
    quOstatokPrice4New: TBCDField;
    quOstatokPrice5Old: TBCDField;
    quOstatokPrice5New: TBCDField;
    quOstatokPercent4: TBCDField;
    quOstatokPercent5: TBCDField;
    quOstatokNacenka4: TFloatField;
    quOstatokNacenka5: TFloatField;
    quOstatokPercent3: TBCDField;
    quOstatokPrice6Old: TBCDField;
    quOstatokPrice6New: TBCDField;
    quOstatokSurPrice1Old: TBCDField;
    quOstatokSurPrice1New: TBCDField;
    quOstatokSurPrice2Old: TBCDField;
    quOstatokSurPrice2New: TBCDField;
    quOstatokSurPrice3Old: TBCDField;
    quOstatokSurPrice3New: TBCDField;
    quOstatokSurPrice4Old: TBCDField;
    quOstatokSurPrice4New: TBCDField;
    quOstatokSurPrice5Old: TBCDField;
    quOstatokSurPrice5New: TBCDField;
    quOstatokSurPrice6Old: TBCDField;
    quOstatokSurPrice6New: TBCDField;
    quOstatokNacenka6: TBCDField;
    quOstatokPercent6: TBCDField;
    quOstatokPrice7Old: TBCDField;
    quOstatokPrice7New: TBCDField;
    quOstatokPrice8Old: TBCDField;
    quOstatokPrice8New: TBCDField;
    quOstatokSurPrice7Old: TBCDField;
    quOstatokSurPrice7New: TBCDField;
    quOstatokSurPrice8Old: TBCDField;
    quOstatokSurPrice8New: TBCDField;
    quOstatokPercent7: TBCDField;
    quOstatokPercent8: TBCDField;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    quOstatokKol: TBCDField;
    quOstatokTip: TSmallintField;
    CoolBar1: TCoolBar;
    quOstatokCompanyName: TStringField;
    FormStorage1: TFormStorage;
    quOstatokPrice9Old: TBCDField;
    quOstatokPrice9New: TBCDField;
    quOstatokPrice10Old: TBCDField;
    quOstatokPrice10New: TBCDField;
    quOstatokPrice11Old: TBCDField;
    quOstatokPrice11New: TBCDField;
    quOstatokPrice12Old: TBCDField;
    quOstatokPrice12New: TBCDField;
    quOstatokPrice13Old: TBCDField;
    quOstatokPrice13New: TBCDField;
    quOstatokSurPrice9Old: TBCDField;
    quOstatokSurPrice9New: TBCDField;
    quOstatokSurPrice10Old: TBCDField;
    quOstatokSurPrice10New: TBCDField;
    quOstatokSurPrice11Old: TBCDField;
    quOstatokSurPrice11New: TBCDField;
    quOstatokSurPrice12Old: TBCDField;
    quOstatokSurPrice12New: TBCDField;
    quOstatokSurPrice13Old: TBCDField;
    quOstatokSurPrice13New: TBCDField;
    quOstatokPercent9: TBCDField;
    quOstatokPercent10: TBCDField;
    quOstatokPercent11: TBCDField;
    quOstatokPercent12: TBCDField;
    quOstatokPercent13: TBCDField;
    quOstatokNacenka7: TBCDField;
    quOstatokNacenka8: TBCDField;
    quOstatokNacenka9: TBCDField;
    quOstatokNacenka10: TBCDField;
    quOstatokNacenka11: TBCDField;
    quOstatokNacenka13: TBCDField;
    quOstatokNacenka12: TBCDField;
    quOstatokPercent0: TBCDField;
    quOstatokSurPrice0Old: TBCDField;
    quOstatokSurPrice0New: TBCDField;
    ToolBar2: TToolBar;
    spLastPrihod: TSpeedButton;
    spOnlyOstatok: TSpeedButton;
    ActionList1: TActionList;
    acShowSurPrice: TAction;
    ToolButton2: TToolButton;
    quOstatokPrice14Old: TBCDField;
    quOstatokPrice14New: TBCDField;
    quOstatokSurPrice14Old: TBCDField;
    quOstatokSurPrice14New: TBCDField;
    quOstatokPercent14: TBCDField;
    quOstatokNacenka14: TBCDField;
    quOstatokTipNDSValue: TBCDField;
    quOstatokPrice15Old: TBCDField;
    quOstatokPrice15New: TBCDField;
    quOstatokSurPrice15Old: TBCDField;
    quOstatokSurPrice15New: TBCDField;
    quOstatokPercent15: TBCDField;
    quOstatokNacenka15: TBCDField;
    quOstatokPrice16Old: TBCDField;
    quOstatokPrice16New: TBCDField;
    quOstatokSurPrice16Old: TBCDField;
    quOstatokSurPrice16New: TBCDField;
    quOstatokPercent16: TBCDField;
    quOstatokNacenka16: TBCDField;
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure bbOkClick(Sender: TObject);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure quOstatokCalcFields(DataSet: TDataSet);
    procedure spLastPrihodClick(Sender: TObject);
    procedure spOnlyOstatokClick(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1CheckButton(Sender: TObject; ACol: Integer;
      Field: TField; var Enabled: Boolean);
    procedure quOstatokPercent0Change(Sender: TField);
    procedure acShowSurPriceExecute(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
    function PriceEqual:boolean;
  public
    { Public declarations }
  end;

var
  fmPereocenka: TfmPereocenka;
  procedure Pereocenka;
implementation

uses data, LastPrihod0, EditPereocenka0, qrPereocenka_0;

{$R *.DFM}
procedure Pereocenka;
var
 i:integer;
 NewField:TBCDField;
begin
 fmPereocenka:=TfmPereocenka.Create(Application);
 try
 with fmPereocenka do
  begin

   dmDataModule.quColnPrice.Open;
   dmDataModule.quColnPrice.First;
   while not dmDataModule.quColnPrice.Eof do
    begin
     if dmDataModule.quColnPriceColnPriceNo.AsInteger<>-1 then
      begin
       NewField:=TBCDField.Create(quOstatok);
       with NewField do
        begin
         FieldName:='PriceWithoutNDS'+dmDataModule.quColnPriceColnPriceNo.AsString;
         Name:='quOstatok'+FieldName;
         FieldKind:=fkCalculated;
         DisplayFormat:='0.00##';
         Size:=4;
         DataSet:=quOstatok;
        end;
       //quOstatok.Fields.Add(NewField);
      end;
     dmDataModule.quColnPrice.Next;
    end;

   quOstatok.Open;
   for i:=0 to RxDBGrid1.Columns.Count-1 do
    begin
     if (AnsiUpperCase(Copy(RxDBGrid1.Columns[i].FieldName,1,5))='PRICE') and
        (RxDBGrid1.Columns[i].FieldName[6] in ['0'..'9'] )  then
     if dmDataModule.quColnPrice.Locate('ColnPriceNo',RxDBGrid1.Columns[i].FieldName[6],[]) then
      RxDBGrid1.Columns[i].Title.Caption:=dmDataModule.quColnPriceColnPriceNameShort.AsString;
    end;
  end;
 fmPereocenka.quOstatok.Open;
 fmPereocenka.spOnlyOstatok.Down:=True;
  fmPereocenka.quOstatok.Filtered:=fmPereocenka.spOnlyOstatok.Down;


 fmPereocenka.ShowModal;
 finally
 fmPereocenka.quOstatok.Close;
 fmPereocenka.Free;
 end;
end;

procedure TfmPereocenka.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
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
   if (not Found) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString ) then
    begin
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end;
  end
 else
  SearchString:='';
end;

procedure TfmPereocenka.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
  VK_DELETE:if ssCtrl in Shift then Key := 0 ;
  VK_RETURN:begin
             Key:=0;
             EditPereocenka;
            end;
 end;
end;

function TfmPereocenka.PriceEqual:boolean;
var
 i:integer;
begin
 Result:=True;
 for i:=0 to quOstatok.Fields.Count-1 do
  begin
   if Pos('New',quOstatok.Fields[i].FieldName)>0 then
    if quOstatok.Fields[i].AsCurrency<>quOstatok.FieldByName(AnsiReplaceStr(quOstatok.Fields[i].FieldName,'New','Old')).AsCurrency then
     begin
      Result:=False;
      exit;
     end;
  end;
end;


procedure TfmPereocenka.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if not(Highlight) and
    not PriceEqual() then
  AFont.Color:=clBlue;
end;

procedure TfmPereocenka.bbOkClick(Sender: TObject);
var
 i:integer;
begin
 ProgressBar1.Visible:=True;
 ProgressBar1.Max:=quOstatok.RecordCount;
 quOstatok.DisableControls;
 quOstatok.Filtered:=False;
 quOstatok.First;
 i:=0;
 while not quOstatok.Eof do
  begin
   ProgressBar1.Position:=i;
   if not PriceEqual() then
    begin

     quUpdateOstatok.ParamByName('TovarNo').AsInteger:=quOstatokTovarNo.AsInteger;

     quInsertPereocenka.ParamByName('DatePereocen').AsDateTime:=Now();
     quInsertPereocenka.ParamByName('UserNo').AsInteger:=data.UserNo;
     quInsertPereocenka.ParamByName('TovarNo').AsInteger:=quOstatokTovarNo.AsInteger;
     quInsertPereocenka.ParamByName('Kol').AsCurrency:=0;

     dmDataModule.quColnPrice.Open;
     dmDataModule.quColnPrice.First;
     while not dmDataModule.quColnPrice.Eof do
      begin
       if dmDataModule.quColnPriceColnPriceNo.AsInteger<>-1 then
        begin
         quUpdateOstatok.ParamByName('Percent'+dmDataModule.quColnPriceColnPriceNo.AsString).AsCurrency:=quOstatok.FieldByName('Percent'+dmDataModule.quColnPriceColnPriceNo.AsString).AsCurrency;
         quUpdateOstatok.ParamByName('Price'+dmDataModule.quColnPriceColnPriceNo.AsString).AsCurrency:=quOstatok.FieldByName('Price'+dmDataModule.quColnPriceColnPriceNo.AsString+'New').AsCurrency;
         quUpdateOstatok.ParamByName('SurPrice'+dmDataModule.quColnPriceColnPriceNo.AsString).AsCurrency:=quOstatok.FieldByName('SurPrice'+dmDataModule.quColnPriceColnPriceNo.AsString+'New').AsCurrency;

         quInsertPereocenka.ParamByName('Price'+dmDataModule.quColnPriceColnPriceNo.AsString+'Old').AsCurrency:=quOstatok.FieldByName('Price'+dmDataModule.quColnPriceColnPriceNo.AsString+'Old').AsCurrency;
         quInsertPereocenka.ParamByName('Price'+dmDataModule.quColnPriceColnPriceNo.AsString+'New').AsCurrency:=quOstatok.FieldByName('Price'+dmDataModule.quColnPriceColnPriceNo.AsString+'New').AsCurrency;
         quInsertPereocenka.ParamByName('SurPrice'+dmDataModule.quColnPriceColnPriceNo.AsString+'Old').AsCurrency:=quOstatok.FieldByName('SurPrice'+dmDataModule.quColnPriceColnPriceNo.AsString+'Old').AsCurrency;
         quInsertPereocenka.ParamByName('SurPrice'+dmDataModule.quColnPriceColnPriceNo.AsString+'New').AsCurrency:=quOstatok.FieldByName('SurPrice'+dmDataModule.quColnPriceColnPriceNo.AsString+'New').AsCurrency;
        end;
       dmDataModule.quColnPrice.Next;
      end;
     quUpdateOstatok.ExecSQL;
     quInsertPereocenka.ExecSQL;

    end;
   quOstatok.Next;
   Inc(i);
  end;

  qrPereocenka0:=TqrPereocenka0.Create(Application);
  try
  qrPereocenka0.Preview;
  finally
  qrPereocenka0.Free;
  end;
end;

procedure TfmPereocenka.RxDBGrid1DblClick(Sender: TObject);
begin
 EditPereocenka;
end;


procedure TfmPereocenka.quOstatokCalcFields(DataSet: TDataSet);
var
 i,p:integer;
 ColnNo:string;
begin
 for i:=0 to quOstatok.FieldCount-1 do
  begin
   //наценка
   p:=Pos('Nacenka',quOstatok.Fields[i].FieldName);
   if p>0 then
    begin
     ColnNo:=Copy(quOstatok.Fields[i].FieldName,p+Length('Nacenka'),255);
     if quOstatokLastPriceIn.AsFloat<>0 then
      quOstatok.Fields[i].AsCurrency :=((quOstatok.FieldByName('Price'+ColnNo+'New').AsFloat/quOstatokLastPriceIn.AsFloat)-1)*100;
    end;
   //цены без НДС
   p:=Pos('PriceWithoutNDS',quOstatok.Fields[i].FieldName);
   if p>0 then
    begin
     ColnNo:=Copy(quOstatok.Fields[i].FieldName,p+Length('PriceWithoutNDS'),255);
     quOstatok.Fields[i].AsCurrency :=quOstatok.FieldByName('Price'+ColnNo+'New').AsFloat/((100+quOstatokTipNDSValue.AsCurrency)/100);
    end; 
  end;
end;

procedure TfmPereocenka.spLastPrihodClick(Sender: TObject);
begin
 LastPrihod(quOstatokTovarNo.AsInteger);
end;

procedure TfmPereocenka.spOnlyOstatokClick(Sender: TObject);
begin
 quOstatok.Filtered:=spOnlyOstatok.Down;
end;

procedure TfmPereocenka.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
type
  PSavePereoc=^TSavePereoc;
  TSavePereoc=record
   TovarNo:integer;
   Price0 :Double;
   Price1 :Double;
   Price2 :Double;
   Price3 :Double;
   Price4 :Double;
   Price5 :Double;
   Price6 :Double;
   Price7 :Double;
   Price8 :Double;
   Price9 :Double;
   Price10 :Double;
   Price11 :Double;
   Price12 :Double;
   Price13 :Double;
   Price14 :Double;
   Price15 :Double;
   Price16 :Double;

   SurPrice0:Double;
   SurPrice1:Double;
   SurPrice2:Double;
   SurPrice3:Double;
   SurPrice4:Double;
   SurPrice5:Double;
   SurPrice6:Double;
   SurPrice7:Double;
   SurPrice8:Double;
   SurPrice9:Double;
   SurPrice10:Double;
   SurPrice11:Double;
   SurPrice12:Double;
   SurPrice13:Double;
   SurPrice14:Double;
   SurPrice15:Double;
   SurPrice16:Double;

end;

var
 TovarNo:integer;
 ListPereoc:TList;
 P:PSavePereoc;
 i:integer;
begin
 Screen.Cursor:=crHourGlass;
 ListPereoc:=TList.Create;
 quOstatok.DisableControls;
 try
 TovarNo:=quOstatokTovarNo.AsInteger;
 quOstatok.First;
 while not quOstatok.Eof do
  begin
   if ((quOstatokPrice0Old.AsFloat<>quOstatokPrice0New.AsFloat)   or
       (quOstatokPrice1Old.AsFloat<>quOstatokPrice1New.AsFloat) or
       (quOstatokPrice2Old.AsFloat<>quOstatokPrice2New.AsFloat) or
       (quOstatokPrice3Old.AsFloat<>quOstatokPrice3New.AsFloat) or
       (quOstatokPrice4Old.AsFloat<>quOstatokPrice4New.AsFloat) or
       (quOstatokPrice5Old.AsFloat<>quOstatokPrice5New.AsFloat) or
       (quOstatokPrice6Old.AsFloat<>quOstatokPrice6New.AsFloat) or
       (quOstatokPrice7Old.AsFloat<>quOstatokPrice7New.AsFloat) or
       (quOstatokPrice8Old.AsFloat<>quOstatokPrice8New.AsFloat) or
       (quOstatokPrice9Old.AsFloat<>quOstatokPrice9New.AsFloat) or
       (quOstatokPrice10Old.AsFloat<>quOstatokPrice10New.AsFloat) or
       (quOstatokPrice11Old.AsFloat<>quOstatokPrice11New.AsFloat) or
       (quOstatokPrice12Old.AsFloat<>quOstatokPrice12New.AsFloat) or
       (quOstatokPrice13Old.AsFloat<>quOstatokPrice13New.AsFloat) or
       (quOstatokPrice14Old.AsFloat<>quOstatokPrice14New.AsFloat) or
       (quOstatokPrice15Old.AsFloat<>quOstatokPrice15New.AsFloat) or
       (quOstatokPrice16Old.AsFloat<>quOstatokPrice16New.AsFloat) or

       (quOstatokSurPrice0Old.AsFloat<>quOstatokSurPrice0New.AsFloat) or
       (quOstatokSurPrice1Old.AsFloat<>quOstatokSurPrice1New.AsFloat) or
       (quOstatokSurPrice2Old.AsFloat<>quOstatokSurPrice2New.AsFloat) or
       (quOstatokSurPrice3Old.AsFloat<>quOstatokSurPrice3New.AsFloat) or
       (quOstatokSurPrice4Old.AsFloat<>quOstatokSurPrice4New.AsFloat) or
       (quOstatokSurPrice5Old.AsFloat<>quOstatokSurPrice5New.AsFloat) or
       (quOstatokSurPrice6Old.AsFloat<>quOstatokSurPrice6New.AsFloat) or
       (quOstatokSurPrice7Old.AsFloat<>quOstatokSurPrice7New.AsFloat) or
       (quOstatokSurPrice8Old.AsFloat<>quOstatokSurPrice8New.AsFloat)or
       (quOstatokSurPrice9Old.AsFloat<>quOstatokSurPrice9New.AsFloat)or
       (quOstatokSurPrice10Old.AsFloat<>quOstatokSurPrice10New.AsFloat)or
       (quOstatokSurPrice11Old.AsFloat<>quOstatokSurPrice11New.AsFloat)or
       (quOstatokSurPrice12Old.AsFloat<>quOstatokSurPrice12New.AsFloat)or
       (quOstatokSurPrice13Old.AsFloat<>quOstatokSurPrice13New.AsFloat)or
       (quOstatokSurPrice14Old.AsFloat<>quOstatokSurPrice14New.AsFloat)or
       (quOstatokSurPrice15Old.AsFloat<>quOstatokSurPrice15New.AsFloat) or
       (quOstatokSurPrice16Old.AsFloat<>quOstatokSurPrice16New.AsFloat)

       ) then
    begin
     New(P);
     P^.TovarNo:=quOstatokTovarNo.AsInteger;
     P^.Price0:=quOstatokPrice0New.AsCurrency;
     P^.Price1:=quOstatokPrice1New.AsCurrency;
     P^.Price2:=quOstatokPrice2New.AsCurrency;
     P^.Price3:=quOstatokPrice3New.AsCurrency;
     P^.Price4:=quOstatokPrice4New.AsCurrency;
     P^.Price5:=quOstatokPrice5New.AsCurrency;
     P^.Price6:=quOstatokPrice6New.AsCurrency;
     P^.Price7:=quOstatokPrice7New.AsCurrency;
     P^.Price8:=quOstatokPrice8New.AsCurrency;
     P^.Price9:=quOstatokPrice9New.AsCurrency;
     P^.Price10:=quOstatokPrice10New.AsCurrency;
     P^.Price11:=quOstatokPrice11New.AsCurrency;
     P^.Price12:=quOstatokPrice12New.AsCurrency;
     P^.Price13:=quOstatokPrice13New.AsCurrency;
     P^.Price14:=quOstatokPrice14New.AsCurrency;
     P^.Price15:=quOstatokPrice15New.AsCurrency;
     P^.Price16:=quOstatokPrice16New.AsCurrency;

     P^.SurPrice0:=quOstatokSurPrice0New.AsCurrency;
     P^.SurPrice1:=quOstatokSurPrice1New.AsCurrency;
     P^.SurPrice2:=quOstatokSurPrice2New.AsCurrency;
     P^.SurPrice3:=quOstatokSurPrice3New.AsCurrency;
     P^.SurPrice4:=quOstatokSurPrice4New.AsCurrency;
     P^.SurPrice5:=quOstatokSurPrice5New.AsCurrency;
     P^.SurPrice6:=quOstatokSurPrice6New.AsCurrency;
     P^.SurPrice7:=quOstatokSurPrice7New.AsCurrency;
     P^.SurPrice8:=quOstatokSurPrice8New.AsCurrency;
     P^.SurPrice9:=quOstatokSurPrice9New.AsCurrency;
     P^.SurPrice10:=quOstatokSurPrice10New.AsCurrency;
     P^.SurPrice11:=quOstatokSurPrice11New.AsCurrency;
     P^.SurPrice12:=quOstatokSurPrice12New.AsCurrency;
     P^.SurPrice13:=quOstatokSurPrice13New.AsCurrency;
     P^.SurPrice14:=quOstatokSurPrice14New.AsCurrency;
     P^.SurPrice15:=quOstatokSurPrice15New.AsCurrency;
     P^.SurPrice16:=quOstatokSurPrice16New.AsCurrency;

     ListPereoc.Add(P);
    end;
   quOstatok.Next;
  end;
 quOstatok.Close;
{ case ACol of
  0:quOstatok.MacroByName('_order').AsString:='Tovar.TovarNo';
  1:quOstatok.MacroByName('_order').AsString:='Company.CompanyName,Tovar.NameTovar';
  2:quOstatok.MacroByName('_order').AsString:='Tovar.NameTovar,Company.CompanyName';
 end;
 }
 if Field.DisplayName = 'TovarNo' then
   quOstatok.MacroByName('_order').AsString:='Tovar.TovarNo';
 if Field.DisplayName =  'CompanyName' then
   quOstatok.MacroByName('_order').AsString:='Company.CompanyName,Tovar.NameTovar';
 if Field.DisplayName =  'NameTovar' then
   quOstatok.MacroByName('_order').AsString:='Tovar.NameTovar,Company.CompanyName';

 quOstatok.Open;
 quOstatok.Locate('TovarNo',TovarNo,[]);
 for i:=0 to ListPereoc.Count-1 do
  begin
   if quOstatok.Locate('TovarNo',PSavePereoc(ListPereoc.Items[i])^.TovarNo,[]) then
    begin
     quOstatok.Edit;
     quOstatokPrice0New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price0;
     quOstatokPrice1New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price1;
     quOstatokPrice2New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price2;
     quOstatokPrice3New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price3;
     quOstatokPrice4New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price4;
     quOstatokPrice5New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price5;
     quOstatokPrice6New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price6;
     quOstatokPrice7New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price7;
     quOstatokPrice8New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price8;
     quOstatokPrice9New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price9;
     quOstatokPrice10New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price10;
     quOstatokPrice11New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price11;
     quOstatokPrice12New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price12;
     quOstatokPrice13New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price13;
     quOstatokPrice14New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price14;
     quOstatokPrice15New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price15;
     quOstatokPrice16New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.Price16;

     quOstatokSurPrice0New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice0;
     quOstatokSurPrice1New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice1;
     quOstatokSurPrice2New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice2;
     quOstatokSurPrice3New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice3;
     quOstatokSurPrice4New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice4;
     quOstatokSurPrice5New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice5;
     quOstatokSurPrice6New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice6;
     quOstatokSurPrice7New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice7;
     quOstatokSurPrice8New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice8;
     quOstatokSurPrice9New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice9;
     quOstatokSurPrice10New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice10;
     quOstatokSurPrice11New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice11;
     quOstatokSurPrice12New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice12;
     quOstatokSurPrice13New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice13;
     quOstatokSurPrice14New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice14;
     quOstatokSurPrice15New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice15;
     quOstatokSurPrice16New.AsFloat:=PSavePereoc(ListPereoc.Items[i])^.SurPrice16;

     quOstatok.Post;
    end;
  end;
 finally
 for i:=0 to ListPereoc.Count-1 do
  FreeMem(PSavePereoc(ListPereoc.Items[i]));
 ListPereoc.Free;
 quOstatok.EnableControls;
 end;
 Screen.Cursor:=crDefault;
end;

procedure TfmPereocenka.RxDBGrid1CheckButton(Sender: TObject;
  ACol: Integer; Field: TField; var Enabled: Boolean);
begin
 if ACol in [0,1,2] then
  Enabled:=True
 else
  Enabled:=False;
end;

procedure TfmPereocenka.quOstatokPercent0Change(Sender: TField);
var
 p:integer;
 ColnNo:string;
begin
 p:=Pos('Percent',Sender.FieldName);
 if p>0 then
  begin
   ColnNo:=Copy(Sender.FieldName,p+Length('Percent'),255);
   quOstatok.FieldByName('Price'+ColnNo+'New').AsFloat:=round((quOstatokPrice1New.AsFloat*(1+(Sender.AsFloat/100)))*100)/100;
  end;
end;

procedure TfmPereocenka.acShowSurPriceExecute(Sender: TObject);
begin
 acShowSurPrice.Checked:=not acShowSurPrice.Checked;
end;

end.
