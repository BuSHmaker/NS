unit qrSaleCompany0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, QRExport;

type
  TqrSaleCompany = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape11: TQRShape;
    QRLabel7: TQRLabel;
    QRShape12: TQRShape;
    QRDBText5: TQRDBText;
    QRShape13: TQRShape;
    QRLabel8: TQRLabel;
    QRShape14: TQRShape;
    QRLabel9: TQRLabel;
    QRShape15: TQRShape;
    QRDBText6: TQRDBText;
    QRShape16: TQRShape;
    QRLabel10: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand4: TQRBand;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRLabel11: TQRLabel;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRTextFilter1: TQRTextFilter;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel6Print(sender: TObject; var Value: String);
    procedure QRLabel8Print(sender: TObject; var Value: String);
    procedure QRLabel10Print(sender: TObject; var Value: String);
  private
    Summa,Kol,Liters:double;
  public

  end;

var
  qrSaleCompany: TqrSaleCompany;

implementation

uses SaleCompany0;

{$R *.DFM}

procedure TqrSaleCompany.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 PrintBand:=(fmSaleCompany.RxDBGrid1.SelectedRows.Count=0) or
            (fmSaleCompany.RxDBGrid1.SelectedRows.CurrentRowSelected);
 if PrintBand then
  begin
   Summa:=Summa+fmSaleCompany.quSaleCompanySummaCompany.AsFloat;
   Kol:=Kol+fmSaleCompany.quSaleCompanyKol.AsFloat;
   Liters:=Liters+fmSaleCompany.quSaleCompanyLiters.AsFloat;
  end;
end;

procedure TqrSaleCompany.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 Summa:=0;
 Kol:=0;
 Liters:=0;
 if fmSaleCompany.RxDBGrid1.SelectedRows.Count>0 then
  begin
   QRGroup1.Enabled:=False;
   QRBand4.Enabled:=False;
  end
end;

procedure TqrSaleCompany.QRLabel6Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[Summa]);
end;

procedure TqrSaleCompany.QRLabel8Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2n',[Kol]);
end;

procedure TqrSaleCompany.QRLabel10Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[Liters]);
end;

end.
