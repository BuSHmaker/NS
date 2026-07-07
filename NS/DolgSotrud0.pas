unit DolgSotrud0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ToolEdit, ExtCtrls, Grids, DBGridEh, DB,
  DBTables, RxQuery, frxClass, frxDBSet, ActnList, ComCtrls, ToolWin, Menus;

type
  TfmDolgSotrud0 = class(TForm)
    DBGridEh1: TDBGridEh;
    dsSelectInGrid: TDataSource;
    QSelectInGrid: TRxQuery;
    QSelectInGridNom: TIntegerField;
    QSelectInGridSumma: TBCDField;
    QSelectInGridSummaDolg: TBCDField;
    QSelectInGridDateNakl: TDateTimeField;
    QSelectInGridBuh: TSmallintField;
    QSelectInGridDateOpl: TDateTimeField;
    QSelectInGridName: TStringField;
    QSelectInGridBuhName: TStringField;
    QSelectInGridServiceName: TStringField;
    QSelectInGridAsk: TBooleanField;
    QSelectInGridSummaBonus: TBCDField;
    QSelectInGridSummaSurPrice: TBCDField;
    QSelectInGridAddressNo: TSmallintField;
    QSelectInGridDelta: TStringField;
    QSelectInGridGroupByName: TStringField;
    QSelectInGridSummaTara: TBCDField;
    QSelectInGridNaklNo: TIntegerField;
    QSelectInGridSummaSaleTara: TBCDField;
    QSelectInGridSummaRetTara: TBCDField;
    QSelectInGridSummaAll: TCurrencyField;
    QSumPivo: TRxQuery;
    QSumPivoNaklNo: TIntegerField;
    QSumPivoSumma: TBCDField;
    QSelectInGridSummaPivo: TCurrencyField;
    frxDBDolgSotrudNew: TfrxDBDataset;
    QSelectInGridCountKegDolg: TCurrencyField;
    QSelectInGridSummaTaraCalc: TCurrencyField;
    QSelectInGridIsVodka: TIntegerField;
    ActionList1: TActionList;
    acRun: TAction;
    acSetup: TAction;
    acPrint: TAction;
    acExit: TAction;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    CEdit: TComboEdit;
    acShowNaklR: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    quPrevMonthRashod: TRxQuery;
    quPrevMonthRashodSotrudNo: TSmallintField;
    quPrevMonthRashodSumma: TBCDField;
    quPrevMonthRashodBuh: TSmallintField;
    quSotrud: TRxQuery;
    quSotrudSotrudName: TStringField;
    quTobaco: TRxQuery;
    quTobacoNaklNo: TIntegerField;
    quTobacoSumma: TBCDField;
    quDolgKEG: TRxQuery;
    quDolgKEGNaklNo: TIntegerField;
    quDolgKEGCountKEGDolg: TBCDField;
    frxDBDSotrudNew: TfrxDBDataset;
    PopupMenu2: TPopupMenu;
    N2: TMenuItem;
    N3: TMenuItem;
    frxReport1: TfrxReport;
    QSelectInGridAddress: TStringField;
    procedure CEditButtonClick(Sender: TObject);
    procedure QSelectInGridCalcFields(DataSet: TDataSet);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure acRunExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acSetupExecute(Sender: TObject);
    procedure acShowNaklRExecute(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
  private
     SotrudNo: integer;
     SotrudName: String;
     TradePointNo: integer;
    { Private declarations }
  public
     CompanyNo, RepTitle: String;
     ProcentDolga,SummaPred, SummaDelta, Summa: Currency;
     procedure LoadAgent();
    { Public declarations }
  end;


var
  fmDolgSotrud0: TfmDolgSotrud0;
  procedure DolgSotrud(pSotrudNo: integer; pTradePointNo:integer; pSotrudName: string; pTradePointName: string);
implementation

uses UDolgSotrudOpcii, Sotrud, data, NaklR0,  Otchets0, Otchets3;

{$R *.dfm}

procedure DolgSotrud(pSotrudNo: integer; pTradePointNo:integer; pSotrudName: string; pTradePointName: string);
begin
 fmDolgSotrud0:=TfmDolgSotrud0.Create(Application);
 try
 fmDolgSotrud0.SotrudNo:=pSotrudNo;
 fmDolgSotrud0.TradePointNo := pTradePointNo;
 if fmDolgSotrud0.SotrudNo <> -1 then
  begin
   fmDolgSotrud0.Caption:= 'Долги по '+pSotrudName+'. ТТ: '+pTradePointName;
   fmDolgSotrud0.CEdit.Enabled := false;
   fmDolgSotrud0.acRun.Execute;
  end;

 fmDolgSotrud0.ShowModal;

 finally
 fmDolgSotrud0.Free;
 end;
end;

procedure TfmDolgSotrud0.LoadAgent();
var
 AgentInfo: TRetSotrud;
begin
 SotrudNo:=-1;
 AgentInfo:=EditSotrud(true);
 if (Data.SotrudNoForOrder = 0) or (Data.SotrudNoForOrder =  AgentInfo.SotrudNo) then begin      // для агентов выводить ттолько собственные долги
  SotrudNo:=AgentInfo.SotrudNo;
  SotrudName:=AgentInfo.SotrudName;
  CEdit.Text:=SotrudName;
 end;
end;

procedure TfmDolgSotrud0.CEditButtonClick(Sender: TObject);
begin
 LoadAgent();
end;

procedure TfmDolgSotrud0.QSelectInGridCalcFields(DataSet: TDataSet);
begin
 QSelectInGridSummaAll.AsCurrency:=QSelectInGridSumma.AsCurrency+QSelectInGridSummaSaleTara.AsCurrency;
 If (QSelectInGridSummaBonus.AsFloat>0) and
    (QSelectInGridSummaSurPrice.AsFloat=0) and
    (QSelectInGridBuh.AsInteger=1) Then
      QSelectInGridIsVodka.AsInteger:=1
     else
      QSelectInGridIsVodka.AsInteger:=0;

 QSelectInGridSummaTaraCalc.AsCurrency:=QSelectInGridSummaRetTara.AsCurrency;     
end;

procedure TfmDolgSotrud0.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
 If ACol=0 Then
   begin
    QSelectInGrid.Close;
    QSelectInGrid.MacroByName('_order').AsString:='Nom';
    QSelectInGrid.Open;
   end;
 If ACol=1 Then
   begin
    QSelectInGrid.Close;
    QSelectInGrid.MacroByName('_order').AsString:='NaklR.DateNakl , Post.Name';
    QSelectInGrid.Open;
   end;
 If ACol=2 Then
   begin
    QSelectInGrid.Close;
    QSelectInGrid.MacroByName('_order').AsString:='NaklR.DateOpl';
    QSelectInGrid.Open;
   end;
 If ACol=3 Then
   begin
    QSelectInGrid.Close;
    QSelectInGrid.MacroByName('_order').AsString:='Buh';
    QSelectInGrid.Open;
   end;
 If ACol=4 Then
   begin
    QSelectInGrid.Close;
    QSelectInGrid.MacroByName('_order').AsString:='Post.Name,NaklR.DateNakl';
    QSelectInGrid.Open;
   end;

 If ACol=6 Then
   begin
    QSelectInGrid.Close;
    QSelectInGrid.MacroByName('_order').AsString:='SummaDolg';
    QSelectInGrid.Open;
   end;
 If ACol=7 Then
   begin
    QSelectInGrid.Close;
    QSelectInGrid.MacroByName('_order').AsString:='SummaRetTara';
    QSelectInGrid.Open;
   end;
 If ACol=10 Then
   begin
    QSelectInGrid.Close;
    QSelectInGrid.MacroByName('_order').AsString:='Delta';
    QSelectInGrid.Open;
   end;
 If ACol=11 Then
   begin
    QSelectInGrid.Close;
    QSelectInGrid.MacroByName('_order').AsString:='Address';
    QSelectInGrid.Open;
   end;
end;

procedure TfmDolgSotrud0.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
if VarName='NameAsk' then
  begin
   if QSelectInGridAsk.AsBoolean then
    Value:='?'
   else
    Value:='';
  end;

if VarName='SotrudName' then
  begin
    Value:='';
   Value:=CEdit.Text;
  end;

 if VarName='SumDelta' then
  Value:=SummaDelta;

 if VarName='RepTitle' then
  Value:=RepTitle;
end;

procedure TfmDolgSotrud0.acRunExecute(Sender: TObject);
var
 Year,Month,Day:word;

begin
     QSelectInGrid.DisableControls;
     fmDolgSotrudOpcii:=TfmDolgSotrudOpcii.Create(Application);
    fmDolgSotrudOpcii.BitBtn2.Click;
 If CompanyNo='()' Then
   begin
    CompanyNo:='';
    CompanyNo:='(-1)';
   end;

  QSelectInGrid.Close;
  QSumPivo.Close;

   DecodeDate(Date(),Year,Month,Day);
   quPrevMonthRashod.Close;

   quPrevMonthRashod.ParamByName('DateEnd').AsDate:=EncodeDate(Year,Month,1)-1;
   if Month=1 then
   quPrevMonthRashod.ParamByName('DateBegin').AsDate:=EncodeDate(Year-1,12,1)
   else
   quPrevMonthRashod.ParamByName('DateBegin').AsDate:=EncodeDate(Year,Month-1,1);
   quPrevMonthRashod.Open;

   if quPrevMonthRashod.Locate('SotrudNo',SotrudNo,[]) and (ProcentDolga<>0) then
    SummaPred:=quPrevMonthRashodSumma.AsCurrency*(ProcentDolga/100)
   else
    SummaPred:=0;

   RepTitle:=format('%.2n %% от суммы отгрузки предыдущего месяца %.2n',[ProcentDolga,SummaPred]);

 //QSelectInGrid.Close;
 quSotrud.Close;
 quSotrud.ParamByName('SotrudNo').AsInteger:=SotrudNo;
 quSotrud.Open;
 QSumPivo.Close;
 QSelectInGrid.ParamByName('SotrudNo').Value:=SotrudNo;
 if TradePointNo = -1 then
  QSelectInGrid.MacroByName('_where').AsString:= '0=0'
 else
  QSelectInGrid.MacroByName('_where').AsString:= ' Addresspost.TradePointNo ='+IntToStr(TradePointNo);

 QSumPivo.ParamByName('SotrudNo').Value:=SotrudNo;
 QSumPivo.MacroByName('CompanyNo').AsString:=CompanyNo;
 QSumPivo.Open;
 quTobaco.Close;
 quTobaco.ParamByName('SotrudNo').AsInteger:=SotrudNo;
 quTobaco.Open;
 quDolgKEG.Close;
 quDolgKEG.ParamByName('SotrudNo').AsInteger:=SotrudNo;
 quDolgKEG.Open;
 while not quDolgKEG.Eof do  quDolgKEG.Next;
  // QSelectInGrid.ParamByName('SotrudNo').AsInteger:=SotrudNo;
   QSelectInGrid.Open;
 SummaDelta:=0;
   while not QSelectInGrid.Eof do
    begin
     if Pos('(',QSelectInGridDelta.AsString)<>0 then
      SummaDelta:=SummaDelta+QSelectInGridSummaDolg.AsCurrency;
     QSelectInGrid.Next;
    end;
 QSelectInGrid.First;
 QSelectInGrid.EnableControls;
 quPrevMonthRashod.Close;

 
end;

procedure TfmDolgSotrud0.acExitExecute(Sender: TObject);
begin
 fmDolgSotrud0.Close;
end;

procedure TfmDolgSotrud0.acSetupExecute(Sender: TObject);
begin
   fmDolgSotrudOpcii:=TfmDolgSotrudOpcii.Create(Application);
   try
   fmDolgSotrudOpcii.ShowModal;
   finally
   fmDolgSotrudOpcii.Free;
   end;
end;

procedure TfmDolgSotrud0.acShowNaklRExecute(Sender: TObject);
begin
// EditNaklREx(QSelectInGridNaklNo.AsInteger);
end;

procedure TfmDolgSotrud0.N2Click(Sender: TObject);
begin
    ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'SotrudDolgNew.fr3',true);
   frxReport1.ShowReport;

end;

procedure TfmDolgSotrud0.N3Click(Sender: TObject);
begin
    ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'SotrudDolgNewAddress.fr3',true);
   frxReport1.ShowReport;

end;

end.
