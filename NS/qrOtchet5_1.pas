unit qrOtchet5_1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TfmOtchet5_1 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    quNaklR: TRxQuery;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel8: TQRLabel;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNom: TIntegerField;
    quNaklRSumma: TBCDField;
    quNaklRSummaDolg: TBCDField;
    quNaklRNameBuh: TStringField;
    quNaklRSummaBreak: TBCDField;
    QRDBText6: TQRDBText;
    QRLabel9: TQRLabel;
    QRExpr3: TQRExpr;
    quNaklRVidNaklName: TStringField;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel10: TQRLabel;
    QRExpr4: TQRExpr;
    quNaklRSummaCorrect: TBCDField;
    quNaklRSummaCorrectTovar: TBCDField;
    quNaklRSummaCorrectTara: TBCDField;
    quRashod: TQuery;
    quRashodTara: TQuery;
    quRashodNaklNo: TIntegerField;
    quRashodSumma: TBCDField;
    quRashodTaraNaklNo: TIntegerField;
    quRashodTaraSumma: TBCDField;
    quNaklRNaklNo: TIntegerField;
    procedure QRLabel2Print(sender: TObject; var Value: String);
    procedure QRExpr1Print(sender: TObject; var Value: String);
    procedure QRBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure quNaklRCalcFields(DataSet: TDataSet);
  private
  public
  end;

var
  fmOtchet5_1: TfmOtchet5_1;
implementation

uses post, data, qrOtchet5, qrOtchet5_4, qrOtchet5_5, QRExpr;

{$R *.DFM}

procedure TfmOtchet5_1.QRLabel2Print(sender: TObject; var Value: String);
begin
 Value:=fmOtchet5.NamePost;
end;

procedure TfmOtchet5_1.QRExpr1Print(sender: TObject; var Value: String);
begin
 if QRExpr1.Value.Kind<>resError then
  fmOtchet5_5.SumRashodTov:=QRExpr1.Value.dblResult
 else
  fmOtchet5_5.SumRashodTov:=0;
end;

procedure TfmOtchet5_1.QRBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 fmOtchet5_5.SummaRashodBreak:=fmOtchet5_5.SummaRashodBreak{+quNaklRSummaBreak.AsFloat}-
                                quNaklRSummaCorrect.AsCurrency;
end;

procedure TfmOtchet5_1.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 fmOtchet5_5.SummaRashodBreak:=0;
end;

procedure TfmOtchet5_1.quNaklRCalcFields(DataSet: TDataSet);
begin
 quNaklRSummaCorrect.AsCurrency:=quNaklRSummaCorrectTovar.AsCurrency+quNaklRSummaCorrectTara.AsCurrency
end;

end.
