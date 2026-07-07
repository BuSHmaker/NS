unit zrCheckSklad0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ZRCtrls, ZReport, Db, DBTables, Printers, RxQuery;

type
  TzpCheckSklad = class(TForm)
    quRashod: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodIsTara: TBooleanField;
    quRashodVidName: TStringField;
    quRashodPodval: TBooleanField;
    quRashodCompanyName: TStringField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodTovarNo: TSmallintField;
    quNaklR: TQuery;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNameLong: TStringField;
    quNaklRServiceName: TStringField;
    quNaklRBuh: TSmallintField;
    quNaklRSumma: TBCDField;
    quNaklRAddress: TStringField;
    ZReport1: TZReport;
    ZReport1Detail: TZRBand;
    zrvNameTovar: TZRField;
    zrvEdIzm: TZRField;
    zrvKolPerPak: TZRField;
    zrvVidName: TZRField;
    zrvCompanyName: TZRField;
    zrvKol: TZRField;
    zrvPriceOut: TZRField;
    ZRLabel1: TZRLabel;
    ZRLabel2: TZRLabel;
    ZRLabel3: TZRLabel;
    zrvTovarNo: TZRField;
    ZRLabel4: TZRLabel;
    ZRLabel5: TZRLabel;
    ZReport1ColumnHeader: TZRBand;
    ZRLabel7: TZRLabel;
    ZRLabel8: TZRLabel;
    ZRLabel9: TZRLabel;
    ZRLabel10: TZRLabel;
    ZRLabel11: TZRLabel;
    ZRSystemLabel1: TZRSystemLabel;
    ZRLabel13: TZRLabel;
    ZRLabel14: TZRLabel;
    ZRLabel15: TZRLabel;
    zrvKolPak: TZRExpression;
    ZReport1Group: TZRGroup;
    zrvSkladNo: TZRField;
    zrvSkladName: TZRField;
    ZReport1Header: TZRBand;
    ZRLabel16: TZRLabel;
    zrvDateNakl: TZRField;
    ZRLabel17: TZRLabel;
    zrvNom: TZRField;
    zrvNameLong: TZRField;
    ZRLabel18: TZRLabel;
    ZRLabel19: TZRLabel;
    ZRLabel20: TZRLabel;
    ZRLabel21: TZRLabel;
    ZRLabel22: TZRLabel;
    zrvAddress: TZRField;
    ZRLabel23: TZRLabel;
    ZReport1Footer: TZRBand;
    ZRLabel24: TZRLabel;
    ZRLabel25: TZRLabel;
    ZRLabel26: TZRLabel;
    ZRLabel27: TZRLabel;
    zrvBuh: TZRExpression;
    ZRLabel28: TZRLabel;
    zrvServiceName: TZRField;
    ZRLabel29: TZRLabel;
    ZRLabel30: TZRLabel;
    ZRLabel31: TZRLabel;
    ZRLabel33: TZRLabel;
    zrvSumma: TZRField;
    ZRTotalLabel1: TZRTotalLabel;
    ZRLabel34: TZRLabel;
    zrvSumKolPak: TZRExpression;
    ZReport1GroupFooter: TZRBand;
    quRashodSummaLine: TBCDField;
    zrvSummaLine: TZRField;
    zrvSummaFooter: TZRAggregator;
    ZRFrameLine2: TZRFrameLine;
    zrvSumKol: TZRAggregator;
    ZRLabel41: TZRLabel;
    ZReport2: TZReport;
    ZReport2Detail: TZRBand;
    ZRLabel42: TZRLabel;
    quRashodTara: TQuery;
    quRashodTaraNameTara: TStringField;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    zrvNameTara: TZRField;
    zrvKol0: TZRField;
    zrvPrice: TZRField;
    ZRLabel43: TZRLabel;
    ZRLabel44: TZRLabel;
    ZRComposite1: TZRComposite;
    ZReport2ColumnHeader: TZRBand;
    ZRLabel45: TZRLabel;
    ZRLabel46: TZRLabel;
    ZRLabel47: TZRLabel;
    ZReport2Header: TZRBand;
    ZRLabel48: TZRLabel;
    ZReport2Footer: TZRBand;
    ZRFrameLine1: TZRFrameLine;
    ZRLabel49: TZRLabel;
    ZRLabel50: TZRLabel;
    zrvSummaKOplat: TZRExpression;
    quNaklRSummaTara: TBCDField;
    ZReport3: TZReport;
    quDolg: TQuery;
    ZReport3Detail: TZRBand;
    quDolgNom: TIntegerField;
    quDolgDateNakl: TDateTimeField;
    quDolgSummaDolg: TBCDField;
    zrvNom0: TZRField;
    zrvDateNakl0: TZRField;
    zrvSummaDolg: TZRField;
    ZRLabel51: TZRLabel;
    ZRLabel52: TZRLabel;
    ZRLabel53: TZRLabel;
    ZRLabel54: TZRLabel;
    ZRLabel55: TZRLabel;
    ZRLabel56: TZRLabel;
    ZRLabel60: TZRLabel;
    ZRLabel61: TZRLabel;
    ZRLabel62: TZRLabel;
    ZRLabel63: TZRLabel;
    ZRLabel64: TZRLabel;
    ZRLabel65: TZRLabel;
    ZReport3Header: TZRBand;
    ZReport3Footer: TZRBand;
    ZRLabel57: TZRLabel;
    ZRLabel58: TZRLabel;
    ZRLabel59: TZRLabel;
    ZRLabel66: TZRLabel;
    ZRLabel67: TZRLabel;
    ZRLabel68: TZRLabel;
    ZRFrameLine5: TZRFrameLine;
    ZRFrameLine8: TZRFrameLine;
    ZRFrameLine6: TZRFrameLine;
    ZRFrameLine7: TZRFrameLine;
    zrvSumSummaDolg: TZRAggregator;
    ZRTotalLabel3: TZRTotalLabel;
    ZRTotalLabel4: TZRTotalLabel;
    ZRLabel69: TZRLabel;
    ZRLabel70: TZRLabel;
    ZRLabel71: TZRLabel;
    ZRLabel72: TZRLabel;
    ZRLabel73: TZRLabel;
    ZRLabel74: TZRLabel;
    ZRLabel75: TZRLabel;
    quDolgNameLong: TStringField;
    zrvNameLong0: TZRField;
    zrvMyNameLong: TZRExpression;
    ZRLabel76: TZRLabel;
    ZRLabel77: TZRLabel;
    ZRLabel78: TZRLabel;
    ZRLabel79: TZRLabel;
    ZRLabel80: TZRLabel;
    quRashodKolPerPak: TBCDField;
    quRashodBarCode: TStringField;
    ZReport4: TZReport;
    ZRField1: TZRField;
    ZRField2: TZRField;
    ZRField3: TZRField;
    ZRField4: TZRField;
    ZRField5: TZRField;
    ZRField6: TZRField;
    ZRField7: TZRField;
    ZRField8: TZRField;
    ZRExpression1: TZRExpression;
    ZRField10: TZRField;
    ZRField11: TZRField;
    ZRField12: TZRField;
    ZRField13: TZRField;
    ZRField14: TZRField;
    ZRField15: TZRField;
    ZRField16: TZRField;
    ZRField17: TZRField;
    ZRAggregator2: TZRAggregator;
    ZRBand4: TZRBand;
    ZRLabel107: TZRLabel;
    ZRLabel108: TZRLabel;
    ZRLabel109: TZRLabel;
    ZRLabel110: TZRLabel;
    ZRLabel111: TZRLabel;
    ZRLabel112: TZRLabel;
    ZRSystemLabel2: TZRSystemLabel;
    ZRLabel113: TZRLabel;
    quPreCheck: TRxQuery;
    quPreCheckNameLong: TStringField;
    quPreCheckAddress: TStringField;
    quPreCheckRasNo: TSmallintField;
    quPreCheckNameTovar: TStringField;
    quPreCheckKol: TBCDField;
    quPreCheckDateNakl: TDateTimeField;
    quPreCheckNaklNo: TIntegerField;
    quPreCheckAddressNo: TSmallintField;
    quPreCheckPostNo: TSmallintField;
    quPreCheckNom: TStringField;
    quPreCheckPriceOut: TBCDField;
    quPreCheckCompanyName: TStringField;
    quPreCheckVidName: TStringField;
    quPreCheckTovarNo: TSmallintField;
    quPreCheckKolPerPak: TBCDField;
    zrvNaklNo: TZRField;
    ZReport4Group: TZRGroup;
    ZReport4GroupHeader: TZRBand;
    ZReport4GroupFooter: TZRBand;
    ZRFrameLine12: TZRFrameLine;
    ZRLabel89: TZRLabel;
    ZRLabel90: TZRLabel;
    ZRTotalLabel6: TZRTotalLabel;
    ZRLabel93: TZRLabel;
    ZRFrameLine13: TZRFrameLine;
    ZRFrameLine14: TZRFrameLine;
    ZRLabel94: TZRLabel;
    ZRLabel95: TZRLabel;
    ZRLabel96: TZRLabel;
    ZRLabel97: TZRLabel;
    ZRLabel98: TZRLabel;
    ZRLabel99: TZRLabel;
    ZRLabel100: TZRLabel;
    ZRLabel102: TZRLabel;
    ZRLabel104: TZRLabel;
    ZRLabel114: TZRLabel;
    ZRLabel115: TZRLabel;
    ZRLabel116: TZRLabel;
    ZRLabel117: TZRLabel;
    ZRLabel118: TZRLabel;
    ZRLabel119: TZRLabel;
    ZRLabel120: TZRLabel;
    ZRLabel81: TZRLabel;
    zrvTotal: TZRAggregator;
    ZRLabel82: TZRLabel;
    ZRLabel83: TZRLabel;
    quPreCheckBarCode: TStringField;
    zrvBarCode: TZRField;
    ZRLabel84: TZRLabel;
    ZRLabel85: TZRLabel;
    zrvBarCode0: TZRField;
    quRashodTaraTipTara: TSmallintField;
    quWork: TQuery;
    quRashodNameTara: TStringField;
    quRashodWeight: TBCDField;
    quRashodExpDate: TDateTimeField;
    ZRLabel86: TZRLabel;
    zrvExpDate: TZRField;
    ZRLabel87: TZRLabel;
    quRashodTaraEdIzm: TStringField;
    zrvEdIzm0: TZRField;
    ZRLabel88: TZRLabel;
    ZRLabel91: TZRLabel;
    quRashodPlaceDisl: TStringField;
    ZRLTime: TZRLabel;
    zrvDateTime: TZRField;
    procedure zrvKolPakGetValue(Sender: TZRVariable; var Value: Variant);
    procedure zrvBuhGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure ZReport1BeforePrint(Sender: TObject; var DoPrint: Boolean);
    procedure zrvSumKolPakGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure ZRComposite1AddReports(Sender: TObject);
    procedure zrvSummaKOplatGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvMyNameLongGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure ZRExpression1GetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure ZRTotalLabel6AfterPrint(Sender: TObject);
  private
    { Private declarations }
    KolPak, SumNakl:double;
  public
    { Public declarations }
  end;

