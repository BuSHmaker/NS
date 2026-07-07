unit qrNaklTT1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, RxMemDS;

type
  TqrNaklTT_1 = class(TQuickRep)
    PageHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    quRashodBot5: TRxMemoryData;
    quRashodBot5LineNo: TIntegerField;
    quRashodBot5FullName: TStringField;
    quRashodBot5Liters: TBCDField;
    quRashodBot5KolPerPak: TBCDField;
    quRashodBot5Kol: TBCDField;
    quRashodBot5EdIzm: TStringField;
    quRashodBot5PriceOut: TBCDField;
    quRashodBot5Summa: TBCDField;
    quRashodBot5SummaNDS: TFloatField;
    quRashodBot5KolPak: TBCDField;
    PageFooterBand1: TQRBand;
    qrlFirstNom: TQRLabel;
  private

  public

  end;

var
  qrNaklTT_1: TqrNaklTT_1;

implementation

{$R *.DFM}

end.
