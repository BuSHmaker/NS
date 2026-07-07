unit qrPrognozOplat0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TqrPrognozOplat = class(TQuickRep)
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
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRBand3: TQRBand;
    QRShape6: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape7: TQRShape;
    QRShape10: TQRShape;
    QRSysData1: TQRSysData;
    QRDBText6: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel6Print(sender: TObject; var Value: String);
    procedure QRLabel7Print(sender: TObject; var Value: String);
    procedure QRLabel11Print(sender: TObject; var Value: String);
  private
    SummaDolg,SummaKOplat,SummaKOplatReal:Currency;
  public

  end;

var
  qrPrognozOplat: TqrPrognozOplat;

implementation

uses PrognozOplat0, Data0;

{$R *.DFM}

procedure TqrPrognozOplat.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 PrintBand:=(fmPrognozOplat.DBGridEh1.SelectedRows.Count=0) or
            (fmPrognozOplat.DBGridEh1.SelectedRows.CurrentRowSelected);

 if PrintBand  then
  begin
   SummaDolg:=SummaDolg+fmPrognozOplat.mdPrognozOplatSummaDolg.AsCurrency;
   SummaKOplat:=SummaKOplat+fmPrognozOplat.mdPrognozOplatKOplat.AsCurrency;
   SummaKOplatReal:=SummaKOplatReal+fmPrognozOplat.mdPrognozOplatKOplatReal.AsCurrency;
  end;
end;

procedure TqrPrognozOplat.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 SummaDolg:=0;
 SummaKOplat:=0;
 SummaKOplatReal:=0;
 dmDataModule.quGetPost.ParamByName('OKPO').AsString:=dmDataModule.FirmOKPO;
 dmDataModule.quGetPost.Open;
 QRLabel13.Caption:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
 dmDataModule.quGetPost.Close;
end;

procedure TqrPrognozOplat.QRLabel6Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[SummaDolg]);
end;

procedure TqrPrognozOplat.QRLabel7Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[SummaKOplat]);
end;

procedure TqrPrognozOplat.QRLabel11Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[SummaKOplatReal]);
end;

end.
