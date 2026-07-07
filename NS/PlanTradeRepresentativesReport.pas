unit PlanTradeRepresentativesReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, Mask, ToolEdit, StdCtrls, RXSpin, ToolWin, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  DB, DBTables, cxCheckComboBox, cxDBCheckComboBox, RxQuery, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxDBEdit, Grids, DBGrids, MemTable,
  RxDBComb, RxLookup, cxDBExtLookupComboBox, cxCheckListBox,
  cxDBCheckListBox, ActnList, DBCtrls, RXDBCtrl, DBCtrlsEh, DBLookupEh,
  RxMemDS, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxClasses,
  cxGridCustomView, cxGrid, ExtCtrls, cxGroupBox, cxCheckGroup, cxCheckBox,
  cxGridDBTableView, {MemDS, VirtualTable,}cxFilter, frxClass, frxDBSet, PlanTradeRepresentativesReportDetails,
  cxGraphics, cxStyles, cxCustomData, cxData, cxDataStorage, cxDBData,
  cxButtonEdit,IUtils, ADODB, Menus;

type
  TfmPlanTradeRepresentativesReport = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    MBox: TComboBox;
    YEdit: TRxSpinEdit;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ActionList1: TActionList;
    AcExecute: TAction;
    AcPrint: TAction;
    AcExit: TAction;
    ToolButton4: TToolButton;
    acDetails: TAction;
    grMain: TcxGrid;
    grMainView: TcxGridDBBandedTableView;
    grMainViewSotrudName: TcxGridDBBandedColumn;
    grMainViewGroupSotrudName: TcxGridDBBandedColumn;
    grMainViewTraidPoint: TcxGridDBBandedColumn;
    grMainViewCntDalVisitRate: TcxGridDBBandedColumn;
    grMainViewCntMonthRate: TcxGridDBBandedColumn;
    grMainViewPlanVisitCnt: TcxGridDBBandedColumn;
    grMainViewCntMonthPlan: TcxGridDBBandedColumn;
    grMainViewCntMonthFact: TcxGridDBBandedColumn;
    grMainViewSumMonthRate: TcxGridDBBandedColumn;
    grMainViewSumMonthPlan: TcxGridDBBandedColumn;
    grMainViewSumMonthFact: TcxGridDBBandedColumn;
    grMainViewCntDalMonthRate: TcxGridDBBandedColumn;
    grMainViewCntDalMonthPlan: TcxGridDBBandedColumn;
    grMainViewCntDalMonthFact: TcxGridDBBandedColumn;
    grMainViewCntVisitRate: TcxGridDBBandedColumn;
    grMainViewCntVisitPlan: TcxGridDBBandedColumn;
    grMainViewCntVisitFact: TcxGridDBBandedColumn;
    grMainViewSumVisitRate: TcxGridDBBandedColumn;
    grMainLevel1: TcxGridLevel;
    ToolButton5: TToolButton;
    quVidNaklR: TQuery;
    quVidNaklRNo: TSmallintField;
    quVidNaklRName: TStringField;
    quSotrud: TRxQuery;
    grMainViewSumVisitPlan: TcxGridDBBandedColumn;
    grMainViewSumVisitFact: TcxGridDBBandedColumn;
    ToolBar2: TToolBar;
    ToolBar3: TToolBar;
    cxCheckBox1: TcxCheckBox;
    cxCheckBox2: TcxCheckBox;
    cxCheckBox3: TcxCheckBox;
    cxCheckBox4: TcxCheckBox;
    cxCheckBox5: TcxCheckBox;
    cxCheckBox6: TcxCheckBox;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    dtOutletsFrom: TcxDateEdit;
    dtOutletsTo: TcxDateEdit;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dtVisitFrom: TcxDateEdit;
    dtVisitTo: TcxDateEdit;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    ToolButton9: TToolButton;
    ToolButton10: TToolButton;
    cxGroupBox1: TcxGroupBox;
    cxGroupBox2: TcxGroupBox;
    cxGroupBox3: TcxGroupBox;
    ccbVidNaklR: TcxCheckComboBox;
    ToolButton11: TToolButton;
    grMainViewCntDalVisitPlan: TcxGridDBBandedColumn;
    grMainViewCntDalVisitFact: TcxGridDBBandedColumn;
    dsPlanTR: TDataSource;
    cxGridViewRepository1: TcxGridViewRepository;
    quGroupSotrud: TRxQuery;
    quGroupSotrudGroupSotrudNo: TSmallintField;
    quGroupSotrudGroupSotrudName: TStringField;
    quGroupSotrudGroupEmployeeNo: TSmallintField;
    ccbGroup: TcxCheckComboBox;
    ccbSotrud: TcxCheckComboBox;
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    quSotrudGroupNo: TSmallintField;
    quSotrudNotWork: TBooleanField;
    quSotrudEmployeeNo: TSmallintField;
    spPlanTR: TADOStoredProc;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    spPlanTRGroupSotrudName: TStringField;
    spPlanTRSotrudNo: TIntegerField;
    spPlanTRSotrudName: TStringField;
    spPlanTRTradePointName: TStringField;
    spPlanTRKolP: TBCDField;
    spPlanTRSummaP: TBCDField;
    spPlanTRDalP: TBCDField;
    spPlanTRKolF: TBCDField;
    spPlanTRSummaF: TBCDField;
    spPlanTRDalF: TBCDField;
    spPlanTRKolFV: TBCDField;
    spPlanTRSummaFV: TBCDField;
    spPlanTRDalFV: TBCDField;
    spPlanTRP_Cnt: TIntegerField;
    spPlanTRPerKol: TCurrencyField;
    spPlanTRPerSumma: TCurrencyField;
    cxStyle3: TcxStyle;
    spPlanTRPerdal: TCurrencyField;
    spPlanTRKolPV: TBCDField;
    spPlanTRPerKolV: TCurrencyField;
    spPlanTRSummaPV: TCurrencyField;
    spPlanTRPerSummaV: TCurrencyField;
    spPlanTRDalPV: TCurrencyField;
    spPlanTRPerDalV: TCurrencyField;
    spPlanTRTradePointNo: TSmallintField;
    spPlanTRDetail: TADOStoredProc;
    spPlanTRDetailPerKol: TCurrencyField;
    spPlanTRDetailPerSumma: TCurrencyField;
    spPlanTRDetailPerDal: TCurrencyField;
    spPlanTRDetailKolPV: TBCDField;
    spPlanTRDetailPerKolV: TCurrencyField;
    spPlanTRDetailSummaPV: TCurrencyField;
    spPlanTRDetailPerSummaV: TCurrencyField;
    spPlanTRDetailDalPV: TCurrencyField;
    spPlanTRDetailPerDalV: TCurrencyField;
    spPlanTRDetailCompanyNo: TSmallintField;
    spPlanTRDetailNameTovar: TStringField;
    spPlanTRDetailGroupSotrudName: TStringField;
    spPlanTRDetailSotrudNo: TIntegerField;
    spPlanTRDetailSotrudName: TStringField;
    spPlanTRDetailTradePointNo: TSmallintField;
    spPlanTRDetailTradePointName: TStringField;
    spPlanTRDetailKolP: TBCDField;
    spPlanTRDetailSummaP: TBCDField;
    spPlanTRDetailDalP: TBCDField;
    spPlanTRDetailKolF: TBCDField;
    spPlanTRDetailSummaF: TBCDField;
    spPlanTRDetailDalF: TBCDField;
    spPlanTRDetailKolFV: TBCDField;
    spPlanTRDetailSummaFV: TBCDField;
    spPlanTRDetailDalFV: TBCDField;
    spPlanTRDetailP_Cnt: TIntegerField;
    dsPlanTRDetail: TDataSource;
    frxDBPlan: TfrxDBDataset;
    frxDBPlanDet: TfrxDBDataset;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    frxReport1: TfrxReport;
    ToolButton6: TToolButton;
    acOstatok: TAction;
    ToolButton12: TToolButton;
    acFoto: TAction;
    ToolButton13: TToolButton;
    acDolg: TAction;
    ToolButton14: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure AcExecuteExecute(Sender: TObject);
    procedure AcExitExecute(Sender: TObject);
    procedure acDetailsExecute(Sender: TObject);
    procedure RadioButton4Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure cxCheckBox1Click(Sender: TObject);
    procedure cxCheckBox2Click(Sender: TObject);
    procedure cxCheckBox3Click(Sender: TObject);
    procedure cxCheckBox4Click(Sender: TObject);
    procedure cxCheckBox5Click(Sender: TObject);
    procedure cxCheckBox6Click(Sender: TObject);
    procedure grMainViewCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure spPlanTRAfterClose(DataSet: TDataSet);
    procedure spPlanTRAfterOpen(DataSet: TDataSet);
    procedure ccbGroupPropertiesChange(Sender: TObject);
    procedure spPlanTRCalcFields(DataSet: TDataSet);
    procedure spPlanTRDetailCalcFields(DataSet: TDataSet);
    procedure MyAfterSummary(ASender: TcxDataSummary);
    procedure CalculateGroupAverage(ADataGroupIndex: TcxDataGroupIndex);
    procedure ccbSotrudKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure N1Click(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure N2Click(Sender: TObject);
    procedure acOstatokExecute(Sender: TObject);
    procedure acFotoExecute(Sender: TObject);
    procedure acDolgExecute(Sender: TObject);
  private
    qcGroup, qcVidNaklR,qcSotrud : TDBCheckComboBox;
    VidReport: integer;
  public
    { Public declarations }
  end;

var
  fmPlanTradeRepresentativesReport: TfmPlanTradeRepresentativesReport;
  procedure PlanTradePointSotrud;

implementation

uses
  DateUtils, Data, data_tp, data_ptp, math, main, selectItem0, OstatkiPoTT0,ShowDocFoto0, DolgSotrud0;

{$R *.dfm}

procedure PlanTradePointSotrud;
begin
 try
 fmPlanTradeRepresentativesReport:=TfmPlanTradeRepresentativesReport.Create(Application);
 fmPlanTradeRepresentativesReport.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmPlanTradeRepresentativesReport.qcGroup.Free;
 fmPlanTradeRepresentativesReport.qcVidNaklR.Free;
 fmPlanTradeRepresentativesReport.qcSotrud.Free;
 fmPlanTradeRepresentativesReport.quSotrud.Close;
 fmPlanTradeRepresentativesReport.quGroupSotrud.Close;
 fmPlanTradeRepresentativesReport.quVidNaklR.Close;
 fmPlanTradeRepresentativesReport.spPlanTR.Close;
 fmPlanTradeRepresentativesReport.spPlanTRDetail.Close;
 fmPlanTradeRepresentativesReport.Free;
 end;
end;

procedure TfmPlanTradeRepresentativesReport.FormCreate(Sender: TObject);
begin
// grMainView.DataController.Summary.OnAfterSummary:= MyAfterSummary;
 YEdit.Value := YearOf(Now);
 mBox.ItemIndex := MonthOfTheYear(now) - 1;

 quGroupSotrud.Close;
 if data.UsersGroups <> '' then
  quGroupSotrud.MacroByName('_where').AsString:= ' GroupSotrudNo in '+data.UsersGroups;
 qcGroup := TDBCheckComboBox.Create(ccbGroup,TDataSet(quGroupSotrud),'GroupSotrudNo','GroupSotrudName',1, False);

 qcVidNaklR := TDBCheckComboBox.Create(ccbVidNaklR,TDataSet(quVidNaklR),'VidNaklNo','VidNaklName',1, False);
 qcVidNaklR.SetDefaultCheck('(1,6)');

 dtOutletsFrom.Date := Trunc(Now);
 dtOutletsTo.Date := Trunc(Now);
 dtVisitFrom.Date := Trunc(Now + 1);
 dtVisitTo.Date := Trunc(EndOfTheMonth(Now));

 cxCheckBox1.Checked := True;
 cxCheckBox2.Checked := False;
 cxCheckBox3.Checked := False;
 cxCheckBox4.Checked := False;
 cxCheckBox5.Checked := False;
 cxCheckBox6.Checked := False;
 grMainView.Bands[1].Visible := True;
 grMainView.Bands[2].Visible := False;
 grMainView.Bands[3].Visible := False;
 grMainView.Bands[4].Visible := False;
 grMainView.Bands[5].Visible := False;
 grMainView.Bands[6].Visible := False;

  with grMainView.DataController.Summary do
   begin
    BeginUpdate ;
    try
    OnAfterSummary := MyAfterSummary;
    finally
    EndUpdate;
    end;
   end;


end;

procedure TfmPlanTradeRepresentativesReport.AcExecuteExecute(
  Sender: TObject);

begin
  if qcGroup.GetMarkResult = '' then
   begin
    ShowMessage('Не выбраны группы');
    exit;
   end;
  if qcSotrud.GetMarkResult = '' then
   begin
    ShowMessage('Не выбраны ТП');
    exit;
   end;
  if qcVidNaklR.GetMarkResult = '' then
   begin
    ShowMessage('Не выбраны виды расходных накладных');
    exit;
   end;

  with spPlanTRDetail do
  begin
    Close;
    Screen.Cursor:=crHourGlass;
    Parameters.FindParam('@DatePlan').Value:= EncodeDate(YEdit.AsInteger, MBox.ItemIndex + 1, 1);
    Parameters.FindParam('@Sotrud').Value := qcSotrud.GetMarkResult;
    Parameters.FindParam('@VidNaklR').Value := qcVidNaklR.GetMarkResult;
    Parameters.FindParam('@AllPoints').Value := IfThen(RadioButton3.Checked, 1, 0);
    Parameters.FindParam('@TPFrom').Value := dtOutletsFrom.Date;
    Parameters.FindParam('@TPTo').Value := dtOutletsTo.Date;
    Parameters.FindParam('@VisitByNaklR').Value := IfThen(RadioButton1.Checked, 1, 0);
    Parameters.FindParam('@VisitFrom').Value := dtVisitFrom.Date;
    Parameters.FindParam('@VisitTo').Value := dtVisitTo.Date;
    Parameters.FindParam('@Mode').Value := 2;
    Open;
  //  filtered:=true;
  end;
   
  with spPlanTR do
  begin
    Close;
    Screen.Cursor:=crHourGlass;
    Parameters.FindParam('@DatePlan').Value:= EncodeDate(YEdit.AsInteger, MBox.ItemIndex + 1, 1);
    Parameters.FindParam('@Sotrud').Value := qcSotrud.GetMarkResult;
    Parameters.FindParam('@VidNaklR').Value := qcVidNaklR.GetMarkResult;
    Parameters.FindParam('@AllPoints').Value := IfThen(RadioButton3.Checked, 1, 0);
    Parameters.FindParam('@TPFrom').Value := dtOutletsFrom.Date;
    Parameters.FindParam('@TPTo').Value := dtOutletsTo.Date;
    Parameters.FindParam('@VisitByNaklR').Value := IfThen(RadioButton1.Checked, 1, 0);
    Parameters.FindParam('@VisitFrom').Value := dtVisitFrom.Date;
    Parameters.FindParam('@VisitTo').Value := dtVisitTo.Date;
    Parameters.FindParam('@Mode').Value := 1;
    Open;
  end;

  Screen.Cursor:=crDefault;

end;

procedure TfmPlanTradeRepresentativesReport.AcExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmPlanTradeRepresentativesReport.acDetailsExecute(
  Sender: TObject);
begin
//  fmMain.CreateAndShow(TfmPlanTradeRepresentativesReportDetails);
// showmessage(spPlanTRTradePointNo.AsString);
// ShowMessage(spPlanTRSotrudNo.AsString);
 spPlanTRDetail.Filtered:=true;
 spPlanTRDetail.Filter := ' SotrudNo ='+ spPlanTRSotrudNo.AsString +' and TradePointNo= '+spPlanTRTradePointNo.AsString ;
 PlanTradePointSotrudDetail;
 spPlanTRDetail.Filtered:= false;
 spPlanTRDetail.Filter:='';
end;

procedure TfmPlanTradeRepresentativesReport.RadioButton4Click(
  Sender: TObject);
begin
  dtOutletsTo.Enabled := RadioButton4.Checked;
  dtOutletsFrom.Enabled := RadioButton4.Checked;
end;

procedure TfmPlanTradeRepresentativesReport.RadioButton3Click(
  Sender: TObject);
begin
  dtOutletsTo.Enabled := RadioButton4.Checked;
  dtOutletsFrom.Enabled := RadioButton4.Checked;
end;

procedure TfmPlanTradeRepresentativesReport.cxCheckBox1Click(
  Sender: TObject);
begin
  grMainView.Bands[1].Visible := cxCheckBox1.Checked;
end;

procedure TfmPlanTradeRepresentativesReport.cxCheckBox2Click(
  Sender: TObject);
begin
  grMainView.Bands[2].Visible := cxCheckBox2.Checked;
end;

procedure TfmPlanTradeRepresentativesReport.cxCheckBox3Click(
  Sender: TObject);
begin
  grMainView.Bands[3].Visible := cxCheckBox3.Checked;
end;

procedure TfmPlanTradeRepresentativesReport.cxCheckBox4Click(
  Sender: TObject);
begin
  grMainView.Bands[4].Visible := cxCheckBox4.Checked;
end;

procedure TfmPlanTradeRepresentativesReport.cxCheckBox5Click(
  Sender: TObject);
begin
  grMainView.Bands[5].Visible := cxCheckBox5.Checked;
end;

procedure TfmPlanTradeRepresentativesReport.cxCheckBox6Click(
  Sender: TObject);
begin
  grMainView.Bands[6].Visible := cxCheckBox6.Checked;
end;


procedure TfmPlanTradeRepresentativesReport.grMainViewCellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  acDetails.Execute;
end;

procedure TfmPlanTradeRepresentativesReport.spPlanTRAfterClose(
  DataSet: TDataSet);
begin
  acDetails.Enabled := False;
  acOstatok.Enabled := False;
  acFoto.Enabled    := False;
end;

procedure TfmPlanTradeRepresentativesReport.spPlanTRAfterOpen(
  DataSet: TDataSet);
begin
  acDetails.Enabled := spPlanTR.RecordCount > 0;
  acOstatok.Enabled := spPlanTR.RecordCount > 0;
  acFoto.Enabled    := spPlanTR.RecordCount > 0;
  acDolg.Enabled    := spPlanTR.RecordCount > 0;
  toolbutton4.Enabled := acDetails.Enabled;
  toolbutton6.Enabled := acOstatok.Enabled;
  toolbutton12.Enabled := acFoto.Enabled;
  toolbutton13.Enabled := acDolg.Enabled;
end;

procedure TfmPlanTradeRepresentativesReport.ccbGroupPropertiesChange(
  Sender: TObject);
begin
 if qcGroup.GetMarkResult <> '' then
  quSotrud.MacroByName('_where').AsString:= ' GroupNo in '+qcGroup.GetMarkResult
 else
  quSotrud.MacroByName('_where').AsString:= ' 1=0';
 qcSotrud := TDBCheckComboBox.Create(ccbSotrud,TDataSet(quSotrud),'SotrudNo','SotrudName',1, False);

end;

procedure TfmPlanTradeRepresentativesReport.spPlanTRCalcFields(
  DataSet: TDataSet);
begin
 if spPlanTRKolP.AsCurrency    <> 0 then  spPlanTRPerKol.AsCurrency:= spPlanTRKolF.AsCurrency / spPlanTRKolP.AsCurrency*100;
 if spPlanTRSummaP.AsCurrency  <> 0 then  spPlanTRPerSumma.AsCurrency:= spPlanTRSummaF.AsCurrency / spPlanTRSummaP.AsCurrency*100;
 if spPlanTRDalP.AsCurrency    <> 0 then  spPlanTRPerDal.AsCurrency:= spPlanTRDalF.AsCurrency / spPlanTRDalP.AsCurrency*100;

 if spPlanTRP_Cnt.AsInteger    <> 0 then spPlanTRKolPV.AsCurrency:= spPlanTRKolP.AsCurrency/ spPlanTRP_Cnt.AsInteger;
 if spPlanTRKolPV.AsCurrency   <> 0 then spPlanTRPerKolV.AsCurrency:= spPlanTRKolFV.AsCurrency/spPlanTRKolPV.AsCurrency*100;

 if spPlanTRP_Cnt.AsInteger    <> 0 then spPlanTRSummaPV.AsCurrency:= spPlanTRSummaP.AsCurrency/ spPlanTRP_Cnt.AsInteger;
 if spPlanTRSummaPV.AsCurrency <> 0 then spPlanTRPerSummaV.AsCurrency:= spPlanTRSummaFV.AsCurrency/spPlanTRSummaPV.AsCurrency*100;

 if spPlanTRP_Cnt.AsInteger    <> 0 then spPlanTRDalPV.AsCurrency:= spPlanTRDalP.AsCurrency/ spPlanTRP_Cnt.AsInteger;
 if spPlanTRDalPV.AsCurrency <> 0 then spPlanTRPerDalV.AsCurrency:= spPlanTRDalFV.AsCurrency/spPlanTRDalPV.AsCurrency*100;
end;

procedure TfmPlanTradeRepresentativesReport.spPlanTRDetailCalcFields(
  DataSet: TDataSet);
begin
 if spPlanTRDetailKolP.AsCurrency    <> 0 then  spPlanTRDetailPerKol.AsCurrency  := spPlanTRDetailKolF.AsCurrency / spPlanTRDetailKolP.AsCurrency*100;
 if spPlanTRDetailSummaP.AsCurrency  <> 0 then  spPlanTRDetailPerSumma.AsCurrency:= spPlanTRDetailSummaF.AsCurrency / spPlanTRDetailSummaP.AsCurrency*100;
 if spPlanTRDetailDalP.AsCurrency    <> 0 then  spPlanTRDetailPerDal.AsCurrency  := spPlanTRDetailDalF.AsCurrency / spPlanTRDetailDalP.AsCurrency*100;

 if spPlanTRDetailP_Cnt.AsInteger    <> 0 then spPlanTRDetailKolPV.AsCurrency    := spPlanTRDetailKolP.AsCurrency/ spPlanTRDetailP_Cnt.AsInteger;
 if spPlanTRDetailKolPV.AsCurrency   <> 0 then spPlanTRDetailPerKolV.AsCurrency  := spPlanTRDetailKolFV.AsCurrency/spPlanTRDetailKolPV.AsCurrency*100;

 if spPlanTRDetailP_Cnt.AsInteger    <> 0 then spPlanTRDetailSummaPV.AsCurrency  := spPlanTRDetailSummaP.AsCurrency/ spPlanTRDetailP_Cnt.AsInteger;
 if spPlanTRDetailSummaPV.AsCurrency <> 0 then spPlanTRDetailPerSummaV.AsCurrency:= spPlanTRDetailSummaFV.AsCurrency/spPlanTRDetailSummaPV.AsCurrency*100;

 if spPlanTRDetailP_Cnt.AsInteger    <> 0 then spPlanTRDetailDalPV.AsCurrency    := spPlanTRDetailDalP.AsCurrency/ spPlanTRDetailP_Cnt.AsInteger;
 if spPlanTRDetailDalPV.AsCurrency   <> 0 then spPlanTRDetailPerDalV.AsCurrency  := spPlanTRDetailDalFV.AsCurrency/spPlanTRDetailDalPV.AsCurrency*100;

end;

procedure TfmPlanTradeRepresentativesReport.MyAfterSummary(ASender: TcxDataSummary);
var
  AChildDataGroupsCount: Integer;
  AChildDataGroupIndex, AParentDataGroupIndex: TcxDataGroupIndex;
  AChildPosition: Integer;
begin
  with grMainView.DataController.Groups do
  begin
    for AParentDataGroupIndex:=-1 to 200 do begin
     AChildDataGroupsCount := ChildCount[AParentDataGroupIndex];
     for AChildPosition := 0 to AChildDataGroupsCount - 1 do
     begin
       AChildDataGroupIndex := ChildDataGroupIndex[AParentDataGroupIndex, AChildPosition];
       CalculateGroupAverage(AChildDataGroupIndex);
     end;
    end
  end;
  with grMainView.DataController.Summary do
   begin
    if FooterSummaryValues[1] <> 0 then FooterSummaryValues[11]:= FooterSummaryValues[0] / FooterSummaryValues[1]*100;
    if FooterSummaryValues[5] <> 0 then FooterSummaryValues[13]:= FooterSummaryValues[4] / FooterSummaryValues[5]*100;
    if FooterSummaryValues[10]<> 0 then FooterSummaryValues[15]:= FooterSummaryValues[9] / FooterSummaryValues[10]*100;
    if FooterSummaryValues[3] <> 0 then FooterSummaryValues[12]:= FooterSummaryValues[2] / FooterSummaryValues[3]*100;
    if FooterSummaryValues[8] <> 0 then FooterSummaryValues[16]:= FooterSummaryValues[17]/ FooterSummaryValues[8]*100;
    if FooterSummaryValues[7] <> 0 then FooterSummaryValues[14]:= FooterSummaryValues[6] / FooterSummaryValues[7]*100;

   end;

end;

procedure TfmPlanTradeRepresentativesReport.CalculateGroupAverage(ADataGroupIndex: TcxDataGroupIndex);
begin
  with grMainView.DataController.Summary do
  begin
    if GroupSummaryValues[ADataGroupIndex, 0]<>0 then  GroupSummaryValues[ADataGroupIndex, 12] := GroupSummaryValues[ADataGroupIndex, 1]/GroupSummaryValues[ADataGroupIndex, 0]*100;
    if GroupSummaryValues[ADataGroupIndex, 2]<>0 then  GroupSummaryValues[ADataGroupIndex, 13] := GroupSummaryValues[ADataGroupIndex, 3]/GroupSummaryValues[ADataGroupIndex, 2]*100;
    if GroupSummaryValues[ADataGroupIndex, 4]<>0 then  GroupSummaryValues[ADataGroupIndex, 14] := GroupSummaryValues[ADataGroupIndex, 5]/GroupSummaryValues[ADataGroupIndex, 4]*100;
    if GroupSummaryValues[ADataGroupIndex, 6]<>0 then  GroupSummaryValues[ADataGroupIndex, 15] := GroupSummaryValues[ADataGroupIndex, 7]/GroupSummaryValues[ADataGroupIndex, 6]*100;
    if GroupSummaryValues[ADataGroupIndex, 8]<>0 then  GroupSummaryValues[ADataGroupIndex, 16] := GroupSummaryValues[ADataGroupIndex, 9]/GroupSummaryValues[ADataGroupIndex, 8]*100;
    if GroupSummaryValues[ADataGroupIndex,10]<>0 then  GroupSummaryValues[ADataGroupIndex, 17] := GroupSummaryValues[ADataGroupIndex,11]/GroupSummaryValues[ADataGroupIndex,10]*100;
  end;
end;
procedure TfmPlanTradeRepresentativesReport.ccbSotrudKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
var i: integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to ccbSotrud.Properties.Items.Count-1 do
                ccbSotrud.States[i]:= cbsUnchecked;
              end;
  VK_ADD     :begin
               for i:=0 to ccbSotrud.Properties.Items.Count-1 do
                ccbSotrud.States[i]:= cbsChecked;
              end;
 end;

end;

procedure TfmPlanTradeRepresentativesReport.N1Click(Sender: TObject);
begin
try
 VidReport:=SelectItem('Печать',['По количеству','По далам']);
 case VidReport of
  0: frxReport1.LoadFromFile(PathFR3+'PlanTradePointKol0.fr3');
  1: frxReport1.LoadFromFile(PathFR3+'PlanTradePointDal0.fr3');
 end;
 frxReport1.ShowReport;
finally
end;

end;

procedure TfmPlanTradeRepresentativesReport.frxReport1GetValue(
  const VarName: String; var Value: Variant);
begin
 if Varname = 'KolName' then
  case VidReport of
   0: Value := 'Кол-во' ;
   1: Value := 'Кол-во дал' ;
  end;
end;

procedure TfmPlanTradeRepresentativesReport.N2Click(Sender: TObject);
begin
try
 VidReport:=SelectItem('Печать',['По количеству','По далам']);
 case VidReport of
  0: frxReport1.LoadFromFile(PathFR3+'PlanTradePointDetailKol.fr3');
  1: frxReport1.LoadFromFile(PathFR3+'PlanTradePointDetailDal.fr3');
 end;
 frxReport1.ShowReport;
finally
end;

end;

procedure TfmPlanTradeRepresentativesReport.acOstatokExecute(
  Sender: TObject);
begin
 OstPoTT(spPlanTRTradePointNo.AsInteger);
end;

procedure TfmPlanTradeRepresentativesReport.acFotoExecute(Sender: TObject);
begin
  ShowDocFoto(100,spPlanTRTradePointNo.AsInteger, spPlanTRTradePointName.AsString, (data.CodeAccess =1) );
end;

procedure TfmPlanTradeRepresentativesReport.acDolgExecute(Sender: TObject);
begin
 DolgSotrud(spPlanTRSotrudNo.AsInteger,spPlanTRTradePointNo.AsInteger,spPlanTRSotrudName.AsString,spPlanTRTradePointName.AsString);
end;

end.


