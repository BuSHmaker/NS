unit qrNaklRSkidka0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TqrNaklRSkidka = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand3: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel7Print(sender: TObject; var Value: String);
    procedure QRLabel9Print(sender: TObject; var Value: String);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRDBText4Print(sender: TObject; var Value: String);
    procedure QRLabel10Print(sender: TObject; var Value: String);
  private

  public
   Summa, SummaBase, AvgSkidka : Double;
   Count : integer;
  end;

var
  qrNaklRSkidka: TqrNaklRSkidka;

implementation

uses Skidki0;

{$R *.DFM}

procedure TqrNaklRSkidka.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 if (fmSkidki.RxDBGrid1.SelectedRows.Count=0) or
    (fmSkidki.RxDBGrid1.SelectedRows.CurrentRowSelected) then
  PrintBand:=True
 else
  PrintBand:=False;
end;

procedure TqrNaklRSkidka.QRLabel7Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[SummaBase]);
end;

procedure TqrNaklRSkidka.QRLabel9Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[Summa]);
end;

procedure TqrNaklRSkidka.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
Summa:=0;
SummaBase:=0;
AvgSkidka := 0;
Count := 0
end;

procedure TqrNaklRSkidka.QRDBText4Print(sender: TObject;
  var Value: String);
begin
 Summa:=Summa+fmSkidki.quRashodSumma.asFloat;
 SummaBase:=SummaBase+fmSkidki.quRashodSummaBase.asFloat;
 Count:=Count+1;
 AvgSkidka:=AvgSkidka+fmSkidki.quRashodPercent_.asFloat;
end;

procedure TqrNaklRSkidka.QRLabel10Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[AvgSkidka/Count]);
end;

end.

