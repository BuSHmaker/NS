unit qrOtchet5_9;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TfmOtchet5_9 = class(TQuickRep)
    quNaklPTara: TRxQuery;
    quNaklPTaraDateNakl: TDateTimeField;
    quNaklPTaraSummaTara: TBCDField;
    quNaklPTaraNom: TIntegerField;
    quNaklPTaraBuhName: TStringField;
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
    procedure QRLabel2Print(sender: TObject; var Value: String);
    procedure QRExpr1Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  fmOtchet5_9: TfmOtchet5_9;

implementation

uses qrOtchet5, qrOtchet5_5, QRExpr;

{$R *.DFM}

procedure TfmOtchet5_9.QRLabel2Print(sender: TObject; var Value: String);
begin
 Value:=fmOtchet5.NamePost;
end;

procedure TfmOtchet5_9.QRExpr1Print(sender: TObject; var Value: String);
begin
 if QRExpr1.Value.Kind<>resError then
  fmOtchet5_5.SumZakTara:=QRExpr1.Value.dblResult
 else
  fmOtchet5_5.SumZakTara:=0;
end;

end.
