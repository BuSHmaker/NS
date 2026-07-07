unit qrLoatCarTara0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrLoadCarTara = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    quRashodTara: TQuery;
    quRashodTaraNameTara: TStringField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    quRashodTaraKol: TBCDField;
  private

  public

  end;

var
  qrLoadCarTara: TqrLoadCarTara;

implementation

{$R *.DFM}

end.
