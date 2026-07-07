unit CopyMenu0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables;

type
  TfmCopyMenu = class(TForm)
    cbUser: TComboBox;
    Label1: TLabel;
    bbOK: TBitBtn;
    bbCancel: TBitBtn;
    quWork: TQuery;
    spCopyUsers: TStoredProc;
    procedure FormDestroy(Sender: TObject);
    procedure bbOKClick(Sender: TObject);
  private
    { Private declarations }
    pUserNoTo:SmallInt;
  public
    { Public declarations }
  end;

var
  fmCopyMenu: TfmCopyMenu;
  procedure CopyMenu(UserNoTo:SmallInt);
implementation

{$R *.DFM}
type
 TUser=class(TObject)
  UserNo:SmallInt;
  constructor Create(fUserNo:SmallInt);
end;

constructor TUser.Create(fUserNo:SmallInt);
begin
 UserNo:=fUserNo;
end;

procedure CopyMenu(UserNoTo:SmallInt);
begin
 fmCopyMenu:=TfmCopyMenu.Create(Application);
 try
 with fmCopyMenu do
  begin
   pUserNoTo:=UserNoTo;
   quWork.SQL.Clear;
   quWork.SQL.Add('select UserNo,UserName from Users where UserNo<>:UserNo and NotWork=0 order by UserName');
   quWork.ParamByName('UserNo').AsInteger:=UserNoTo;
   quWork.Open;
   while not quWork.Eof do
    begin
     cbUser.Items.AddObject(quWork.FieldByName('UserName').AsString,TUser.Create(quWork.FieldByName('UserNo').AsInteger));
     quWork.Next;
    end;
   quWork.Close;
   if cbUser.Items.Count>0 then
    cbUser.ItemIndex:=0;
   fmCopyMenu.ShowModal;
  end;
 finally
 fmCopyMenu.Free;
 end;
end;

procedure TfmCopyMenu.FormDestroy(Sender: TObject);
var
 i:integer;
begin
 for i:=0 to cbUser.Items.Count-1 do
  begin
   if Assigned(cbUser.Items.Objects[i]) then
    TUser(cbUser.Items.Objects[i]).Free;
  end;
end;

procedure TfmCopyMenu.bbOKClick(Sender: TObject);
begin
 if Application.MessageBox('Скопировать меню?','Копирование',MB_YESNO)=ID_YES then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('delete from Menu where UserNo=:UserNo');
   quWork.ParamByName('UserNo').AsInteger:=pUserNoTo;
   quWork.ExecSQL;

   quWork.SQL.Clear;
   quWork.SQL.Add('insert into Menu (UserNo,ItemName,Enabled) '+
                  'select :UserNoTo,ItemName,Enabled '+
                  'from Menu '+
                  'where UserNo=:UserNoFrom');
   quWork.ParamByName('UserNoTo').AsInteger:=pUserNoTo;
   quWork.ParamByName('UserNoFrom').AsInteger:=TUser(cbUser.Items.Objects[cbUser.ItemIndex]).UserNo;
   quWork.ExecSQL;

   end;

 if Application.MessageBox('Скопировать настройки пользователя?','Копирование',MB_YESNO)=ID_YES then
  begin
//   spCopyUsers.Close;
   spCopyUsers.ParamByName('@UserNoNew').AsInteger:=pUserNoTo;
   spCopyUsers.ParamByName('@UserNoOld').AsInteger:=TUser(cbUser.Items.Objects[cbUser.ItemIndex]).UserNo;
   spCopyUsers.ExecProc;
  end;
end;

end.
