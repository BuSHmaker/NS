unit qrOtchet5_6;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TfmOtchet5_6 = class(TQuickRep)
    quNaklRTara: TRxQuery;
    quNaklRTaraDateNakl: TDateTimeField;
    quNaklRTaraNom: TIntegerField;
    quNaklRTaraBuhName: TStringField;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRBand3: TQRBand;
    QRLabel8: TQRLabel;
    QRExpr1: TQRExpr;
    quNaklRTaraSummaSaleTara: TBCDField;
    procedure QRLabel2Print(sender: TObject; var Value: String);
    procedure QRExpr1Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  fmOtchet5_6: TfmOtchet5_6;

implementation

uses qrOtchet5, qrOtchet5_5, QRExpr;

{$R *.DFM}

procedure TfmOtchet5_6.QRLabel2Print(sender: TObject; var Value: String);
begin
 Value:=fmOtchet5.NamePost;
end;

procedure TfmOtchet5_6.QRExpr1Print(sender: TObject; var Value: String);
begin
 if QRExpr1.Value.Kind<>resError then
  fmOtchet5_5.SumSaleTara:=QRExpr1.Value.dblResult
 else
  fmOtchet5_5.SumSaleTara:=0;
end;

end.
