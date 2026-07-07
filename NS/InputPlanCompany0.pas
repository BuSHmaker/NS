unit InputPlanCompany0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Buttons, Grids, DBGrids, RXDBCtrl, ExtCtrls,
  ActnList, Menus, ComCtrls, ToolWin;

type
  TfmInputPlanCompany = class(TForm)
    RxDBGrid1: TRxDBGrid;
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
    spInputPlanCompanyPercendDone: TBCDField;
    UpdateSQL1: TUpdateSQL;
    quUpdatePlan: TQuery;
    quUpdatePlanShop: TQuery;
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
    procedure spInputPlanCompanyCalcFields(DataSet: TDataSet);
    procedure spInputPlanCompanySummaPlanChange(Sender: TField);
    procedure spInputPlanCompanyPercentUpChange(Sender: TField);
    procedure acExcelExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acAddPercentPredSummaExecute(Sender: TObject);
    procedure acAddPercentPredPlanExecute(Sender: TObject);
  private
    { Private declarations }
    DatePlan:TDate;
    SearchString:string;
  public
    lShop : Boolean;
    { Public declarations }
  end;

var
  fmInputPlanCompany: TfmInputPlanCompany;
  procedure InputPlanCompany;
  procedure InputPlanCompanyShop;

implementation

uses GetMonth0, GetDate0, SelectItem0, qrInputPlanCompany0, SelectVidNakl0,
  data, IUtils, Utils;

{$R *.DFM}
procedure InputPlanCompanyShop;
var
 Period:TPeriodDate;
 i,j:integer;
 VidNakl:string;
 SavedParams: TParams;
 TempParam : TParam;
 Year,Month,Day:word;
begin

 Period:=GetMonth;
 if Period[1]=0 then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 i:=SelectItem('План',['Дистрибьюция','Прочее']);
 if i=-1 then exit;

 fmInputPlanCompany:=TfmInputPlanCompany.Create(Application);
 SavedParams := TParams.Create;
 try
 with fmInputPlanCompany do
  begin
   DecodeDate(Period[1],Year,Month,Day);
   fmInputPlanCompany.Caption:='План на '+format('%s %d г.',[MonthToString(Month,False),Year]);
   lShop := True;
   DatePlan:=Period[1];
   SavedParams.Assign(spInputPlanCompany.Params);
   spInputPlanCompany.StoredProcName := 'dbo.InputPlanCompanyShop';
   //for j:=0 to 3 do
   while spInputPlanCompany.Params.Count <> 0 do
    begin
      TempParam := spInputPlanCompany.Params[0];
      spInputPlanCompany.Params.RemoveParam(TempParam);
    end;
    for j:=0 to SavedParams.Count-1 do spInputPlanCompany.Params.
    CreateParam(SavedParams[j].DataType ,SavedParams[j].Name ,SavedParams[j].ParamType);
    // AddParam(SavedParams[j]);
    //CopyParams(SavedParams);
 //   for j:=1 to 3 do spInputPlanCompany.Params.AddParam(); ParamType := ptInput;
   spInputPlanCompany.ParamByName('@DatePlan').Value :=Period[1];
   spInputPlanCompany.ParamByName('@ToPrice').Value  :=(i=0);
   spInputPlanCompany.ParamByName('@VidNakl').Value  :=VidNakl;
   spInputPlanCompany.Prepare;
   spInputPlanCompany.Open;
   fmInputPlanCompany.ShowModal;
  end;
 finally
 fmInputPlanCompany.spInputPlanCompany.Close;
 SavedParams.Free;
 fmInputPlanCompany.Free;
 end;
end;

procedure InputPlanCompany;
var
 Period:TPeriodDate;
 i:integer;
 VidNakl:string;
 Year,Month,Day:word;
