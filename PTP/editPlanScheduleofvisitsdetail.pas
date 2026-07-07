unit EditPlanScheduleOfVisitsDetail;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit,
  cxDBEdit, ToolEdit, RXDBCtrl;

type
  TfmEditPlanScheduleOfVisitsDetail = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    DBText1: TDBText;
    Label3: TLabel;
    Label11: TLabel;
    cxDBTimeEdit1: TcxDBTimeEdit;
    RxDBComboEdit1: TRxDBComboEdit;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    procedure RxDBComboEdit1ButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPlanScheduleOfVisitsDetail: TfmEditPlanScheduleOfVisitsDetail;
   procedure EnterEditPlanScheduleOfVisitsDetail;

implementation
 uses  data_tp, iutils,Tradepoint;
{$R *.dfm}
procedure EnterEditPlanScheduleOfVisitsDetail;
begin
 fmEditPlanScheduleOfVisitsDetail:= TfmEditPlanScheduleOfVisitsDetail.Create(Application);
 try
  //DataProject.quState.Open;
  if DataProject.quPlanScheduleOfVisitsDetailTradePointNo.IsNull
  then
     begin
      fmEditPlanScheduleOfVisitsDetail.RxDBComboEdit1.Visible := True;
     end;
  PostWithMessage(DataProject.quPlanScheduleOfVisitsDetail,fmEditPlanScheduleOfVisitsDetail.ShowModal=mrOk);
 finally
  //DataProject.quState.Close;
  fmEditPlanScheduleOfVisitsDetail.Free;
 end;
end;
procedure TfmEditPlanScheduleOfVisitsDetail.RxDBComboEdit1ButtonClick(
  Sender: TObject);
  var RetTradePoint : TRetTradePoint;
  SearchStr :string;
begin
  SearchStr := 'exists(SELECT  top 1 1  FROM EmployeeTradePoint etp WHERE etp.EmployeeNo ='+DataProject.quPlanScheduleOfVisitsEmployeeNo.AsString+' and etp.TradePointNo = tp.TradePointNo)';
  RetTradePoint := EnterTradePoint(True, SearchStr);
  if  RetTradePoint.TradePointNo <> 0  then
    begin
     with DataProject do
      begin
        if not(quPlanScheduleOfVisitsDetail.State in [dsInsert,dsEdit]) then quPlanScheduleOfVisitsDetail.Edit;
        quPlanScheduleOfVisitsDetailTradePointNo.AsInteger := RetTradePoint.TradePointNo;
        quPlanScheduleOfVisitsDetailTradePointName.AsString := RetTradePoint.TradePointName;
       end;
    end;
end;

end.
