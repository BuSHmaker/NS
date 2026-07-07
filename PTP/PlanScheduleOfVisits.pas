unit PlanScheduleOfVisits;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditPlanScheduleOfVisits,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls,
  cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCheckComboBox,IUtils ;

type
  TfmPlanScheduleOfVisits = class(TForm)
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
    N4: TMenuItem;
    N5: TMenuItem;
    Panel1: TPanel;
    DateTimePicker1: TDateTimePicker;
    Label1: TLabel;
    DateTimePicker2: TDateTimePicker;
    Label2: TLabel;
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
    procedure FormShow(Sender: TObject);
    procedure DateTimePicker1Change(Sender: TObject);
    procedure FilterDataSet;
    procedure DateTimePicker2Change(Sender: TObject);
  private
      SearchString:string;

    { Private declarations }
  public
    SelectMode : boolean;
    { Public declarations }
  end;
type
  TRetPlanScheduleOfVisits=record
   PlanScheduleOfVisitsNo:integer;
   PlanScheduleOfVisitsEmployee:string;
   PlanScheduleOfVisitsMonth:string;
   PlanScheduleOfVisitsYear:integer;
end;
var
  fmPlanScheduleOfVisits: TfmPlanScheduleOfVisits;
  function EnterPlanScheduleOfVisits(Select:boolean):TRetPlanScheduleOfVisits;
implementation
uses  data_tp, editPlanScheduleOfVisits,PlanScheduleOfVisitsDetail,DateUtils;

{$R *.DFM}
function EnterPlanScheduleOfVisits(Select:boolean):TRetPlanScheduleOfVisits;
begin
 Result.PlanScheduleOfVisitsNo:=0;
 fmPlanScheduleOfVisits:=TfmPlanScheduleOfVisits.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmPlanScheduleOfVisits.DBGridEh1.Col:=2;
  DataProject.quPlanScheduleOfVisits.Open;
 // DataProject.SaveLog(1,4);
  fmPlanScheduleOfVisits.SelectMode := Select;
  if fmPlanScheduleOfVisits.SelectMode  then
   begin
     fmPlanScheduleOfVisits.aEdit.ShortCut := VK_F4;
     fmPlanScheduleOfVisits.aEdit.Enabled := False;
     fmPlanScheduleOfVisits.aAdd.Enabled := False;
     fmPlanScheduleOfVisits.aDel.Enabled := False;
   end;
 if fmPlanScheduleOfVisits.ShowModal=mrOk then
  begin
   Result.PlanScheduleOfVisitsNo:=DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger;
   Result.PlanScheduleOfVisitsEmployee:=DataProject.quPlanScheduleOfVisitsFIO.AsString;
   Result.PlanScheduleOfVisitsMonth:=DataProject.quPlanScheduleOfVisitsTPMonthName.AsString;
   Result.PlanScheduleOfVisitsYear:=DataProject.quPlanScheduleOfVisitsYearNo.AsInteger;
  end;
 finally
 DataProject.quPlanScheduleOfVisits.Filter:='';
 DataProject.quPlanScheduleOfVisits.Close;
 DataProject.quEmployee.Close;
 //DataProject.SaveLog(2,4);
 fmPlanScheduleOfVisits.Free;
 end;
end;


procedure TfmPlanScheduleOfVisits.DBGridEh1DblClick(Sender: TObject);
begin
EnterPlanScheduleOfVisitsDetail(False);
//if not SelectMode then EnterEditPlanScheduleOfVisits else ModalResult := mrOk;
end;

procedure TfmPlanScheduleOfVisits.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN)  then   EnterPlanScheduleOfVisitsDetail(False);
end;

procedure TfmPlanScheduleOfVisits.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmPlanScheduleOfVisits.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quPlanScheduleOfVisits, DBGridEh1, ACol, 'PlanScheduleOfVisitsNo', DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger);
end;

procedure TfmPlanScheduleOfVisits.aAddExecute(Sender: TObject);
begin
 DataProject.quPlanScheduleOfVisits.Append;
 EnterEditPlanScheduleOfVisits;
 SetSortingInDBGridEh(DataProject.quPlanScheduleOfVisits, DBGridEh1, -1, 'PlanScheduleOfVisitsNo', DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger);
end;

procedure TfmPlanScheduleOfVisits.aEditExecute(Sender: TObject);
begin
   EnterEditPlanScheduleOfVisits;
   SetSortingInDBGridEh(DataProject.quPlanScheduleOfVisits, DBGridEh1, -1, 'PlanScheduleOfVisitsNo', DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger);
end;

procedure TfmPlanScheduleOfVisits.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('мес€ц из расписани€',DataProject.quPlanScheduleOfVisits);
end;

procedure TfmPlanScheduleOfVisits.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmPlanScheduleOfVisits.FormShow(Sender: TObject);
begin
 dateTimePicker1.Date:= IncMonth(IncDay(Date,-DayOf( Date)+1),-1) ;
 dateTimePicker2.Date:= IncMonth(IncDay(Date,-DayOf( Date)+1), 1) ;
 if data_tp.EmployeeGroups <> '' then   DataProject.quEmployee.MacroByName('_Where').AsString :=   ' e.GroupEmployeeNo in ( '+data_tp.EmployeeGroups+') ';
 FilterDataSet;

end;

procedure TfmPlanScheduleOfVisits.DateTimePicker1Change(Sender: TObject);
begin
 FilterDataSet;
end;

procedure TfmPlanScheduleOfVisits.FilterDataSet;
begin
 try
 DataProject.quPlanScheduleOfVisits.Filtered:=true;
 DataProject.quPlanScheduleOfVisits.Filter:= '  DatePlan >= '''+ DateToStr(dateTimePicker1.Date)+'''   AND DatePlan <= '''+DateToStr(dateTimePicker2.Date)+'''';
 finally
 end;
end;

procedure TfmPlanScheduleOfVisits.DateTimePicker2Change(Sender: TObject);
begin
 FilterDataSet;
end;

end.
