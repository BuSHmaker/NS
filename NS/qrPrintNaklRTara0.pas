unit qrPrintNaklRTara0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrPrintNaklRTara = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    quRashodTara: TQuery;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraNameTara: TStringField;
  private

  public

  end;

var
  qrPrintNaklRTara: TqrPrintNaklRTara;

implementation

{$R *.DFM}

end.
