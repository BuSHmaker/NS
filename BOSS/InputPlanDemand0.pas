unit InputPlanDemand0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, DB, DBTables, ActnList, ToolWin, cxGraphics,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCheckComboBox, cxCheckBox, cxButtonEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, frxClass, frxDBSet, DateUtils, Menus, IUtils,
  StdCtrls, RXSpin, cxGridBandedTableView, cxGridDBBandedTableView;

type
  TfmInputPlanDemand = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acExecute: TAction;
    acPrint: TAction;
    acExit: TAction;
    ToolButton3: TToolButton;
    spInputPlanDemand: TStoredProc;
    chCBPoints: TcxCheckComboBox;
    quPoints: TQuery;
    quPointsPointNo: TSmallintField;
    quPointsPointName: TStringField;
    chCBVidNaklP: TcxCheckComboBox;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dsInputPlanDemand: TDataSource;
    frxDBInputPlanDemand: TfrxDBDataset;
    cxGrid1DBTableView1: TcxGridDBTableView;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    spInputPlanDemandBarCode: TStringField;
    spInputPlanDemandPriceIn: TBCDField;
    spInputPlanDemandCompanyName: TStringField;
    spInputPlanDemandNameTovar: TStringField;
    spInputPlanDemandLiters: TBCDField;
    spInputPlanDemandPointName: TStringField;
    spInputPlanDemandPointNo: TSmallintField;
    spInputPlanDemandOstKol: TBCDField;
    spInputPlanDemandOstDal: TBCDField;
    spInputPlanDemandOstSum: TBCDField;
    spInputPlanDemandSaleKol: TBCDField;
    spInputPlanDemandSaleDal: TBCDField;
    spInputPlanDemandSaleSum: TBCDField;
    spInputPlanDemandBuyPredKol: TBCDField;
    spInputPlanDemandBuyPredSum: TBCDField;
    spInputPlanDemandBuyPredDal: TBCDField;
    spInputPlanDemandBuyCurKol: TBCDField;
    spInputPlanDemandBuyCurSum: TBCDField;
    spInputPlanDemandBuyCurDal: TBCDField;
    spInputPlanDemandDemandNotPrihKol: TBCDField;
    spInputPlanDemandDemandNotPrihSum: TBCDField;
    spInputPlanDemandDemandNotPrihDal: TBCDField;
    spInputPlanDemandBuyPlanKol: TBCDField;
    spInputPlanDemandBuyPlanSum: TBCDField;
    spInputPlanDemandBuyPlanDal: TBCDField;
    spInputPlanDemandSumBuyPlanKol: TBCDField;
    spInputPlanDemandSumBuyPlanSum: TBCDField;
    spInputPlanDemandSumBuyPlanDal: TBCDField;
    cxGrid1DBTableView1BarCode: TcxGridDBColumn;
    cxGrid1DBTableView1PriceIn: TcxGridDBColumn;
    cxGrid1DBTableView1CompanyName: TcxGridDBColumn;
    cxGrid1DBTableView1NameTovar: TcxGridDBColumn;
    cxGrid1DBTableView1Liters: TcxGridDBColumn;
    cxGrid1DBTableView1PointName: TcxGridDBColumn;
    cxGrid1DBTableView1PointNo: TcxGridDBColumn;
    cxGrid1DBTableView1OstKol: TcxGridDBColumn;
    cxGrid1DBTableView1OstDal: TcxGridDBColumn;
    cxGrid1DBTableView1OstSum: TcxGridDBColumn;
    cxGrid1DBTableView1SaleKol: TcxGridDBColumn;
    cxGrid1DBTableView1SaleDal: TcxGridDBColumn;
    cxGrid1DBTableView1SaleSum: TcxGridDBColumn;
    cxGrid1DBTableView1BuyPredKol: TcxGridDBColumn;
    cxGrid1DBTableView1BuyPredSum: TcxGridDBColumn;
    cxGrid1DBTableView1BuyPredDal: TcxGridDBColumn;
    cxGrid1DBTableView1BuyCurKol: TcxGridDBColumn;
    cxGrid1DBTableView1BuyCurSum: TcxGridDBColumn;
    cxGrid1DBTableView1BuyCurDal: TcxGridDBColumn;
    cxGrid1DBTableView1DemandNotPrihKol: TcxGridDBColumn;
    cxGrid1DBTableView1DemandNotPrihSum: TcxGridDBColumn;
    cxGrid1DBTableView1DemandNotPrihDal: TcxGridDBColumn;
    cxGrid1DBTableView1BuyPlanKol: TcxGridDBColumn;
    cxGrid1DBTableView1BuyPlanSum: TcxGridDBColumn;
    cxGrid1DBTableView1BuyPlanDal: TcxGridDBColumn;
    cxGrid1DBTableView1SumBuyPlanKol: TcxGridDBColumn;
    cxGrid1DBTableView1SumBuyPlanSum: TcxGridDBColumn;
    cxGrid1DBTableView1SumBuyPlanDal: TcxGridDBColumn;
    CoolBar2: TCoolBar;
    ToolBar2: TToolBar;
    chCBVidNaklR: TcxCheckComboBox;
    chCBPost: TcxCheckComboBox;
    cbMonth: TComboBox;
    seYear: TRxSpinEdit;
    Label1: TLabel;
    Label2: TLabel;
    cxGrid1DBBandedTableView1: TcxGridDBBandedTableView;
    cxGrid1DBBandedTableView1CompanyName: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1NameTovar: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1PointName: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1OstKol: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1OstDal: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1OstSum: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1SaleKol: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1SaleDal: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1SaleSum: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1BuyPredKol: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1BuyPredSum: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1BuyPredDal: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1BuyCurKol: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1BuyCurSum: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1BuyCurDal: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1DemandNotPrihKol: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1DemandNotPrihSum: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1DemandNotPrihDal: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1BuyPlanKol: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1BuyPlanSum: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1BuyPlanDal: TcxGridDBBandedColumn;
    spInputPlanDemandPercentExec: TCurrencyField;
    cxGrid1DBBandedTableView1PercentUP: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1PercentExec: TcxGridDBBandedColumn;
    upInputPlanDemand: TUpdateSQL;
    quPlanDemand: TQuery;
    upPlanDemand: TUpdateSQL;
    quPlanDemandPlanNo: TIntegerField;
    quPlanDemandDatePlan: TDateTimeField;
    quPlanDemandCompanyName: TStringField;
    quPlanDemandPointNo: TSmallintField;
    quPlanDemandPlanKol: TBCDField;
    quPlanDemandPlanDal: TBCDField;
    quPlanDemandPlanSum: TBCDField;
    quPlanDemandDetail: TQuery;
    upPlanDemandDetail: TUpdateSQL;
    quPlanDemandDetailPlanNo: TIntegerField;
    quPlanDemandDetailBarCode: TStringField;
    quPlanDemandDetailPlanKol: TBCDField;
    quPlanDemandDetailPlanDal: TBCDField;
    quPlanDemandDetailPlanSum: TBCDField;
    spInputPlanDemandPercentUp: TBCDField;
    frxReport1: TfrxReport;
    procedure acExecuteExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acExitExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure chCBPointsKeyPress(Sender: TObject; var Key: Char);
    procedure spInputPlanDemandCalcFields(DataSet: TDataSet);
    procedure AcActSverkiExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure spInputPlanDemandBuyPlanKolChange(Sender: TField);
    procedure spInputPlanDemandBuyPlanSumChange(Sender: TField);
    procedure spInputPlanDemandBuyPlanDalChange(Sender: TField);
    procedure spInputPlanDemandBeforePost(DataSet: TDataSet);
    procedure quPlanDemandBeforePost(DataSet: TDataSet);
    procedure quPlanDemandDetailBeforePost(DataSet: TDataSet);
    procedure quPlanDemandDetailBeforeDelete(DataSet: TDataSet);
    procedure spInputPlanDemandPercentUpChange(Sender: TField);
  private
     ChanceFlag : Boolean;
    { Private declarations }
    procedure SetDatePlan;
    function  GetDatePlan : TDate;
    function  GetPlanNo : integer;
  public
    { Public declarations }
    qcPoints, qcVidNaklR, qcVidNaklP , qcPost : TDBCheckComboBox;

  end;

