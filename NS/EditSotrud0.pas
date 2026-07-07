unit EditSotrud0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, db, RxDBComb, ToolEdit,
  RXDBCtrl;

type
  TfmEditSotrud = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deSotrudNo: TDBEdit;
    deSotrudName: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cbNotWork: TDBCheckBox;
    lcGroupSotrudName: TDBLookupComboBox;
    DBCheckBox1: TDBCheckBox;
    Label4: TLabel;
    ComboEdit1: TComboEdit;
    Label5: TLabel;
    deMdPassword: TDBEdit;
    dePhone: TDBEdit;
    Label6: TLabel;
    procedure lcGroupSotrudNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure ComboEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditSotrud: TfmEditSotrud;
  procedure EditSotrud;
implementation

uses Sotrud, Data_tp,employee, data;

{$R *.DFM}
procedure EditSotrud;
begin
 fmEditSotrud:=TfmEditSotrud.Create(Application);
 try
  dmDataModule.quGetUsers.close;
  dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
  dmDataModule.quGetUsers.Open;
  if not (dmDataModule.quGetUsersEnableEditSotrudPassword.AsBoolean) then
   begin
    fmEditSotrud.deMdPassword.Enabled:= false;
    fmEditSotrud.deMdPassword.PasswordChar:='*';
   end;

  with DataProject do
    begin
     if fmSotrud.quSotrudEmployeeNo.AsString <> '' then
      begin
       quWork.SQL.Clear;
       quWork.SQL.Add('SELECT e.LastName+CASE WHEN isnull(e.FirstName,'''') <> '''' THEN '' ''+LEFT(e.FirstName,1)+''.'' ELSE '''' END+CASE WHEN isnull(e.PatronymicName,'''') <> '''' THEN LEFT(e.PatronymicName,1)+''.'' ELSE '''' END as FIO  FROM Employee e where EmployeeNo = '+fmSotrud.quSotrudEmployeeNo.AsString);
       quWork.Open;
       fmEditSotrud.ComboEdit1.Text :=quWork.FieldByName('FIO').AsString;
       quWork.Close;
      end;
    end;
 if fmEditSotrud.ShowModal=mrOk then
  begin
   if fmSotrud.quSotrud.State in [dsEdit,dsInsert] then
    fmSotrud.quSotrud.Post;
  end
 else
  begin
   if fmSotrud.quSotrud.State in [dsEdit,dsInsert] then
    fmSotrud.quSotrud.Cancel;
  end;
 finally
 dmDataModule.quGetUsers.close;
 fmEditSotrud.Free;
 end;
end;

procedure TfmEditSotrud.lcGroupSotrudNameKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if Key = VK_DELETE then
  begin
   Key:=0;
   if not(fmSotrud.quSotrud.State in [dsInsert,dsEdit]) then
    fmSotrud.quSotrud.Edit;
   fmSotrud.quSotrudGroupNo.AsInteger:=0;
  end;
end;

procedure TfmEditSotrud.ComboEdit1ButtonClick(Sender: TObject);
var RetEmployee:TRetEmployee;
    Filter : string;
begin
   Filter := '';
   with dmDataModule do
    begin
     if fmSotrud.quSotrudGroupNo.AsString <> '' then
       begin
         quWork.SQL.Clear;
         quWork.SQL.Add('select GroupEmployeeNo from GroupSotrud where GroupSotrudNo = '+fmSotrud.quSotrudGroupNo.AsString);
         quWork.Open;
         Filter :=quWork.FieldByName('GroupEmployeeNo').AsString;
         quWork.Close;
       end;
    end;
  if (Length(Filter) = 0) or (Filter = '0') then Filter := '0=0' else Filter := 'e.GroupEmployeeNo = ' + Filter;
  RetEmployee:= EnterEmployee(True,Filter);
  if RetEmployee.EmployeeNo <> 0 then
    begin
      ComboEdit1.Text := RetEmployee.EmployeeName;
      if not (fmSotrud.quSotrud.State in [dsEdit,dsInsert]) then fmSotrud.quSotrud.Edit;
      fmSotrud.quSotrudEmployeeNo.AsInteger := RetEmployee.EmployeeNo;
    end;
end;

procedure TfmEditSotrud.ComboEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if Key = VK_DELETE then
    begin
      ComboEdit1.Text := '';
      if not (fmSotrud.quSotrud.State in [dsEdit,dsInsert]) then fmSotrud.quSotrud.Edit;
      fmSotrud.quSotrudEmployeeNo.AsInteger := 0;
    end;
end;

end.
