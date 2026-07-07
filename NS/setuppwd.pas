unit setuppwd;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TfmSetupPassword = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    edPassWord: TEdit;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSetupPassword: TfmSetupPassword;
  function SetupPassWord : Boolean;
implementation

{$R *.DFM}
function SetupPassWord : Boolean;
begin
  fmSetupPassword:= TfmSetupPassword.Create(Application);
  try
   Result := (fmSetupPassword.ShowModal = mrOK);
  finally
   fmSetupPassword.Free;
  end;
end;
procedure TfmSetupPassword.BitBtn1Click(Sender: TObject);
begin
  if  edPassWord.Text = 'Sandy' then ModalResult:=mrOk;
end;

end.
