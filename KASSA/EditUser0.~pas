unit EditUser0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Buttons, DB, ToolEdit, CurrEdit,
  RXDBCtrl, RxDBComb, DBTables;

type
  TfmEditUser = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deName: TDBEdit;
    dePassword: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    bbSetupMenu: TBitBtn;
    cbEnableOnlyReadPlatKassa: TDBCheckBox;
    deCodeAccess: TRxDBCalcEdit;
    deGroupNo: TRxDBCalcEdit;
    Label4: TLabel;
    DBRadioGroup1: TDBRadioGroup;
    DBCheckBox1: TDBCheckBox;
    Label9: TLabel;
    cbFinCentre: TRxDBComboBox;
    quWork: TQuery;
    deGroups: TDBEdit;
    Label5: TLabel;
    procedure bbOkClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbSetupMenuClick(Sender: TObject);
    procedure cbFinCentreKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditUser: TfmEditUser;
  procedure EditUsers;

implementation

uses Users, SetupMenu0, Main0;

{$R *.DFM}
procedure EditUsers;
begin
 fmEditUser:=TfmEditUser.Create(Application);
 try
 with fmEditUser do
  begin
   cbFinCentre.Items.Clear;
   cbFinCentre.Values.Clear;
   cbFinCentre.Items.Add('All');
   cbFinCentre.Values.Add('0');
   quWork.SQL.Clear;
   quWork.SQL.Add('select FinCentreNo,FinCentreName from FinCentre order by FinCentreNo');
   quWork.Open;
   while not quWork.Eof do
    begin
     cbFinCentre.Items.Add(quWork.FieldByName('FinCentreName').AsString);
     cbFinCentre.Values.Add(quWork.FieldByName('FinCentreNo').AsString);
     quWork.Next;
    end;
   quWork.Close;
   fmEditUser.ShowModal;
  end;
 finally
 fmEditUser.Free;
 end;
end;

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
 SetupMenu(fmMain.mmMenu.Items,fmUsers.quUsersUserNo.AsInteger)
end;

procedure TfmEditUser.cbFinCentreKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key=VK_DELETE) and (ssCtrl in Shift) then
  begin
   cbFinCentre.DataSource.Edit;
   cbFinCentre.Field.Clear;
  end;
end;

end.
