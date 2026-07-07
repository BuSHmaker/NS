unit OstatkiPoKlientu2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ImgList, ActnList, StdCtrls, Mask, ToolEdit, ComCtrls, ToolWin, Grids,
  DBGridEh, ExtCtrls, Db, DBTables, RxQuery, RxMemDS, DBCtrls, Menus,
  DBGrids, frxClass, frxDBSet, rxStrUtils;

type
  TfrmOstatkiPoKlientu2 = class(TForm)
    ActionList1: TActionList;
    AcExec: TAction;
    ImageList1: TImageList;
    AcPrint: TAction;
    AcExit: TAction;
    CoolBar1: TCoolBar;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    ToolBar1: TToolBar;
    DateBegin: TDateTimePicker;
    DateEnd: TDateTimePicker;
    KlientEd: TComboEdit;
    AdresEd: TLabel;
    ToolBar2: TToolBar;
    Label4: TLabel;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    quRashod: TRxQuery;
    quOstatokPost: TRxQuery;
    DBGridEh3: TDBGridEh;
    RxMemoryData1: TRxMemoryData;
    DataSource3: TDataSource;
    ComboBox1: TComboBox;
    RxMemoryData2: TRxMemoryData;
    RxMemoryData2CompanyNo: TIntegerField;
    RxMemoryData2CompanyName: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    acPrint2: TAction;
    RxMemoryData3: TRxMemoryData;
    frxDBDataset1: TfrxDBDataset;
    RxMemoryData3TovarNo: TIntegerField;
    RxMemoryData3TovarName: TStringField;
    RxMemoryData3CompanyName: TStringField;
    RxMemoryData3OstBegin: TCurrencyField;
    RxMemoryData3Rashod: TCurrencyField;
    RxMemoryData3OstEnd: TCurrencyField;
    RxMemoryData3Prodano: TCurrencyField;
    frxReport1: TfrxReport;
    quDates: TQuery;
    quDatesDate: TDateTimeField;
    quDatesTip: TStringField;
    quRashodDateNakl: TDateTimeField;
    quRashodNameTovar: TStringField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodCompanyName: TStringField;
    quRashodTovarNo: TSmallintField;
    quRashodCompanyNo: TSmallintField;
    quOstatokPostKol: TBCDField;
    quOstatokPostDateOst: TDateTimeField;
    quOstatokPostTovarNo: TSmallintField;
    quOstatokPostCompanyNo: TSmallintField;
    quOstatokPostNameTovar: TStringField;
    quOstatokPostCompanyName: TStringField;
    quOstatokPostPriceOut: TBCDField;
    ToolButton4: TToolButton;
    AcNeWOstatok: TAction;
    procedure KlientEdButtonClick(Sender: TObject);
    procedure AcExecExecute(Sender: TObject);
    procedure AcExitExecute(Sender: TObject);
    procedure AcPrintExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure RxMemoryData1FilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure ComboBox1Change(Sender: TObject);
    procedure acPrint2Execute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure AcNeWOstatokExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOstatkiPoKlientu2: TfrmOstatkiPoKlientu2;
  BrendEd: Array of Integer;
  d1,d2:string[20];
  Procedure OstPoKlientu2;
implementation

uses PostForRashod0, Company0, data, NewOstatokPoKlientu2,
  PrintUniversalUnit;

{$R *.DFM}
Procedure OstPoKlientu2;
VAR
 Year,Month,Day:word;
Begin
 frmOstatkiPoKlientu2:=TfrmOstatkiPoKlientu2.Create(Application);
 try
 with frmOstatkiPoKlientu2 do
  Begin
   DecodeDate(Date(),Year,Month,Day);
   DateBegin.Date:=EncodeDate(Year,Month,1);
   DateEnd.date:=Date();
   ShowModal;
  end;
 finally
 frmOstatkiPoKlientu2.Close;
 end;
end;

procedure TfrmOstatkiPoKlientu2.KlientEdButtonClick(Sender: TObject);
Var post:TRetPostForRashod;
begin
 post:=PostForRashod(0);
 if post.PostNo<>0 then
 Begin
  KlientEd.Tag:=Post.PostNo;
  KlientEd.Text:=Post.NamePost;
  AdresEd.Tag:=Post.AddressNo;
  AdresEd.Caption:=Post.Address;
 end
