unit qrOtchet5_10;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, DBTables, RxQuery;

type
  TfmOtchet5_10 = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    quNaklRRet: TRxQuery;
    quNaklRRetNom: TStringField;
    quNaklRRetDateNakl: TDateTimeField;
    quNaklRRetSumma: TBCDField;
    quNaklRRetTipName: TStringField;
    quNaklRRetSummaRetTara: TBCDField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRExpr1: TQRExpr;
    procedure QRExpr1Print(sender: TObject; var Value: String);
    procedure QRLabel2Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  fmOtchet5_10: TfmOtchet5_10;

implementation

uses qrOtchet5_5, QRExpr, qrOtchet5;

{$R *.DFM}

procedure TfmOtchet5_10.QRExpr1Print(sender: TObject; var Value: String);
begin
 if QRExpr1.Value.Kind<>resError then
  begin
      fmOtchet5_5.Saldo_end:=QRExpr1.Value.dblResult;
    If fmOtchet5_5.SumPrihodTov = 0 then
    begin
    fmOtchet5_5.SumPrihodTov:=fmOtchet5_5.SumPrihodTov+QRExpr1.Value.dblResult;

    end;
  end;
end;

procedure TfmOtchet5_10.QRLabel2Print(sender: TObject; var Value: String);
begin
 Value:=fmOtchet5.NamePost;
end;

end.
