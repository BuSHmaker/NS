unit qrNaklR0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TqrNaklR = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRBand3: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel1Print(sender: TObject; var Value: String);
    procedure QRLabel2Print(sender: TObject; var Value: String);
    procedure QRLabel11Print(sender: TObject; var Value: String);
    procedure QRLabel12Print(sender: TObject; var Value: String);
  private
   Summa,SummaDolg,SummaTara:Currency;
  public

  end;

var
  qrNaklR: TqrNaklR;

implementation

uses NaklR0;

{$R *.DFM}

procedure TqrNaklR.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 PrintBand:=(fmNaklR.RxDBGrid1.SelectedRows.Count=0) or (fmNaklR.RxDBGrid1.SelectedRows.CurrentRowSelected);
 if PrintBand then
  begin
   Summa:=Summa+fmNaklR.quNaklRSummaAll.AsCurrency;
   SummaDolg:=SummaDolg+fmNaklR.quNaklRSummaDolg.AsCurrency;
   SummaTara:=SummaTara+fmNaklR.quNaklRSummaTara.AsCurrency;
  end;
end;

procedure TqrNaklR.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 Summa:=0; SummaDolg:=0; SummaTara:=0;
end;

procedure TqrNaklR.QRLabel1Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[Summa]);
end;

procedure TqrNaklR.QRLabel2Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[SummaDolg]);
end;

procedure TqrNaklR.QRLabel11Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[SummaTara]);
end;

procedure TqrNaklR.QRLabel12Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[fmNaklR.quNaklRSummaAdd.AsCurrency-fmNaklR.quNaklRSummaSub.AsCurrency-fmNaklR.quNaklRSummaBreak.AsCurrency]);
 
end;

end.
