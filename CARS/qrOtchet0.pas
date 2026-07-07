unit qrOtchet0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrOtchet = class(TQuickRep)
    quHodkaM: TQuery;
    quHodkaMHodkaNo: TIntegerField;
    quHodkaMNom: TIntegerField;
    quHodkaMCarName: TStringField;
    quHodkaMCarNo: TSmallintField;
    quHodkaMDateHodka: TDateTimeField;
    quHodkaMDateBegin: TDateTimeField;
    quHodkaMDateEnd: TDateTimeField;
    quHodkaMSpravka: TStringField;
    quHodkaMName: TStringField;
    quHodkaMNaklNom: TIntegerField;
    quHodkaMExpeditorName: TStringField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRBand1: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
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
    QRLabel1: TQRLabel;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRBand3: TQRBand;
    QRShape11: TQRShape;
    QRLabel2: TQRLabel;
    QRExpr2: TQRExpr;
    QRShape12: TQRShape;
    QRBand4: TQRBand;
    QRLabel3: TQRLabel;
    quHodkaMRegionName: TStringField;
    QRShape13: TQRShape;
    QRDBText9: TQRDBText;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRLabel4: TQRLabel;
    quHodkaMLoadBegin: TDateTimeField;
    quHodkaMLoadEnd: TDateTimeField;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel5: TQRLabel;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    quHodkaMWeight: TBCDField;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRDBText12: TQRDBText;
    quHodkaMAddress: TStringField;
    QRBand5: TQRBand;
    QRLabel6: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRDBText13: TQRDBText;
    quHodkaMKolPak: TBCDField;
  private

  public

  end;

var
  qrOtchet: TqrOtchet;
  procedure OtchetDay2;

implementation

uses GetDate0, qrOtchet1;

{$R *.DFM}
procedure OtchetDay2;
var
 Period:TPeriodDate;
 NameDay:string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 qrOtchet:=TqrOtchet.Create(Application);
 qrOtchet_1:=TqrOtchet_1.Create(Application);
 try
 with qrOtchet do
  begin
   case DayOfWeek(Period[1]) of
    1:NameDay:='воскресенье';
    2:NameDay:='понедельник';
    3:NameDay:='вторник';
    4:NameDay:='среда';
    5:NameDay:='четверг';
    6:NameDay:='пятница';
    7:NameDay:='суббота';
   end;
   if Period[1]=Period[2] then
    begin
     QRLabel3.Caption:='Отчет по ходкам за '+DateToStr(Period[1])+' ('+NameDay+')';
    end
   else
    QRLabel3.Caption:='Отчет по ходкам за '+DateToStr(Period[1])+'-'+DateToStr(Period[2]);
   quHodkaM.ParamByName('DateBegin').AsDate:=Period[1];
   quHodkaM.ParamByName('DateEnd').AsDate:=Period[2];
   quHodkaM.Open;
   qrOtchet_1.quHodkaNotComplete.ParamByName('DateBegin').AsDate:=Period[1];
   qrOtchet_1.quHodkaNotComplete.ParamByName('DateEnd').AsDate:=Period[2];
   qrOtchet_1.quHodkaNotComplete.Open;
   Screen.Cursor:=crDefault;
   qrOtchet.Preview;
   qrOtchet_1.Preview;
  end;
 finally
 Screen.Cursor:=crDefault;
 qrOtchet.quHodkaM.Close;
 qrOtchet_1.quHodkaNotComplete.Close;
 qrOtchet_1.Free;
 qrOtchet.Free;
 end;
end;





end.
