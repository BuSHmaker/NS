unit InputPlanArticles0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGridEh, ComCtrls, ToolWin, ExtCtrls, DBTables,
  ActnList, frxClass, frxDBSet, Menus;
const CountFooterColumns = 4;
type
  TfmInputPlanArticles = class(TForm)
    spInputPlanArticles: TStoredProc;
    Panel1: TPanel;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    dsInputPlanArticles: TDataSource;
    DBGridEh1: TDBGridEh;
    spInputPlanArticlesGroupArticleID: TSmallintField;
    spInputPlanArticlesDESCR: TStringField;
    spInputPlanArticlesParentArticleID: TSmallintField;
    spInputPlanArticlesSummaPred: TBCDField;
    spInputPlanArticlesSummaCurr: TBCDField;
    spInputPlanArticlesSummaPlan: TBCDField;
    spInputPlanArticlesSummaPlanPred: TBCDField;
    spInputPlanArticlesLevelNo: TIntegerField;
    spInputPlanArticlesArticleID: TSmallintField;
    spInputPlanArticlesExistChild: TBooleanField;
    ActionList1: TActionList;
    acExit: TAction;
    acPrint: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    UpdateSQL1: TUpdateSQL;
    quUpdatePlan: TQuery;
    frxDBDataset1: TfrxDBDataset;
    spInputPlanArticlesPercentPrev: TCurrencyField;
    spInputPlanArticlesPercentCurr: TCurrencyField;
    frxReport1: TfrxReport;
    acSelect: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    ToolButton3: TToolButton;
    procedure acExitExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure spInputPlanArticlesAfterPost(DataSet: TDataSet);
    procedure spInputPlanArticlesSummaPlanChange(Sender: TField);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure acPrintExecute(Sender: TObject);
    procedure spInputPlanArticlesCalcFields(DataSet: TDataSet);
    procedure DBGridEh1GetCellParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; State: TGridDrawState);
    procedure acSelectExecute(Sender: TObject);
  private
    { Private declarations }
  public
    DatePlan, DateBegin, DateEnd : TDate;
    Buhs : string;
    SumFooters: array[1..CountFooterColumns] of Double;
    procedure ReCalcFooter;
    procedure ShowCalcFooter;
    { Public declarations }
  end;

var
  fmInputPlanArticles: TfmInputPlanArticles;
procedure InputPlanArticles;

implementation

uses data, Utils, GetMonth0,GetDate0, SelTip, PlatKassaArticle0;

{$R *.dfm}
procedure InputPlanArticles;
var
 Buh : string;
 Period:TPeriodDate;
 Year,Month,Day:word;
begin

 Period:=GetMonth;
 if Period[1]=0 then exit;

 Buh:=SelectTip(True);
 if Buh='' then exit;

 fmInputPlanArticles:= TfmInputPlanArticles.Create(Application);
 DecodeDate(Period[1],Year,Month,Day);
 fmInputPlanArticles.DatePlan := Period[1];
 try
   with fmInputPlanArticles do
     begin
       Buhs := Buh;
       DateBegin := Period[1];
       DateEnd   := Period[2];
       fmInputPlanArticles.Caption:='План прочих доходов и затрат на '+format('%s %d г.',[MonthToString(Month,False),Year]);
       spInputPlanArticles.ParamByName('@DatePlan').AsDate := Period[1];
       spInputPlanArticles.ParamByName('@Buhs').AsString := Buh;
       spInputPlanArticles.Open;
       ReCalcFooter;
     end;

   fmInputPlanArticles.ShowModal;
 finally
   fmInputPlanArticles.Free
 end;
end;
procedure TfmInputPlanArticles.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmInputPlanArticles.ReCalcFooter;
var i : integer;
begin
  spInputPlanArticles.First;
  for i:= 1 to CountFooterColumns do SumFooters[i] := 0;
  while not spInputPlanArticles.Eof do
    begin
     if not spInputPlanArticlesExistChild.AsBoolean then
      begin
       SumFooters[1] := SumFooters[1]+spInputPlanArticlesSummaPred.AsCurrency;
       SumFooters[2] := SumFooters[2]+spInputPlanArticlesSummaPlanPred.AsCurrency;
       SumFooters[3] := SumFooters[3]+spInputPlanArticlesSummaCurr.AsCurrency;
       SumFooters[4] := SumFooters[4]+spInputPlanArticlesSummaPlan.AsCurrency;
      end;
      spInputPlanArticles.Next;
    end;
  spInputPlanArticles.First;
end;

procedure TfmInputPlanArticles.ShowCalcFooter;
var 
    d : double;
begin
  DBGridEh1.Columns[1].Footer.Value := Format('%.2n', [SumFooters[1]]);
  DBGridEh1.Columns[2].Footer.Value := Format('%.2n', [SumFooters[2]]);
  if SumFooters[2] <> 0 then d := 100 * SumFooters[1]/ SumFooters[2]
                        else d := 0;
  DBGridEh1.Columns[3].Footer.Value := Format('%.2f', [d]);
  DBGridEh1.Columns[4].Footer.Value := Format('%.2n', [SumFooters[3]]);
  DBGridEh1.Columns[5].Footer.Value := Format('%.2n', [SumFooters[4]]);
  if SumFooters[4] <> 0 then d := 100 * SumFooters[3]/ SumFooters[4]
                        else d := 0 ;
  DBGridEh1.Columns[6].Footer.Value := Format('%.2f', [d]);
