unit qrOtchet1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrOtchet_1 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    quHodkaNotComplete: TQuery;
    quHodkaNotCompleteNom: TIntegerField;
    quHodkaNotCompleteDateNakl: TDateTimeField;
    quHodkaNotCompleteName: TStringField;
    quHodkaNotCompleteSpravka: TStringField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
  private

  public

  end;

var
  qrOtchet_1: TqrOtchet_1;

implementation

{$R *.DFM}

end.
