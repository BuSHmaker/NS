unit PasswArhiv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask;

type
  TfmPasswordArhiv = class(TForm)
    mePassword: TMaskEdit;
    Bevel1: TBevel;
    bbOk: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPasswordArhiv: TfmPasswordArhiv;
  function GetPasswordArhiv:string;
implementation

{$R *.DFM}
function GetPasswordArhiv:string;
begin
 Result:='';
 fmPasswordArhiv:=TfmPasswordArhiv.Create(Application);
 try
 if fmPasswordArhiv.ShowModal=mrOk then Result:=fmPasswordArhiv.mePassword.Text;
 finally
 fmPasswordArhiv.Free;
 end;
end;

end.
