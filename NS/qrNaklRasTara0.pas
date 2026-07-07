unit qrNaklRasTara0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TqrNaklRasTara = class(TQuickRep)
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    TitleBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText4Print(sender: TObject; var Value: String);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel1Print(sender: TObject; var Value: String);
  private
   Summa:double;
  public

  end;

var
  qrNaklRasTara: TqrNaklRasTara;

implementation

uses NaklRasTara0;

{$R *.DFM}

procedure TqrNaklRasTara.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 PrintBand:=(fmNaklRasTara.RxDBGrid1.SelectedRows.Count=0) or
            (fmNaklRasTara.RxDBGrid1.SelectedRows.CurrentRowSelected);
end;

procedure TqrNaklRasTara.QRDBText4Print(sender: TObject;
  var Value: String);
begin
 Summa:=Summa+fmNaklRasTara.quNaklRasTaraSumma.AsFloat;
end;

procedure TqrNaklRasTara.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 Summa:=0;
end;

procedure TqrNaklRasTara.QRLabel1Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[Summa]);
end;

end.
