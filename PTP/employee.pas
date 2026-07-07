unit Employee;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditEmployee,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmEmployee = class(TForm)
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
    aFilterNotWork: TAction;
    aFilterWork: TAction;
    aFilterAllEmployee: TAction;
    ToolButton5: TToolButton;
    PopupMenu2: TPopupMenu;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    StatusBar1: TStatusBar;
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
    procedure aFilterNotWorkExecute(Sender: TObject);
    procedure aFilterAllEmployeeExecute(Sender: TObject);
    procedure aFilterWorkExecute(Sender: TObject);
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
  TRetEmployee=record
   EmployeeNo:integer;
   EmployeeName:string
end;
var
  fmEmployee: TfmEmployee;
  function EnterEmployee(Select:boolean;StrFilter : string;NotShowAction : Boolean = False):TRetEmployee;
implementation
uses  data_tp, iutils,EditEmployee;

{$R *.DFM}
function EnterEmployee(Select:boolean;StrFilter : string;NotShowAction : Boolean = False):TRetEmployee;
begin
 Result.EmployeeNo:=0;
 fmEmployee:=TfmEmployee.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmEmployee.DBGridEh1.Col:=2;
 fmEmployee.SelectMode := Select;
 if data_tp.CodeAccess <> 1 then
  begin
    fmEmployee.aDel.Visible := False;
    fmEmployee.aDel.Enabled := False;
  end;
 if NotShowAction  then
  begin
    fmEmployee.aEdit.Enabled := False;
    fmEmployee.aAdd.Enabled := False;
    fmEmployee.aDel.Enabled := False;
  end;
 fmEmployee.WindowState := wsMaximized;
 fmEmployee.DefStrFilter := StrFilter;
 if fmEmployee.SelectMode then fmEmployee.aEdit.ShortCut := VK_F4	;
 fmEmployee.aFilterWorkExecute(Session);
 DataProject.SaveLog(1,3);
 if fmEmployee.ShowModal=mrOk then
  begin
   Result.EmployeeNo:=DataProject.quEmployeeEmployeeNo.AsInteger;
   Result.EmployeeName:=DataProject.quEmployeeFIO.AsString;
  end;
 finally
 DataProject.quEmployee.Close;
 DataProject.SaveLog(2,3);
 fmEmployee.Free;
 end;
end;


procedure TfmEmployee.DBGridEh1DblClick(Sender: TObject);
begin
 if not SelectMode then aEditExecute(Sender) else ModalResult := mrOk; 
end;

procedure TfmEmployee.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmEmployee.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmEmployee.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quEmployee, DBGridEh1, ACol, 'EmployeeNo', DataProject.quEmployeeEmployeeNo.AsInteger);
end;

procedure TfmEmployee.aAddExecute(Sender: TObject);
begin
  DataProject.quEmployee.Append;
 EnterEditEmployee;
 SetSortingInDBGridEh(DataProject.quEmployee, DBGridEh1, -1, 'EmployeeNo', DataProject.quEmployeeEmployeeNo.AsInteger);
end;

procedure TfmEmployee.aEditExecute(Sender: TObject);
begin
   EnterEditEmployee;
   SetSortingInDBGridEh(DataProject.quEmployee, DBGridEh1, -1, 'EmployeeNo', DataProject.quEmployeeEmployeeNo.AsInteger);
end;

procedure TfmEmployee.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('сотрудника',DataProject.quEmployee);
end;

procedure TfmEmployee.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmEmployee.aFilterNotWorkExecute(Sender: TObject);
begin
  aFilterAllEmployee.Checked := False;
  aFilterWork.Checked := False;
  aFilterNotWork.Checked := True;
  StatusBar1.Panels[1].Text := 'только не работающие сотрудники' ;
  SetFilter(' e.NotWork = 1');
end;
procedure TfmEmployee.SetFilter(StrFilter:string) ;
begin
     Screen.Cursor:=crHourGlass;
      DataProject.quEmployee.Close;
      DataProject.quEmployee.MacroByName('_Where').AsString := DefStrFilter + ' and ' + StrFilter;
      DataProject.quEmployee.Open;
      //DataProject.quEmployee.Locate(KeyFields,KeyValues,[]);
     Screen.Cursor:=crDefault;
end  ;
procedure TfmEmployee.aFilterAllEmployeeExecute(Sender: TObject);
begin
  aFilterAllEmployee.Checked := True;
  aFilterWork.Checked := False;
  aFilterNotWork.Checked := False;
  StatusBar1.Panels[1].Text := 'все сотрудники';
  SetFilter(' 1=1');
end;

procedure TfmEmployee.aFilterWorkExecute(Sender: TObject);
begin
   aFilterAllEmployee.Checked := False;
   aFilterWork.Checked := True;
   aFilterNotWork.Checked := False;
  StatusBar1.Panels[1].Text := 'только работающие сотрудники';
   SetFilter(' e.NotWork = 0');
end;

end.
