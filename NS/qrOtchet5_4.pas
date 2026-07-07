unit qrOtchet5_4;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TfmOtchet5_4 = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    procedure QRLabel3Print(sender: TObject; var Value: String);
  private
  public

  end;

var
  fmOtchet5_4: TfmOtchet5_4;

implementation

uses qrOtchet5;

{$R *.DFM}

procedure TfmOtchet5_4.QRLabel3Print(sender: TObject; var Value: String);
begin
 Value:=format('на %s :%.2f',[DateToStr(fmOtchet5.DateBegin),fmOtchet5.Saldo]);
end;

end.
