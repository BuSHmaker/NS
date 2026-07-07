unit EditUser0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Buttons, DB;

type
  TfmEditUser = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deName: TDBEdit;
    deCodeAccess: TDBEdit;
    dePassword: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    DBCheckBox3: TDBCheckBox;
    DBCheckBox4: TDBCheckBox;
    DBCheckBox5: TDBCheckBox;
    bbSetupMenu: TBitBtn;
    procedure bbOkClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbSetupMenuClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditUser: TfmEditUser;

implementation

uses Users, Main0,SetupMenu0;

{$R *.DFM}

procedure TfmEditUser.bbOkClick(Sender: TObject);
begin
 try
 if fmUsers.quUsers.State in [dsEdit,dsInsert] then
  fmUsers.quUsers.Post;
 except
  SysUtils.Beep;
  exit;
 end;
 fmEditUser.Close;
end;

procedure TfmEditUser.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 if fmUsers.quUsers.State in [dsEdit,dsInsert] then
  fmUsers.quUsers.Cancel;
end;

procedure TfmEditUser.bbSetupMenuClick(Sender: TObject);
begin
 if fmUsers.quUsers.State=dsInsert then
  fmUsers.quUsers.Post;
 SetupMenu(fmMain.MainMenu1.Items,fmUsers.quUsersUserNo.AsInteger)

end;

end.
