unit qrSalarySotrudPercent1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, DBTables, Db;

type
  TqrSalarySotrudPercent_1 = class(TQuickRep)
    quWork: TQuery;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    spSalarySotrudNew: TStoredProc;
    spSalarySotrudNewDatePlat: TDateTimeField;
    spSalarySotrudNewSummaPlat: TBCDField;
    spSalarySotrudNewName: TStringField;
    spSalarySotrudNewNom: TIntegerField;
    spSalarySotrudNewDateNakl: TDateTimeField;
    spSalarySotrudNewSummaToNakl: TBCDField;
    spSalarySotrudNewDateOpl: TDateTimeField;
    spSalarySotrudNewGroupBy: TIntegerField;
    QRShape1: TQRShape;
    QRDBText1: TQRDBText;
    QRShape2: TQRShape;
    QRDBText2: TQRDBText;
    QRShape3: TQRShape;
    QRDBText3: TQRDBText;
    QRShape4: TQRShape;
    QRDBText4: TQRDBText;
    QRShape5: TQRShape;
    QRDBText5: TQRDBText;
    QRShape6: TQRShape;
    QRDBText6: TQRDBText;
    QRShape7: TQRShape;
    QRDBText7: TQRDBText;
    QRGroup1: TQRGroup;
    quPercentsSalaryNew: TQuery;
    quPercentsSalaryNewPercentNo: TSmallintField;
    quPercentsSalaryNewValuePercent: TBCDField;
    quPercentsSalaryNewNamePercent: TStringField;
    spSalarySotrudNewNamePercent: TStringField;
    QRShape8: TQRShape;
    QRDBText8: TQRDBText;
    QRBand3: TQRBand;
    QRShape12: TQRShape;
    QRLabel3: TQRLabel;
    QRShape13: TQRShape;
    QRLabel4: TQRLabel;
    QRShape9: TQRShape;
    QRLabel1: TQRLabel;
    QRShape10: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape11: TQRShape;
    QRShape14: TQRShape;
    QRLabel6: TQRLabel;
    QRShape15: TQRShape;
    QRLabel7: TQRLabel;
    QRShape16: TQRShape;
    QRLabel8: TQRLabel;
    QRShape17: TQRShape;
    QRLabel9: TQRLabel;
    QRShape18: TQRShape;
    QRLabel10: TQRLabel;
    QRShape19: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRLabel13: TQRLabel;
    QRShape22: TQRShape;
    QRLabel14: TQRLabel;
    QRBand4: TQRBand;
    QRExpr1: TQRExpr;
    spSalarySotrudNewValuePercent: TFloatField;
    QRLabel15: TQRLabel;
    QRDBText9: TQRDBText;
    QRBand5: TQRBand;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRLabel16: TQRLabel;
    spSalarySotrudNewSummaReal: TBCDField;
    QRDBText10: TQRDBText;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRExpr4: TQRExpr;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape29: TQRShape;
    QRLabel23: TQRLabel;
    spSalarySotrudNewNaklNo: TIntegerField;
    QRShape30: TQRShape;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRLabel28: TQRLabel;
    QRShape36: TQRShape;
    QRLabel29: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr6: TQRExpr;
    quCountPercentSalaryForNaklF: TQuery;
    quCountPercentSalaryForNaklFPercentSalary: TBCDField;
    procedure QRExpr1Print(sender: TObject; var Value: String);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel18Print(sender: TObject; var Value: String);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure QRExpr4Print(sender: TObject; var Value: String);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel25Print(sender: TObject; var Value: String);
    procedure QRLabel30Print(sender: TObject; var Value: String);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel31Print(sender: TObject; var Value: String);
  private
    Summa,SummaReal,SummaSalary,SummaSalaryItog:double;
  public

  end;

var
  qrSalarySotrudPercent_1: TqrSalarySotrudPercent_1;
  procedure SalarySotrudPercentNew;

implementation

uses GetDate0, Sotrud;

{$R *.DFM}
procedure SalarySotrudPercentNew;
var
 Period:TPeriodDate;
 RetSotrud:TRetSotrud;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 RetSotrud:=EditSotrud(True);
 if RetSotrud.SotrudNo=-1 then exit;

 Screen.Cursor:=crHourGlass;
 qrSalarySotrudPercent_1:=TqrSalarySotrudPercent_1.Create(Application);
 try
 with qrSalarySotrudPercent_1 do
  begin
   qrLabel22.Caption:=RetSotrud.SotrudName;
   quPercentsSalaryNew.Open;
   spSalarySotrudNew.ParamByName('@DateBegin').AsDate:=Period[1];
   spSalarySotrudNew.ParamByName('@DateEnd').AsDate:=Period[2];
   spSalarySotrudNew.ParamByName('@SotrudNo').AsSmallInt:=RetSotrud.SotrudNo;
   spSalarySotrudNew.Open;
   Screen.Cursor:=crDefault;
  end;
 qrSalarySotrudPercent_1.Preview;
 finally
 qrSalarySotrudPercent_1.quPercentsSalaryNew.Close;
 qrSalarySotrudPercent_1.spSalarySotrudNew.Close;
 qrSalarySotrudPercent_1.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TqrSalarySotrudPercent_1.QRExpr1Print(sender: TObject;
  var Value: String);
begin
 Summa:=Summa+QRExpr1.Value.dblResult;
end;

procedure TqrSalarySotrudPercent_1.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 Summa:=0; SummaReal:=0; SummaSalary:=0; SummaSalaryItog:=0;
end;

procedure TqrSalarySotrudPercent_1.QRLabel18Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[Summa]);
end;

procedure TqrSalarySotrudPercent_1.QRLabel21Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[SummaReal]);
end;

procedure TqrSalarySotrudPercent_1.QRExpr4Print(sender: TObject;
  var Value: String);
begin
 SummaReal:=SummaReal+QRExpr4.Value.dblResult;
end;

procedure TqrSalarySotrudPercent_1.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
 Percent:double;
begin
 quCountPercentSalaryForNaklF.Close;
 quCountPercentSalaryForNaklF.ParamByName('NaklNo').AsInteger:=spSalarySotrudNewNaklNo.AsInteger;
 quCountPercentSalaryForNaklF.Open;
 Percent:=quCountPercentSalaryForNaklFPercentSalary.AsCurrency;
 qrLabel23.Caption:=format('%.6n',[Percent]);
 qrLabel24.Caption:=format('%.2n',[(Percent/100)*spSalarySotrudNewSummaReal.AsFloat]);
 SummaSalary:=SummaSalary+(Percent/100)*spSalarySotrudNewSummaReal.AsFloat;
 quCountPercentSalaryForNaklF.Close;
end;

procedure TqrSalarySotrudPercent_1.QRLabel25Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[SummaSalary]);
end;

procedure TqrSalarySotrudPercent_1.QRLabel30Print(sender: TObject;
  var Value: String);
var
 i:double;
begin
 i:=SummaSalary*(spSalarySotrudNewValuePercent.AsFloat/100);
 SummaSalaryItog:=SummaSalaryItog+i;
 Value:=format('%.2n',[i]);
end;

procedure TqrSalarySotrudPercent_1.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 SummaSalary:=0;
end;

procedure TqrSalarySotrudPercent_1.QRLabel31Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[SummaSalaryItog]);
end;

end.
