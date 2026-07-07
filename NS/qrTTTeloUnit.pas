unit qrTTTeloUnit;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, RxMemDS;

type
  TqrTTTelo = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    PageFooterBand1: TQRBand;
    QRBand1: TQRBand;
    quRashodTop5: TRxMemoryData;
    quRashodTop5LineNo: TIntegerField;
    quRashodTop5FullName: TStringField;
    quRashodTop5Liters: TBCDField;
    quRashodTop5KolPerPak: TBCDField;
    quRashodTop5Kol: TBCDField;
    quRashodTop5EdIzm: TStringField;
    quRashodTop5PriceOut: TBCDField;
    quRashodTop5Summa: TBCDField;
    quRashodTop5SummaNDS: TFloatField;
    quRashodTop5KolPak: TBCDField;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRDBText5: TQRDBText;
    quRashodTop5NameTovar: TStringField;
    quRashodTop5VidName: TStringField;
    quRashodTop5PriceWithOutNDS: TFloatField;
    quRashodTop5TovarNo: TSmallintField;
    quRashodTop5Sertificat: TStringField;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel1Print(sender: TObject; var Value: String);
    procedure QRLabel2Print(sender: TObject; var Value: String);
  private
    Summa,SummaNDS:double;
  public

  end;

var
  qrTTTelo: TqrTTTelo;

implementation

uses qunaklTTNew, qrNaklTT0;

{$R *.DFM}

procedure TqrTTTelo.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 Summa:=Summa+quRashodTop5Kol.AsFloat*quRashodTop5PriceOut.AsFloat;
 SummaNDS:=SummaNDS+quRashodTop5Kol.AsFloat*quRashodTop5PriceWithOutNDS.AsFloat;
end;

procedure TqrTTTelo.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 Summa:=0; SummaNDS:=0;
end;

procedure TqrTTTelo.QRLabel1Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[Summa]);
end;

procedure TqrTTTelo.QRLabel2Print(sender: TObject; var Value: String);
begin
 //Value:=qunaklTTNew.qrNaklTTNew.;//format('%.2n',qrlSummaNDS.Caption); //[Summa-SummaNDS]
end;

end.
