unit qrOtchet5_5;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TfmOtchet5_5 = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    procedure QRLabel2Print(sender: TObject; var Value: String);
  private
  public
    SumPrihodTov,SumRashodTov,SumPrihodMany,SumRashodMany,SummaRashodBreak,
    SumOtherPrih,SumOtherRash,SumSaleTara,SumZakTara, Saldo_end:double;
  end;

var
  fmOtchet5_5: TfmOtchet5_5;

implementation

uses qrOtchet5, qrOtchet5_3, qrOtchet5_10;

{$R *.DFM}

procedure TfmOtchet5_5.QRLabel2Print(sender: TObject; var Value: String);
var
   resSaldo: Double;
begin
 If SumPrihodTov = Saldo_end   Then
  begin
   Value:=format('на %s :%.2f',[DateToStr(fmOtchet5.DateEnd),(fmOtchet5.Saldo+(SumRashodTov+SumSaleTara-SummaRashodBreak-SumPrihodTov-SumPrihodMany+SumRashodMany-SumOtherPrih+SumOtherRash))]); //-SumZakTara
  end
    else
        begin
         resSaldo:=(fmOtchet5.Saldo+(SumRashodTov+SumSaleTara-SummaRashodBreak-SumPrihodTov-SumPrihodMany+SumRashodMany-SumOtherPrih+SumOtherRash))-Saldo_end;
         Value:=format('на %s :%.2f',[DateToStr(fmOtchet5.DateEnd),resSaldo]);
        end;
end;

end.
