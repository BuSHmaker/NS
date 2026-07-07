unit qrCennik0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrCennikOtdel = class(TQuickRep)
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    quWork: TQuery;
    QRDBText3: TQRDBText;
    QRLabel7: TQRLabel;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel4Print(sender: TObject; var Value: String);
    procedure qrCennikOtdelBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
  public
    PrintAll:boolean;

  end;

var
  qrCennikOtdel: TqrCennikOtdel;

implementation

uses  Data, Cennik0;

{$R *.DFM}

procedure TqrCennikOtdel.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 if Length(fmCennikOtdel.quOstatokNameTovar.AsString)>30 then
  QRDBText1.Font.Size:=12
 else
  QRDBText1.Font.Size:=18;

 if qrCennikOtdel.PrintAll then
  PrintBand:=True
 else
  PrintBand:=fmCennikOtdel.RxDBGrid1.SelectedRows.CurrentRowSelected;
end;

procedure TqrCennikOtdel.QRLabel4Print(sender: TObject; var Value: String);
var
 NDS:string;
begin
 if fmCennikOtdel.quOstatokTipNDS.AsInteger=2 then
  NDS:=format('%.2f',[0.00])
 else
  NDS:=format('%.2f',[fmCennikOtdel.quOstatokPrice1.AsFloat/6]);
 Value:=format('%.2f',[fmCennikOtdel.quOstatokPrice1.AsFloat-StrToFloat(NDS)]);
 QRLabel5.Caption:=NDS;
end;

procedure TqrCennikOtdel.qrCennikOtdelBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
 quWork.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
 quWork.Open;
 QRLabel6.Caption:=quWork.FieldByName('NameLong').AsString;
 quWork.Close;
end;

end.
