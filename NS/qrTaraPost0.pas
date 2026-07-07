unit qrTaraPost0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrTaraPost_0 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    quPrihodTara: TQuery;
    quPrihodTaraTaraNo: TSmallintField;
    quPrihodTaraNameTipTara: TStringField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    quPrihodTaraNaklNo: TIntegerField;
    quPrihodTaraNom: TIntegerField;
    QRGroup1: TQRGroup;
    QRDBText5: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText6: TQRDBText;
    QRCompositeReport1: TQRCompositeReport;
    QRLabel8: TQRLabel;
    quPrihodTaraName: TStringField;
    quPrihodTaraKol: TBCDField;
    quPrihodTaraPrice: TBCDField;
    quPrihodTaraNameTara: TStringField;
    quPrihodTaraDateNakl: TDateTimeField;
    quPrihodTaraSummaTara: TBCDField;
    QRShape1: TQRShape;
    QRBand4: TQRBand;
    QRLabel9: TQRLabel;
    QRDBText7: TQRDBText;
    QRShape2: TQRShape;
    quPrihodTaraTipTara: TSmallintField;
    procedure quPrihodTaraCalcFields(DataSet: TDataSet);
    procedure QRCompositeReport1AddReports(Sender: TObject);
  private

  public

  end;

var
  qrTaraPost_0: TqrTaraPost_0;
  procedure TaraPost(PostNo:integer;DateBegin,DateEnd:TDate);

implementation

uses GetDate0, post, qrTaraPost1, data;

{$R *.DFM}
procedure TaraPost(PostNo:integer;DateBegin,DateEnd:TDate);
var
 Period:TPeriodDate;
 RetPost:TRetPost;
begin
 if (DateBegin=0) or (DateEnd=0) then
  begin
   Period:=ZapDate(4);
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   if Period[1]=0 then exit;
  end;
 if PostNo=0 then
  begin
   RetPost:=EditPost(True,True);
   PostNo:=RetPost.PostNo;
   if PostNo=0 then exit;
  end;

 Screen.Cursor:=crHourGlass;
 qrTaraPost_0:=TqrTaraPost_0.Create(Application);
 qrTaraPost_1:=TqrTaraPost_1.Create(Application);
 try
 qrTaraPost_0.quPrihodTara.ParamByName('DateBegin').AsDate:=DateBegin;
 qrTaraPost_0.quPrihodTara.ParamByName('DateEnd').AsDate:=DateEnd;
 qrTaraPost_0.quPrihodTara.ParamByName('PostNo').AsInteger:=PostNo;
 qrTaraPost_0.quPrihodTara.Open;
 qrTaraPost_0.QRLabel8.Caption:='Отчет по таре '+qrTaraPost_0.quPrihodTaraName.AsString+'   '+DateToStr(DateBegin)+'-'+DateToStr(DateEnd);

 qrTaraPost_1.quRashodTara.ParamByName('DateBegin').AsDate:=DateBegin;
 qrTaraPost_1.quRashodTara.ParamByName('DateEnd').AsDate:=DateEnd;
 qrTaraPost_1.quRashodTara.ParamByName('PostNo').AsInteger:=PostNo;
 qrTaraPost_1.quRashodTara.Open;
 Screen.Cursor:=crDefault;
 qrTaraPost_0.QRCompositeReport1.Preview;

 //qrTaraPost_0.Preview;
 finally
 Screen.Cursor:=crDefault;
 qrTaraPost_1.quRashodTara.Close;
 qrTaraPost_0.quPrihodTara.Close;
 qrTaraPost_1.Free;
 qrTaraPost_0.Free;
 end;
end;

procedure TqrTaraPost_0.quPrihodTaraCalcFields(DataSet: TDataSet);
begin
 case quPrihodTaraTipTara.AsInteger of
  1:quPrihodTaraNameTipTara.AsString:='Официальная';
  2:quPrihodTaraNameTipTara.AsString:='Не официальная';
 end;
end;

procedure TqrTaraPost_0.QRCompositeReport1AddReports(Sender: TObject);
begin
 QRCompositeReport1.Reports.Add(qrTaraPost_0);
 QRCompositeReport1.Reports.Add(qrTaraPost_1);
end;

end.
