unit GetPercent0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, CurrEdit;

type
  TfmGetPercent = class(TForm)
    cePercent: TCurrencyEdit;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetPercent: TfmGetPercent;
  function GetPercent:double;
implementation

{$R *.DFM}
function GetPercent:double;
begin
 Result:=0;
 fmGetPercent:=TfmGetPercent.Create(Application);
 try
 if fmGetPercent.ShowModal=mrOk then
  Result:=fmGetPercent.cePercent.Value;
 finally
 fmGetPercent.Free;
 end;
end;

end.
