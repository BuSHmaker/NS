unit qrCheckSklad1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrCheckSklad_1 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    quAutoAddTara: TQuery;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel1: TQRLabel;
    QRDBText3: TQRDBText;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    quAutoAddTaraTaraNo: TSmallintField;
    quAutoAddTaraKol: TBCDField;
    quAutoAddTaraPrice: TBCDField;
    quAutoAddTaraNameTara: TStringField;
  private

  public

  end;

var
  qrCheckSklad_1: TqrCheckSklad_1;

implementation

{$R *.DFM}

end.