end;

procedure TfmInputPlanArticles.FormShow(Sender: TObject);
begin
  ShowCalcFooter;
end;

procedure TfmInputPlanArticles.spInputPlanArticlesAfterPost(
  DataSet: TDataSet);
var ArticleID : Integer;
begin
 ArticleID := spInputPlanArticlesArticleID.AsInteger;
 spInputPlanArticles.DisableControls;
 spInputPlanArticles.Close;
 spInputPlanArticles.Open;
 ReCalcFooter;
 ShowCalcFooter;
 spInputPlanArticles.Locate('ArticleID', ArticleID,[]);
 spInputPlanArticles.EnableControls;
end;

procedure TfmInputPlanArticles.spInputPlanArticlesSummaPlanChange(
  Sender: TField);
var
 OldEv:TFieldNotifyEvent;
begin
 if spInputPlanArticlesExistChild.AsBoolean then spInputPlanArticles.RevertRecord
   else
    begin
       quUpdatePlan.ParamByName('DatePlan').AsDate:=DatePlan;
       quUpdatePlan.ParamByName('ArticleID').AsInteger:=spInputPlanArticlesArticleID.AsInteger;
       quUpdatePlan.ParamByName('SummaPlan').AsFloat:=spInputPlanArticlesSummaPlan.AsFloat;
       quUpdatePlan.ExecSQL;

       OldEv:=spInputPlanArticlesSummaPlan.OnChange;
       try
       spInputPlanArticlesSummaPlan.OnChange:=nil;
      // if spInputPlanCompanySummaOutPred.AsCurrency<>0 then
      //  spInputPlanCompanyPercentUp.AsCurrency:=((spInputPlanCompanySummaPlan.AsCurrency/spInputPlanCompanySummaOutPred.AsCurrency)-1)*100;
       finally
       spInputPlanArticlesSummaPlan.OnChange:=OldEv;
       end;
      // DBGridEh1SumListAfterRecalcAll(nil);
    end;
end;

procedure TfmInputPlanArticles.frxReport1GetValue(const VarName: String;
  var Value: Variant);
var Year,Month,Day, PrevYear,PrevMonth : word;
begin
 DecodeDate(fmInputPlanArticles.DatePlan,Year,Month,Day);
 if Month = 1 then
               begin
                PrevMonth := 12;
                PrevYear  := Year - 1;
               end
              else
               begin
                PrevMonth := Month - 1;
                PrevYear  := Year;
               end;


  if VarName = 'RepTitle' then Value := Caption;
  if VarName = 'PrevMonth' then Value := format('%s %d г.',[MonthToString(PrevMonth,False),PrevYear]);
  if VarName = 'CurrMonth' then Value := format('%s %d г.',[MonthToString(Month,False),Year]);;
  if VarName = 'SummaPred'     then Value := DBGridEh1.Columns[1].Footer.Value;
  if VarName = 'SummaPlanPred' then Value := DBGridEh1.Columns[2].Footer.Value;
  if VarName = 'PercentPred'   then Value := DBGridEh1.Columns[3].Footer.Value;
  if VarName = 'SummaCurr'     then Value := DBGridEh1.Columns[4].Footer.Value;
  if VarName = 'SummaPlan'     then Value := DBGridEh1.Columns[5].Footer.Value;
  if VarName = 'PercentCurr'   then Value := DBGridEh1.Columns[6].Footer.Value;
end;

procedure TfmInputPlanArticles.acPrintExecute(Sender: TObject);
begin
 frxReport1.LoadFromFile(PathFR3+'PlanArticles0.fr3');
 frxReport1.ShowReport;
end;

procedure TfmInputPlanArticles.spInputPlanArticlesCalcFields(DataSet: TDataSet);
begin
 if spInputPlanArticlesSummaPlanPred.AsCurrency <> 0
     then spInputPlanArticlesPercentPrev.AsCurrency := 100 * spInputPlanArticlesSummaPred.AsCurrency / spInputPlanArticlesSummaPlanPred.AsCurrency
     else spInputPlanArticlesPercentPrev.AsCurrency := 0;
 if spInputPlanArticlesSummaPlan.AsCurrency <> 0
     then spInputPlanArticlesPercentCurr.AsCurrency := 100 * spInputPlanArticlesSummaCurr.AsCurrency / spInputPlanArticlesSummaPlan.AsCurrency
     else spInputPlanArticlesPercentCurr.AsCurrency := 0;
end;

procedure TfmInputPlanArticles.DBGridEh1GetCellParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  State: TGridDrawState);
begin
  if spInputPlanArticlesExistChild.AsBoolean then AFont.Style := [fsBold]; 
end;

procedure TfmInputPlanArticles.acSelectExecute(Sender: TObject);
begin
   PlatKassaArticle(DateBegin, DateEnd, spInputPlanArticlesArticleID.AsInteger, Buhs, Trim(spInputPlanArticlesDESCR.AsString));
end;

end.
