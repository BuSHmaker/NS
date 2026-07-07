unit qrOtchet5_2;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TfmOtchet5_2 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    quPlatR: TRxQuery;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel8: TQRLabel;
    quPlatRSpravka: TStringField;
    quPlatRNom: TIntegerField;
    quPlatRSumma: TBCDField;
    quPlatRDatePlat: TDateTimeField;
    quPlatRNameBuh: TStringField;
    procedure QRLabel2Print(sender: TObject; var Value: String);
    procedure QRExpr1Print(sender: TObject; var Value: String);
  private
  public
  end;

var
  fmOtchet5_2: TfmOtchet5_2;
implementation

uses post, data, qrOtchet5, qrOtchet5_4, qrOtchet5_5, QRExpr;

{$R *.DFM}

procedure TfmOtchet5_2.QRLabel2Print(sender: TObject; var Value: String);
begin
 Value:=fmOtchet5.NamePost;
end;

procedure TfmOtchet5_2.QRExpr1Print(sender: TObject; var Value: String);
begin
 if QRExpr1.Value.Kind<>resError then
  fmOtchet5_5.SumRashodMany:=QRExpr1.Value.dblResult
 else
  fmOtchet5_5.SumRashodMany:=0;
end;

end.
