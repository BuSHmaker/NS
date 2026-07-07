unit qrSchet;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, IniFiles;

type
  TqrPrintSchet = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRSysData1: TQRSysData;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLDate: TQRLabel;
    QRLMyName: TQRLabel;
    QRLMyRs: TQRLabel;
    QRLMyBank: TQRLabel;
    QRLMyMFO: TQRLabel;
    QRLMyKod: TQRLabel;
    QRLName: TQRLabel;
    QRLRs: TQRLabel;
    QRLMFO: TQRLabel;
    QRLKod: TQRLabel;
    QRLBank: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLMyPhone: TQRLabel;
    QRLPhone: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRDBText5: TQRDBText;
    quSchet: TQuery;
    QRLabel6: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel34: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRLabel22: TQRLabel;
    quMSchet: TQuery;
    quMSchetNaklNo: TIntegerField;
    quMSchetNom: TIntegerField;
    quMSchetPostNo: TSmallintField;
    quMSchetName: TStringField;
    quPost: TQuery;
    quMSchetDateNakl: TDateTimeField;
    quMSchetSumma: TBCDField;
    quSchetKol: TBCDField;
    quSchetPriceOut: TBCDField;
    quSchetNameTovar: TStringField;
    quSchetEdIzm: TStringField;
    quMSchetSummaTara: TBCDField;
    quMSchetSummaAll: TBCDField;
    quMSchetSummaSaleTara: TBCDField;
    procedure QRLabel1Print(sender: TObject; var Value: String);
    procedure QuickReport1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel23Print(sender: TObject; var Value: String);
    procedure QRLabel3Print(sender: TObject; var Value: String);
    procedure QRLabel26Print(sender: TObject; var Value: String);
    procedure QRLabel34Print(sender: TObject; var Value: String);
    procedure quMSchetCalcFields(DataSet: TDataSet);
  private
   SumWithOutNDS:double;
  public

  end;

var
  qrPrintSchet: TqrPrintSchet;
  procedure PrintSchet(NaklNo:integer);
implementation

uses data, Utils, GetSpravka2;

{$R *.DFM}
procedure PrintSchet(NaklNo:integer);
begin
 qrPrintSchet:=TqrPrintSchet.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
 try
 fmGetSpravka2.Label2.Caption:='';
 fmGetSpravka2.cbxDogovor.Text:='Счет действителен в течение 2-банковских дней';
 fmGetSpravka2.ShowModal;

 //qrPrintSchet.QRLabel21.Caption:=fmGetSpravka2.cbxDogovor.Text;
// qrPrintSchet.quMSchet.ParamByName('NaklNo').AsInteger:=NaklNo;
// qrPrintSchet.quMSchet.Open;
// qrPrintSchet.quSchet.ParamByName('NaklNo').AsInteger:=NaklNo;
// qrPrintSchet.quSchet.Open;
// qrPrintSchet.Preview;
 finally
// qrPrintSchet.quSchet.Close;
// qrPrintSchet.quMSchet.Close;
 fmGetSpravka2.Free;
// qrPrintSchet.Free;
 end;
end;

procedure TqrPrintSchet.QRLabel1Print(sender: TObject; var Value: String);
begin
 Value:=format('%.5f',[quSchetKol.AsFloat*quSchetPriceOut.AsFloat/1.2]);
 SumWithOutNDS:=SumWithOutNDS+StrToFloat(Value);
end;

procedure TqrPrintSchet.QuickReport1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
 Year, Month, Day: Word;
begin
 SumWithOutNDS:=0;
 QRLabel5.Caption:=IntToString(Trunc(quMSchetSummaAll.AsFloat))+' грн. '+
 format('%.2d',[Round(Frac(quMSchetSummaAll.AsFloat)*100)])+' коп.';

 DeCodeDate(quMSchetDateNakl.AsDateTime,Year, Month, Day);
 QRLDate.Caption:=format('"%d " %s %d р.',[Day,MonthToString(Month,True),Year]);

 quPost.Close;
 quPost.ParamByName('PostNo').AsInteger := dmDataModule.FirmNo;
 quPost.Open;
 QRLMyName.Caption:=quPost.FieldByName('NameLong').AsString;
 QRLabel20.Caption:=quPost.FieldByName('NameLong').AsString;
 QRLMyKod.Caption:=quPost.FieldByName('OKPO').AsString;
 QRLMyBank.Caption:=quPost.FieldByName('NameBank').AsString;
 QRLMyMFO.Caption:=quPost.FieldByName('MFO').AsString;
 QRLMyRs.Caption:=quPost.FieldByName('Rs').AsString;
 QRLMyPhone.Caption:=quPost.FieldByName('Phone').AsString;
 quPost.Close;

 quPost.ParamByName('PostNo').AsInteger:=quMSchetPostNo.AsInteger;
 quPost.Open;
 QRLName.Caption:=quPost.FieldByName('NameLong').AsString;
 QRLKod.Caption:=quPost.FieldByName('OKPO').AsString;
 QRLBank.Caption:=quPost.FieldByName('NameBank').AsString;
 QRLMFO.Caption:=quPost.FieldByName('MFO').AsString;
 QRLRs.Caption:=quPost.FieldByName('Rs').AsString;
 QRLPhone.Caption:=quPost.FieldByName('Phone').AsString;
 quPost.Close;
end;

procedure TqrPrintSchet.QRLabel23Print(sender: TObject; var Value: String);
begin
 Value:=format('%.5f',[quSchetPriceOut.AsFloat/1.2]);
end;

procedure TqrPrintSchet.QRLabel3Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[quMSchetSummaAll.AsFloat-SumWithOutNDS]);
end;

procedure TqrPrintSchet.QRLabel26Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[SumWithOutNDS]);
end;

procedure TqrPrintSchet.QRLabel34Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[quMSchetSummaAll.AsFloat]);
end;

procedure TqrPrintSchet.quMSchetCalcFields(DataSet: TDataSet);
begin
  quMSchetSummaAll.AsFloat:=quMSchetSumma.AsCurrency+quMSchetSummaSaleTara.AsCurrency;
end;

end.
