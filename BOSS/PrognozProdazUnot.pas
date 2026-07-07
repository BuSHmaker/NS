unit PrognozProdazUnot;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, DB, DBTables, Grids, DBGridEh, Mask,
  ToolEdit, RXSpin, ComCtrls, ToolWin, ActnList, ExtCtrls, RXSwitch,
  RxMemDS, Buttons, TeEngine, Series, TeeProcs, Spin, frxClass, frxDBSet;

type
  TfrmPrognozProdaz = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    MonthEd: TComboBox;
    dsInputPlanDetail: TDataSource;
    InputPlanCompany: TStoredProc;
    ComboEdit1: TComboEdit;
    clbPoints: TCheckListBox;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    ActionList1: TActionList;
    AcExec: TAction;
    AcExit: TAction;
    mdInputPlanDetail: TRxMemoryData;
    mdInputPlanCompany: TRxMemoryData;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    DBGridEh1: TDBGridEh;
    mdInputPlanDetailPointNo: TIntegerField;
    mdInputPlanDetailCompanyName: TStringField;
    mdInputPlanDetailSummaOutPred: TCurrencyField;
    mdInputPlanDetailSummaOutCurr: TCurrencyField;
    mdInputPlanDetailSummaPlan: TCurrencyField;
    mdInputPlanDetailPercentUp: TCurrencyField;
    mdInputPlanDetailPointName: TStringField;
    DBGridEh2: TDBGridEh;
    dsInputPlanCompany: TDataSource;
    mdInputPlanCompanyPointNo: TIntegerField;
    mdInputPlanCompanyPointName: TStringField;
    mdInputPlanCompanyCompanyName: TStringField;
    mdInputPlanCompanySummaOutPred: TCurrencyField;
    mdInputPlanCompanySummaOutCurr: TCurrencyField;
    mdInputPlanCompanySummaPlan: TCurrencyField;
    mdInputPlanCompanyPercentUp: TCurrencyField;
    StatusBar1: TStatusBar;
    ProgressBar1: TProgressBar;
    spYear: TSpinEdit;
    ToolButton4: TToolButton;
    acShowDetail: TAction;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    cbToPrice: TComboBox;
    frxDBDataset1: TfrxDBDataset;
    frxDBDataset2: TfrxDBDataset;
    Memo1: TMemo;
    frxReport1: TfrxReport;
    Print: TAction;
    ToolButton7: TToolButton;
    mdInputPlanDetailPercentExec: TCurrencyField;
    mdInputPlanCompanyPercentExec: TCurrencyField;
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure clbPointsExit(Sender: TObject);
    procedure clbPointsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure AcExecExecute(Sender: TObject);
    procedure mdInputPlanDetailCalcFields(DataSet: TDataSet);
    procedure mdInputPlanDetailFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure AcExitExecute(Sender: TObject);
    procedure acShowDetailExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure PrintExecute(Sender: TObject);
    procedure mdInputPlanCompanyCalcFields(DataSet: TDataSet);
  private
  Points:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrognozProdaz: TfrmPrognozProdaz;
  Procedure PrognozProdaz;
implementation

uses Data0, SelectVidNakl0, EditPlanCompany0, PrintUniversalUnit;

{$R *.dfm}
Procedure PrognozProdaz;
Begin
Try
 frmPrognozProdaz:=TfrmPrognozProdaz.Create(Application);
 frmPrognozProdaz.ShowModal;
finally
 frmPrognozProdaz.Free;
end
end;

procedure TfrmPrognozProdaz.ComboEdit1ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbPoints.Width:=ComboEdit1.Width;
 clbPoints.Height:=225;
 P.x:=0;
 P.y:=ComboEdit1.Height;
 clbPoints.Left:=frmPrognozProdaz.ScreenToClient(ComboEdit1.ClientToScreen(P)).x;
 clbPoints.Top:=frmPrognozProdaz.ScreenToClient(ComboEdit1.ClientToScreen(P)).y;
 clbPoints.Ctl3D:=False;
 clbPoints.Show;
 clbPoints.SetFocus;
end;

procedure TfrmPrognozProdaz.clbPointsExit(Sender: TObject);
var
 i:integer;
begin
 clbPoints.Visible:=False;
 Points:='';
 ComboEdit1.Text:='';
 for i:=0 to clbPoints.Items.Count-1 do
  begin
   if clbPoints.Checked[i] then
    begin
     Points:=Points+IntToStr(Integer(clbPoints.Items.Objects[i]))+',';
     ComboEdit1.Text:=ComboEdit1.Text+clbPoints.Items[i]+',';
    end
  end;
 if Length(Points)>0 then
  begin
   Points:='('+Points;
   Points[Length(Points)]:=')';
  end;