var
  fmInputPlanDemand: TfmInputPlanDemand;
  procedure InputPlanDemand;
implementation

uses Data0, Otchets0;

{$R *.dfm}

procedure InputPlanDemand;
var i:byte;
Begin
 try
  fmInputPlanDemand:=TfmInputPlanDemand.Create(Application);
  With  fmInputPlanDemand do
  Begin
   ShowModal;
  end;
 finally
  fmInputPlanDemand.Free;
 end;
end;

procedure TfmInputPlanDemand.acExecuteExecute(Sender: TObject);
Var i:integer;
    s:string;
begin
 spInputPlanDemand.Close;
 spInputPlanDemand.ParamByName('@DatePlan').AsDate:=GetDatePlan;
 spInputPlanDemand.ParamByName('@Points').AsString:=qcPoints.GetMarkResult;
 spInputPlanDemand.ParamByName('@VidNaklR').AsString:=qcVidNaklR.GetMarkResult;
 spInputPlanDemand.ParamByName('@VidNaklP').AsString:=qcVidNaklP.GetMarkResult;
 spInputPlanDemand.ParamByName('@OKPOs').AsString:=qcPost.GetMarkResult;
 spInputPlanDemand.Open;
end;

procedure TfmInputPlanDemand.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
AcExecute.Enabled:=(chCBVidNaklP.Text<>'Не выбрано') and
                   (chCBPoints.Text<>'Не выбрано') and
                   (chCBVidNaklR.Text<>'Не выбрано');
