unit qrNaklSvor0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrNaklSvor = class(TQuickRep)
    quNaklR: TQuery;
    quNaklRName: TStringField;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    quNaklRPostNo: TSmallintField;
    quTara: TQuery;
    quNaklRSummaAll: TFloatField;
    quPlatP: TQuery;
    quPlatPPostNo: TSmallintField;
    quNaklRSummaPlatP: TFloatField;
    QRDBText5: TQRDBText;
    QRLabel7: TQRLabel;
    QRExpr4: TQRExpr;
    quNaklRSumma: TBCDField;
    quTaraSummaTara: TBCDField;
    quTaraPostNo: TSmallintField;
    quNaklRSummaTara: TBCDField;
    quPlatPSumma: TBCDField;
    procedure quNaklRCalcFields(DataSet: TDataSet);
  private

  public

  end;

var
  qrNaklSvor: TqrNaklSvor;
  procedure NaklRSvor;
implementation

uses GetDate0;

{$R *.DFM}
procedure NaklRSvor;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 qrNaklSvor:=TqrNaklSvor.Create(Application);
 try
 qrNaklSvor.QRLabel3.Caption:='Отчет по расходу за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
 qrNaklSvor.quTara.ParamByName('DateBegin').AsDate:=Period[1];
 qrNaklSvor.quTara.ParamByName('DateEnd').AsDate:=Period[2];
 qrNaklSvor.quTara.Open;
 qrNaklSvor.quPlatP.ParamByName('DateBegin').AsDate:=Period[1];
 qrNaklSvor.quPlatP.ParamByName('DateEnd').AsDate:=Period[2];
 qrNaklSvor.quPlatP.Open;
 qrNaklSvor.quNaklR.ParamByName('DateBegin').AsDate:=Period[1];
 qrNaklSvor.quNaklR.ParamByName('DateEnd').AsDate:=Period[2];
 qrNaklSvor.quNaklR.Open;
 Screen.Cursor:=crDefault;
 qrNaklSvor.Preview;
 finally
 Screen.Cursor:=crDefault;
 qrNaklSvor.quNaklR.Close;
 qrNaklSvor.quTara.Close;
 qrNaklSvor.quPlatP.Close;
 qrNaklSvor.Free;
 end;
end;
procedure TqrNaklSvor.quNaklRCalcFields(DataSet: TDataSet);
begin
 quNaklRSummaAll.AsFloat:=quNaklRSumma.AsFloat+quNaklRSummaTara.AsFloat;
end;

end.
