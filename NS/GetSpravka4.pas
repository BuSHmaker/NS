unit GetSpravka4;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Buttons, ExtCtrls;

type
  TfmGetSpravka4 = class(TForm)
    edNom: TEdit;
    edSpravka: TEdit;
    Bevel1: TBevel;
    bbOk: TBitBtn;
    edDateNakl: TMaskEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetSpravka4: TfmGetSpravka4;

implementation

{$R *.DFM}

end.
