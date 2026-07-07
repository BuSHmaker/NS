unit InputPlanCompany1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Buttons, Grids, DBGrids, RXDBCtrl, ExtCtrls,
  ActnList, Menus, ComCtrls, ToolWin, DBGridEh;

type
  TfmBudget_InputPlanCompany = class(TForm)
    spInputPlanCompany: TStoredProc;
    dsInputPlanCompany: TDataSource;
    spInputPlanCompanyCompanyNo: TSmallintField;
    spInputPlanCompanyCompanyName: TStringField;
    spInputPlanCompanySummaOutPred: TBCDField;
    spInputPlanCompanySummaInPred: TBCDField;
    spInputPlanCompanySummaOutCurr: TBCDField;
    spInputPlanCompanySummaPlan: TBCDField;
    spInputPlanCompanyPercentNac: TBCDField;
    spInputPlanCompanyPribPred: TBCDField;
    spInputPlanCompanyPercentUp: TBCDField;
    spInputPlanCompanySummaNacCalc: TBCDField;
    UpdateSQL1: TUpdateSQL;
    quUpdatePlan: TQuery;
    ActionList1: TActionList;
    acPrint: TAction;
    acExcel: TAction;
    PopupMenu1: TPopupMenu;
    Excel1: TMenuItem;
    N1: TMenuItem;
    SaveDialogForExcel: TSaveDialog;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    acExit: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    acAddPercentPredSumma: TAction;
    N2: TMenuItem;
    N3: TMenuItem;
    spInputPlanCompanySummaPlanPred: TBCDField;
    acAddPercentPredPlan: TAction;
    N4: TMenuItem;
    N5: TMenuItem;
    spInputPlanCompanyPercentPlan: TBCDField;
    spInputPlanCompanyPercentPlanPred: TBCDField;
    spInputPlanCompanySummaBuyingPlanPred: TBCDField;
    spInputPlanCompanySummaBuyingPlan: TBCDField;
    spInputPlanCompanySummaBuyingPred: TBCDField;
    spInputPlanCompanySummaBuyingCurr: TBCDField;
    DBGridEh1: TDBGridEh;
    spInputPlanCompanyPercentBuyingPlan: TCurrencyField;
    spInputPlanCompanyPercentBuyingPlanPred: TCurrencyField;
    spInputPlanCompanyBalance: TCurrencyField;
    spInputPlanCompanyPercentSalePlan: TCurrencyField;
    spInputPlanCompanyPercentSalePlanPred: TCurrencyField;
    spInputPlanCompanySummaInCurr: TBCDField;
    spInputPlanCompanyPercentNacCurr: TCurrencyField;
    spInputPlanCompanyPrib: TCurrencyField;
    spInputPlanCompanySummaPlanIn: TCurrencyField;
    spInputPlanCompanySummaPlanInPred: TCurrencyField;
    procedure spInputPlanCompanyCalcFields(DataSet: TDataSet);
    procedure spInputPlanCompanySummaPlanChange(Sender: TField);
    procedure spInputPlanCompanyPercentUpChange(Sender: TField);
    procedure acExcelExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acAddPercentPredSummaExecute(Sender: TObject);
    procedure acAddPercentPredPlanExecute(Sender: TObject);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure HideShowColumn(TipHide: integer);
    procedure DBGridEh1SumListAfterRecalcAll(Sender: TObject);
    procedure CalcFooterPercent(TipCalc, ResultColumnIndex, DivisorColumnIndex, DividendColumnIndex:integer);
    procedure DBGridEh1ColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    DatePlan:TDate;
    SearchString:string;
    ColumnMoved : Boolean;
    ColumnHide: integer;
  public
    lShop : Boolean;
    { Public declarations }
  end;

var
  fmBudget_InputPlanCompany: TfmBudget_InputPlanCompany;
  procedure Budget_InputPlanCompany;

implementation

