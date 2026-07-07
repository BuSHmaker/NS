unit Users;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditUsers,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmUsers = class(TForm)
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
    { Public declarations }
  end;
type
  TRetUsers=record
   UserNo:integer;
   UserName:string
end;
var
  fmUsers: TfmUsers;
  function EnterUsers(Select:boolean):TRetUsers;
implementation
uses  data_tp, iutils,EditUser0;

{$R *.DFM}
function EnterUsers(Select:boolean):TRetUsers;
begin
 Result.UserNo:=0;
 fmUsers:=TfmUsers.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmUsers.DBGridEh1.Col:=2;
 DataProject.quUsers.Open;
 DataProject.SaveLog(1,14);
 if fmUsers.ShowModal=mrOk then
  begin
   Result.UserNo:=DataProject.quUsersUserNo.AsInteger;
   Result.UserName:=DataProject.quUsersUserName.AsString;
  end;
 finally
 DataProject.quUsers.Close;
 DataProject.SaveLog(2,14);
 fmUsers.Free;
 end;
end;


procedure TfmUsers.DBGridEh1DblClick(Sender: TObject);
begin
  EditUser;
end;

procedure TfmUsers.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmUsers.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmUsers.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quUsers, DBGridEh1, ACol, 'UserNo', DataProject.quUsersUserNo.AsInteger);
end;

procedure TfmUsers.aAddExecute(Sender: TObject);
begin
  DataProject.quUsers.Append;
  EditUser;
  SetSortingInDBGridEh(DataProject.quUsers, DBGridEh1, -1, 'UserNo', DataProject.quUsersUserNo.AsInteger);
end;

procedure TfmUsers.aEditExecute(Sender: TObject);
begin
   EditUser;
   SetSortingInDBGridEh(DataProject.quUsers, DBGridEh1, -1, 'UserNo', DataProject.quUsersUserNo.AsInteger);
end;

procedure TfmUsers.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('пользователя',DataProject.quUsers);
end;

procedure TfmUsers.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
