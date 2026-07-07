unit qrBlankMonopolTobaco2;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrBlankMonopolTobaco_2 = class(TQuickRep)
    QRBand1: TQRBand;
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
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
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
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRLabel103: TQRLabel;
    QRLabel104: TQRLabel;
    quRashod: TQuery;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand4: TQRBand;
    QRSysData1: TQRSysData;
    quRashodSumma: TBCDField;
    quRashodOKPO: TStringField;
    quRashodAddress: TStringField;
    quRashodName: TStringField;
    quRashodNameLong: TStringField;
    quRashodMonVidNoTobaco: TSmallintField;
    quRashodLiters: TBCDField;
    quRashodTobacoLicenseVidNo: TSmallintField;
    quRashodTobacoLicenseNo: TStringField;
    procedure QRLabel92Print(sender: TObject; var Value: String);
    procedure QRLabel93Print(sender: TObject; var Value: String);
    procedure QRLabel94Print(sender: TObject; var Value: String);
    procedure QRLabel95Print(sender: TObject; var Value: String);
    procedure QRLabel101Print(sender: TObject; var Value: String);
    procedure QRLabel102Print(sender: TObject; var Value: String);
    procedure QRLabel103Print(sender: TObject; var Value: String);
    procedure QRLabel104Print(sender: TObject; var Value: String);
    procedure qrBlankMonopol_2BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    SummaVid:array [1..4] of double;
    SummaVidLitrs:array [1..4] of double;
  public

  end;

var
  qrBlankMonopolTobaco_2: TqrBlankMonopolTobaco_2;
implementation


{$R *.DFM}
procedure TqrBlankMonopolTobaco_2.QRLabel92Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.3f',[SummaVidLitrs[1]]);
end;

procedure TqrBlankMonopolTobaco_2.QRLabel93Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.3f',[SummaVidLitrs[2]]);
end;

procedure TqrBlankMonopolTobaco_2.QRLabel94Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.3f',[SummaVidLitrs[3]]);
end;

procedure TqrBlankMonopolTobaco_2.QRLabel95Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.3f',[SummaVidLitrs[4]]);
end;

procedure TqrBlankMonopolTobaco_2.QRLabel101Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2f',[SummaVid[1]]);
end;

procedure TqrBlankMonopolTobaco_2.QRLabel102Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2f',[SummaVid[2]]);
end;

procedure TqrBlankMonopolTobaco_2.QRLabel103Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2f',[SummaVid[3]]);
end;

procedure TqrBlankMonopolTobaco_2.QRLabel104Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2f',[SummaVid[4]]);
end;

procedure TqrBlankMonopolTobaco_2.qrBlankMonopol_2BeforePrint(Sender: TCustomQuickRep;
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

procedure TqrBlankMonopolTobaco_2.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 if (quRashodMonVidNoTobaco.AsInteger>0) and (quRashodMonVidNoTobaco.AsInteger<5) then
  begin
   SummaVid[quRashodMonVidNoTobaco.AsInteger]:=SummaVid[quRashodMonVidNoTobaco.AsInteger]+quRashodSumma.AsFloat;
   SummaVidLitrs[quRashodMonVidNoTobaco.AsInteger]:=SummaVidLitrs[quRashodMonVidNoTobaco.AsInteger]+quRashodLiters.AsFloat;
  end;
end;

end.
