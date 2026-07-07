unit zakaz;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, Spin;

type
  TfrmZakaz = class(TForm)
    dtpBegin: TDateTimePicker;
    dtpEnd: TDateTimePicker;
    Label2: TLabel;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    cbPak: TCheckBox;
    lbDiapazon: TLabel;
    Button1: TButton;
    Label1: TLabel;
    seDays: TSpinEdit;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmZakaz: TfrmZakaz;

implementation
uses Ostatok3;
{$R *.DFM}

procedure TfrmZakaz.Button1Click(Sender: TObject);
var Year, Month, Day: Word;
begin
   DecodeDate(dtpBegin.Date, Year, Month, Day);
   dtpBegin.Date := EncodeDate(Year-1, Month, Day);
   DecodeDate(dtpEnd.Date, Year, Month, Day);
   dtpEnd.Date := EncodeDate(Year-1, Month, Day);
end;

end.
