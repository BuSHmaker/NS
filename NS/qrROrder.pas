unit qrROrder;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrRashOrder = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRShape4: TQRShape;
    QRLabel4: TQRLabel;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel38: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel27: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel35: TQRLabel;
    quPlatR: TQuery;
    quPlatRNom: TIntegerField;
    quPlatRDatePlat: TDateTimeField;
    quPlatRPostNo: TSmallintField;
    quPlatRSpravka: TStringField;
    QRLabel29: TQRLabel;
    quPlatRSumma: TBCDField;
    quPlatRNameLong: TStringField;
    quWork: TQuery;
    procedure QRLabel32Print(sender: TObject; var Value: String);
    procedure QRLabel7Print(sender: TObject; var Value: String);
    procedure QRLabel35Print(sender: TObject; var Value: String);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private

  public

  end;

var
  qrRashOrder: TqrRashOrder;
  procedure PrintRashOrder(PlatNo:integer);
implementation

uses data, Utils ;
{$R *.DFM}
procedure PrintRashOrder(PlatNo:integer);
begin
 qrRashOrder:=TqrRashOrder.Create(Application);
 try
 qrRashOrder.quPlatR.ParamByName('PlatNo').AsInteger:=PlatNo;
 qrRashOrder.quPlatR.Open;
 qrRashOrder.Preview;
 finally
 qrRashOrder.quPlatR.Close;
 qrRashOrder.Free;
 end;
end;

procedure TqrRashOrder.QRLabel32Print(sender: TObject; var Value: String);
var
 Year, Month, Day: Word;
begin
 DeCodeDate(quPlatRDatePlat.AsDateTime,Year, Month, Day);
 Value:=format('"%d" %s %d г.',[Day,MonthToString(Month,True),Year]);
end;

procedure TqrRashOrder.QRLabel7Print(sender: TObject; var Value: String);
var
 Year, Month, Day: Word;
begin
 DeCodeDate(quPlatRDatePlat.AsDateTime,Year, Month, Day);
 Value:=format('"%d" %s %d г.',[Day,MonthToString(Month,True),Year]);
end;

procedure TqrRashOrder.QRLabel35Print(sender: TObject; var Value: String);
begin
 Value:=IntToString(Trunc(quPlatRSumma.AsFloat))+' грн. '+
 format('%.2d коп.',[Round(Frac(quPlatRSumma.AsFloat)*100)]);
end;

procedure TqrRashOrder.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('select NameLong,OKPO from Post where PostNo=:PostNo');
 quWork.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
 quWork.Open;
 QRlabel33.Caption:=quWork.FieldByName('NameLong').AsString;
 QRlabel34.Caption:=quWork.FieldByName('OKPO').AsString;
 quWork.Close;
 QRLabel29.Caption:=quPlatRNameLong.AsString;
 QRLabel38.Caption:=quPlatRNameLong.AsString;
end;

end.
