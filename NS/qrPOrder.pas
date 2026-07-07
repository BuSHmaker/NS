unit qrPOrder;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrPrihOrder = class(TQuickRep)
    QRBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRLabel7: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel42: TQRLabel;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRDBText3: TQRDBText;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape9: TQRShape;
    QRLabel23: TQRLabel;
    QRDBText6: TQRDBText;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRLabel24: TQRLabel;
    quPlatP: TQuery;
    quPlatPNom: TIntegerField;
    quPlatPDatePlat: TDateTimeField;
    quPlatPSpravka: TStringField;
    quPlatPPostNo: TSmallintField;
    quPlatPSumma: TBCDField;
    quWork: TQuery;
    procedure QRLabel7Print(sender: TObject; var Value: String);
    procedure QRLabel36Print(sender: TObject; var Value: String);
    procedure QRLabel37Print(sender: TObject; var Value: String);
    procedure qrPrihOrderBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel38Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  qrPrihOrder: TqrPrihOrder;
  procedure PrintPrihOrder(PlatNo:integer);
implementation

uses data, Utils ;
{$R *.DFM}
procedure PrintPrihOrder(PlatNo:integer);
begin
 Screen.Cursor:=crHourGlass;
 qrPrihOrder:=TqrPrihOrder.Create(Application);
 try
 qrPrihOrder.quPlatP.ParamByName('PlatNo').Asinteger:=PlatNo;
 qrPrihOrder.quPlatP.Open;
 Screen.Cursor:=crDefault;
 qrPrihOrder.Preview;
 finally
 Screen.Cursor:=crDefault;
 qrPrihOrder.quPlatP.Close;
 qrPrihOrder.Free;
 end;
end;

procedure TqrPrihOrder.qrPrihOrderBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
 Year,Month,Day:word;
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('select NameLong,OKPO from Post where PostNo=:PostNo');
 quWork.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
 quWork.Open;
 QRlabel33.Caption:=quWork.FieldByName('NameLong').AsString;
 QRlabel34.Caption:=quWork.FieldByName('OKPO').AsString;
 QRlabel42.Caption:=quWork.FieldByName('NameLong').AsString;
 quWork.Close;
 DecodeDate(quPlatPDatePlat.AsDateTime,Year,Month,Day);
end;

procedure TqrPrihOrder.QRLabel7Print(sender: TObject; var Value: String);
begin
 Value:=IntToString(Trunc(quPlatPSumma.AsFloat))+' грн. '+
 format('%.2d коп.',[Round(Frac(quPlatPSumma.AsFloat)*100)]);
end;

procedure TqrPrihOrder.QRLabel36Print(sender: TObject; var Value: String);
begin
 Value:=IntToString(Trunc(quPlatPSumma.AsFloat))+' грн. '+
 format('%.2d коп.',[Round(Frac(quPlatPSumma.AsFloat)*100)]);
end;

procedure TqrPrihOrder.QRLabel37Print(sender: TObject; var Value: String);
var
 Year, Month, Day: Word;
begin
 DeCodeDate(quPlatPDatePlat.AsDateTime,Year, Month, Day);
 Value:=format('"%d" %s %d г.',[Day,MonthToString(Month,True),Year]);
end;


procedure TqrPrihOrder.QRLabel38Print(sender: TObject; var Value: String);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('select NameLong,OKPO from Post where PostNo=:PostNo');
 quWork.ParamByName('PostNo').AsInteger:=quPlatPPostNo.AsInteger;
 quWork.Open;
 Value:=quWork.FieldByName('NameLong').AsString;
 quWork.Close;
end;

end.