var
  zpCheckSklad: TzpCheckSklad;
  procedure PrintPreCheckDos(NaklNos:string;DateBegin,DateEnd:TDate;Preview:boolean);
  procedure PrintCheckDos(NaklNo:integer;Preview:boolean);
  procedure PrintCheckKOplat(PostNo,AddressNo:integer;DateNakl:TDate;Preview:boolean);
implementation

uses data;

{$R *.DFM}
procedure PrintPreCheckDos(NaklNos:string;DateBegin,DateEnd:TDate;Preview:boolean);
begin
 zpCheckSklad:=TzpCheckSklad.Create(Application);
 try
 with zpCheckSklad do
  begin
     with quPreCheck do
      begin
       ParamByName('DateBegin').AsDate:=DateBegin;
       ParamByName('DateEnd').AsDate:=DateEnd;
       if NaklNos<>'' then
         begin
          MacroByName('_where').asString := 'OrderM.NaklNo in '+NaklNos;
          Prepare;
         end;
       Open;
      end;
   if Preview then
    ZReport4.Preview
   else
    begin
     ZReport4.Print;
    end
  end;
 finally
// zpCheckSklad.quPreCheck.Close;
// zpCheckSklad.Free;
 end;
end;

procedure PrintCheckDos(NaklNo:integer;Preview:boolean);
begin
 zpCheckSklad:=TzpCheckSklad.Create(Application);
 try
 with zpCheckSklad do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('update NaklR set Closed=1 where NaklNo=:NaklNo and Closed=0');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;

   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod.Open;
   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashodTara.Open;
   ZRLabel48.Caption:=quNaklRNameLong.AsString;
   ZRLTime.Caption := DateTimeToStr(Data.GetDateTimeFromSQL);

   SumNakl := 0;
   quRashod.First;
   while not quRashod.Eof do
     begin
       SumNakl := SumNakl + quRashodKol.AsFloat * quRashodPriceOut.AsFloat;
       quRashod.Next;
     end;
   quRashodTara.First;
   while not quRashodTara.Eof do
     begin
       if quRashodTaraTipTara.AsInteger = 3 then
       SumNakl := SumNakl + quRashodTaraKol.AsFloat * quRashodTaraPrice.AsFloat;
       quRashodTara.Next;
     end;
   if Preview then
    ZRComposite1.Preview
   else
    begin
     //ZReport1.Options.Copies:=2;
     ZRComposite1.Print;
     ZRLabel41.Enabled:=True;
     ZRComposite1.Print;
    end
  end;
 finally
 zpCheckSklad.quRashod.Close;
 zpCheckSklad.quNaklR.Close;
 zpCheckSklad.quRashodTara.Close;
 zpCheckSklad.Free;
 end;