begin
 Period:=GetMonth;
 if Period[1]=0 then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 i:=SelectItem('План',['Дистрибьюция','Прочее']);
 if i=-1 then exit;

 fmInputPlanCompany:=TfmInputPlanCompany.Create(Application);
 try
 with fmInputPlanCompany do
  begin
   DecodeDate(Period[1],Year,Month,Day);
   fmInputPlanCompany.Caption:='План на '+format('%s %d г.',[MonthToString(Month,False),Year]);
   case i of
    0:fmInputPlanCompany.Caption:=fmInputPlanCompany.Caption+' дистрибьюция';
    1:fmInputPlanCompany.Caption:=fmInputPlanCompany.Caption+' прочее';
   end;
   lShop := False;
   DatePlan:=Period[1];
   spInputPlanCompany.ParamByName('@DatePlan').AsDate:=Period[1];
   spInputPlanCompany.ParamByName('@ToPrice').AsBoolean:=(i=0);
   spInputPlanCompany.ParamByName('@VidNakl').AsString:=VidNakl;
   spInputPlanCompany.Open;
   fmInputPlanCompany.ShowModal;
  end;
 finally
 fmInputPlanCompany.spInputPlanCompany.Close;
 fmInputPlanCompany.Free;
 end;
end;

procedure TfmInputPlanCompany.spInputPlanCompanyCalcFields(
  DataSet: TDataSet);
begin
 if spInputPlanCompanySummaInPred.AsCurrency<>0 then
    spInputPlanCompanyPercentNac.AsCurrency:=((spInputPlanCompanySummaOutPred.AsCurrency/spInputPlanCompanySummaInPred.AsCurrency)-1)*100;
 spInputPlanCompanyPribPred.AsCurrency:=spInputPlanCompanySummaOutPred.AsCurrency-spInputPlanCompanySummaInPred.AsCurrency;
{ if spInputPlanCompanySummaOutPred.AsCurrency<>0 then
  spInputPlanCompanyPercentUp.AsCurrency:=((spInputPlanCompanySummaPlan.AsCurrency/spInputPlanCompanySummaOutPred.AsCurrency)-1)*100;
  }
 if (spInputPlanCompanyPercentNac.AsCurrency+100)<>0 then
    spInputPlanCompanySummaNacCalc.AsCurrency:=spInputPlanCompanySummaPlan.AsCurrency*(spInputPlanCompanyPercentNac.AsCurrency/(spInputPlanCompanyPercentNac.AsCurrency+100));
 if spInputPlanCompanySummaPlan.AsCurrency<>0 then
    spInputPlanCompanyPercendDone.AsCurrency:=((spInputPlanCompanySummaOutCurr.AsCurrency/spInputPlanCompanySummaPlan.AsCurrency))*100;
end;

procedure TfmInputPlanCompany.spInputPlanCompanySummaPlanChange(
  Sender: TField);
var
 OldEv:TFieldNotifyEvent;
begin
 if lShop then
    begin
     quUpdatePlanShop.ParamByName('DatePlan').AsDate:=DatePlan;
     quUpdatePlanShop.ParamByName('CompanyNo').AsInteger:=spInputPlanCompanyCompanyNo.AsInteger;
     quUpdatePlanShop.ParamByName('Summa').AsFloat:=spInputPlanCompanySummaPlan.AsFloat;
     quUpdatePlanShop.ExecSQL;
    end
    else
    begin
     quUpdatePlan.ParamByName('DatePlan').AsDate:=DatePlan;
     quUpdatePlan.ParamByName('CompanyNo').AsInteger:=spInputPlanCompanyCompanyNo.AsInteger;
     quUpdatePlan.ParamByName('Summa').AsFloat:=spInputPlanCompanySummaPlan.AsFloat;
     quUpdatePlan.ParamByName('PercentPlan').AsFloat:=spInputPlanCompanyPercentPlan.AsFloat;
     quUpdatePlan.ParamByName('SummaBuyingPlan').AsFloat:=spInputPlanCompanySummaBuyingPlan.AsFloat;
     quUpdatePlan.ExecSQL;
    end;

 OldEv:=spInputPlanCompanyPercentUp.OnChange;
 try
 spInputPlanCompanyPercentUp.OnChange:=nil;
 if spInputPlanCompanySummaOutPred.AsCurrency<>0 then
  spInputPlanCompanyPercentUp.AsCurrency:=((spInputPlanCompanySummaPlan.AsCurrency/spInputPlanCompanySummaOutPred.AsCurrency)-1)*100;
 finally
 spInputPlanCompanyPercentUp.OnChange:=OldEv;
 end;
