unit EditScheduleOfVisitsDetail;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit,
  cxDBEdit, ToolEdit, RXDBCtrl;

type
  TfmEditScheduleOfVisitsDetail = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    DBText1: TDBText;
    Label3: TLabel;
    Label11: TLabel;
    cxDBTimeEdit1: TcxDBTimeEdit;
    RxDBComboEdit1: TRxDBComboEdit;
    procedure RxDBComboEdit1ButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditScheduleOfVisitsDetail: TfmEditScheduleOfVisitsDetail;
   procedure EnterEditScheduleOfVisitsDetail;

implementation
 uses  data_tp, iutils,Tradepoint;
{$R *.dfm}
procedure EnterEditScheduleOfVisitsDetail;
begin
 fmEditScheduleOfVisitsDetail:= TfmEditScheduleOfVisitsDetail.Create(Application);
 try
  //DataProject.quState.Open;
  PostWithMessage(DataProject.quScheduleOfVisitsDetail,fmEditScheduleOfVisitsDetail.ShowModal=mrOk);
 finally
  //DataProject.quState.Close;
  fmEditScheduleOfVisitsDetail.Free;
 end;
end;
procedure TfmEditScheduleOfVisitsDetail.RxDBComboEdit1ButtonClick(
  Sender: TObject);
  var RetTradePoint : TRetTradePoint;
  SearchStr :string;
begin
  SearchStr := 'exists(SELECT  top 1 1  FROM EmployeeTradePoint etp WHERE etp.EmployeeNo ='+DataProject.quScheduleOfVisitsEmployeeNo.AsString+' and etp.TradePointNo = tp.TradePointNo)';
   RetTradePoint := EnterTradePoint(True, SearchStr);
  if  RetTradePoint.TradePointNo <> 0  then
    begin
     with DataProject do
      begin
        if not(quScheduleOfVisitsDetail.State in [dsInsert,dsEdit]) then quScheduleOfVisitsDetail.Edit;
        quScheduleOfVisitsDetailTradePointNo.AsInteger := RetTradePoint.TradePointNo;
        quScheduleOfVisitsDetailTradePointName.AsString := RetTradePoint.TradePointName;
       end;
    end;
end;

end.
