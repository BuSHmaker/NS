unit GetSpravka2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, CurrEdit;

type
  TfmGetSpravka2 = class(TForm)
    Label2: TLabel;
    Bevel1: TBevel;
    bbOk: TBitBtn;
    edTransport: TEdit;
    Label1: TLabel;
    bbCancel: TBitBtn;
    cbTitle: TCheckBox;
    cbxDogovor: TComboBox;
    cbReturnTara: TCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetSpravka2: TfmGetSpravka2;

implementation


{$R *.DFM}

end.
