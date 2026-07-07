unit employee_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditEmployee,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl, StdCtrls, Buttons, ExtCtrls ;

type
  TfmEmployee_boss = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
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
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    StatusBar1: TStatusBar;
    quEmployee: TRxQuery;
    quEmployeeEmployeeNo: TIntegerField;
    quEmployeeLastName: TStringField;
    quEmployeeFirstName: TStringField;
    quEmployeePatronymicName: TStringField;
    quEmployeeINN: TStringField;
    quEmployeeJobTitleNo: TSmallintField;
    quEmployeeGroupEmployeeNo: TSmallintField;
    quEmployeeNotWork: TBooleanField;
    quEmployeeJobTitleName: TStringField;
    quEmployeeGroupEmployeeName: TStringField;
    quEmployeeFIO: TStringField;
    dsEmployee: TDataSource;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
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
  fmEmployee_boss: TfmEmployee_boss;
function SelectEmployees(StrFilter:string): string;
function EnterEmployee(Select:boolean;StrFilter : string;NotShowAction : Boolean = False):TRetEmployee;

implementation
uses  data0, iutils;

{$R *.DFM}
function SelectEmployees(StrFilter:string): string;
var i : integer;
begin
 Result:='';
 fmEmployee_boss:=TfmEmployee_boss.Create(Application);
 with fmEmployee_boss do
  try
    WindowState := wsMaximized;
    DefStrFilter := StrFilter;
    aFilterWorkExecute(Session);
    if ShowModal=mrOk then
     begin
       if DBGridEh1.SelectedRows.Count > 0 then
        begin
         for i:=0 to DBGridEh1.SelectedRows.Count-1 do
         begin
          quEmployee.Bookmark:=DBGridEh1.SelectedRows[i];
          Result := Result + quEmployeeEmployeeNo.AsString + ',';
         end;
         Result := '('+Result;
         Result[length(Result)] := ')';
        end
      else Result := '('+quEmployeeEmployeeNo.AsString+')';
     end;
  finally
    fmEmployee_boss.Close;
    Free;
  end;
end;
function EnterEmployee(Select:boolean;StrFilter : string;NotShowAction : Boolean = False):TRetEmployee;
begin
 Result.EmployeeNo:=0;
 fmEmployee_boss:=TfmEmployee_boss.Create(Application);
 try
 fmEmployee_boss.SelectMode := Select;

 fmEmployee_boss.WindowState := wsMaximized;
 fmEmployee_boss.DefStrFilter := StrFilter;
 fmEmployee_boss.aFilterWorkExecute(Session);

 if fmEmployee_boss.ShowModal=mrOk then
  begin
   Result.EmployeeNo:=fmEmployee_boss.quEmployeeEmployeeNo.AsInteger;
   Result.EmployeeName:=fmEmployee_boss.quEmployeeFIO.AsString;
  end;
 finally
 fmEmployee_boss.quEmployee.Close;
 fmEmployee_boss.Free;
 end;
end;


procedure TfmEmployee_boss.DBGridEh1DblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfmEmployee_boss.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) then ModalResult := mrOk;
end;

procedure TfmEmployee_boss.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmEmployee_boss.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quEmployee, DBGridEh1, ACol, 'EmployeeNo', quEmployeeEmployeeNo.AsInteger);
end;

procedure TfmEmployee_boss.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmEmployee_boss.aFilterNotWorkExecute(Sender: TObject);
begin
  aFilterAllEmployee.Checked := False;
  aFilterWork.Checked := False;
  aFilterNotWork.Checked := True;
  StatusBar1.Panels[1].Text := 'только не работающие сотрудники' ;
  SetFilter(' NotWork = 1');
end;
procedure TfmEmployee_boss.SetFilter(StrFilter:string) ;
begin
     Screen.Cursor:=crHourGlass;
      quEmployee.Close;
      quEmployee.MacroByName('_Where').AsString := DefStrFilter + ' and ' + StrFilter;
      quEmployee.Open;
     Screen.Cursor:=crDefault;
end  ;
procedure TfmEmployee_boss.aFilterAllEmployeeExecute(Sender: TObject);
begin
  aFilterAllEmployee.Checked := True;
  aFilterWork.Checked := False;
  aFilterNotWork.Checked := False;
  StatusBar1.Panels[1].Text := 'все сотрудники';
  SetFilter(' 1=1');
end;

procedure TfmEmployee_boss.aFilterWorkExecute(Sender: TObject);
begin
   aFilterAllEmployee.Checked := False;
   aFilterWork.Checked := True;
   aFilterNotWork.Checked := False;
  StatusBar1.Panels[1].Text := 'только работающие сотрудники';
   SetFilter(' NotWork = 0');
end;

end.