uses GetMonth0, GetDate0, SelectItem0, qrInputPlanCompany0, SelectVidNakl0,
  data, IUtils, Utils;

{$R *.DFM}
procedure Budget_InputPlanCompany;
var
 Period:TPeriodDate;
 i, HideColumn:integer;
 VidNakl:string;
 Year,Month,Day:word;
begin
 Period:=GetMonth;
 if Period[1]=0 then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 i:=SelectItem('План',['Дистрибьюция','Прочее']);
 if i=-1 then exit;

 HideColumn := SelectItem('Показать',['Все','Только закупки','Только продажи','Все с закупочными ценами и прибылью']);
 if HideColumn=-1 then exit;

 fmBudget_InputPlanCompany:=TfmBudget_InputPlanCompany.Create(Application);
 try
 with fmBudget_InputPlanCompany do
  begin
   ColumnHide:= HideColumn;
   DecodeDate(Period[1],Year,Month,Day);
   fmBudget_InputPlanCompany.Caption:='План на '+format('%s %d г.',[MonthToString(Month,False),Year]);
   case i of
    0:fmBudget_InputPlanCompany.Caption:=fmBudget_InputPlanCompany.Caption+' дистрибьюция';
    1:fmBudget_InputPlanCompany.Caption:=fmBudget_InputPlanCompany.Caption+' прочее';
   end;
   lShop := False;
   DatePlan:=Period[1];
   spInputPlanCompany.ParamByName('@DatePlan').AsDate:=Period[1];
   spInputPlanCompany.ParamByName('@ToPrice').AsBoolean:=(i=0);
   spInputPlanCompany.ParamByName('@VidNakl').AsString:=VidNakl;
   spInputPlanCompany.Open;

   HideShowColumn(HideColumn);

   fmBudget_InputPlanCompany.ShowModal;
  end;
 finally
 fmBudget_InputPlanCompany.spInputPlanCompany.Close;
 fmBudget_InputPlanCompany.Free;
 end;
end;

procedure TfmBudget_InputPlanCompany.spInputPlanCompanyCalcFields(
  DataSet: TDataSet);
