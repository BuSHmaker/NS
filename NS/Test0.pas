unit Test0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls,StoreChekList0;

type
  TfmTest = class(TForm)
    DBEdit1: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTest: TfmTest;
  procedure Test;

implementation
uses NalogNakl0;

{$R *.dfm}
procedure Test;
begin
 fmTest:=TfmTest.Create(Application);
 fmTest.ShowModal;
 fmTest.Free;

end;
end.
