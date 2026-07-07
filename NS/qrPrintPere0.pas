unit qrPrintPere0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TqrPrintPere = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRBand3: TQRBand;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRBand4: TQRBand;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    procedure QRDBText6Print(sender: TObject; var Value: String);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure QRLabel23Print(sender: TObject; var Value: String);
    procedure QRLabel24Print(sender: TObject; var Value: String);
    procedure QRDBText7Print(sender: TObject; var Value: String);
    procedure QRDBText8Print(sender: TObject; var Value: String);
    procedure QRLabel25Print(sender: TObject; var Value: String);
  private
    SummaCalc,SummaPere:double;
  public

  end;

var
  qrPrintPere: TqrPrintPere;

implementation

uses InputPereuchet1;

{$R *.DFM}

procedure TqrPrintPere.QRDBText6Print(sender: TObject; var Value: String);
begin
 SummaCalc:=SummaCalc+(fmInpPere.spInputPereuchetKolCalc.AsCurrency*fmInpPere.spInputPereuchetPriceOut.AsCurrency);
 SummaPere:=SummaPere+(fmInpPere.spInputPereuchetKolPere.AsCurrency*fmInpPere.spInputPereuchetPriceOut.AsCurrency);
end;

procedure TqrPrintPere.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 SummaCalc:=0;
 SummaPere:=0;
end;

procedure TqrPrintPere.QRLabel22Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[SummaCalc]);
end;

procedure TqrPrintPere.QRLabel23Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[SummaPere]);
end;

procedure TqrPrintPere.QRLabel24Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[SummaCalc-SummaPere]);
end;

procedure TqrPrintPere.QRDBText7Print(sender: TObject; var Value: String);
begin
 if fmInpPere.spInputPereuchetKolCalc.AsCurrency<>fmInpPere.spInputPereuchetKolPere.AsCurrency then
  QRDBText7.Font.Style:=QRDBText7.Font.Style+[fsUnderline]
 else
  QRDBText7.Font.Style:=QRDBText7.Font.Style-[fsUnderline]
end;

procedure TqrPrintPere.QRDBText8Print(sender: TObject; var Value: String);
begin
 if fmInpPere.spInputPereuchetKolCalc.AsCurrency<>fmInpPere.spInputPereuchetKolPere.AsCurrency then
  QRDBText8.Font.Style:=QRDBText7.Font.Style+[fsUnderline]
 else
  QRDBText8.Font.Style:=QRDBText7.Font.Style-[fsUnderline];
end;

procedure TqrPrintPere.QRLabel25Print(sender: TObject; var Value: String);
begin
 if fmInpPere.spInputPereuchetKolOstatok.AsCurrency<>fmInpPere.spInputPereuchetKolPere.AsCurrency then
  Value:=format('%.2f',[fmInpPere.spInputPereuchetKolOstatok.AsCurrency])
 else
  Value:='';
end;

end.
