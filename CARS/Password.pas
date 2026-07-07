unit Password;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, IniFiles, Db, DBTables, ExtCtrls ;

type
  TfmPassword = class(TForm)
    Database1: TDatabase;
    quUsers: TQuery;
    quUsersUserNo: TSmallintField;
    quUsersCodeAccess: TSmallintField;
    quUsersPassword: TStringField;
    quUsersUserName: TStringField;
    pnButton: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    pnPassword: TPanel;
    mePassword: TMaskEdit;
    quUpdatePassword: TQuery;
    quUsersEnableLockedNakl: TBooleanField;
    quUsersEnableChangeRoute: TBooleanField;
    quUsersEnableViewRoute: TBooleanField;
    procedure bbOkClick(Sender: TObject);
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
 Password  :string;
 EnableLockedNakl: boolean;
 EnableViewRoute : boolean;
 EnableChangeRoute : boolean;
end;

var
 fmPassword :TfmPassword;
 function GetPassword(Mode:byte):TRetPassword;
  procedure ChangePassword(UserNo:integer);
implementation

uses data0 ;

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
 {with fmPassword.Database1 do
  begin
    if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
    if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
    Params.Values['Server Name'] := Ini.ReadString('Options','Server','XEON');
    Params.Values['DATABASE NAME']:=Ini.ReadString('Options','DataBase','NSLtd');
    Params.Values['USER NAME']:= GetGL ;
    Params.Values['PASSWORD'] := GetGP ;

  end; }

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
 Ini.Free;
 fmPassword.quUsers.Close;
 fmPassword.Database1.Close;
 fmPassword.Free;
 end;
end;

function GetPassword(Mode:byte) :TRetPassword;
var
 Ini:TIniFile;
begin
 Result.CodeAccess:=0;
 Result.UserNo:=0;
 fmPassword:=TfmPassword.Create(Application);
 try
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
// fmPassword.Database1.AliasName:=Ini.ReadString('Options','AliasName','');
 fmPassword.Database1.Close;
 fmPassword.OKMode := Mode;
 with fmPassword.Database1 do
  begin
    if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
    if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
    Params.Values['Server Name'] := Ini.ReadString('Options','Server','XEON');
    Params.Values['DATABASE NAME']:=Ini.ReadString('Options','DataBase','NSLtd');
    Params.Values['USER NAME']:= GetGL ;
    Params.Values['PASSWORD'] := GetGP ;
  end;

 Ini.Free;
 fmPassword.Database1.Open;
 fmPassword.quUsers.Open;
 if fmPassword.ShowModal=mrOK then
  begin
   Result.CodeAccess:=fmPassword.quUsersCodeAccess.AsInteger;
   if Mode=0 then  Result.CodeAccess:=1;
   Result.UserNo:=fmPassword.quUsersUserNo.AsInteger;
   Result.UserName:=fmPassword.quUsersUserName.AsString;
   Result.Password:=fmPassword.quUsersPassword.AsString;
   Result.EnableLockedNakl:=fmPassword.quUsersEnableLockedNakl.AsBoolean;
   Result.EnableViewRoute:= fmPassword.quUsersEnableViewRoute.AsBoolean;
   Result.EnableChangeRoute:= fmPassword.quUsersEnableChangeRoute.AsBoolean;
  end;
 finally
 fmPassword.quUsers.Close;
 fmPassword.Database1.Close;
 fmPassword.Free;
 end;
end;

procedure TfmPassword.bbOkClick(Sender: TObject);
begin
{ if quUsers.Locate('Password',mePassword.Text,[loCaseInsensitive]) then
  begin
   Close;
   ModalResult:=mrOk;
  end
  else
   begin
    Beep;
    ActiveControl:=mePassword;
   end; }

case OKMode of
 0: if mePassword.Text= 'f,hfrflf,hf' then
   begin
    Close;
    ModalResult:=mrOk;
   end
   else
    begin
     Beep;
     ActiveControl:=mePassword;
    end;

 1: if quUsers.Locate('Password',mePassword.Text,[loCaseInsensitive]) then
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



end.
