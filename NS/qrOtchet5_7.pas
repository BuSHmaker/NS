unit qrOtchet5_7;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TfmOtchet5_7 = class(TQuickRep)
    quOtherDoc: TRxQuery;
    quOtherDocDateDoc: TDateTimeField;
    quOtherDocNameTipOtherDoc: TStringField;
    quOtherDocSumma: TBCDField;
    quOtherDocSpravka: TStringField;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel7: TQRLabel;
    procedure QRExpr1Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  fmOtchet5_7: TfmOtchet5_7;

implementation

uses qrOtchet5_5, QRExpr;

{$R *.DFM}

procedure TfmOtchet5_7.QRExpr1Print(sender: TObject; var Value: String);
begin
 if QRExpr1.Value.Kind<>resError then
  fmOtchet5_5.SumOtherPrih:=QRExpr1.Value.dblResult
 else
  fmOtchet5_5.SumOtherPrih:=0;
end;

end.