AcPrint.Enabled:=spInputPlanDemand.Active;
end;

procedure TfmInputPlanDemand.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmInputPlanDemand.acPrintExecute(Sender: TObject);
begin
//
frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'InputPlanDemand0.fr3');
frxReport1.ShowReport(true);
end;

procedure TfmInputPlanDemand.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
if VarName='RepTitle' then
Value:= 'Анализ бюджета закупок за '+cbMonth.Text+' '+ IntToStr(seYear.AsInteger) + ' г.';

if VarName='VidNaklRs' then Value:= chCBVidNaklR.Text;

if VarName='VidNaklPs' then Value:= chCBVidNaklP.Text;

if VarName='Points' then  Value:= chCBPoints.Text;

if VarName='Posts' then  Value:= chCBPost.Text;

end;

procedure TfmInputPlanDemand.chCBPointsKeyPress(Sender: TObject; var Key: Char);
Var i:integer;
begin
 if key='-' then
 Begin
  For i:=0 to (Sender as TcxCheckComboBox).Properties.Items.Count-1 do
  Begin
   (Sender as TcxCheckComboBox).States[i]:=cbsUnchecked;
  End;
  if (Sender as TcxCheckComboBox).DroppedDown then
  Begin
   (Sender as TcxCheckComboBox).DroppedDown:=false;
   (Sender as TcxCheckComboBox).DroppedDown:=true;
  end;
 end;

 if key='+' then
 Begin
  For i:=0 to (Sender as TcxCheckComboBox).Properties.Items.Count-1 do
  Begin
   (Sender as TcxCheckComboBox).States[i]:=cbsChecked;
  End;
  if (Sender as TcxCheckComboBox).DroppedDown then
  Begin
   (Sender as TcxCheckComboBox).DroppedDown:=false;
   (Sender as TcxCheckComboBox).DroppedDown:=true;
  end;
 end;
end;

procedure TfmInputPlanDemand.spInputPlanDemandCalcFields(DataSet: TDataSet);
begin
  if spInputPlanDemandBuyPlanSum.AsCurrency <> 0 then
  spInputPlanDemandPercentExec.AsCurrency := 100 * spInputPlanDemandBuyCurSum.AsCurrency/spInputPlanDemandBuyPlanSum.AsCurrency;
end;

procedure TfmInputPlanDemand.AcActSverkiExecute(Sender: TObject);
begin
//
 { ActSverki(spOborot361OKPO.AsString);         }
end;


procedure TfmInputPlanDemand.FormCreate(Sender: TObject);
begin
  ChanceFlag := True;
  qcPoints   := TDBCheckComboBox.Create(chCBPoints,TDataSet(quPoints),'PointNo','PointName',1, True);
  qcVidNaklR := TDBCheckComboBox.Create(chCBVidNaklR,TDataSet(dmDataModule.quVidNaklR),'VidNaklNo','VidNaklName',1, True);
  qcVidNaklP := TDBCheckComboBox.Create(chCBVidNaklP,TDataSet(dmDataModule.quVidNaklP),'VidNaklNo','VidNaklName',1, True);
  with dmDataModule do
   begin
    spSelectPost.Close;
    spSelectPost.ParamByName('@Points').AsString := qcPoints.GetMarkResult;
    spSelectPost.ParamByName('@Tips').AsString := '(1)';
    spSelectPost.ParamByName('@Order').AsString :=' #Tmp.Name ';
   end;
  qcPost := TDBCheckComboBox.Create(chCBPost,TDataSet(dmDataModule.spSelectPost),'OKPO','Name',2, False);
  SetDatePlan;
