unit GetSpravka;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, CurrEdit;

type
  TfmGetSpravka = class(TForm)
    Label2: TLabel;
    Bevel1: TBevel;
    bbOk: TBitBtn;
    Label3: TLabel;
    cbForma: TComboBox;
    ComboBox1: TComboBox;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetSpravka: TfmGetSpravka;

implementation

{$R *.DFM}

procedure TfmGetSpravka.FormCreate(Sender: TObject);
begin
 cbForma.ItemIndex:=0;
end;

end.
