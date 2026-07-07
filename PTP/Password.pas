unit Password;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, IniFiles, Db, DBTables ;

type
  TfmPassword = class(TForm)
    mePassword: TMaskEdit;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Database1: TDatabase;
    quUsers: TQuery;
    quUpdatePassword: TQuery;
    quUsersUserNo: TSmallintField;
    quUsersCodeAccess: TSmallintField;
    quUsersPassword: TStringField;
    quUsersUserName: TStringField;
    quUsersEmployeeGroups: TStringField;
    procedure bbOkClick(Sender: TObject);
    procedure Database1BeforeConnect(Sender: TObject);
  private
    OKMode : Byte;
    FirstPassWord : string;
    ChangeUserNo : integer;
    { Private declarations }
  public

    { Public declarations }

  end;
type TRetPassword=record
 UserNo    : integer;
 CodeAccess: integer;
 UserName  : string;
 Password  : string;
 EmployeeGroups : string;
 ProgrammID : smallint;
end;

var
 fmPassword :TfmPassword;
 function GetPassword:TRetPassword;
 procedure ChangePassword(UserNo:integer);
implementation

uses  data_tp;
{$R *.DFM}
procedure ChangePassword(UserNo:integer);
var
 Ini:TIniFile;
begin
 fmPassword:=TfmPassword.Create(Application);
 try
 fmPassword.ChangeUserNo := UserNo;
 //fmPassword.Width := 200;
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 fmPassword.Database1.Close;
//fmPassword.Database1.AliasName:=Ini.ReadString('Options','AliasName','');
 Ini.Free;

 fmPassword.Database1.Open;
 fmPassword.quUsers.Open;
 fmPassword.Caption := 'Введите текущий пароль';
 fmPassword.OKMode := 2;
 if fmPassword.ShowModal=mrOK then
  begin
   fmPassword.OKMode := 3;
   fmPassword.mePassword.Text := '';
   fmPassword.Caption := 'Введите новый пароль';
   if fmPassword.ShowModal=mrOK then
     begin
       fmPassword.OKMode := 4;
       fmPassword.mePassword.Text := '';
       fmPassword.Caption := 'Еще раз новый пароль';
       if fmPassword.ShowModal=mrOK then
         begin
           Application.MessageBox('Пароль успешно изменен!','Внимание',MB_OK);
         end;
     end;
  end;
 finally
 fmPassword.quUsers.Close;
 fmPassword.Database1.Close;
 fmPassword.Free;
 end;
end;

function GetPassword:TRetPassword;
var
 Ini:TIniFile;
begin
 Result.CodeAccess:=0;
 Result.UserNo:=0;
 fmPassword:=TfmPassword.Create(Application);
 try
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 fmPassword.Database1.Close;
{ with fmPassword.Database1 do
  begin
    if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
    if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
    Params.Values['Server Name'] := Ini.ReadString('Options','Server','XEON');
    Params.Values['DATABASE NAME']:=Ini.ReadString('Options','AliasName','NS');
  end;
 }
 {fmPassword.Database1.AliasName:=Ini.ReadString('Options','AliasName','');}
 Ini.Free;
 fmPassword.OKMode :=1;
 try
  fmPassword.Database1.Open;
 except on E: Exception do
  begin
   Application.MessageBox(PChar('Проблемы настройки доступа к базе данных!!!'+CHR(13)+
        'Произведите соответсвующие настройки и запустите программу еще раз'+CHR(13)+ 'Ошибка: '+E.Message),'Внимание',MB_OK);
   //+CHR(13)+ 'Ошибка: '+E.Message
   //Setup(2);
   Exit;
  end;
 end;
 fmPassword.quUsers.Open;
 if fmPassword.ShowModal=mrOK then
  begin
   Result.CodeAccess:=fmPassword.quUsersCodeAccess.AsInteger;
   Result.UserNo:=fmPassword.quUsersUserNo.AsInteger;
   Result.UserName:=fmPassword.quUsersUserName.AsString;
   Result.Password:=fmPassword.quUsersPassword.AsString;
   Result.EmployeeGroups:=fmPassword.quUsersEmployeeGroups.AsString;
   Result.ProgrammID:=50; // программа NS
  end;
 finally
 fmPassword.quUsers.Close;
 fmPassword.Database1.Close;
 fmPassword.Free;
 end;
end;

procedure TfmPassword.bbOkClick(Sender: TObject);
begin
case OKMode of
 1:if quUsers.Locate('Password',mePassword.Text,[loCaseInsensitive]) then
    begin
    Close;
    ModalResult:=mrOk;
   end
   else
    begin
     Beep;
     ActiveControl:=mePassword;
    end;
  2: begin
      if quUsers.Locate('Password',mePassword.Text,[loCaseInsensitive]) then
      begin
       close;
       ModalResult:=mrOk;
      end
         else
         begin
          Close;
          Application.MessageBox('Текущий пароль введен не правильно. Пароль не изменен.','Внимание',MB_OK);
         end;
     end;
  3: begin
       FirstPassWord := mePassword.Text;
       Close;
       ModalResult:=mrOk;
     end;
  4: begin
       if mePassword.Text = FirstPassWord then
         begin

          quUpdatePassword.ParamByName('UserNo').AsInteger := ChangeUserNo;
          quUpdatePassword.ParamByName('Password').AsString := FirstPassWord;
          quUpdatePassword.Prepare;
          quUpdatePassword.ExecSQL;
          Close;
          ModalResult:=mrOk;
         end
         else
          begin
            close;
            Application.MessageBox('Введите дважды новый пароль. Пароль не изменен.','Внимание',MB_OK);
          end;
     end;
 end;
end;



procedure TfmPassword.Database1BeforeConnect(Sender: TObject);
Var ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'setup.ini');
 with fmPassword.Database1 do
  begin
    if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
    if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
    Params.Values['Server Name'] := Ini.ReadString('Options','Server_TP','XEON');
    Params.Values['DATABASE NAME']:=Ini.ReadString('Options','AliasName_TP','NS');
    Params.Values['USER NAME']:= GetGL;
    Params.Values['PASSWORD'] := GetGP;

  end;
 //fmPassword.Database1.Params.Clear;
 //fmPassword.Database1.Params.Add('USER NAME='+Connection.Coder(Connection.GetGL));
 //fmPassword.Database1.Params.Add('PASSWORD='+Connection.Coder(Connection.GetGP));
 ini.Free;
end;

end.
