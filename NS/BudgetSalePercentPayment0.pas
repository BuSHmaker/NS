unit BudgetSalePercentPayment0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Grids, DBGridEh, DB, DBTables, ActnList, ComCtrls,
  StdCtrls, RXSpin, ToolWin, DateUtils;

Const NAMEFIELDS : array[1..2] of string  = ('PercentBankrollsM','PercentBarterM');

type
  TfmBudgetSalePercentPayment = class(TForm)
    Panel1: TPanel;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    RxseYear: TRxSpinEdit;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    dsBudget_Sale_PercentPayment: TDataSource;
    spBudget_Sale_PercentPayment: TStoredProc;
    DBGridEh1: TDBGridEh;
    spBudget_Sale_PercentPaymentMonthNo: TSmallintField;
    spBudget_Sale_PercentPaymentYearNo: TSmallintField;
    spBudget_Sale_PercentPaymentPercentBankrollsM1: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM1: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM2: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM2: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM3: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM3: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM4: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM4: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM5: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM5: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM6: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM6: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM7: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM7: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM8: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM8: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM9: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM9: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM10: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM10: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM11: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM11: TBCDField;
    spBudget_Sale_PercentPaymentPercentBankrollsM12: TBCDField;
    spBudget_Sale_PercentPaymentPercentBarterM12: TBCDField;
    spBudget_Sale_PercentPaymentMonthString: TStringField;
    UpdateSQLBudget_Sale_PercentPayment: TUpdateSQL;
    quWork: TQuery;
    acOpen: TAction;
    procedure acExitExecute(Sender: TObject);
    procedure spBudget_Sale_PercentPaymentCalcFields(DataSet: TDataSet);
    procedure spBudget_Sale_PercentPaymentBeforePost(DataSet: TDataSet);
    procedure acOpenExecute(Sender: TObject);
    procedure DBGridEh1Columns1UpdateData(Sender: TObject;
      var Text: String; var Value: Variant; var UseText, Handled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmBudgetSalePercentPayment: TfmBudgetSalePercentPayment;


procedure BudgetSalePercentPayment;
implementation

uses data,  Utils;

{$R *.dfm}
procedure BudgetSalePercentPayment;
begin
fmBudgetSalePercentPayment:= TfmBudgetSalePercentPayment.Create(Application);

try
 with fmBudgetSalePercentPayment do
  begin
    RxseYear.Value := YearOf(Date());
    acOpen.Execute;
    ShowModal;
    if spBudget_Sale_PercentPayment.State = dsEdit then spBudget_Sale_PercentPayment.Post;
  end;
finally
 fmBudgetSalePercentPayment.spBudget_Sale_PercentPayment.Close;
 fmBudgetSalePercentPayment.Free;
end;
end;

procedure TfmBudgetSalePercentPayment.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmBudgetSalePercentPayment.spBudget_Sale_PercentPaymentCalcFields(
  DataSet: TDataSet);
begin
   spBudget_Sale_PercentPaymentMonthString.AsString :=
   MonthToString(spBudget_Sale_PercentPaymentMonthNo.AsInteger,False);
   if spBudget_Sale_PercentPaymentMonthNo.AsInteger = 1 then
   spBudget_Sale_PercentPaymentMonthString.AsString :=
   spBudget_Sale_PercentPaymentMonthString.AsString + ' '+
   spBudget_Sale_PercentPaymentYearNo.AsString + ' грн.';
end;

procedure TfmBudgetSalePercentPayment.spBudget_Sale_PercentPaymentBeforePost(
  DataSet: TDataSet);
var DatePeriodPayment, DatePeriodSale : TDate;
    PercentPlanBankrolls, PercentPlanBarter :Double;
    FieldName : string;
    lSave : Boolean;
    MonthNo, i, Len, LenF : integer;
begin
 lSave := False;
 MonthNo := -1;
 FieldName := DBGridEh1.Columns[DBGridEh1.Col-1].FieldName;
 for i := 1 to Length(NAMEFIELDS) do
 if Copy(FieldName,1,Length(NAMEFIELDS[i])) = NAMEFIELDS[i] then
   begin
    Len := Length(NAMEFIELDS[i]);
    LenF := Length(FieldName);                   
    MonthNo := StrToInt(Copy(FieldName,Len+1,LenF-(Len)));
    lSave:= True;
   end;
 if lSave  then
    begin
//     FieldNameBarter := 'PercentBarterM'+IntToStr(MonthNo);
//     FieldNameBarter := 'PercentBankrollsM'+IntToStr(MonthNo);
     PercentPlanBankrolls := spBudget_Sale_PercentPayment.FieldByName('PercentBankrollsM'+IntToStr(MonthNo)).AsFloat;
     PercentPlanBarter    := spBudget_Sale_PercentPayment.FieldByName('PercentBarterM'+IntToStr(MonthNo)).AsFloat;
     DatePeriodPayment    := EncodeDate(spBudget_Sale_PercentPaymentYearNo.AsInteger, spBudget_Sale_PercentPaymentMonthNo.AsInteger, 1);
     DatePeriodSale       := EncodeDate(Round(RxseYear.Value), MonthNo, 1);
     quWork.Close;
     quWork.SQL.Add('DELETE FROM Budget_Sale_Percent_Payment' +
                    ' WHERE  DatePeriodPayment = :DatePeriodPayment and '+
                    '        DatePeriodSale    = :DatePeriodSale');
     quWork.Prepare;
     quWork.ParamByName('DatePeriodPayment').AsDate := DatePeriodPayment;
     quWork.ParamByName('DatePeriodSale').AsDate := DatePeriodSale;
     quWork.ExecSQL;

      quWork.Close;
     quWork.SQL.Add(' INSERT INTO Budget_Sale_Percent_Payment(DatePeriodSale, '+
                    ' DatePeriodPayment, PercentPlanBankrolls, PercentPlanBarter) '+
                    '  VALUES(:DatePeriodSale, :DatePeriodPayment, '+
                    ' :PercentPlanBankrolls, :PercentPlanBarter) ');
     quWork.Prepare;
     quWork.ParamByName('PercentPlanBankrolls').AsFloat := PercentPlanBankrolls;
     quWork.ParamByName('PercentPlanBarter').AsFloat := PercentPlanBarter;
     quWork.ParamByName('DatePeriodPayment').AsDate := DatePeriodPayment;
     quWork.ParamByName('DatePeriodSale').AsDate := DatePeriodSale;
     quWork.ExecSQL;
      quWork.Close;
    end;


end;

procedure TfmBudgetSalePercentPayment.acOpenExecute(Sender: TObject);
begin
  spBudget_Sale_PercentPayment.Close;
  spBudget_Sale_PercentPayment.ParamByName('@Year').AsInteger := Round(RxseYear.Value);
  spBudget_Sale_PercentPayment.Open;
end;

procedure TfmBudgetSalePercentPayment.DBGridEh1Columns1UpdateData(
  Sender: TObject; var Text: String; var Value: Variant; var UseText,
  Handled: Boolean);
begin
  if spBudget_Sale_PercentPayment.State = dsEdit then
    begin
     spBudget_Sale_PercentPayment.Post;
     spBudget_Sale_PercentPayment.Edit;
    end;
end;

end.
