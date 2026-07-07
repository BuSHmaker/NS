unit GroupEmployee;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditGroupEmployee,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmGroupEmployee = class(TForm)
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
  private
      SearchString:string;

    { Private declarations }
  public
    SelectMode : boolean;
    { Public declarations }
  end;
type
  TRetGroupEmployee=record
   GroupEmployeeNo:integer;
   GroupEmployeeName:string
end;
var
  fmGroupEmployee: TfmGroupEmployee;
  function EnterGroupEmployee(Select:boolean):TRetGroupEmployee;
implementation
uses  data_tp, iutils,editGroupEmployee;

{$R *.DFM}
function EnterGroupEmployee(Select:boolean):TRetGroupEmployee;
begin
 Result.GroupEmployeeNo:=0;
 fmGroupEmployee:=TfmGroupEmployee.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmGroupEmployee.DBGridEh1.Col:=2;
  DataProject.quGroupEmployee.Close;
  DataProject.quGroupEmployee.Open;
  DataProject.SaveLog(1,4);
  fmGroupEmployee.SelectMode := Select;
  if fmGroupEmployee.SelectMode  then
   begin
     fmGroupEmployee.aEdit.ShortCut := VK_F4;
     fmGroupEmployee.aEdit.Enabled := False;
     fmGroupEmployee.aAdd.Enabled := False;
     fmGroupEmployee.aDel.Enabled := False;
   end;
 if fmGroupEmployee.ShowModal=mrOk then
  begin
   Result.GroupEmployeeNo:=DataProject.quGroupEmployeeGroupEmployeeNo.AsInteger;
   Result.GroupEmployeeName:=DataProject.quGroupEmployeeGroupEmployeeName.AsString;
  end;
 finally
 DataProject.quGroupEmployee.Close;
 DataProject.SaveLog(2,4);
 fmGroupEmployee.Free;
 end;
end;


procedure TfmGroupEmployee.DBGridEh1DblClick(Sender: TObject);
begin
if not SelectMode then EnterEditGroupEmployee else ModalResult := mrOk;
end;

procedure TfmGroupEmployee.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmGroupEmployee.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmGroupEmployee.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quGroupEmployee, DBGridEh1, ACol, 'GroupEmployeeNo', DataProject.quGroupEmployeeGroupEmployeeNo.AsInteger);
end;

procedure TfmGroupEmployee.aAddExecute(Sender: TObject);
begin
 DataProject.quGroupEmployee.Append;
 EnterEditGroupEmployee;
 SetSortingInDBGridEh(DataProject.quGroupEmployee, DBGridEh1, -1, 'GroupEmployeeNo', DataProject.quGroupEmployeeGroupEmployeeNo.AsInteger);
end;

procedure TfmGroupEmployee.aEditExecute(Sender: TObject);
begin
   EnterEditGroupEmployee;
   SetSortingInDBGridEh(DataProject.quGroupEmployee, DBGridEh1, -1, 'GroupEmployeeNo', DataProject.quGroupEmployeeGroupEmployeeNo.AsInteger);
end;

procedure TfmGroupEmployee.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('группу сотрудников',DataProject.quGroupEmployee);
end;

procedure TfmGroupEmployee.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
