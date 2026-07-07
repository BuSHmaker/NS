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
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    dePassword2: TDBEdit;
    Label4: TLabel;
    Shape1: TShape;
    Label5: TLabel;
    ColorDialog1: TColorDialog;
    deFio: TDBEdit;
    Label6: TLabel;
    BitBtn1: TBitBtn;
    Label7: TLabel;
    cbGroupNo: TRxDBComboBox;
    quWork: TQuery;
    cbCodeAccess: TRxDBComboBox;
    deGroups: TDBEdit;
    Label8: TLabel;
    cbFinCentre: TRxDBComboBox;
    Label9: TLabel;
    deSotrudNo: TDBEdit;
    Label10: TLabel;
    PageControl1: TPageControl;
    ts1: TTabSheet;
    ts2: TTabSheet;
    Panel3: TPanel;
    Panel4: TPanel;
    cbNotWork: TDBCheckBox;
    cbEnableEditPost: TDBCheckBox;
    DBCheckBox5: TDBCheckBox;
    deEnableEditPostColnPrice: TDBCheckBox;
    DBCheckBox7: TDBCheckBox;
    DBCheckBox8: TDBCheckBox;
    DBCheckBox1: TDBCheckBox;
    cbEnableNewDay: TDBCheckBox;
    cbEnableOpenDay: TDBCheckBox;
    cbEnableCloseDay: TDBCheckBox;
    DBCheckBox9: TDBCheckBox;
    DBCheckBox4: TDBCheckBox;
    cbEnableUnlock: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    DBCheckBox6: TDBCheckBox;
    DBCheckBox3: TDBCheckBox;
    cbEnableEditNaklR: TDBCheckBox;
    cbEnableEditNaklP: TDBCheckBox;
    cbEnableEditNaklRRet: TDBCheckBox;
    DBCheckBox10: TDBCheckBox;
    DBCheckBox11: TDBCheckBox;
    DBCheckBox12: TDBCheckBox;
    DBCheckBox13: TDBCheckBox;
    DBCheckBox14: TDBCheckBox;
    procedure bbOkClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Shape1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbFinCentreKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditUser: TfmEditUser;
  procedure EditUser;

implementation

uses Users, SetupMenu0, main;

{$R *.DFM}
procedure EditUser;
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

   cbGroupNo.Items.Clear;
   cbGroupNo.Values.Clear;
   cbGroupNo.Items.Add('(Без ограничений)');
   cbGroupNo.Values.Add('0');
   quWork.SQL.Clear;
   quWork.SQL.Add('select GroupSotrudNo,GroupSotrudName from GroupSotrud order by GroupSotrudNo');
   quWork.Open;
   while not quWork.Eof do
    begin
     cbGroupNo.Items.Add(quWork.FieldByName('GroupSotrudName').AsString);
     cbGroupNo.Values.Add(quWork.FieldByName('GroupSotrudNo').AsString);
     quWork.Next;
    end;
   cbGroupNo.Refresh;
  end;
 fmEditUser.ShowModal;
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

procedure TfmEditUser.Shape1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 if ColorDialog1.Execute then
  begin
   Shape1.Brush.Color := ColorDialog1.Color;
   fmUsers.quUsers.Edit;
   fmUsers.quUsersColorLocked.AsInteger:=ColorDialog1.Color;
  end;
end;

procedure TfmEditUser.FormShow(Sender: TObject);
begin
 Shape1.Brush.Color:=fmUsers.quUsersColorLocked.AsInteger;
end;

procedure TfmEditUser.BitBtn1Click(Sender: TObject);
var
 Rec: smallint;
begin
 if fmUsers.quUsers.State=dsInsert then
  fmUsers.quUsers.Post;
 SetupMenu(fmMain.mmMenu.Items,fmUsers.quUsersUserNo.AsInteger);

 Rec:= fmUsers.quUsersUserNo.AsInteger;
 fmUsers.quUsers.Close;
 fmUsers.quUsers.Open;
 fmUsers.quUsers.Locate('UserNo',Rec,[]);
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
