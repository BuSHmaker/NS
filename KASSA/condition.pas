unit condition;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfmCondition = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RadioGroup1: TRadioGroup;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmCondition: TfmCondition;
function SelectCondition : integer;
implementation

{$R *.DFM}
function SelectCondition: integer;
begin
fmCondition := TfmCondition.Create(Application);
try
  if fmCondition.ShowModal = mrOk then Result := fmCondition.RadioGroup1.ItemIndex+1
                                  else Result := 0;

finally
  fmCondition.Free;
end;

end;
end.
