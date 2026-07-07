unit qrOborotService0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery,Dialogs;

type
  TqrOborotService = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRBand3: TQRBand;
    QRLabel1: TQRLabel;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRExpr1: TQRExpr;
    QRBand4: TQRBand;
    QRLabel2: TQRLabel;
    QRDBText8: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    spOborotService: TStoredProc;
    spOborotServiceServiceNo: TSmallintField;
    spOborotServiceTip: TSmallintField;
    spOborotServiceDateDoc: TDateTimeField;
    spOborotServiceSumma: TBCDField;
    spOborotServicePostNo: TSmallintField;
    spOborotServiceServiceName: TStringField;
    spOborotServiceNamePost: TStringField;
    spOborotServiceNameTip: TStringField;
    QRDBText9: TQRDBText;
    spOborotServiceSummaOplat: TBCDField;
    QRLabel14: TQRLabel;
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand4BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure spOborotServiceCalcFields(DataSet: TDataSet);
  private
   SummaNaklP,SummaNaklR,SummaPlatP,SummaPlatR:double;
  public

  end;

var
  qrOborotService: TqrOborotService;
  procedure OborotService;
implementation

uses GetDate0, SelService0;

{$R *.DFM}
{Tip 1-Расход накл
     2-Прих денег
     3-Прих накл
     4-Расх денег
}
procedure OborotService;
var
 Period:TPeriodDate;
 Service:string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;
 Service:=SelectService;
 if Service='' then exit;
 Screen.Cursor:=crHourGlass;
 qrOborotService:=TqrOborotService.Create(Application);
 try
 with qrOborotService do
  begin
   spOborotService.ParamByName('@DateBegin').AsDate:=Period[1];
   spOborotService.ParamByName('@DateEnd').AsDate:=Period[2];
   spOborotService.ParamByName('@Service').AsString:=Service;
   spOborotService.Open;
  end;
 Screen.Cursor:=crDefault;
 qrOborotService.Preview;
 finally
 Screen.Cursor:=crDefault;
 qrOborotService.spOborotService.Close;
 qrOborotService.Free;
 end;
end;

procedure TqrOborotService.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 SummaNaklP:=0;
 SummaNaklR:=0;
 SummaPlatP:=0;
 SummaPlatR:=0;
end;

procedure TqrOborotService.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 case spOborotServiceTip.AsInteger of
  1:SummaNaklR:=SummaNaklR+spOborotServiceSumma.AsFloat;
  2:SummaPlatP:=SummaPlatP+spOborotServiceSumma.AsFloat;
  3:SummaNaklP:=SummaNaklP+spOborotServiceSumma.AsFloat;
  4:SummaPlatR:=SummaPlatR+spOborotServiceSumma.AsFloat;
 end;
end;

procedure TqrOborotService.QRBand4BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 QRLabel7.Caption:=format('%.2f',[SummaNaklR]);
 QRLabel8.Caption:=format('%.2f',[SummaPlatP]);
 QRLabel9.Caption:=format('%.2f',[SummaNaklP]);
 QRLabel10.Caption:=format('%.2f',[SummaPlatR]);
 SummaNaklP:=0;
 SummaNaklR:=0;
 SummaPlatP:=0;
 SummaPlatR:=0;
end;

procedure TqrOborotService.spOborotServiceCalcFields(DataSet: TDataSet);
begin
 case spOborotServiceTip.AsInteger of
  1:spOborotServiceNameTip.AsString:='Расходные накладные';
  2:spOborotServiceNameTip.AsString:='Приход денег';
  3:spOborotServiceNameTip.AsString:='Приходные накладные';
  4:spOborotServiceNameTip.AsString:='Расход денег';
 end;

end;

end.
