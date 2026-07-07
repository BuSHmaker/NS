unit SelTip1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons;

type
  TfmSelTip1 = class(TForm)
    RadioGroup1: TRadioGroup;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelTip1: TfmSelTip1;

function SelectTipBuh(Buh:integer):integer;
implementation

{$R *.dfm}
function SelectTipBuh(Buh:integer):integer;
begin
 fmSelTip1:=TfmSelTip1.Create(Application);
 try
  fmSelTip1.RadioGroup1.ItemIndex := Buh - 1;
  if fmSelTip1.ShowModal = mrOK then Result := fmSelTip1.RadioGroup1.ItemIndex+1
                                else Result := -1;
 finally
   fmSelTip1.Free;
 end;
end;

end.