end;
procedure TfrmPrognozProdaz.clbPointsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbPoints.Items.Count-1 do
                clbPoints.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbPoints.Items.Count-1 do
                clbPoints.Checked[i]:=True;
              end;
  VK_RETURN:frmPrognozProdaz.SelectNext(clbPoints,True,True); //потеря фокуса
 end;
end;

procedure TfrmPrognozProdaz.FormShow(Sender: TObject);
Var i:integer;
    y,m,d:word;
begin
 dmDataModule.quPoints.Open;
 dmDataModule.quPoints.First;
 clbPoints.Items.Clear;
 while not dmDataModule.quPoints.Eof do
 begin
  i:=clbPoints.Items.AddObject(dmDataModule.quPointsPointName.AsString,TObject(dmDataModule.quPointsPointNo.AsInteger));
  clbPoints.Checked[i]:=True;
  dmDataModule.quPoints.Next;
 end;
 dmDataModule.quPoints.Close;
 ComboEdit1.Text:='';
 clbPointsExit(nil);

 DecodeDate(Date(),y,m,d);
 MonthEd.ItemIndex:=m-1;
 spYear.Value:=Y;
 frmPrognozProdaz.WindowState:=wsMaximized;
end;

procedure TfrmPrognozProdaz.AcExecExecute(Sender: TObject);
var
 s:string;
begin
 if clbPoints.Visible then clbPointsExit(nil);
 InputPlanCompany.Close;

 s:=SelectVidNakl(2);
 if s='' then exit;

 StatusBar1.Panels.Items[0].Text:='Выполнение запроса...';
 Application.ProcessMessages;
 InputPlanCompany.ParamByName('@VidNakl').AsString:=s;
 if cbToPrice.ItemIndex=0 then
  InputPlanCompany.ParamByName('@ToPrice').AsInteger:=1
 else
  InputPlanCompany.ParamByName('@ToPrice').AsInteger:=0;

 InputPlanCompany.ParamByName('@DatePlan').AsDate:=StrToDate('01.'+IntToStr(MonthEd.ItemIndex+1)+'.'+IntToStr(spYear.Value));
 InputPlanCompany.ParamByName('@Points').AsString:=Points;
 try
 mdInputPlanDetail.DisableControls;
 mdInputPlanCompany.DisableControls;

 InputPlanCompany.Open;
 StatusBar1.Panels.Items[0].Text:='Обработка запроса...';
 ProgressBar1.Max:=InputPlanCompany.RecordCount+1;
 ProgressBar1.Position:=0;
 Application.ProcessMessages;
 InputPlanCompany.First;
 mdInputPlanDetail.Close;
 mdInputPlanCompany.Close;
 mdInputPlanDetail.Open;
 mdInputPlanCompany.Open;
 while not(InputPlanCompany.Eof) do
 begin
  mdInputPlanDetail.Append;
  mdInputPlanDetailPointNo.AsInteger:=InputPlanCompany.fieldByName('PointNo').AsInteger;
  mdInputPlanDetailCompanyName.AsString:=InputPlanCompany.fieldByName('CompanyName').AsString;
  mdInputPlanDetailSummaOutPred.AsCurrency:=InputPlanCompany.fieldByName('SummaOutPred').AsCurrency;
  mdInputPlanDetailSummaOutCurr.AsCurrency:=InputPlanCompany.fieldByName('SummaOutCurr').AsCurrency;
  mdInputPlanDetailSummaPlan.AsCurrency:=InputPlanCompany.fieldByName('SummaPlan').AsCurrency;
  mdInputPlanDetailPercentUp.AsCurrency:=InputPlanCompany.fieldByName('PercentUp').AsCurrency;
  mdInputPlanDetail.Post;
  if mdInputPlanCompany.Locate('CompanyName',InputPlanCompany.fieldByName('CompanyName').AsString,[])
  then
  Begin
   mdInputPlanCompany.Edit;
   mdInputPlanCompanySummaOutPred.AsCurrency:=mdInputPlanCompanySummaOutPred.AsCurrency+InputPlanCompany.fieldByName('SummaOutPred').AsCurrency;
   mdInputPlanCompanySummaOutCurr.AsCurrency:=mdInputPlanCompanySummaOutCurr.AsCurrency+InputPlanCompany.fieldByName('SummaOutCurr').AsCurrency;
   mdInputPlanCompanySummaPlan.AsCurrency:=mdInputPlanCompanySummaPlan.AsCurrency+InputPlanCompany.fieldByName('SummaPlan').AsCurrency;
   mdInputPlanCompanyPercentUp.AsCurrency:=(mdInputPlanCompanyPercentUp.AsCurrency+InputPlanCompany.fieldByName('PercentUp').AsCurrency)/2;
   mdInputPlanCompany.Post;
  end
  Else
  Begin
   mdInputPlanCompany.Append;
   mdInputPlanCompanyCompanyName.AsString:=InputPlanCompany.fieldByName('CompanyName').AsString;
   mdInputPlanCompanySummaOutPred.AsCurrency:=InputPlanCompany.fieldByName('SummaOutPred').AsCurrency;
   mdInputPlanCompanySummaOutCurr.AsCurrency:=InputPlanCompany.fieldByName('SummaOutCurr').AsCurrency;
   mdInputPlanCompanySummaPlan.AsCurrency:=InputPlanCompany.fieldByName('SummaPlan').AsCurrency;
   mdInputPlanCompanyPercentUp.AsCurrency:=InputPlanCompany.fieldByName('PercentUp').AsCurrency;
   mdInputPlanCompany.Post;
  End;
  ProgressBar1.Position:=ProgressBar1.Position+1;
  InputPlanCompany.Next;
 end;    // while
 DBGridEh1.Columns[3].Title.Caption:='Сумма|'+ MonthEd.Items.Strings[MonthEd.itemIndex];
 DBGridEh2.Columns[4].Title.Caption:='Сумма|'+ MonthEd.Items.Strings[MonthEd.itemIndex];
 finally
  mdInputPlanDetail.EnableControls;
  mdInputPlanCompany.EnableControls;
  ProgressBar1.Position:=0;
  StatusBar1.Panels.Items[0].Text:='';
 end;
 mdInputPlanCompany.SortOnFields('CompanyName');
 mdInputPlanDetail.SortOnFields('CompanyName');
