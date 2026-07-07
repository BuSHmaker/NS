unit qrCheckSklad0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrCheckSklad = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRSysData1: TQRSysData;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRDBText5: TQRDBText;
    QRBand3: TQRBand;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel12: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel13: TQRLabel;
    QRShape1: TQRShape;
    QRLabel14: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText8: TQRDBText;
    QRLabel17: TQRLabel;
    quRashod: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodIsTara: TBooleanField;
    QRDBText9: TQRDBText;
    QRCompositeReport1: TQRCompositeReport;
    QRDBText10: TQRDBText;
    QRShape2: TQRShape;
    quRashodVidName: TStringField;
    quRashodPodval: TBooleanField;
    quRashodCompanyName: TStringField;
    quNaklR: TQuery;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNameLong: TStringField;
    quNaklRServiceName: TStringField;
    quNaklRBuh: TSmallintField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quNaklRSumma: TBCDField;
    quRashodTovarNo: TSmallintField;
    QRDBText11: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel18: TQRLabel;
    quRashodSkladNo: TSmallintField;
    quRashodSkladName: TStringField;
    QRShape3: TQRShape;
    QRDBText12: TQRDBText;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    quNaklRAddress: TStringField;
    QRLabel21: TQRLabel;
    QRDBText13: TQRDBText;
    QRLabel22: TQRLabel;
    quNaklRSummaDolg: TBCDField;
    QRLabel23: TQRLabel;
    quNaklRSummaTara: TBCDField;
    QRGroup2:TQRGroup;
    quNaklRAddTaraAuto: TBooleanField;
    QRLabel24: TQRLabel;
    quWork: TQuery;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRShape4: TQRShape;
    QRBand4: TQRBand;
    QRExpr2: TQRExpr;
    QRShape5: TQRShape;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    quRashodKolPerPak: TBCDField;
    QRLabel27: TQRLabel;
    QRDBText18: TQRDBText;
    quRashodBarCode: TStringField;
    quRashodWeight: TBCDField;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    procedure QRLabel2Print(sender: TObject; var Value: String);
    procedure qrCheckSkladBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel14Print(sender: TObject; var Value: String);
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRCompositeReport1AddReports(Sender: TObject);
    procedure QRLabel23Print(sender: TObject; var Value: String);
    procedure QRGroup2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel28Print(sender: TObject; var Value: String);
  private
    KolPak, Weight:double;
  public

  end;

var
  qrCheckSklad: TqrCheckSklad;
  procedure PrintCheckSklad(NaklNo:integer);
implementation

uses qrPrintNaklRTara0, qrCheckSklad1, Data;

{$R *.DFM}
procedure PrintCheckSklad(NaklNo:integer);
begin
 Screen.Cursor:=crHourGlass;
 qrCheckSklad:=TqrCheckSklad.Create(Application);
 qrPrintNaklRTara:=TqrPrintNaklRTara.Create(Application);
 qrCheckSklad_1:=TqrCheckSklad_1.Create(Application);
 try
 with qrCheckSklad do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('update NaklR set Closed=1 where NaklNo=:NaklNo and Closed=0');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;
  if data.InsertHistoryDoc then
   begin
     quWork.SQL.Clear;
     quWork.SQL.Add('insert into HistoryDoc '+
                    ' (TipDoc,DocNo,Spravka,UserNo,TipChange) '+
                    ' values '+
                    ' (2,:NaklNo,''Печать чека'',:UserNo,13)');
     quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
   end;
  end;
 qrCheckSklad.quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
 qrCheckSklad.quNaklR.Open;
 qrCheckSklad.quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
 qrCheckSklad.quRashod.Open;
 qrPrintNaklRTara.QRLabel4.Caption:=qrCheckSklad.quNaklRNameLong.AsString;
{ if qrCheckSklad.quNaklRTipTara.AsInteger<>3 then}
  begin
   qrPrintNaklRTara.quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   qrPrintNaklRTara.quRashodTara.Open;
  end;
 //qrCheckSklad.Preview;
 qrCheckSklad_1.quAutoAddTara.ParamByName('NaklNo').AsInteger:=NaklNo;
 qrCheckSklad_1.quAutoAddTara.Open;
 Screen.Cursor:=crDefault;
 qrCheckSklad.QRCompositeReport1.Preview;
 finally
 Screen.Cursor:=crDefault;
 qrCheckSklad.quRashod.Close;
 qrPrintNaklRTara.quRashodTara.Close;
 qrCheckSklad.quNaklR.Close;
 qrCheckSklad_1.quAutoAddTara.Close;
 qrCheckSklad.Free;
 qrPrintNaklRTara.Free;
 qrCheckSklad_1.Free;
 end;
