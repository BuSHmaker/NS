unit GetSpravka;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, CurrEdit, DBCtrls;

type
  TfmGetSpravka = class(TForm)
    Label2: TLabel;
    Bevel1: TBevel;
    bbOk: TBitBtn;
    Label3: TLabel;
    cbForma: TComboBox;
    cbxDogovor: TComboBox;
    Label1: TLabel;
    cbVid: TComboBox;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetSpravka: TfmGetSpravka;

implementation

uses NaklNDS2011;
{$R *.DFM}

procedure TfmGetSpravka.FormCreate(Sender: TObject);
begin
 cbForma.ItemIndex:=1;
end;

end.
