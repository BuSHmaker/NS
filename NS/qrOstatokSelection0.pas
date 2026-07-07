unit qrOstatokSelection0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, QRExport ;

type
  TqrOstatokSelection = class(TQuickRep)
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRBand3: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRTextFilter1: TQRTextFilter;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel7Print(sender: TObject; var Value: String);
    procedure QRLabel8Print(sender: TObject; var Value: String);
    procedure QRLabel9Print(sender: TObject; var Value: String);
  private
    Kol,SummaOut,SummaIn:currency;
  public

  end;

var
  qrOstatokSelection: TqrOstatokSelection;

implementation

uses Ostatok2 ;

{$R *.DFM}

procedure TqrOstatokSelection.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand:=fmOstatok2.RxDBGrid1.SelectedRows.CurrentRowSelected;
  if PrintBand then
   begin
    Kol:=Kol+fmOstatok2.quOstatokKol.AsCurrency;
//    SummaIn:=SummaIn+fmOstatok2.quOstatokKol.AsCurrency*fmOstatok2.quOstatokLastPriceIn.AsCurrency;
//    SummaOut:=SummaOut+fmOstatok2.quOstatokKol.AsCurrency*fmOstatok2.quOstatokPrice0.AsCurrency;
   end;
end;

procedure TqrOstatokSelection.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 Kol:=0; SummaIn:=0; SummaOut:=0;
end;

procedure TqrOstatokSelection.QRLabel7Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[Kol]);
end;

procedure TqrOstatokSelection.QRLabel8Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[SummaOut]);
end;

procedure TqrOstatokSelection.QRLabel9Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[SummaIn]);
end;

end.
