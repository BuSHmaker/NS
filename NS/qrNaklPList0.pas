unit qrNaklPList0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TqrNaklPList = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRBand3: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel10: TQRLabel;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel6Print(sender: TObject; var Value: String);
    procedure QRLabel9Print(sender: TObject; var Value: String);
  private
   Summa,SummaTara:double;
  public

  end;

var
  qrNaklPList: TqrNaklPList;

implementation

uses NaklP0;

{$R *.DFM}

procedure TqrNaklPList.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 PrintBand:=(fmNaklP_.RxDBGrid1.SelectedRows.Count=0) or
            (fmNaklP_.RxDBGrid1.SelectedRows.CurrentRowSelected);
 if PrintBand then
  begin
   Summa:=Summa+fmNaklP_.quNaklPAllSumma.AsFloat;
   SummaTara:=SummaTara+fmNaklP_.quNaklPSummaTara.AsFloat;
  end;
end;

procedure TqrNaklPList.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 Summa:=0;
 SummaTara:=0;
end;

procedure TqrNaklPList.QRLabel6Print(sender: TObject; var Value: String);
begin
 Value:=Format('%.2n',[Summa]);
end;

procedure TqrNaklPList.QRLabel9Print(sender: TObject; var Value: String);
begin
 Value:=Format('%.2n',[SummaTara]);
end;

end.
