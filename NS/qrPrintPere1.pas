unit qrPrintPere1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrPrintPere_1 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRBand3: TQRBand;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel16: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRBand4: TQRBand;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    quPereuchet: TQuery;
    quPereuchetNameTovar: TStringField;
    quPereuchetVidName: TStringField;
    quPereuchetKolCalc: TBCDField;
    quPereuchetKolOst: TBCDField;
    quPereuchetPriceOut: TBCDField;
    quWork: TQuery;
    procedure QRDBText6Print(sender: TObject; var Value: String);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure QRLabel23Print(sender: TObject; var Value: String);
    procedure QRLabel24Print(sender: TObject; var Value: String);
    procedure QRDBText7Print(sender: TObject; var Value: String);
    procedure QRDBText8Print(sender: TObject; var Value: String);
  private
    SummaCalc,SummaPere:double;
  public

  end;

var
  qrPrintPere_1: TqrPrintPere_1;
  procedure PrintPere1(SkladNo:integer;DatePere:TDate);

implementation


{$R *.DFM}
procedure PrintPere1(SkladNo:integer;DatePere:TDate);
begin
 qrPrintPere_1:=TqrPrintPere_1.Create(Application);
 try
 qrPrintPere_1.quWork.SQL.Clear;
 qrPrintPere_1.quWork.SQL.Add('select SkladName from Sklads where SkladNo=:SkladNo');
 qrPrintPere_1.quWork.ParamByName('SkladNo').AsInteger:=SkladNo;
 qrPrintPere_1.quWork.Open;
 qrPrintPere_1.QRLabel9.Caption:=DateToStr(DatePere)+' '+qrPrintPere_1.quWork.Fields[0].AsString;
 qrPrintPere_1.quWork.Close;
 qrPrintPere_1.quPereuchet.ParamByName('SkladNo').AsInteger:=SkladNo;
 qrPrintPere_1.quPereuchet.ParamByName('DatePere').AsDate:=DatePere;
 qrPrintPere_1.quPereuchet.Open;
 qrPrintPere_1.Preview;
 finally
 qrPrintPere_1.quPereuchet.Close;
 qrPrintPere_1.Free;
 end;
end;

procedure TqrPrintPere_1.QRDBText6Print(sender: TObject; var Value: String);
begin
 SummaCalc:=SummaCalc+(quPereuchetKolCalc.AsFloat*quPereuchetPriceOut.AsFloat);
 SummaPere:=SummaPere+(quPereuchetKolOst.AsFloat*quPereuchetPriceOut.AsFloat);
end;

procedure TqrPrintPere_1.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 SummaCalc:=0;
 SummaPere:=0;
end;

procedure TqrPrintPere_1.QRLabel22Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[SummaCalc]);
end;

procedure TqrPrintPere_1.QRLabel23Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[SummaPere]);
end;

procedure TqrPrintPere_1.QRLabel24Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[SummaCalc-SummaPere]);
end;

procedure TqrPrintPere_1.QRDBText7Print(sender: TObject; var Value: String);
begin
 if quPereuchetKolCalc.AsFloat<>quPereuchetKolOst.AsFloat then
  QRDBText7.Font.Style:=QRDBText7.Font.Style+[fsUnderline]
 else
  QRDBText7.Font.Style:=QRDBText7.Font.Style-[fsUnderline]
end;

procedure TqrPrintPere_1.QRDBText8Print(sender: TObject; var Value: String);
begin
 if quPereuchetKolCalc.AsFloat<>quPereuchetKolOst.AsFloat then
  QRDBText8.Font.Style:=QRDBText7.Font.Style+[fsUnderline]
 else
  QRDBText8.Font.Style:=QRDBText7.Font.Style-[fsUnderline];
end;

end.
