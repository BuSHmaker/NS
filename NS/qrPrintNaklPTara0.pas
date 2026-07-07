
unit qrPrintNaklPTara0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrPrintNaklPTara = class(TQuickRep)
    QRBand1: TQRBand;
    quPrihoTara: TQuery;
    quPrihoTaraKol: TFloatField;
    quPrihoTaraPrice: TFloatField;
    quPrihoTaraNameTara: TStringField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
  private

  public

  end;

var
  qrPrintNaklPTara: TqrPrintNaklPTara;

implementation

{$R *.DFM}

end.