end;

procedure TfmInputPlanDemand.SetDatePlan;
Var  Year, Month, Day: Word;
begin
   DecodeDate(GetDateFromSQL, Year, Month, Day);
   cbMonth.ItemIndex := Month-1;
   seYear.Value := Year;
end;

function TfmInputPlanDemand.GetDatePlan: TDate;
begin
  Result := EncodeDate(seYear.AsInteger, cbMonth.ItemIndex +1, 1);
end;

procedure TfmInputPlanDemand.spInputPlanDemandBuyPlanKolChange(
  Sender: TField);
begin
if ChanceFlag then
 begin
   ChanceFlag := False;
   spInputPlanDemandBuyPlanSum.AsCurrency :=  spInputPlanDemandPriceIn.AsCurrency *
                                              spInputPlanDemandBuyPlanKol.AsCurrency;
   spInputPlanDemandBuyPlanDal.AsCurrency :=  spInputPlanDemandLiters.AsCurrency *
                                              spInputPlanDemandBuyPlanKol.AsCurrency/10;
   if spInputPlanDemandBuyPredSum.AsCurrency <> 0 then
      spInputPlanDemandPercentUP.AsCurrency := 100 * spInputPlanDemandBuyPlanSum.AsCurrency /spInputPlanDemandBuyPredSum.AsCurrency
      else spInputPlanDemandPercentUP.AsCurrency := 0;
   ChanceFlag := True;
 end;
end;

procedure TfmInputPlanDemand.spInputPlanDemandBuyPlanSumChange(
  Sender: TField);
begin
if ChanceFlag then
 begin
   ChanceFlag := False;
   if spInputPlanDemandPriceIn.AsCurrency <> 0 then
     begin
      spInputPlanDemandBuyPlanKol.AsCurrency :=  spInputPlanDemandBuyPlanSum.AsCurrency /
                                                 spInputPlanDemandPriceIn.AsCurrency;
      spInputPlanDemandBuyPlanDal.AsCurrency :=  spInputPlanDemandLiters.AsCurrency *
                                                 spInputPlanDemandBuyPlanKol.AsCurrency/10;
      if spInputPlanDemandBuyPredSum.AsCurrency <> 0 then
         spInputPlanDemandPercentUP.AsCurrency := 100 * spInputPlanDemandBuyPlanSum.AsCurrency /spInputPlanDemandBuyPredSum.AsCurrency
         else spInputPlanDemandPercentUP.AsCurrency := 0;
     end;
   ChanceFlag := True;
 end;
end;

procedure TfmInputPlanDemand.spInputPlanDemandBuyPlanDalChange(
  Sender: TField);
begin
if ChanceFlag then
 begin
   ChanceFlag := False;
   if spInputPlanDemandLiters.AsCurrency <> 0 then
     begin
      spInputPlanDemandBuyPlanKol.AsCurrency :=  10 * spInputPlanDemandBuyPlanDal.AsCurrency /
                                                 spInputPlanDemandLiters.AsCurrency;
      spInputPlanDemandBuyPlanSum.AsCurrency :=  spInputPlanDemandPriceIn.AsCurrency *
                                                 spInputPlanDemandBuyPlanKol.AsCurrency;
      if spInputPlanDemandBuyPredSum.AsCurrency <> 0 then
         spInputPlanDemandPercentUP.AsCurrency := 100 * spInputPlanDemandBuyPlanSum.AsCurrency /spInputPlanDemandBuyPredSum.AsCurrency
         else spInputPlanDemandPercentUP.AsCurrency := 0;
     end;
   ChanceFlag := True;
 end;

end;

procedure TfmInputPlanDemand.spInputPlanDemandBeforePost(DataSet: TDataSet);
  var PlanNo : integer;
