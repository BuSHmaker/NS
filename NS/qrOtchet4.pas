{ QuickReport list template }

unit qrOtchet4;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, DB, DBTables, ExtCtrls, RxQuery;

type
  TfmOtchet4 = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    TitleBand1: TQRBand;
    ColumnHeaderBand1: TQRBand;
    quNaklR: TRxQuery;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel8: TQRLabel;
    QRExpr3: TQRExpr;
    QRDBText2: TQRDBText;
    quNaklRNom: TIntegerField;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText7: TQRDBText;
    QRBand1: TQRBand;
    QRLabel19: TQRLabel;
    QRDBText8: TQRDBText;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    quNaklRSumma: TBCDField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRSummaDolg: TBCDField;
    quNaklRName: TStringField;
    quNaklRNameBuh: TStringField;
    quNaklRServiceName: TStringField;
    quNaklRDateOpl: TDateTimeField;
    quNaklRRealDateOpl: TDateTimeField;
    QRLabel20: TQRLabel;
    quNaklRDelta: TIntegerField;
    QRDBText9: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRBand2: TQRBand;
    QRLabel21: TQRLabel;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    quNaklRServiceNo: TSmallintField;
    quNaklRSotrudNo: TSmallintField;
    quNaklRSotrudName: TStringField;
    QRDBText10: TQRDBText;
    QRBand3: TQRBand;
    QRLabel24: TQRLabel;
    QRDBText11: TQRDBText;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRLabel10: TQRLabel;
    procedure QRLabel3Print(sender: TObject; var Value: String);
    procedure QRLabel20Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    SDate:string;
  public
    { Public declarations }
  end;

var
  fmOtchet4: TfmOtchet4;
  procedure OtchetSotrud_old;
implementation

uses GetDate0, Sotrud, data, SelTip;

{$R *.DFM}


procedure OtchetSotrud_old;
var Period:TPeriodDate;
    Tip:string;
begin

 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Tip:=SelectTip(True);
 if Tip='' then exit;

 fmOtchet4:=TfmOtchet4.Create(Application);
 try
 if Period[1]=Period[2] then
  fmOtchet4.SDate:='за '+DateToStr(Period[1])
 else
  fmOtchet4.SDate:='c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

// fmOtchet4.quNaklR.ParamByName('SotrudNo').AsInteger:=SotrudNo;
 fmOtchet4.quNaklR.ParamByName('Nach').AsDate:=Period[1];
 fmOtchet4.quNaklR.ParamByName('Konec').AsDate:=Period[2];
 fmOtchet4.quNaklR.MacroByName('Tip').AsString:=Tip;

 Screen.Cursor:=crHourGlass;
 fmOtchet4.quNaklR.Open;
 Screen.Cursor:=crDefault;
 fmOtchet4.Preview;
 finally
 fmOtchet4.quNaklR.Close;
 fmOtchet4.Free;
 end;
end;

procedure TfmOtchet4.QRLabel3Print(sender: TObject; var Value: String);
begin
 Value:=Value+' '+fmOtchet4.SDate;
end;

procedure TfmOtchet4.QRLabel20Print(sender: TObject; var Value: String);
begin
 if quNaklRDelta.AsInteger>0 then
  Value:='Не вовремя'
 else
  Value:='Вовремя';
 if quNaklRServiceNo.AsInteger=3 then {ОПТ}
  Value:='';
end;

end.
