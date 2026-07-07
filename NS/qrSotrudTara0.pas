unit qrSotrudTara0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrSotrudTara_0 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    quPlatR: TQuery;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    quPlatRSpravka: TStringField;
    QRLabel1: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRCompositeReport1: TQRCompositeReport;
    QRLabel6: TQRLabel;
    quPlatRSumma: TBCDField;
    quPlatRDatePlat: TDateTimeField;
    procedure QRCompositeReport1AddReports(Sender: TObject);
  private

  public

  end;

var
  qrSotrudTara_0: TqrSotrudTara_0;
  procedure SotrudTara;
implementation

uses GetDate0, post, qrSotrudTara1;

{$R *.DFM}
procedure SotrudTara;
var
 Period:TPeriodDate;
 RetPost:TRetPost;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;
 Period:=ZapDate(3);
 if Period[1]=0 then exit;

 qrSotrudTara_0:=TqrSotrudTara_0.Create(Application);
 qrSotrudTara_1:=TqrSotrudTara_1.Create(Application);
 try
 qrSotrudTara_0.QRLabel6.Caption:=RetPost.NamePost;
 qrSotrudTara_0.quPlatR.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
 qrSotrudTara_0.quPlatR.ParamByName('DateBegin').AsDate:=Period[1];
 qrSotrudTara_0.quPlatR.ParamByName('DateEnd').AsDate:=Period[2];
 qrSotrudTara_0.quPlatR.Open;

 qrSotrudTara_1.quNaklzakTara.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
 qrSotrudTara_1.quNaklzakTara.ParamByName('DateBegin').AsDate:=Period[1];
 qrSotrudTara_1.quNaklzakTara.ParamByName('DateEnd').AsDate:=Period[2];
 qrSotrudTara_1.quNaklzakTara.Open;
 qrSotrudTara_0.QRCompositeReport1.Preview;
 finally
 qrSotrudTara_1.quNaklzakTara.Close;
 qrSotrudTara_0.quPlatR.Close;
 qrSotrudTara_1.Free;
 qrSotrudTara_0.Free;
 end;
end;
procedure TqrSotrudTara_0.QRCompositeReport1AddReports(Sender: TObject);
begin
 QRCompositeReport1.Reports.Add(qrSotrudTara_0);
 QRCompositeReport1.Reports.Add(qrSotrudTara_1);
end;

end.