end;

procedure TfmInputPlanCompany.spInputPlanCompanyPercentUpChange(
  Sender: TField);
var
 OldEv:TFieldNotifyEvent;
begin
 OldEv:=spInputPlanCompanySummaPlanChange;
 try
 spInputPlanCompanySummaPlan.OnChange:=nil;
 spInputPlanCompanySummaPlan.AsCurrency:=spInputPlanCompanySummaOutPred.AsCurrency*
                                         (spInputPlanCompanyPercentUp.AsCurrency/100+1);
 if lShop then
    begin
     quUpdatePlanShop.ParamByName('DatePlan').AsDate:=DatePlan;
     quUpdatePlanShop.ParamByName('CompanyNo').AsInteger:=spInputPlanCompanyCompanyNo.AsInteger;
     quUpdatePlanShop.ParamByName('Summa').AsFloat:=spInputPlanCompanySummaPlan.AsFloat;
     quUpdatePlanShop.ExecSQL;
    end
    else
    begin
     quUpdatePlan.ParamByName('DatePlan').AsDate:=DatePlan;
     quUpdatePlan.ParamByName('CompanyNo').AsInteger:=spInputPlanCompanyCompanyNo.AsInteger;
     quUpdatePlan.ParamByName('Summa').AsFloat:=spInputPlanCompanySummaPlan.AsFloat;
     quUpdatePlan.ParamByName('PercentPlan').AsFloat:=spInputPlanCompanyPercentPlan.AsFloat;
     quUpdatePlan.ParamByName('SummaBuyingPlan').AsFloat:=spInputPlanCompanySummaBuyingPlan.AsFloat;
     quUpdatePlan.ExecSQL;
    end;

 finally
 spInputPlanCompanySummaPlan.OnChange:=OldEv;
 end;
end;

procedure TfmInputPlanCompany.acExcelExecute(Sender: TObject);
var  Excel : TExcel;
     i,nRow:integer;
     CurrentFolder: string;
begin
GetDir(0,CurrentFolder);
with dmDataModule do
begin
quGetPost.ParamByName('PostNo').AsInteger :=FirmNo;
quGetPost.Open;
SaveDialogForExcel.FileName := 'ПЛАН .xls';
quGetPost.Close;
end;
if SaveDialogForExcel.Execute then
begin
  Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
  with Excel do
  begin
   i:=1;
   NameSheet(1,'План');
   Header(i,11, fmInputPlanCompany.Caption);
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
            InsertCell(i, 11, nRow,ReplaceStr(spInputPlanCompanyPercendDone.AsString,',','.'));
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

CurrentFolder := ExtractFilePath(ParamStr(0));
ChDir(CurrentFolder);
end;

procedure TfmInputPlanCompany.acPrintExecute(Sender: TObject);
begin
  qrInputPlanCompany:=TqrInputPlanCompany.Create(Application);
 try
   qrInputPlanCompany.qrlPlanTitle.Caption:=fmInputPlanCompany.Caption;
   qrInputPlanCompany.Preview;
 finally
   qrInputPlanCompany.Free;
 end;
end;

procedure TfmInputPlanCompany.acExitExecute(Sender: TObject);
begin
 fmInputPlanCompany.Close;
end;

procedure TfmInputPlanCompany.RxDBGrid1KeyPress(Sender: TObject;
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

procedure TfmInputPlanCompany.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmInputPlanCompany.acAddPercentPredSummaExecute(Sender: TObject);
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

end;

procedure TfmInputPlanCompany.acAddPercentPredPlanExecute(Sender: TObject);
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
end;

end.
