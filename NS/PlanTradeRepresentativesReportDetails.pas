unit PlanTradeRepresentativesReportDetails;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, ActnList, ComCtrls, ToolWin, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxButtonEdit, cxTextEdit, frxClass, frxDBSet;

type
  TfmPlanTradeRepresentativesReportDetails = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ActionList1: TActionList;
    AcExecute: TAction;
    AcPrint: TAction;
    AcExit: TAction;
    acDetails: TAction;
    grMain: TcxGrid;
    grMainView: TcxGridDBBandedTableView;
    grMainViewCntMonthRate: TcxGridDBBandedColumn;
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
    grMainViewSumVisitPlan: TcxGridDBBandedColumn;
    grMainViewSumVisitFact: TcxGridDBBandedColumn;
    grMainViewCntDalVisitRate: TcxGridDBBandedColumn;
    grMainViewCntDalVisitPlan: TcxGridDBBandedColumn;
    grMainViewCntDalVisitFact: TcxGridDBBandedColumn;
    grMainLevel1: TcxGridLevel;
    Label1: TLabel;
    grMainViewNameTovar: TcxGridDBBandedColumn;
    ToolButton1: TToolButton;
    Label2: TLabel;
    frxDBPlanDetail: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure FormCreate(Sender: TObject);
    procedure AcExitExecute(Sender: TObject);
    procedure MyAfterSummary(ASender: TcxDataSummary);
    procedure AcPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPlanTradeRepresentativesReportDetails: TfmPlanTradeRepresentativesReportDetails;
  procedure PlanTradePointSotrudDetail;


implementation
uses PlanTradeRepresentativesReport,data;
{$R *.dfm}

procedure PlanTradePointSotrudDetail;
begin
 try
 fmPlanTradeRepresentativesReportDetails:=TfmPlanTradeRepresentativesReportDetails.Create(Application);
 fmPlanTradeRepresentativesReportDetails.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmPlanTradeRepresentativesReportDetails.Free;
 end;
end;

procedure TfmPlanTradeRepresentativesReportDetails.FormCreate(
  Sender: TObject);

begin
  self.Label1.Caption := 'Торговая точка: ' + fmPlanTradeRepresentativesReport.spPlanTRTradePointName.AsString;
  self.Label2.Caption := 'ТП: '+ fmPlanTradeRepresentativesReport.spPlanTRSotrudName.AsString;
  grMainView.Bands[1].Visible := fmPlanTradeRepresentativesReport.cxCheckBox1.Checked;
  grMainView.Bands[2].Visible := fmPlanTradeRepresentativesReport.cxCheckBox2.Checked;
  grMainView.Bands[3].Visible := fmPlanTradeRepresentativesReport.cxCheckBox3.Checked;
  grMainView.Bands[4].Visible := fmPlanTradeRepresentativesReport.cxCheckBox4.Checked;
  grMainView.Bands[5].Visible := fmPlanTradeRepresentativesReport.cxCheckBox5.Checked;
  grMainView.Bands[6].Visible := fmPlanTradeRepresentativesReport.cxCheckBox6.Checked;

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

procedure TfmPlanTradeRepresentativesReportDetails.AcExitExecute(
  Sender: TObject);
begin
  Close;
end;

procedure TfmPlanTradeRepresentativesReportDetails.MyAfterSummary(ASender: TcxDataSummary);
begin
  with grMainView.DataController.Summary do
   begin
    if FooterSummaryValues[5]  <> 0 then FooterSummaryValues[15]:= FooterSummaryValues[4]/FooterSummaryValues[5]*100;
    if FooterSummaryValues[12] <> 0 then FooterSummaryValues[17]:= FooterSummaryValues[11]/FooterSummaryValues[12]*100;
    if FooterSummaryValues[1]  <> 0 then FooterSummaryValues[13]:= FooterSummaryValues[0]/FooterSummaryValues[1]*100;
    if FooterSummaryValues[7]  <> 0 then FooterSummaryValues[16]:= FooterSummaryValues[6]/FooterSummaryValues[7]*100;
    if FooterSummaryValues[10] <> 0 then FooterSummaryValues[18]:= FooterSummaryValues[9]/FooterSummaryValues[10]*100;
    if FooterSummaryValues[3]  <> 0 then FooterSummaryValues[14]:= FooterSummaryValues[2]/FooterSummaryValues[3]*100;

   end;
end;



procedure TfmPlanTradeRepresentativesReportDetails.AcPrintExecute(
  Sender: TObject);
begin
try
 frxReport1.LoadFromFile(PathFR3+'PlanTradePointDetail0.fr3');
 frxReport1.ShowReport;
finally
end;
end;

procedure TfmPlanTradeRepresentativesReportDetails.frxReport1GetValue(
  const VarName: String; var Value: Variant);
begin
 if VarName = 'TradePointName' then Value:= 'Торговая точка: '+fmPlanTradeRepresentativesReport.spPlanTRTradePointName.AsString;
 if VarName = 'SotrudName'     then Value:= 'ТП: '+  fmPlanTradeRepresentativesReport.spPlanTRSotrudName.AsString;
end;

end.
