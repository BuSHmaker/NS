unit TPPlan;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditTPPlan,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmTPPlan = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aAdd: TAction;
    aEdit: TAction;
    aDel: TAction;
    aExit: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N5: TMenuItem;
    N9: TMenuItem;
    aCopy: TAction;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    N4: TMenuItem;
    N6: TMenuItem;
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure aAddExecute(Sender: TObject);
    procedure aEditExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
    procedure aCopyExecute(Sender: TObject);
  private
      SearchString:string;

     Procedure SetFilter(StrFilter: string);
    { Private declarations }
  public
   SelectMode : boolean;
   DefStrFilter : string;
    { Public declarations }
  end;
type
  TRetTPPlan=record
   TPPlanNo:integer;
   TPPlanName:string
end;
var
  fmTPPlan: TfmTPPlan;
  function EnterTPPlan(Select:boolean):TRetTPPlan;
implementation
uses  data_tp,data_ptp, iutils,EditTPPlan;

{$R *.DFM}
function EnterTPPlan(Select:boolean):TRetTPPlan;
begin
 Result.TPPlanNo:=0;
 fmTPPlan:=TfmTPPlan.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmTPPlan.DBGridEh1.Col:=2;
 fmTPPlan.SelectMode := Select;
 DataProject_ptp.quMonth.Open;
 fmTPPlan.DefStrFilter := '0=0';
 if fmTPPlan.SelectMode then fmTPPlan.aEdit.ShortCut := VK_F4	;

 fmTPPlan.SetFilter('0=0');
 if fmTPPlan.ShowModal=mrOk then
  begin
   Result.TPPlanNo:=DataProject_ptp.quTPPlanTPPlanNo.AsInteger;
   Result.TPPlanName:=DataProject_ptp.quTPPlanMonthNo.AsString;
  end;
 finally
 DataProject_ptp.quMonth.Close;
 DataProject_ptp.quTPPlan.Close;
 fmTPPlan.Free;
 end;
end;


procedure TfmTPPlan.DBGridEh1DblClick(Sender: TObject);
begin
 if not SelectMode then EnterEditTPPlan else ModalResult := mrOk;
end;

procedure TfmTPPlan.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmTPPlan.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTPPlan.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject_ptp.quTPPlan, DBGridEh1, ACol, 'TPPlanNo', DataProject_ptp.quTPPlanTPPlanNo.AsInteger);
end;

procedure TfmTPPlan.aAddExecute(Sender: TObject);
begin
 DataProject_ptp.quTPPlan.Append;
 EnterEditTPPlan;
 SetSortingInDBGridEh(DataProject_ptp.quTPPlan, DBGridEh1, -1, 'TPPlanNo', DataProject_ptp.quTPPlanTPPlanNo.AsInteger);
end;

procedure TfmTPPlan.aEditExecute(Sender: TObject);
begin
 EnterEditTPPlan;
 SetSortingInDBGridEh(DataProject_ptp.quTPPlan, DBGridEh1, -1, 'TPPlanNo', DataProject_ptp.quTPPlanTPPlanNo.AsInteger);
end;

procedure TfmTPPlan.aDelExecute(Sender: TObject);
begin
 DeleteWithMessage('месяц',DataProject_ptp.quTPPlan);
end;

procedure TfmTPPlan.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmTPPlan.SetFilter(StrFilter:string) ;
begin
     Screen.Cursor:=crHourGlass;
      DataProject_ptp.quTPPlan.Close;
      DataProject_ptp.quTPPlan.MacroByName('_Where').AsString := StrFilter;
      DataProject_ptp.quTPPlan.Open;
      //DataProject.quTPPlan.Locate(KeyFields,KeyValues,[]);
     Screen.Cursor:=crDefault;
end  ;
procedure TfmTPPlan.aCopyExecute(Sender: TObject);
var MonthNo, YearNo,TPPlanNoFrom, TPPlanNoTo  : integer;
begin
if (Application.MessageBox('Вы хотите произвести копирование текущего плана?','Копирование',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
with DataProject_ptp do
 begin
    if not quTPPlan.IsEmpty then
     begin
      TPPlanNoFrom := quTPPlanTPPlanNo.AsInteger;
      quTPPlan.Append;
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('SELECT MonthNo, YearNo, DateAdd(m,1,PrevBeginData ) PrevBeginData , DateAdd(m,1,PrevEndData ) PrevEndData, VidRashNakl FROM TPPlan where TPPlanNo = (select max(TPPlanNo) from TPPlan)');
      quWork.Open;
      MonthNo := quWork.FieldByName('MonthNo').AsInteger;
      YearNo  := quWork.FieldByName('YearNo').AsInteger;
      MonthNo := MonthNo +1;
      if MonthNo > 12 then begin MonthNo := 1; YearNo := YearNo + 1; end;
      quTPPlanMonthNo.AsInteger := MonthNo;
      quTPPlanYearNo.AsInteger  := YearNo;
      quTPPlanPrevBeginData.AsDateTime := quWork.FieldByName('PrevBeginData').AsDateTime;
      quTPPlanPrevEndData.AsDateTime := quWork.FieldByName('PrevEndData').AsDateTime;
      quTPPlanVidRashNakl.AsString := quWork.FieldByName('VidRashNakl').AsString;
      PostWithMessage(DataProject_ptp.quTPPlan);
      TPPlanNoTo := quTPPlanTPPlanNo.AsInteger;
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('INSERT INTO TPPlanDetail(TPPlanNo, TradePointNo, TovarNo, AVGPrice, PlanCount) SELECT '+IntToStr(TPPlanNoTo)+', TradePointNo, TovarNo, AVGPrice, PlanCount FROM TPPlanDetail where TPPlanNo = '+IntToStr(TPPlanNoFrom));
      quWork.ExecSQL;
      SetSortingInDBGridEh(DataProject_ptp.quTPPlan, DBGridEh1, -1, 'TPPlanNo', DataProject_ptp.quTPPlanTPPlanNo.AsInteger);
      EnterEditTPPlan;
     end;
 end;
 SetSortingInDBGridEh(DataProject_ptp.quTPPlan, DBGridEh1, -1, 'TPPlanNo', DataProject_ptp.quTPPlanTPPlanNo.AsInteger);
end;

end.
