unit qrTaraPost1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrTaraPost_1 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    quRashodTara: TQuery;
    quRashodTaraNameTipTara: TStringField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    quRashodTaraNaklNo: TIntegerField;
    quRashodTaraNom: TIntegerField;
    QRGroup1: TQRGroup;
    QRDBText5: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText6: TQRDBText;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraDateNakl: TDateTimeField;
    quRashodTaraNameTara: TStringField;
    quRashodTaraSummaTara: TBCDField;
    QRBand4: TQRBand;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRDBText7: TQRDBText;
    QRShape1: TQRShape;
    quRashodTaraTipTara: TSmallintField;
    procedure quRashodTaraCalcFields(DataSet: TDataSet);
  private

  public

  end;

var
  qrTaraPost_1: TqrTaraPost_1;

implementation


{$R *.DFM}

procedure TqrTaraPost_1.quRashodTaraCalcFields(DataSet: TDataSet);
begin
 case quRashodTaraTipTara.AsInteger of
  1:quRashodTaraNameTipTara.AsString:='Официальная';
  2:quRashodTaraNameTipTara.AsString:='Не официальная';
 end;
end;

end.