end;

procedure TqrCheckSklad.QRLabel2Print(sender: TObject; var Value: String);
begin
 Value:='';
 if quRashodKolPerPak.AsCurrency>0 then
  begin
   Value:=IntToStr(Trunc(quRashodKol.AsFloat/quRashodKolPerPak.AsFloat));
   qrCheckSklad.KolPak:=qrCheckSklad.KolPak+quRashodKol.AsFloat/quRashodKolPerPak.AsFloat;
   qrCheckSklad.Weight := qrCheckSklad.Weight + quRashodKol.AsFloat * quRashodWeight.AsFloat;
   if Frac(quRashodKol.AsFloat/quRashodKolPerPak.AsFloat)>0 then
    Value:=Value+'+('+FloatToStr(quRashodKol.AsCurrency-Trunc(quRashodKol.AsCurrency/quRashodKolPerPak.AsCurrency)*quRashodKolPerPak.AsCurrency)+')';
  end;
end;


procedure TqrCheckSklad.qrCheckSkladBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 KolPak:=0;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select GetDate() DateTime');
 dmDataModule.quWork.Open;
 QRLabel24.Caption:=FormatDateTime('dd/mm/yyy hh:mm:',dmDataModule.quWork.Fields[0].AsDateTime)+
                    format('%.2d',[Data.UserNo]);
 dmDataModule.quWork.Close;

end;

procedure TqrCheckSklad.QRLabel14Print(sender: TObject; var Value: String);
begin
 Value:=format('%.0f',[qrCheckSklad.KolPak]);
end;

procedure TqrCheckSklad.QRLabel17Print(sender: TObject; var Value: String);
begin
 case quNaklRBuh.AsInteger of
  1:Value:='*';
  2:Value:='';
  3:Value:='**';
 end
end;

procedure TqrCheckSklad.QRCompositeReport1AddReports(Sender: TObject);
begin
 QRCompositeReport1.Reports.Add(qrCheckSklad);
{ if quNaklRTipTara.AsInteger<>3 then}
  QRCompositeReport1.Reports.Add(qrPrintNaklRTara);
{ if (not qrCheckSklad_1.quAutoAddTara.IsEmpty) and
    (not quNaklRAddTaraAuto.AsBoolean) and
    (quNaklRTipTara.AsInteger=5) then //возврат на месте
  QRCompositeReport1.Reports.Add(qrCheckSklad_1);}
end;

procedure TqrCheckSklad.QRLabel23Print(sender: TObject; var Value: String);
begin
{ if quNaklRTipTara.AsInteger=3 then
  Value:=format('%.2n',[quNaklRSumma.AsCurrency+quNaklRSummaTara.AsCurrency])
 else}
  Value:=format('%.2n',[quNaklRSumma.AsCurrency]);
end;

procedure TqrCheckSklad.QRGroup2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 {if quRashodSkladNo.AsInteger<>1 then
  begin
   QRDBText12.Font.Size:=24;
   QRGroup2.Height:=QRDBText12.Height;
  end
 else
  begin
   QRDBText12.Font.Size:=9;
   QRGroup2.Height:=QRDBText12.Height;
  end;}
end;

procedure TqrCheckSklad.QRLabel28Print(sender: TObject; var Value: String);
begin
 Value:=format('%.0f',[qrCheckSklad.Weight]);
end;

end.
