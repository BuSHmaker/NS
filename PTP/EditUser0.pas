unit EditUser0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Buttons, DB, ToolEdit, CurrEdit,
  RXDBCtrl, RxDBComb, DBTables, ComCtrls;

type
  TfmEditUser = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deName: TDBEdit;
    dePassword: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    cbCodeAccess: TRxDBComboBox;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    DBCheckBox1: TDBCheckBox;
    deEmployeeGroups: TDBEdit;
    Label4: TLabel;

       procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditUser: TfmEditUser;
  procedure EditUser;

implementation

uses Users, SetupMenu0, main, data_tp, iutils;

{$R *.DFM}
procedure EditUser;
begin
 fmEditUser:= TfmEditUser.Create(Application);
 try
  PostWithMessage(DataProject.quUsers,fmEditUser.ShowModal=mrOk);
 finally
  fmEditUser.Free;
 end;
end;

procedure TfmEditUser.BitBtn1Click(Sender: TObject);
var
 Rec: smallint;
begin
 if DataProject.quUsers.State=dsInsert then
  DataProject.quUsers.Post;
 SetupMenu(fmMain.mmMenu.Items,DataProject.quUsersUserNo.AsInteger);

 Rec:= DataProject.quUsersUserNo.AsInteger;
 DataProject.quUsers.Close;
 DataProject.quUsers.Open;
 DataProject.quUsers.Locate('UserNo',Rec,[]);
end;

end.
