unit qrTTTelo3;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, RxMemDS;

type
  TqrTTTelo_3 = class(TQuickRep)
    QRBand1: TQRBand;
    PageFooterBand1: TQRBand;
    quRashodTop5: TRxMemoryData;
    quRashodTop5LineNo: TIntegerField;
    quRashodTop5FullName: TStringField;
    quRashodTop5Liters: TBCDField;
    quRashodTop5KolPerPak: TBCDField;
    quRashodTop5Kol: TBCDField;
    quRashodTop5EdIzm: TStringField;
    quRashodTop5PriceOut: TBCDField;
    quRashodTop5Summa: TBCDField;
    quRashodTop5SummaNDS: TFloatField;
    quRashodTop5KolPak: TBCDField;
    quRashodTop5NameTovar: TStringField;
    quRashodTop5VidName: TStringField;
    quRashodTop5PriceWithOutNDS: TFloatField;
    quRashodTop5TovarNo: TSmallintField;
    quRashodTop5Sertificat: TStringField;
    QRBand2: TQRBand;
    QRDBText7: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    qrlSumKolPak: TQRLabel;
    qrlSumKol: TQRLabel;
    qrlSumSum: TQRLabel;
    qrlSumSumNDS: TQRLabel;
  private

  public

  end;

var
  qrTTTelo_3: TqrTTTelo_3;

implementation

uses data;

{$R *.DFM}

end.
