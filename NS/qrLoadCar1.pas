unit qrLoadCar1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TqrLoadCarSumma = class(TQuickRep)
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    quNaklR: TRxQuery;
    quNaklRNom: TIntegerField;
    QRDBText2: TQRDBText;
    QRBand3: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    quNaklRName: TStringField;
    QRDBText3: TQRDBText;
    QRLabel3: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel4: TQRLabel;
    quNaklRSumma: TBCDField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRAddress: TStringField;
    QRDBText5: TQRDBText;
    QRLabel5: TQRLabel;
  private

  public

  end;

var
  qrLoadCarSumma: TqrLoadCarSumma;

implementation

uses qrLoadCar0;

{$R *.DFM}

end.
