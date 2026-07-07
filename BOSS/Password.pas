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
    quUsersUserNo: TSmallintField;
    quUsersCodeAccess: TSmallintField;
    quUsersUserName: TStringField;
    quUsersPassw: TStringField;
    procedure bbOkClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type TRetPassword=record
 UserNo    : integer;
 CodeAccess: integer;
 UserName  : string;
 Password  :string;
 Server    :string;
 DBName:string
end;

var
 fmPassword :TfmPassword;
 function GetPassword:TRetPassword;
implementation

uses data0 ;

{$R *.DFM}
function GetPassword:TRetPassword;
var
 Ini:TIniFile;
begin
 Result.CodeAccess:=0;
 Result.UserNo:=0;
 fmPassword:=TfmPassword.Create(Application);
 try
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 //fmPassword.Database1.AliasName:=Ini.ReadString('Options','AliasName','');

 fmPassword.Database1.Close;
 with fmPassword.Database1 do
    begin
      //if Params.IndexOfName('Server Name') <> -1 then Params.Delete(Params.IndexOfName('Server Name'));
      //if Params.IndexOfName('DATABASE NAME') <> -1 then Params.Delete(Params.IndexOfName('DATABASE NAME'));
      Params.Values['Server Name'] := Ini.ReadString('Options','Server','XEON');
      Params.Values['MAX QUERY TIME'] :='3600';
      Params.Values['DATABASE NAME']:=Ini.ReadString('Options','DataBase','NS_BOSSLtd');
      Params.Values['USER NAME']:= GetGL;
      Params.Values['PASSWORD'] := GetGP;

    end;
//  fmPassword.Database1.Connected:= True;

 fmPassword.Database1.Open;
 fmPassword.quUsers.Open;
 if fmPassword.ShowModal=mrOK then
  begin
   Result.CodeAccess:=fmPassword.quUsersCodeAccess.AsInteger;
   Result.UserNo:=fmPassword.quUsersUserNo.AsInteger;
   Result.UserName:=fmPassword.quUsersUserName.AsString;
   Result.Password:=fmPassword.quUsersPassw.AsString;
   Result.Server:=Ini.ReadString('Options','Server','XEON');
   Result.DBName:=Ini.ReadString('Options','DataBase','NS_BOSSLtd');
  end;
 Ini.Free;

 finally
 fmPassword.quUsers.Close;
 fmPassword.Database1.Close;
 fmPassword.Free;
 end;
end;

procedure TfmPassword.bbOkClick(Sender: TObject);
begin
 if quUsers.Locate('Passw',mePassword.Text,[loCaseInsensitive]) then
  begin
   Close;
   ModalResult:=mrOk;
  end
  else
   begin
    Beep;
    ActiveControl:=mePassword;
   end;
end;



end.