end;

procedure TfrmOstatkiPoKlientu2.AcExecExecute(Sender: TObject);
var
  i:integer;
begin
Try
 RxMemoryData1.DisableControls;
 RxMemoryData1.Filtered:=false;
 DBGridEh3.FrozenCols:=0;
 DateBegin.Time:=0;
 DateEnd.Time:=EncodeTime(23,59,59,99);
 quRashod.Close;
 quRashod.ParamByName('PostNo').AsInteger:=KlientEd.Tag;
 quRashod.ParamByName('AddressNo').AsInteger:=AdresEd.Tag;
 quRashod.ParamByName('DateBegin').AsDate:=DateBegin.Date;
 quRashod.ParamByName('DateEnd').AsDate:=DateEnd.Date;
 quRashod.Open;

 quOstatokPost.Close;
 quOstatokPost.ParamByName('PostNo').AsInteger:=KlientEd.Tag;
 quOstatokPost.ParamByName('AddressNo').AsInteger:=AdresEd.Tag;
 quOstatokPost.ParamByName('DateBegin').AsDate:=DateBegin.Date;
 quOstatokPost.ParamByName('DateEnd').AsDate:=DateEnd.Date;
 quOstatokPost.Open;

 RxMemoryData1.Close;
 RxMemoryData1.FieldDefs.Clear;
 RxMemoryData1.FieldDefs.Add('TovarNo',ftInteger,0,True);
 RxMemoryData1.FieldDefs.Add('NameTovar',ftString,50,True);
 RxMemoryData1.FieldDefs.Add('CompanyNo',ftInteger,0,True);
 RxMemoryData1.FieldDefs.Add('CompanyName',ftString,20,True);
 RxMemoryData1.FieldDefs.Add('PriceOut',ftCurrency);
 //Добавление полей с расходом и остатками

 quDates.Close;
 quDates.ParamByName('PostNo').AsInteger:=KlientEd.Tag;
 quDates.ParamByName('AddressNo').AsInteger:=AdresEd.Tag;
 quDates.ParamByName('DateBegin').AsDate:=DateBegin.Date;
 quDates.ParamByName('DateEnd').AsDate:=DateEnd.Date;
 quDates.Open;
 while not quDates.Eof do
  begin
   if quDatesTip.AsString='R' then
    RxMemoryData1.FieldDefs.Add('Ras_'+quDatesDate.AsString,ftCurrency,0,false);
   if quDatesTip.AsString='O' then
    RxMemoryData1.FieldDefs.Add('Ost_'+FormatDateTime('dd.mm.yy hh:nn',quDatesDate.AsDateTime),ftCurrency,0,false);
   quDates.Next;
  end;
 quDates.Close;

 RxMemoryData1.Open;
 quRashod.First;
 while not(quRashod.Eof) do
  begin
  if not(RxMemoryData1.Locate('TovarNo',quRashodTovarNo.AsInteger,[])) then
   RxMemoryData1.Append
  else
   RxMemoryData1.Edit;

   RxMemoryData1.FieldByName('TovarNo').AsInteger:=quRashodTovarNo.AsInteger;
   RxMemoryData1.FieldByName('NameTovar').AsString:=quRashodNameTovar.AsString;
   RxMemoryData1.FieldByName('CompanyNo').AsInteger:=quRashodCompanyNo.AsInteger;
   RxMemoryData1.FieldByName('CompanyName').AsString:=quRashodCompanyName.AsString;
   RxMemoryData1.FieldByName('PriceOut').AsCurrency:=quRashodPriceOut.AsCurrency;
   RxMemoryData1.FieldByName('Ras_'+quRashodDateNakl.AsString).AsCurrency:=quRashodKol.AsCurrency;
   RxMemoryData1.Post;
   quRashod.Next;
  end; //While

 quOstatokPost.First;
 while not(quOstatokPost.Eof) do
 begin
  if not(RxMemoryData1.Locate('TovarNo',quOstatokPostTovarNo.AsInteger,[])) then
  Begin
   RxMemoryData1.Append;
   RxMemoryData1.FieldByName('PriceOut').AsCurrency:=quOstatokPostPriceOut.AsCurrency;
  end
  else
   RxMemoryData1.Edit;
  RxMemoryData1.FieldByName('TovarNo').AsInteger:=quOstatokPostTovarNo.AsInteger;
  RxMemoryData1.FieldByName('NameTovar').AsString:=quOstatokPostNameTovar.AsString;
  RxMemoryData1.FieldByName('CompanyNo').AsInteger:=quOstatokPostCompanyNo.AsInteger;
  RxMemoryData1.FieldByName('CompanyName').AsString:=quOstatokPostCompanyName.AsString;
  RxMemoryData1.FieldByName('Ost_'+FormatDateTime('dd.mm.yy hh:nn',quOstatokPostDateOst.AsDateTime)).AsCurrency:=quOstatokPostKol.AsCurrency;
  RxMemoryData1.Post;
  quOstatokPost.Next;
 end; //While

 RxMemoryData1.FieldByName('TovarNo').DisplayLabel:='Код';
 RxMemoryData1.FieldByName('TovarNo').DisplayWidth:=5;
 RxMemoryData1.FieldByName('NameTovar').DisplayLabel:='Наименование';
 RxMemoryData1.FieldByName('NameTovar').DisplayWidth:=25;
 RxMemoryData1.FieldByName('CompanyName').DisplayLabel:='Бренд';
 RxMemoryData1.FieldByName('CompanyName').DisplayWidth:=10;
 RxMemoryData1.FieldByName('CompanyNo').Visible:=false;
 RxMemoryData1.FieldByName('PriceOut').Visible:=false;
 for I:=5 to RxMemoryData1.FieldCount-1 do
 Begin
  if pos('Ras_',RxMemoryData1.Fields[i].FieldName)=1 then
   RxMemoryData1.Fields[i].DisplayLabel:=copy(RxMemoryData1.Fields[i].FieldName,5,10)+'|Расход';
  if pos('Ost_',RxMemoryData1.Fields[i].FieldName)=1 then
   RxMemoryData1.Fields[i].DisplayLabel:=copy(RxMemoryData1.Fields[i].FieldName,5,20)+'|Остаток';
  TCurrencyField(RxMemoryData1.Fields[i]).DisplayFormat:='0.00';
 end;
 if not(RxMemoryData1.IsEmpty) then DBGridEh3.FrozenCols:=3;

 RxMemoryData1.First;
 ComboBox1.Items.Clear;
 RxMemoryData2.Close;
 RxMemoryData2.Open;
 ComboBox1.Items.Add('0·Все...');
 While not(RxMemoryData1.Eof) do
 Begin
  if not(RxMemoryData2.Locate('CompanyNo',RxMemoryData1.fieldByName('CompanyNo').AsInteger,[])) then
  Begin
   RxMemoryData2.Append;
   RxMemoryData2CompanyName.asstring:=RxMemoryData1.fieldByName('CompanyName').AsString;
   RxMemoryData2CompanyNo.AsInteger:=RxMemoryData1.fieldByName('CompanyNo').AsInteger;
   RxMemoryData2.Post;
   ComboBox1.Items.Add(RxMemoryData1.fieldByName('CompanyNo').AsString+'·'+RxMemoryData1.fieldByName('CompanyName').AsString);
  end;
  RxMemoryData1.Next;
 end;
 ComboBox1.ItemIndex:=0;
 ComboBox1.Tag:=0;