begin
 // Процент наценки
 if spInputPlanCompanySummaInPred.AsCurrency<>0 then
    spInputPlanCompanyPercentNac.AsCurrency:=((spInputPlanCompanySummaOutPred.AsCurrency/spInputPlanCompanySummaInPred.AsCurrency)-1)*100;
 if spInputPlanCompanySummaInCurr.AsCurrency<>0 then
    spInputPlanCompanyPercentNacCurr.AsCurrency:=((spInputPlanCompanySummaOutCurr.AsCurrency/spInputPlanCompanySummaInCurr.AsCurrency)-1)*100;

 // Прибыль
    spInputPlanCompanyPribPred.AsCurrency:=spInputPlanCompanySummaOutPred.AsCurrency-spInputPlanCompanySummaInPred.AsCurrency;
    spInputPlanCompanyPrib.AsCurrency:=spInputPlanCompanySummaOutCurr.AsCurrency-spInputPlanCompanySummaInCurr.AsCurrency;

 // Планируемая прибыль с учетом наценки
 if (spInputPlanCompanyPercentNac.AsCurrency+100)<>0 then
    spInputPlanCompanySummaNacCalc.AsCurrency:=spInputPlanCompanySummaPlan.AsCurrency*(spInputPlanCompanyPercentNac.AsCurrency/(spInputPlanCompanyPercentPlan.AsCurrency+100));

 // Проценты выполнения планов закупок
 if spInputPlanCompanySummaBuyingPlanPred.AsCurrency <> 0 then
    spInputPlanCompanyPercentBuyingPlanPred.AsCurrency :=100*spInputPlanCompanySummaBuyingPred.AsCurrency /spInputPlanCompanySummaBuyingPlanPred.AsCurrency;
 if spInputPlanCompanySummaBuyingPlan.AsCurrency <> 0 then
    spInputPlanCompanyPercentBuyingPlan.AsCurrency :=100*spInputPlanCompanySummaBuyingCurr.AsCurrency / spInputPlanCompanySummaBuyingPlan.AsCurrency;

 // Проценты выполнения планов продаж
 if spInputPlanCompanySummaPlanPred.AsCurrency <> 0 then
    spInputPlanCompanyPercentSalePlanPred.AsCurrency :=100*spInputPlanCompanySummaOutPred.AsCurrency /spInputPlanCompanySummaPlanPred.AsCurrency;
 if spInputPlanCompanySummaPlan.AsCurrency <> 0 then
    spInputPlanCompanyPercentSalePlan.AsCurrency :=100*spInputPlanCompanySummaOutCurr.AsCurrency / spInputPlanCompanySummaPlan.AsCurrency;

  // Сумма планов продаж во входных ценнах
 if (spInputPlanCompanyPercentNac.AsCurrency+100) <> 0 then
    spInputPlanCompanySummaPlanInPred.AsCurrency :=100*spInputPlanCompanySummaPlanPred.AsCurrency /(spInputPlanCompanyPercentPlanPred.AsCurrency+100);
 if (spInputPlanCompanyPercentNacCurr.AsCurrency+100) <> 0 then
    spInputPlanCompanySummaPlanIn.AsCurrency :=100*spInputPlanCompanySummaPlan.AsCurrency / (spInputPlanCompanyPercentPlan.AsCurrency+100);

  // Баланс
 if spInputPlanCompanySummaPlanIn.AsCurrency <> 0 then
    spInputPlanCompanyBalance.AsCurrency :=100*(spInputPlanCompanySummaBuyingPlan.AsCurrency /spInputPlanCompanySummaPlanIn.AsCurrency-1);
end;

procedure TfmBudget_InputPlanCompany.spInputPlanCompanySummaPlanChange(
  Sender: TField);
var
 OldEv:TFieldNotifyEvent;
begin
 if (spInputPlanCompanyPercentPlan.IsNull or (spInputPlanCompanyPercentPlan.AsCurrency = 0)) and
    (not spInputPlanCompanyPercentNac.IsNull) and (spInputPlanCompanyPercentNac.AsCurrency <> 0) then
    spInputPlanCompanyPercentPlan.AsCurrency := spInputPlanCompanyPercentNac.AsCurrency;

 quUpdatePlan.ParamByName('DatePlan').AsDate:=DatePlan;
 quUpdatePlan.ParamByName('CompanyNo').AsInteger:=spInputPlanCompanyCompanyNo.AsInteger;
 quUpdatePlan.ParamByName('Summa').AsFloat:=spInputPlanCompanySummaPlan.AsFloat;
 quUpdatePlan.ParamByName('PercentPlan').AsFloat:=spInputPlanCompanyPercentPlan.AsFloat;
 quUpdatePlan.ParamByName('SummaBuyingPlan').AsFloat:=spInputPlanCompanySummaBuyingPlan.AsFloat;
 quUpdatePlan.ExecSQL;

 OldEv:=spInputPlanCompanyPercentUp.OnChange;
 try
 spInputPlanCompanyPercentUp.OnChange:=nil;
 if spInputPlanCompanySummaOutPred.AsCurrency<>0 then
  spInputPlanCompanyPercentUp.AsCurrency:=((spInputPlanCompanySummaPlan.AsCurrency/spInputPlanCompanySummaOutPred.AsCurrency)-1)*100;
 finally
 spInputPlanCompanyPercentUp.OnChange:=OldEv;
 end;
 DBGridEh1SumListAfterRecalcAll(nil);
end;

procedure TfmBudget_InputPlanCompany.spInputPlanCompanyPercentUpChange(
  Sender: TField);
var
 OldEv:TFieldNotifyEvent;