end;

procedure TzpCheckSklad.zrvKolPakGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:='';
 if quRashodKolPerPak.AsCurrency>0 then
  begin
   Value:=IntToStr(Trunc(Round(10000*quRashodKol.AsFloat/quRashodKolPerPak.AsFloat)/10000));
   if Frac(Round(10000*quRashodKol.AsFloat/quRashodKolPerPak.AsFloat)/10000)>0 then
    Value:=Value+'+('+FloatToStr(quRashodKol.AsCurrency-Trunc(quRashodKol.AsCurrency/quRashodKolPerPak.AsCurrency)*quRashodKolPerPak.AsCurrency)+')';
   KolPak:=KolPak+quRashodKol.AsCurrency/quRashodKolPerPak.AsCurrency;
  end;
end;

procedure TzpCheckSklad.zrvBuhGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 case quNaklRBuh.AsInteger of
  1:Value:='*';
  2:Value:='';
  3:Value:='**';
 end

end;

procedure TzpCheckSklad.ZReport1BeforePrint(Sender: TObject;
  var DoPrint: Boolean);
begin
 KolPak:=0;
end;

procedure TzpCheckSklad.zrvSumKolPakGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=KolPak;
end;

procedure TzpCheckSklad.ZRComposite1AddReports(Sender: TObject);
begin
 ZRComposite1.Reports.Add(ZReport1);
 ZRComposite1.Reports.Add(ZReport2);