Finally
 RxMemoryData1.EnableControls;
 RxMemoryData1.Filtered:=true;
End
end;

procedure TfrmOstatkiPoKlientu2.AcExitExecute(Sender: TObject);
begin
frmOstatkiPoKlientu2.Close;
end;

procedure TfrmOstatkiPoKlientu2.AcPrintExecute(Sender: TObject);
begin
// Print
PrintToFr3(DBGridEh3,'Остатки по клиенту','');
end;

procedure TfrmOstatkiPoKlientu2.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 ComboBox1.Enabled:=Not(quRashod.IsEmpty);
 AcPrint.Enabled:=Not(RxMemoryData1.IsEmpty);
 AcExec.Enabled:=KlientEd.Tag<>0;
end;

procedure TfrmOstatkiPoKlientu2.RxMemoryData1FilterRecord(
  DataSet: TDataSet; var Accept: Boolean);
begin
 if ComboBox1.Tag<>0 then
 Accept:=(RxMemoryData1.fieldByName('CompanyNo').AsInteger=ComboBox1.Tag)
 Else Accept:=true;
end;

procedure TfrmOstatkiPoKlientu2.ComboBox1Change(Sender: TObject);
begin
 ComboBox1.Tag:=strtoInt(copy(ComboBox1.Text,1,pos('·',ComboBox1.Text)-1));
 RxMemoryData1.Filtered:=true;
 RxMemoryData1.First;
