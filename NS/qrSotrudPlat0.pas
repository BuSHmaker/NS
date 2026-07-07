unit qrSotrudPlat0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TqrSotrudPlat = class(TQuickRep)
    quPlatP: TRxQuery;
    quPlatPNom: TIntegerField;
    quPlatPSpravka: TStringField;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRLabel1: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel9: TQRLabel;
    quPlatPDatePlat: TDateTimeField;
    quPlatPSumma: TBCDField;
    quPlatPName: TStringField;
    quPlatPNameBuh: TStringField;
    quPlatPSotrudName: TStringField;
    QRGroup1: TQRGroup;
    QRDBText6: TQRDBText;
    QRBand4: TQRBand;
    QRLabel10: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel2: TQRLabel;
    quPlatPPlatNo: TIntegerField;
    QRDBText7: TQRDBText;
    quPlatPSummaToNakl: TBCDField;
  private

  public

  end;

var
  qrSotrudPlat: TqrSotrudPlat;
  procedure SotrudPlat_old;

implementation

uses GetDate0, Sotrud , data, SelTip;

{$R *.DFM}
procedure SotrudPlat_old;
var
 Period:TPeriodDate;
 Tip:string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then Exit;
 Tip:=SelectTip(True);
 if Tip='' then exit;

 Screen.Cursor:=crHourGlass;
 qrSotrudPlat:=TqrSotrudPlat.Create(Application);
 try
 if Period[1]=Period[2] then
  qrSotrudPlat.QRLabel1.Caption:=qrSotrudPlat.QRLabel1.Caption+' за '+DateToStr(Period[1])
 else
  qrSotrudPlat.QRLabel1.Caption:=qrSotrudPlat.QRLabel1.Caption+' c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

 qrSotrudPlat.quPlatP.ParamByName('DateBegin').AsDate:=Period[1];
 qrSotrudPlat.quPlatP.ParamByName('DateEnd').AsDate:=Period[2];
 qrSotrudPlat.quPlatP.MacroByName('Tip').AsString:=Tip;
 qrSotrudPlat.quPlatP.Open;
 Screen.Cursor:=crDefault;
 qrSotrudPlat.Preview;
 finally
 Screen.Cursor:=crDefault;
 qrSotrudPlat.quPlatP.Close;
 qrSotrudPlat.Free;
 end;
end;


end.
