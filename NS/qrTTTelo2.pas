unit qrTTTelo2;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, RxMemDS;

type
  TqrTTtelo_2 = class(TQuickRep)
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
    QRBand1: TQRBand;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText5: TQRDBText;
    qrlDay: TQRLabel;
    qrlMonth: TQRLabel;
    qrlYear: TQRLabel;
    qrlNumber: TQRLabel;
    qrlSeriya: TQRLabel;
  private

  public

  end;

var
  qrTTtelo_2: TqrTTtelo_2;

implementation

uses data;

{$R *.DFM}

end.