begin
 OldEv:=spInputPlanCompanySummaPlanChange;
 try
 spInputPlanCompanySummaPlan.OnChange:=nil;
 spInputPlanCompanySummaPlan.AsCurrency:=spInputPlanCompanySummaOutPred.AsCurrency*
                                         (spInputPlanCompanyPercentUp.AsCurrency/100+1);

 if (spInputPlanCompanyPercentPlan.IsNull or (spInputPlanCompanyPercentPlan.AsCurrency = 0)) and
    (not spInputPlanCompanyPercentNac.IsNull) then
    spInputPlanCompanyPercentPlan.AsCurrency := spInputPlanCompanyPercentNac.AsCurrency;

 quUpdatePlan.ParamByName('DatePlan').AsDate:=DatePlan;
 quUpdatePlan.ParamByName('CompanyNo').AsInteger:=spInputPlanCompanyCompanyNo.AsInteger;
 quUpdatePlan.ParamByName('Summa').AsFloat:=spInputPlanCompanySummaPlan.AsCurrency;
 quUpdatePlan.ParamByName('PercentPlan').AsFloat:=spInputPlanCompanyPercentPlan.AsCurrency;
 quUpdatePlan.ParamByName('SummaBuyingPlan').AsFloat:=spInputPlanCompanySummaBuyingPlan.AsCurrency;
 quUpdatePlan.ExecSQL;

 finally
 spInputPlanCompanySummaPlan.OnChange:=OldEv;
 end;
 DBGridEh1SumListAfterRecalcAll(nil);
end;

procedure TfmBudget_InputPlanCompany.acExcelExecute(Sender: TObject);
var  Excel : TExcel;
     i,nRow:integer;
     CurrentFolder: string;