begin
  quPlanDemandDetail.Close;
  PlanNo := GetPlanNo;
  quPlanDemandDetail.ParamByName('PlanNo').AsInteger :=PlanNo;
  quPlanDemandDetail.ParamByName('BarCode').AsString :=spInputPlanDemandBarCode.AsString;
  quPlanDemandDetail.Open;
  if (spInputPlanDemandBuyPlanKol.AsCurrency <> 0) or
     (spInputPlanDemandBuyPredDal.AsCurrency <> 0) or
     (spInputPlanDemandBuyPlanSum.AsCurrency <> 0 )  then
  begin
   if quPlanDemandDetail.RecordCount = 0 then quPlanDemandDetail.Append
                                         else quPlanDemandDetail.Edit;
    quPlanDemandDetailPlanNo.AsInteger := PlanNo;
    quPlanDemandDetailBarCode.AsString := spInputPlanDemandBarCode.AsString;
    quPlanDemandDetailPlanKol.AsCurrency := spInputPlanDemandBuyPlanKol.AsCurrency;
    quPlanDemandDetailPlanDal.AsCurrency := spInputPlanDemandBuyPlanDal.AsCurrency;
    quPlanDemandDetailPlanSum.AsCurrency := spInputPlanDemandBuyPlanSum.AsCurrency;
   quPlanDemandDetail.Post;
  end else if quPlanDemandDetail.RecordCount > 0 then quPlanDemandDetail.Delete;
end;

procedure TfmInputPlanDemand.quPlanDemandBeforePost(DataSet: TDataSet);
begin
 if quPlanDemand.State = dsInsert then
    begin
      quPlanDemandPlanNo.AsInteger := AutoIncrement(dmDataModule.quWork, 'PlanNo', 'PlanDemand');
      upPlanDemand.Apply(ukInsert);
    end
     else upPlanDemand.Apply(ukModify);
end;

function TfmInputPlanDemand.GetPlanNo: integer;
begin
   quPlanDemand.Close;
   quPlanDemand.ParamByName('PointNo').AsInteger := spInputPlanDemandPointNo.AsInteger;
   quPlanDemand.ParamByName('DatePlan').AsDate := GetDatePlan;
   quPlanDemand.ParamByName('CompanyName').AsString := spInputPlanDemandCompanyName.AsString;
   quPlanDemand.Open;
   if quPlanDemand.RecordCount > 0 then
     Result := quPlanDemandPlanNo.AsInteger
     else
     begin
      quPlanDemand.Append;
      quPlanDemandDatePlan.AsDateTime := GetDatePlan;
      quPlanDemandCompanyName.AsString := spInputPlanDemandCompanyName.AsString;
      quPlanDemandPointNo.AsInteger := spInputPlanDemandPointNo.AsInteger;
      quPlanDemand.Post;
      Result := quPlanDemandPlanNo.AsInteger;
     end;
end;

procedure TfmInputPlanDemand.quPlanDemandDetailBeforePost(
  DataSet: TDataSet);
begin
 if quPlanDemandDetail.State = dsInsert then upPlanDemandDetail.Apply(ukInsert)
                                        else upPlanDemandDetail.Apply(ukModify);
end;

procedure TfmInputPlanDemand.quPlanDemandDetailBeforeDelete(
  DataSet: TDataSet);
begin
   upPlanDemandDetail.Apply(ukDelete);
end;

procedure TfmInputPlanDemand.spInputPlanDemandPercentUpChange(
  Sender: TField);
begin
if ChanceFlag then
 begin
   ChanceFlag := False;
   if spInputPlanDemandPriceIn.AsCurrency <> 0 then
     begin
      spInputPlanDemandBuyPlanSum.AsCurrency := spInputPlanDemandPercentUP.AsCurrency * spInputPlanDemandBuyPredSum.AsCurrency/100;
      spInputPlanDemandBuyPlanKol.AsCurrency :=  spInputPlanDemandBuyPlanSum.AsCurrency /
                                                 spInputPlanDemandPriceIn.AsCurrency;
      spInputPlanDemandBuyPlanDal.AsCurrency :=  spInputPlanDemandLiters.AsCurrency *
                                                 spInputPlanDemandBuyPlanKol.AsCurrency/10;
     end;
   ChanceFlag := True;
 end;
end;

end.
