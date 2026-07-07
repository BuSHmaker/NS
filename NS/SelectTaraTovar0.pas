unit SelectTaraTovar0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectTaraTovar = class(TForm)
    RadioGroup1: TRadioGroup;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectTaraTovar: TfmSelectTaraTovar;
function SelectTaraTovar:integer;
implementation

{$R *.DFM}
function SelectTaraTovar:integer;
 begin
   Result := -1;
   fmSelectTaraTovar:= TfmSelectTaraTovar.Create(Application);
   try
     if fmSelectTaraTovar.ShowModal=mrOk then
         Result := fmSelectTaraTovar.RadioGroup1.ItemIndex
         else Result := -1;
   finally
      fmSelectTaraTovar.Free;
   end;

 end;
end.