end;

procedure TfrmPrognozProdaz.mdInputPlanDetailCalcFields(DataSet: TDataSet);
Var i:integer;
begin
for i:=0 to clbPoints.Items.Count-1 do
if Integer(clbPoints.Items.Objects[i])=mdInputPlanDetailPointNo.AsInteger then
   mdInputPlanDetailPointName.AsString:=clbPoints.Items.Strings[i];
if mdInputPlanDetailSummaPlan.AsCurrency<>0 then
   mdInputPlanDetailPercentExec.AsCurrency:=(mdInputPlanDetailSummaOutCurr.AsCurrency / mdInputPlanDetailSummaPlan.AsCurrency)*100
else mdInputPlanDetailPercentExec.AsCurrency:=0;
end;

procedure TfrmPrognozProdaz.mdInputPlanDetailFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=mdInputPlanDetailCompanyName.AsString=mdInputPlanCompanyCompanyName.AsString;
end;

procedure TfrmPrognozProdaz.AcExitExecute(Sender: TObject);
begin
frmPrognozProdaz.Close;
end;

procedure TfrmPrognozProdaz.acShowDetailExecute(Sender: TObject);
begin
 EditPlanCompany;
end;

procedure TfrmPrognozProdaz.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
if VarName='Title' then
   Value:='за '+MonthEd.Text+' '+spYear.Text+'года';
end;

procedure TfrmPrognozProdaz.PrintExecute(Sender: TObject);
begin
if PageControl1.ActivePageIndex=0 then
   PrintToFr3(DBGridEh1,'Сжатый отчёт по продажам', 'за '+MonthEd.Text+' '+spYear.Text+'года.'+ '{'+cbToPrice.Text+'}'+'; {'+ComboEdit1.Text+'}')
else
   PrintToFr3(DBGridEh2,'Развёрнутый отчёт по продажам', 'за '+MonthEd.Text+' '+spYear.Text+'года.'+ '{'+cbToPrice.Text+'}'+'; {'+ComboEdit1.Text+'}');
end;

procedure TfrmPrognozProdaz.mdInputPlanCompanyCalcFields(
  DataSet: TDataSet);
begin
if mdInputPlanCompanySummaPlan.AsCurrency<>0 then
   mdInputPlanCompanyPercentExec.AsCurrency:=(mdInputPlanCompanySummaOutCurr.AsCurrency / mdInputPlanCompanySummaPlan.AsCurrency)*100
else mdInputPlanCompanyPercentExec.AsCurrency:=0;

end;

end.