begin

 try
  if not CheckExcelInstall then begin
    ShowMessage('EXCEL не установлен');
    exit;
  end;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'План закупок и продаж';
  if SaveDialogForExcel.Execute then
   begin
    Screen.Cursor:=crHourGlass;

    For I:=0 to DBGridEh1.Columns.Count-1 do   // настройка видимых полей грида для вывода в Excel
      if DBGridEh1.Columns[i].Visible = true then
       begin
         spInputPlanCompany.FieldByName(DBGridEh1.Columns[i].FieldName).Origin:= DBGridEh1.Columns[i].Title.Caption;
         spInputPlanCompany.FieldByName(DBGridEh1.Columns[i].FieldName).Tag:= 1;
       end;
  {
    spInputPlanCompany.FieldByName('CompanyNo').Origin:= 'Код бренда';
    spInputPlanCompany.FieldByName('CompanyName').Origin:= 'Бренд';
    spInputPlanCompany.FieldByName('SummaBuyingPred').Origin:= 'Закупка| прошлый месяц| факт';
    spInputPlanCompany.FieldByName('SummaBuyingPlanPred').Origin:= 'Закупка| прошлый месяц| план';
    spInputPlanCompany.FieldByName('PercentBuyingPlanPred').Origin:= 'Закупка| прошлый месяц| %выпол- нения';
    spInputPlanCompany.FieldByName('SummaBuyingCurr').Origin:= 'Закупка| текущий месяц| факт';
    spInputPlanCompany.FieldByName('SummaBuyingPlan').Origin:= 'Закупка| текущий месяц| план';
    spInputPlanCompany.FieldByName('PercentBuyingPlan').Origin:= 'Закупка| текущий месяц| %выпол- нения';
    spInputPlanCompany.FieldByName('Balance').Origin:= 'Баланс';
    spInputPlanCompany.FieldByName('SummaInPred').Origin:= 'Продажа|предыдущий месяц|факт|закупочные цены';
    spInputPlanCompany.FieldByName('SummaOutPred').Origin:= 'Продажа|предыдущий месяц|факт|продажные цены';
    spInputPlanCompany.FieldByName('PercentNac').Origin:= 'Продажа|предыдущий месяц|факт|% наценки';
    spInputPlanCompany.FieldByName('PribPred').Origin:= 'Продажа|предыдущий месяц|факт|прибыль';
    spInputPlanCompany.FieldByName('SummaPlanInPred').Origin:= 'Продажа|предыдущий месяц|план|закупочные цены';
    spInputPlanCompany.FieldByName('SummaPlanPred').Origin:= 'Продажа|предыдущий месяц|план|продажные цены';
    spInputPlanCompany.FieldByName('PercentPlanPred').Origin:= 'Продажа|предыдущий месяц|план|% наценки';
    spInputPlanCompany.FieldByName('PercentSalePlanPred').Origin:= 'Продажа|предыдущий месяц|% выпол- нения плана';
    spInputPlanCompany.FieldByName('SummaInCurr').Origin:= 'Продажа|текущий месяц|факт|закупочные цены';
    spInputPlanCompany.FieldByName('SummaOutCurr').Origin:= 'Продажа|текущий месяц|факт|продажные цены';
    spInputPlanCompany.FieldByName('PercentNacCurr').Origin:= 'Продажа|текущий месяц|факт|% наценки';
    spInputPlanCompany.FieldByName('Prib').Origin:= 'Продажа|текущий месяц|факт|прибыль';
    spInputPlanCompany.FieldByName('SummaPlanIn').Origin:= 'Продажа|текущий месяц|план|закупочные цены';
    spInputPlanCompany.FieldByName('SummaPlan').Origin:= 'Продажа|текущий месяц|план|продажные цены';
    spInputPlanCompany.FieldByName('PercentPlan').Origin:= 'Продажа|текущий месяц|план|% наценки';
    spInputPlanCompany.FieldByName('SummaNacCalc').Origin:= 'Продажа|текущий месяц|план|прибыль';
    spInputPlanCompany.FieldByName('PercentUp').Origin:= 'Продажа|текущий месяц|план|% прироста';
    spInputPlanCompany.FieldByName('PercentSalePlan').Origin:= 'Продажа|текущий месяц|% выпол- нения плана';

    if ColumnHide = 3 then//Все с закупочными ценами и прибылью
      for I:=0 to spInputPlanCompany.FieldCount -1 do
        spInputPlanCompany.Fields[i].Tag:=1;

    if ColumnHide = 0 then//Все
     begin
      spInputPlanCompany.FieldByName('CompanyNo').Tag:=1;
      spInputPlanCompany.FieldByName('CompanyName').Tag:=1;

      spInputPlanCompany.FieldByName('SummaBuyingPred').Tag:=1;
      spInputPlanCompany.FieldByName('SummaBuyingPlanPred').Tag:=1;
      spInputPlanCompany.FieldByName('PercentBuyingPlanPred').Tag:=1;
      spInputPlanCompany.FieldByName('SummaBuyingCurr').Tag:=1;
      spInputPlanCompany.FieldByName('SummaBuyingPlan').Tag:=1;
      spInputPlanCompany.FieldByName('PercentBuyingPlan').Tag:=1;

      spInputPlanCompany.FieldByName('SummaOutPred').Tag:=1;
      spInputPlanCompany.FieldByName('PercentNac').Tag:=1;
      spInputPlanCompany.FieldByName('SummaPlanPred').Tag:=1;
      spInputPlanCompany.FieldByName('PercentPlanPred').Tag:=1;
      spInputPlanCompany.FieldByName('PercentSalePlanPred').Tag:=1;

      spInputPlanCompany.FieldByName('SummaOutCurr').Tag:=1;
      spInputPlanCompany.FieldByName('PercentNacCurr').Tag:=1;
      spInputPlanCompany.FieldByName('SummaPlan').Tag:=1;
      spInputPlanCompany.FieldByName('PercentPlan').Tag:=1;
      spInputPlanCompany.FieldByName('PercentUp').Tag:=1;
      spInputPlanCompany.FieldByName('PercentSalePlan').Tag:=1;
     end;

    if ColumnHide = 1 then//Только закупка
     begin
      spInputPlanCompany.FieldByName('CompanyNo').Tag:=1;
      spInputPlanCompany.FieldByName('CompanyName').Tag:=1;

      spInputPlanCompany.FieldByName('SummaBuyingPred').Tag:=1;
      spInputPlanCompany.FieldByName('SummaBuyingPlanPred').Tag:=1;
      spInputPlanCompany.FieldByName('PercentBuyingPlanPred').Tag:=1;
      spInputPlanCompany.FieldByName('SummaBuyingCurr').Tag:=1;
      spInputPlanCompany.FieldByName('SummaBuyingPlan').Tag:=1;
      spInputPlanCompany.FieldByName('PercentBuyingPlan').Tag:=1;
     end;

    if ColumnHide = 2 then//Только продажи
     begin
      spInputPlanCompany.FieldByName('CompanyNo').Tag:=1;
      spInputPlanCompany.FieldByName('CompanyName').Tag:=1;


      spInputPlanCompany.FieldByName('SummaOutPred').Tag:=1;
      spInputPlanCompany.FieldByName('PercentNac').Tag:=1;
      spInputPlanCompany.FieldByName('SummaPlanPred').Tag:=1;
      spInputPlanCompany.FieldByName('PercentPlanPred').Tag:=1;
      spInputPlanCompany.FieldByName('PercentSalePlanPred').Tag:=1;

      spInputPlanCompany.FieldByName('SummaOutCurr').Tag:=1;
      spInputPlanCompany.FieldByName('PercentNacCurr').Tag:=1;
      spInputPlanCompany.FieldByName('SummaPlan').Tag:=1;
      spInputPlanCompany.FieldByName('PercentPlan').Tag:=1;
      spInputPlanCompany.FieldByName('PercentUp').Tag:=1;
      spInputPlanCompany.FieldByName('PercentSalePlan').Tag:=1;
     end;
  }
    spInputPlanCompany.DisableControls;
    CreateAndShowExcelFilterColumn(SaveDialogForExcel.FileName, '1',spInputPlanCompany);
    spInputPlanCompany.EnableControls;

   end;

 finally
 Screen.Cursor:=crDefault;
 end;

 {
GetDir(0,CurrentFolder);
with dmDataModule do
begin
quGetPost.ParamByName('PostNo').AsInteger :=FirmNo;
quGetPost.Open;
SaveDialogForExcel.FileName := 'ПЛАН.xls';
quGetPost.Close;
end;
if SaveDialogForExcel.Execute then
begin
  Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
  with Excel do
  begin
   i:=1;
   NameSheet(1,'План');
   Header(i,11, Caption);
   HeaderCol(i, 1, 1,25, 'Производитель');
   HeaderCol(i, 2, 1,15, 'Предварительная сумма');
   HeaderCol(i, 3, 4,15, '% наценки');
   HeaderCol(i, 4, 4,15, 'Прибыль');
   HeaderCol(i, 5, 4,15, 'План');
   HeaderCol(i, 6, 4,15, 'План.% нац.');
   HeaderCol(i, 7, 4,15, 'План. закупок');
   HeaderCol(i, 8, 4,15, '% прироста');
   HeaderCol(i, 9, 4,15, 'Предварительная прибыль');
   HeaderCol(i, 10, 3,15, 'Фактическая сумма');
   HeaderCol(i, 11, 3,15, '% выполнения');
   with spInputPlanCompany do
     begin
       First;
       nRow := 5;
       while not EOF do
          begin
            InsertCell(i, 1, nRow,spInputPlanCompanyCompanyName.AsString );
            InsertCell(i, 2, nRow,ReplaceStr(spInputPlanCompanySummaOutPred.AsString,',','.'));
            InsertCell(i, 3, nRow,ReplaceStr(spInputPlanCompanyPercentNac.AsString,',','.'));
            InsertCell(i, 4, nRow,ReplaceStr(spInputPlanCompanyPribPred.AsString,',','.'));
            InsertCell(i, 5, nRow,ReplaceStr(spInputPlanCompanySummaPlan.AsString,',','.'));
            InsertCell(i, 6, nRow,ReplaceStr(spInputPlanCompanyPercentPlan.AsString,',','.'));
            InsertCell(i, 7, nRow,ReplaceStr(spInputPlanCompanySummaBuyingPlan.AsString,',','.'));
            InsertCell(i, 8, nRow,ReplaceStr(spInputPlanCompanyPercentUp.AsString,',','.'));
            InsertCell(i, 9, nRow,ReplaceStr(spInputPlanCompanySummaNacCalc.AsString,',','.'));
            InsertCell(i, 10, nRow,ReplaceStr(spInputPlanCompanySummaOutCurr.AsString,',','.'));
            InsertCell(i, 11, nRow,ReplaceStr(spInputPlanCompanyPercentSalePlan.AsString,',','.'));
            nRow := nRow+1;
            Next;
         end;
      BoldRow(i, nRow);
      InsertCell(i, 1, nRow,'ИТОГО :');
       EnableControls;
     end;
   Show;
   Save;
   Excel.Free;
 end;
end;   
  }
