unit qrPlatP0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TqrPlatP = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRBand3: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel1Print(sender: TObject; var Value: String);
  private
    Summa:Currency;
  public

  end;

var
  qrPlatP: TqrPlatP;

implementation

uses PlatP0, Data;

{$R *.DFM}

procedure TqrPlatP.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 PrintBand:=(fmPlatP.RxDBGrid1.SelectedRows.CurrentRowSelected) or
            (fmPlatP.RxDBGrid1.SelectedRows.Count=0);
 if PrintBand then
  begin
   Summa:=Summa+dmDataModule.quPlatPKassaSumma.AsCurrency;
  end;
end;

procedure TqrPlatP.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 Summa:=0;
end;

procedure TqrPlatP.QRLabel1Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[Summa]);
end;

end.
