unit qrSotrudTara1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrSotrudTara_1 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRLabel5: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    quNaklzakTara: TQuery;
    QRExpr1: TQRExpr;
    QRLabel1: TQRLabel;
    quNaklzakTaraSumma: TBCDField;
    quNaklzakTaraDateNakl: TDateTimeField;
  private

  public

  end;

var
  qrSotrudTara_1: TqrSotrudTara_1;

implementation

{$R *.DFM}

end.