CurrentFolder := ExtractFilePath(ParamStr(0));
ChDir(CurrentFolder);
end;

procedure TfmBudget_InputPlanCompany.acPrintExecute(Sender: TObject);
begin
  qrInputPlanCompany:=TqrInputPlanCompany.Create(Application);
 try
   qrInputPlanCompany.qrlPlanTitle.Caption:=Caption;
   qrInputPlanCompany.Preview;
 finally
   qrInputPlanCompany.Free;
 end;
end;

procedure TfmBudget_InputPlanCompany.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmBudget_InputPlanCompany.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmBudget_InputPlanCompany.acAddPercentPredSummaExecute(Sender: TObject);
var
 S:string;
 Percent:Currency;
begin
 S:=format('%.2f',[0.00]);
 if InputQuery('Процент','Введите процент',S) then
  begin
   Percent:=StrToFloat(S);
   if (Percent<>0) and (Application.MessageBox('Вы уверены?','План',MB_YESNO)=IDYES) then
    begin
     spInputPlanCompany.DisableControls;
     spInputPlanCompany.First;
     while not spInputPlanCompany.Eof do
      begin
       spInputPlanCompany.Edit;
       spInputPlanCompanySummaPlan.AsCurrency:=spInputPlanCompanySummaOutPred.AsCurrency*((Percent/100)+1);
       spInputPlanCompany.Post;
       spInputPlanCompany.Next;
      end;
     spInputPlanCompany.EnableControls;
    end;
  end;
 DBGridEh1SumListAfterRecalcAll(nil);