end;

procedure TzpCheckSklad.zrvSummaKOplatGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
// if quNaklRTipTara.AsInteger=3 then
//  Value:=quNaklRSumma.AsCurrency+quNaklRSummaTara.AsCurrency
// else
//  Value:=quNaklRSumma.AsCurrency;
    Value:=SumNakl;
end;


procedure PrintCheckKOplat(PostNo,AddressNo:integer;DateNakl:TDate;Preview:boolean);
begin
 zpCheckSklad:=TzpCheckSklad.Create(Application);
 try
 with zpCheckSklad do
  begin
   quDolg.ParamByName('PostNo').AsInteger:=PostNo;
   quDolg.ParamByName('AddressNo').AsInteger:=AddressNo;
   quDolg.ParamByName('DateNakl').AsDate:=DateNakl;
   quDolg.Open;
   if not quDolg.IsEmpty then
    begin
     if Preview then
      ZReport3.Preview
     else
      ZReport3.Print;
    end;
  end;
 finally
 zpCheckSklad.quDolg.Close;
 zpCheckSklad.Free;
 end;
end;

procedure TzpCheckSklad.zrvMyNameLongGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 dmDataModule.quGetPost.Close;
 dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
 dmDataModule.quGetPost.Open;
 Value:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
 dmDataModule.quGetPost.Close;
end;

procedure TzpCheckSklad.ZRExpression1GetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:='';
 if quPreCheckKolPerPak.AsCurrency>0 then
  begin
   Value:=IntToStr(Trunc(quPreCheckKol.AsFloat/quPreCheckKolPerPak.AsFloat));
   if Frac(quPreCheckKol.AsFloat/quPreCheckKolPerPak.AsFloat)>0 then
    Value:=Value+'+('+FloatToStr(quPreCheckKol.AsCurrency-Trunc(quPreCheckKol.AsCurrency/quPreCheckKolPerPak.AsCurrency)*quPreCheckKolPerPak.AsCurrency)+')';
   KolPak:=KolPak+quPreCheckKol.AsCurrency/quPreCheckKolPerPak.AsCurrency;
  end;
end;

procedure TzpCheckSklad.ZRTotalLabel6AfterPrint(Sender: TObject);
begin
ZRAggregator2.Reset;
end;

end.
