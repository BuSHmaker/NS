unit GetSpravka0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons;

type
  TfmGetSpravka = class(TForm)
    Edit1: TEdit;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Bevel1: TBevel;
    Label1: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetSpravka: TfmGetSpravka;

implementation

{$R *.DFM}

end.