end;

procedure TfrmOstatkiPoKlientu2.acPrint2Execute(Sender: TObject);
var
  I,k: Integer;
  OstEnd, OstBegin, Rashod:Currency;
begin
 try
  RxMemoryData1.DisableControls;
  RxMemoryData1.First;
  RxMemoryData3.Close;
  RxMemoryData3.Open;
  while Not(RxMemoryData1.Eof) do
  begin
   OstBegin:=0;
   OstEnd:=0;
   Rashod:=0;
   k:=0;
   i:=RxMemoryData1.FieldCount - 1;
   while (i>4) do
   begin
    if pos('Ost_',RxMemoryData1.Fields[i].FieldName)=1 then
    Begin
     if k=0 then
     Begin
      if RxMemoryData1.Fields[i].IsNull then
       OstEnd:=0
      else
       OstEnd:=RxMemoryData1.Fields[i].Value*RxMemoryData1.fieldByName('PriceOut').AsCurrency;
      k:=1;
      d1:=copy(RxMemoryData1.Fields[i].FieldName,5,10);
     end
    End;
    if (k=1) and (i=5)then
    Begin
     if pos('Ost_',RxMemoryData1.Fields[i].FieldName)=1 then
      if RxMemoryData1.Fields[i].IsNull then
       OstBegin:=0
      else
       OstBegin:=RxMemoryData1.Fields[i].Value*RxMemoryData1.fieldByName('PriceOut').AsCurrency
     else
      OstBegin:=0;
     RxMemoryData3.Append;
     RxMemoryData3CompanyName.AsString:=RxMemoryData1.fieldByName('CompanyName').AsString;
     RxMemoryData3TovarName.AsString:=RxMemoryData1.fieldByName('NameTovar').AsString;
     RxMemoryData3OstBegin.AsCurrency:=OstBegin;
     RxMemoryData3OstEnd.AsCurrency:=OstEnd;
     RxMemoryData3Rashod.AsCurrency:=Rashod;
     RxMemoryData3Prodano.AsCurrency:=OstBegin+Rashod-OstEnd;
     RxMemoryData3.Post;
     k:=2;
     d2:=copy(RxMemoryData1.Fields[i].FieldName,5,10);
    end;
    if pos('Ras_',RxMemoryData1.Fields[i].FieldName)=1 then
    Begin
     if k=1 then
     Begin
      if Not(RxMemoryData1.Fields[i].IsNull) then
       Rashod:=Rashod+RxMemoryData1.Fields[i].Value*RxMemoryData1.fieldByName('PriceOut').AsCurrency;
     end;
    end;
    i:=i-1;
   end;    // for
    RxMemoryData1.Next;
  end;    // while
  if RxMemoryData3.IsEmpty then
   ShowMessage('Отчёт пуст. В интервале нет двух дат остатков.')
  else
  Begin
   RxMemoryData3.SortOnFields('CompanyName;TovarName');
   frxReport1.LoadFromFile(PathFR3+'OstatkiPoKlientu2.fr3');
   frxReport1.ShowReport(true);
  end;
 Finally // wrap up
  RxMemoryData1.EnableControls;
 end;    // try/finally

end;

procedure TfrmOstatkiPoKlientu2.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
if VarName='PERIOD' then
   Value:='с '+D2+' по '+D1;
end;

procedure TfrmOstatkiPoKlientu2.AcNeWOstatokExecute(Sender: TObject);
begin
//
 NewOstatkiPoKlientu(KlientEd.Tag,AdresEd.Tag,KlientEd.text,AdresEd.Caption);
end;

end.
