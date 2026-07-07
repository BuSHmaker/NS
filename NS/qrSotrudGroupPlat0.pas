unit qrSotrudGroupPlat0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TqrSotrudGroupPlat = class(TQuickRep)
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
    QRDBText6: TQRDBText;
    QRBand4: TQRBand;
    QRLabel10: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel2: TQRLabel;
    quPlatPPlatNo: TIntegerField;
    QRDBText7: TQRDBText;
    quPlatPSummaToNakl: TBCDField;
    quPlatPGroupSotrudName: TStringField;
    QRDBText8: TQRDBText;
    QRBand5: TQRBand;
    QRLabel3: TQRLabel;
    QRExpr3: TQRExpr;
  private

  public

  end;

var
  qrSotrudGroupPlat: TqrSotrudGroupPlat;
  procedure SotrudGroupPlat_old;

implementation

uses GetDate0, Sotrud , data, SelTip, SelectGroupSotrud0;

{$R *.DFM}
procedure SotrudGroupPlat_old;
var
 Period:TPeriodDate;
 Tip, GroupSotruds:string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then Exit;

 Tip:=SelectTip(True);
 if Tip='' then exit;

 GroupSotruds := SelectGroupSotrud;
 if GroupSotruds='' then exit;

 Screen.Cursor:=crHourGlass;
 qrSotrudGroupPlat:=TqrSotrudGroupPlat.Create(Application);
 try
 if Period[1]=Period[2] then
  qrSotrudGroupPlat.QRLabel1.Caption:=qrSotrudGroupPlat.QRLabel1.Caption+' за '+DateToStr(Period[1])
 else
  qrSotrudGroupPlat.QRLabel1.Caption:=qrSotrudGroupPlat.QRLabel1.Caption+' c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

 qrSotrudGroupPlat.quPlatP.ParamByName('DateBegin').AsDate:=Period[1];
 qrSotrudGroupPlat.quPlatP.ParamByName('DateEnd').AsDate:=Period[2];
 qrSotrudGroupPlat.quPlatP.MacroByName('Tip').AsString:=Tip;
 qrSotrudGroupPlat.quPlatP.MacroByName('Groups').AsString:=GroupSotruds;
 qrSotrudGroupPlat.quPlatP.Open;
 Screen.Cursor:=crDefault;
 qrSotrudGroupPlat.Preview;
 finally
 Screen.Cursor:=crDefault;
 qrSotrudGroupPlat.quPlatP.Close;
 qrSotrudGroupPlat.Free;
 end;
end;


end.
