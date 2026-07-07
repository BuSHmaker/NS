unit KoefUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, RxMemDS, Grids, DBGridEh, Buttons, StdCtrls, ExtCtrls,
  RXSpin;

type
  TfrmKoef = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    DBGridEh1: TDBGridEh;
    RxMemoryData1: TRxMemoryData;
    DataSource1: TDataSource;
    RxMemoryData1CompanyNo: TIntegerField;
    RxMemoryData1CompanyName: TStringField;
    RxMemoryData1Koef: TCurrencyField;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Panel1: TPanel;
    Label2: TLabel;
    MBox: TComboBox;
    YEdit: TRxSpinEdit;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmKoef: TfrmKoef;

implementation

uses PlanSale0, EditPlanSale0;

{$R *.dfm}

procedure TfrmKoef.FormShow(Sender: TObject);
begin
 RxMemoryData1.First;
 DBGridEh1.Col:=3;
end;

procedure TfrmKoef.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 if frmKoef.ModalResult=mrOk then
 Begin
  fmPlanSale.QuWork.SQL.Text:='select count(PlanSale.SotrudNo) as cLine from PlanSale';
  fmPlanSale.QuWork.SQL.Add(' where month(PlanSale.DatePlan) = '+inttostr(frmKoef.MBox.ItemIndex+1)+' and');
  fmPlanSale.QuWork.SQL.Add(' Year(PlanSale.DatePlan) = '+frmKoef.YEdit.Text+' and');
  fmPlanSale.QuWork.SQL.Add(' PlanSale.SotrudNo = '+fmPlanSale.RxQuery1SotrudNo.AsString);
  fmPlanSale.QuWork.Open;
  if fmPlanSale.QuWork.FieldByName('cLine').AsInteger<>0 then
  Begin
   ShowMessage('Не возможно создать копию плана изза дублирования строк!!!'+#13+'Попробуйте выбрать другую дату.');
   Action:=caNone;
  end;
 end; 
end;

end.