end;

procedure TfmBudget_InputPlanCompany.acAddPercentPredPlanExecute(Sender: TObject);
var
 S:string;
 Percent:Currency;
begin
 S:=format('%.2f',[0.00]);
 if InputQuery('Процент','Введите процент',S) then
  begin
   Percent:=StrToFloat(S);
   if (Percent<>0) and (Application.MessageBox('Вы уверены?','План',MB_YESNO)=IDYES) then
    begin
     spInputPlanCompany.DisableControls;
     spInputPlanCompany.First;
     while not spInputPlanCompany.Eof do
      begin
       spInputPlanCompany.Edit;
       spInputPlanCompanySummaPlan.AsCurrency:=spInputPlanCompanySummaPlanPred.AsCurrency*((Percent/100)+1);
       spInputPlanCompany.Post;
       spInputPlanCompany.Next;
      end;
     spInputPlanCompany.EnableControls;
    end;
  end;
 DBGridEh1SumListAfterRecalcAll(nil);
end;

procedure TfmBudget_InputPlanCompany.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key in data.SearchSetWithoutDigits then
  begin
   SearchString:=SearchString+Key;
   Key:=chr(0);
   if not spInputPlanCompany.Locate('CompanyName',SearchString,[loCaseInsensitive,loPartialKey]) then
    SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end;
