unit qrBlankMonopolTobaco1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, QRExport;

type
  TqrBlankMonopolTobaco_1 = class(TQuickRep)
    QRBand1: TQRBand;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRLabel10: TQRLabel;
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
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRShape19: TQRShape;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRShape26: TQRShape;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRBand2: TQRBand;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    quPrihod: TQuery;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRBand3: TQRBand;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape43: TQRShape;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel73: TQRLabel;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape33: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRShape62: TQRShape;
    QRShape63: TQRShape;
    QRShape64: TQRShape;
    QRShape65: TQRShape;
    QRShape66: TQRShape;
    QRShape72: TQRShape;
    QRShape73: TQRShape;
    QRShape74: TQRShape;
    QRShape75: TQRShape;
    QRShape76: TQRShape;
    QRShape97: TQRShape;
    QRShape98: TQRShape;
    QRShape99: TQRShape;
    QRShape101: TQRShape;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel91: TQRLabel;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel100: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRLabel103: TQRLabel;
    QRLabel104: TQRLabel;
    QRShape48: TQRShape;
    QRLabel109: TQRLabel;
    QRLabel110: TQRLabel;
    QRCompositeReport1: TQRCompositeReport;
    QRBand4: TQRBand;
    QRSysData1: TQRSysData;
    quPrihodSumma: TBCDField;
    quPrihodOKPO: TStringField;
    quPrihodAddress: TStringField;
    quPrihodName: TStringField;
    quPrihodNameLong: TStringField;
    quPrihodMonVidNoTobaco: TSmallintField;
    quPrihodTobacoLicenseVidNo: TSmallintField;
    quPrihodTobacoLicenseNo: TStringField;
    quPrihodLiters: TBCDField;
    procedure qrBlankMonopol_1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel92Print(sender: TObject; var Value: String);
    procedure QRLabel93Print(sender: TObject; var Value: String);
    procedure QRLabel94Print(sender: TObject; var Value: String);
    procedure QRLabel95Print(sender: TObject; var Value: String);
    procedure QRLabel101Print(sender: TObject; var Value: String);
    procedure QRLabel102Print(sender: TObject; var Value: String);
    procedure QRLabel103Print(sender: TObject; var Value: String);
    procedure QRLabel104Print(sender: TObject; var Value: String);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRCompositeReport1AddReports(Sender: TObject);
  private
    SummaVid:array [1..4] of double;
    SummaVidLitrs:array [1..4] of double;
  public

  end;

var
  qrBlankMonopolTobaco_1: TqrBlankMonopolTobaco_1;
  procedure OtchetMonopolTobaco;
implementation

uses GetDate0, qrBlankMonopolTobaco2;

{$R *.DFM}
procedure OtchetMonopolTobaco;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(3);
 if Period[1]=0 then exit;
 Screen.Cursor:=crHourGlass;
 qrBlankMonopolTobaco_1:=TqrBlankMonopolTobaco_1.Create(Application);
 qrBlankMonopolTobaco_2:=TqrBlankMonopolTobaco_2.Create(Application);
 try
 qrBlankMonopolTobaco_1.quPrihod.ParamByName('DateBegin').AsDate:=Period[1];
 qrBlankMonopolTobaco_1.quPrihod.ParamByName('DateEnd').AsDate:=Period[2];
 qrBlankMonopolTobaco_1.quPrihod.Open;
 qrBlankMonopolTobaco_2.quRashod.ParamByName('DateBegin').AsDate:=Period[1];
 qrBlankMonopolTobaco_2.quRashod.ParamByName('DateEnd').AsDate:=Period[2];
 qrBlankMonopolTobaco_2.quRashod.Open;
 Screen.Cursor:=crDefault;
 qrBlankMonopolTobaco_1.QRCompositeReport1.Preview;
 //qrBlankMonopol_1.Preview;
 //qrBlankMonopol_2.Preview;
 finally
 Screen.Cursor:=crDefault;
 qrBlankMonopolTobaco_2.quRashod.Close;
 qrBlankMonopolTobaco_1.quPrihod.Close;
 qrBlankMonopolTobaco_2.Free;
 qrBlankMonopolTobaco_1.Free;
 end;
end;

procedure TqrBlankMonopolTobaco_1.qrBlankMonopol_1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
 i:integer;
begin
 for i:=1 to 4 do
  begin
   SummaVid[i]:=0;
   SummaVidLitrs[i]:=0;
  end;
end;

procedure TqrBlankMonopolTobaco_1.QRLabel92Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.3f',[SummaVidLitrs[1]]);
end;

procedure TqrBlankMonopolTobaco_1.QRLabel93Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.3f',[SummaVidLitrs[2]]);
end;

procedure TqrBlankMonopolTobaco_1.QRLabel94Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.3f',[SummaVidLitrs[3]]);
end;

procedure TqrBlankMonopolTobaco_1.QRLabel95Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.3f',[SummaVidLitrs[4]]);
end;

procedure TqrBlankMonopolTobaco_1.QRLabel101Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2f',[SummaVid[1]]);
end;

procedure TqrBlankMonopolTobaco_1.QRLabel102Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2f',[SummaVid[2]]);
end;

procedure TqrBlankMonopolTobaco_1.QRLabel103Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2f',[SummaVid[3]]);
end;

procedure TqrBlankMonopolTobaco_1.QRLabel104Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2f',[SummaVid[4]]);
end;

procedure TqrBlankMonopolTobaco_1.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 if (quPrihodMonVidNoTobaco.AsInteger>0) and (quPrihodMonVidNoTobaco.AsInteger<5) then
  begin
   SummaVid[quPrihodMonVidNoTobaco.AsInteger]:=SummaVid[quPrihodMonVidNoTobaco.AsInteger]+quPrihodSumma.AsFloat;
   SummaVidLitrs[quPrihodMonVidNoTobaco.AsInteger]:=SummaVidLitrs[quPrihodMonVidNoTobaco.AsInteger]+quPrihodLiters.AsFloat;
  end;
end;

procedure TqrBlankMonopolTobaco_1.QRCompositeReport1AddReports(Sender: TObject);
begin
 QRCompositeReport1.Reports.Add(qrBlankMonopolTobaco_1);
 QRCompositeReport1.Reports.Add(qrBlankMonopolTobaco_2);
end;

end.