end;

procedure TfmBudget_InputPlanCompany.HideShowColumn(TipHide: integer);
var i : integer;
begin
 for i:= 1 to DBGridEh1.Columns.Count-1 do  DBGridEh1.Columns[i].Visible := True;
 if  TipHide IN [0,2] then
       begin
          DBGridEh1.Columns[8].Visible  := False;
          DBGridEh1.Columns[11].Visible := False;
          DBGridEh1.Columns[12].Visible := False;
          DBGridEh1.Columns[16].Visible := False;
          DBGridEh1.Columns[19].Visible := False;
          DBGridEh1.Columns[20].Visible := False;
          DBGridEh1.Columns[23].Visible := False;
       end;

 case TipHide of
  1 : for i:= 8 to DBGridEh1.Columns.Count-1 do DBGridEh1.Columns[i].Visible := False;
  2 : for i:= 1 to 6 do DBGridEh1.Columns[i].Visible := False;
 end;
end;

procedure TfmBudget_InputPlanCompany.DBGridEh1SumListAfterRecalcAll(
  Sender: TObject);
begin
if not ColumnMoved then
 begin
  // Закупка

  // % выполнения плана за прошлый месяц
  CalcFooterPercent(1,3,2,1);
  // % выполнения плана за текущий месяц
  CalcFooterPercent(1,6,5,4);

    // Продажа
    // Предыдущий фактическая наценка
  CalcFooterPercent(2,10,8,9);
    // Предыдущий планируемая наценка
  CalcFooterPercent(2,14,12,13);
    // % выполнения плана за прошлый месяц
  CalcFooterPercent(1,15,13,9);

    // Текущая фактическая наценка
   CalcFooterPercent(2,18,16,17);
    // Текущая планируемая наценка
  CalcFooterPercent(2,22,20,21);


   // % выполнения плана за текущий месяц
  CalcFooterPercent(1,25,21,17);
 end;

end;

procedure TfmBudget_InputPlanCompany.CalcFooterPercent(TipCalc,
  ResultColumnIndex, DivisorColumnIndex, DividendColumnIndex:integer);
var d : double;
begin
 case TipCalc of
  1 :
   begin
   if DBGridEh1.Columns.Items[DivisorColumnIndex].Footer.SumValue <> 0
       then d:= 100*DBGridEh1.Columns.Items[DividendColumnIndex].Footer.SumValue / DBGridEh1.Columns.Items[DivisorColumnIndex].Footer.SumValue
       else d:= 0;
   DBGridEh1.Columns.Items[ResultColumnIndex].Footer.Value := Format('%8.2f',[d]);
   end;
  2 :
   begin
   if DBGridEh1.Columns.Items[DivisorColumnIndex].Footer.SumValue <> 0
       then d:= 100*(DBGridEh1.Columns.Items[DividendColumnIndex].Footer.SumValue / DBGridEh1.Columns.Items[DivisorColumnIndex].Footer.SumValue-1)
       else d:= 0;
   DBGridEh1.Columns.Items[ResultColumnIndex].Footer.Value := Format('%8.2f',[d]);
   end;
 end;
end;

procedure TfmBudget_InputPlanCompany.DBGridEh1ColumnMoved(Sender: TObject;
  FromIndex, ToIndex: Integer);
begin
  ColumnMoved := True;
end;

procedure TfmBudget_InputPlanCompany.FormCreate(Sender: TObject);
begin
  ColumnMoved := False;
end;

end.
