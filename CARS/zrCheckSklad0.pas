unit zrCheckSklad0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ZRCtrls, ZReport, Db, DBTables, Printers, RxQuery, frxClass, frxDBSet;

type
  TzpCheckSklad = class(TForm)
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
    zrvSummaLine: TZRField;
    zrvSummaFooter: TZRAggregator;
    ZRFrameLine2: TZRFrameLine;
    zrvSumKol: TZRAggregator;
    ZRLabel41: TZRLabel;
    ZReport2: TZReport;
    ZReport2Detail: TZRBand;
    ZRLabel42: TZRLabel;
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
    ZRTime: TZRField;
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
    ZRLtime: TZRLabel;
    quNaklR: TRxQuery;
    quRashod: TRxQuery;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRBuh: TSmallintField;
    quNaklRSumma: TBCDField;
    quNaklRNameLong: TStringField;
    quNaklRServiceName: TStringField;
    quNaklRAddress: TStringField;
    quNaklRSummaTara: TBCDField;
    quRashodTara: TRxQuery;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodNameTovar: TStringField;
    quRashodVidName: TStringField;
    quRashodEdIzm: TStringField;
    quRashodCompanyName: TStringField;
    quRashodKolPerPak: TBCDField;
    quRashodTovarNo: TSmallintField;
    quRashodSummaLine: TBCDField;
    quRashodBarCode: TStringField;
    quPoint: TRxQuery;
    quPointPointNo: TSmallintField;
    quPointPointName: TStringField;
    quPointShortName: TStringField;
    quPointDataBaseName: TStringField;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraNameTara: TStringField;
    ZRLabel86: TZRLabel;
    zrvZakazchik: TZRField;
    ZRLabel87: TZRLabel;
    ZRLabel88: TZRLabel;
    quRashodExpDate: TDateTimeField;
    quRashodNameTara: TStringField;
    zrvExpDate: TZRField;
    quNaklRSummaDolg: TBCDField;
    zrvKOpl: TZRField;
    quWork: TQuery;
    quHodkaM2: TQuery;
    quHodkaM2Nom: TIntegerField;
    quHodkaM2CarName: TStringField;
    quHodkaM2ExpeditorName: TStringField;
    quHodkaM2DateHodka: TDateTimeField;
    quHodkaM2DriverName: TStringField;
    spSelectItemHodkaForKoreshok: TStoredProc;
    spSelectItemHodkaForKoreshokPostNo: TIntegerField;
    spSelectItemHodkaForKoreshokAddressNo: TSmallintField;
    spSelectItemHodkaForKoreshokPointNo: TSmallintField;
    spSelectItemHodkaForKoreshokName: TStringField;
    spSelectItemHodkaForKoreshokAddress: TStringField;
    spSelectItemHodkaForKoreshokKolPak: TBCDField;
    spSelectItemHodkaForKoreshokPhone: TStringField;
    spSelectItemHodkaForKoreshokWorkTime: TStringField;
    spSelectItemHodkaForKoreshokOrderNo: TSmallintField;
    spSelectItemHodkaForKoreshokWeight: TBCDField;
    spSelectItemHodkaForKoreshokNakls: TStringField;
    spSelectItemHodkaForKoreshokShortName: TStringField;
    spSelectItemHodkaForKoreshokK: TSmallintField;
    spSelectItemHodkaForKoreshokS: TBCDField;
    ZReportKoreshok: TZReport;
    zrvOrderNo: TZRField;
    zrvName: TZRField;
    zrvAddress0: TZRField;
    zrvWorkTime: TZRField;
    zrvShortName: TZRField;
    zrvKolPak0: TZRField;
    zrvWeight: TZRField;
    zrvNakls: TZRField;
    zrvK: TZRField;
    zrvS: TZRField;
    zrvTotalWeight: TZRAggregator;
    zrvTotalKolPak: TZRAggregator;
    zrvTotalSumma: TZRAggregator;
    ZReportKoreshokHeader: TZRBand;
    ZReportKoreshokFooter: TZRBand;
    ZRLabel91: TZRLabel;
    ZRLabel92: TZRLabel;
    ZReportKoreshokGroup: TZRGroup;
    zrvHodkaNom: TZRField;
    ZRLabel101: TZRLabel;
    ZRLabel103: TZRLabel;
    zrvDateHodka: TZRField;
    zrvCarName: TZRField;
    zrvExpeditorName: TZRField;
    zrvDriverName: TZRField;
    ZRLabel105: TZRLabel;
    ZRLabel106: TZRLabel;
    ZRLabel121: TZRLabel;
    ZRLabel122: TZRLabel;
    ZRLabel123: TZRLabel;
    ZRLabel124: TZRLabel;
    ZReportKoreshokDetail: TZRBand;
    ZReportKoreshokColumnHeader: TZRBand;
    ZRLabel125: TZRLabel;
    ZRLabel126: TZRLabel;
    ZRLabel127: TZRLabel;
    ZRLabel128: TZRLabel;
    ZRLabel129: TZRLabel;
    ZRLabel130: TZRLabel;
    ZRLabel131: TZRLabel;
    ZRLabel132: TZRLabel;
    ZRLabel133: TZRLabel;
    ZRLabel134: TZRLabel;
    ZRLabel135: TZRLabel;
    ZRLabel137: TZRLabel;
    ZRLabel138: TZRLabel;
    ZRLabel139: TZRLabel;
    ZRLabel140: TZRLabel;
    ZRLabel144: TZRLabel;
    ZRLabel145: TZRLabel;
    ZRLabel146: TZRLabel;
    ZRLabel147: TZRLabel;
    ZRLabel148: TZRLabel;
    ZRLabel149: TZRLabel;
    ZRLabel150: TZRLabel;
    ZRLabel151: TZRLabel;
    ZRLabel152: TZRLabel;
    ZRLabel153: TZRLabel;
    ZRLabel154: TZRLabel;
    ZRLabel155: TZRLabel;
    ZRLabel159: TZRLabel;
    ZRLabel160: TZRLabel;
    ZRLabel162: TZRLabel;
    ZRLabel163: TZRLabel;
    ZRLabel164: TZRLabel;
    ZRLabel165: TZRLabel;
    ZRLabel168: TZRLabel;
    zrvTotalK: TZRAggregator;
    ZRTotalLabel5: TZRTotalLabel;
    ZRTotalLabel7: TZRTotalLabel;
    ZRTotalLabel8: TZRTotalLabel;
    ZRTotalLabel9: TZRTotalLabel;
    frxDBDataset1t: TfrxDBDataset;
    spSelectItemHodkaForKoreshokKolKeg: TSmallintField;
    ZRLabel136: TZRLabel;
    ZRLabel161: TZRLabel;
    ZRTotalLabel10: TZRTotalLabel;
    ZReportKoreshokGroup0: TZRGroup;
    ZReportKoreshokGroup1: TZRGroup;
    ZReportKoreshokGroup2: TZRGroup;
    zrvKolKeg: TZRField;
    zrvTotalKeg: TZRAggregator;
    quRashodPlaceDisl: TStringField;
    spSelectItemHodkaForKoreshokSotrudInfo: TStringField;
    quHodkaM2HodkaNo: TIntegerField;
    frxReport1: TfrxReport;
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
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
    KolPak:double;
  public
    { Public declarations }
  end;

var
  zpCheckSklad: TzpCheckSklad;
  procedure PrintLoadCarShortFRF(HodkaNo:integer);
  procedure PrintLoadCarShortDOS(HodkaNo:integer);
  procedure PrintPreCheckDos(NaklNos:string;DateBegin,DateEnd:TDate;Preview:boolean);
  procedure PrintCheckDos(NaklNo:integer; PointNo:integer);
  procedure PrintCheckKOplat(PostNo,AddressNo:integer;DateNakl:TDate;Preview:boolean);
implementation

uses data0, SelectItem0;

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

procedure PrintLoadCarShortFRF(HodkaNo:integer);
var i : integer;
begin
 i:=SelectItem('Сортировать',[' По получателю',' По номеру'],1);
 if i = -1 then Exit;

 zpCheckSklad:=TzpCheckSklad.Create(Application);
 try
 with zpCheckSklad do
  begin
   spSelectItemHodkaForKoreshok.ParamByName('@Order').AsInteger := i;
   spSelectItemHodkaForKoreshok.ParamByName('@HodkaNo').AsInteger:=HodkaNo;
   spSelectItemHodkaForKoreshok.Open;

   quHodkaM2.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quHodkaM2.Open;
   data0.ReadBottle;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile('LoadCar2.fr3');
   frxReport1.ShowReport;

//  if Preview then ZReportKoreshok.Preview
///             else ZReportKoreshok.Print;
  end;
 finally
 zpCheckSklad.quHodkaM2.Close;
 zpCheckSklad.spSelectItemHodkaForKoreshok.Close;
 data0.BottleList.Free;
 zpCheckSklad.Free;
 end;

end;


procedure PrintLoadCarShortDOS(HodkaNo:integer);
var i : integer;
    Preview: Boolean;
begin
 Preview := True;//(Application.MessageBox('Просмотреть?', 'Печать', MB_YESNO) = ID_YES);
 i:=SelectItem('Сортировать',[' По получателю',' По номеру'],1);
 if i = -1 then Exit;

 zpCheckSklad:=TzpCheckSklad.Create(Application);
 try
 with zpCheckSklad do
  begin
  { quWork.SQL.Clear;
   quWork.SQL.Add('select Cars.CarName                 '+
                  'from HodkaM,Cars                    '+
                  'where (HodkaM.HodkaNo=:HodkaNo) and '+
                  '      (HodkaM.CarNo=Cars.CarNo)     ');
   quWork.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quWork.Open;}
   //RepTitle:=quWork.FieldByName('CarName').AsString;
{   quWork.Close;}
   spSelectItemHodkaForKoreshok.ParamByName('@Order').AsInteger := i;
   spSelectItemHodkaForKoreshok.ParamByName('@HodkaNo').AsInteger:=HodkaNo;
   spSelectItemHodkaForKoreshok.Open;

   quHodkaM2.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quHodkaM2.Open;

  // quNaklRasTara.ParamByName('HodkaNo').AsInteger:=HodkaNo;
  // quNaklRasTara.Open;

  // quNaklRasTaraItog.ParamByName('HodkaNo').AsInteger:=HodkaNo;
  // quNaklRasTaraItog.Open;

  // quNaklRPosts.ParamByName('HodkaNo').AsInteger:=HodkaNo;
  // quNaklRPosts.Open;
  // ReadBottle;
  if Preview then ZReportKoreshok.Preview
             else ZReportKoreshok.Print;
  end;
 finally
// zpCheckSklad.quNaklRasTaraItog.Close;
// zpCheckSklad.quNaklRasTara.Close;
 zpCheckSklad.quHodkaM2.Close;
 zpCheckSklad.spSelectItemHodkaForKoreshok.Close;
// zpCheckSklad.spDolgTaraPost.Filtered:=False;
// zpCheckSklad.spDolgTaraPost.Close;
// zpCheckSklad.quNaklRPosts.Close;
// zpCheckSklad.quLimitDolgTara.Close;

 zpCheckSklad.Free;
 end;

end;


procedure PrintCheckDos(NaklNo:integer; PointNo:integer);
Var Preview : Boolean;
    DataBaseName : string;
begin
 if not PrePrintNaklR(NaklNo, PointNo) then Exit;
 zpCheckSklad:=TzpCheckSklad.Create(Application);
 try
 with zpCheckSklad do
  begin

   quWork.SQL.Clear;
   quWork.SQL.Add('select  DataBaseName from points  where PointNo=:PointNo');
   quWork.ParamByName('PointNo').AsInteger:=PointNo;
   quWork.Open;
   DataBaseName := quWork.FieldByName('DataBaseName').AsString;
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('update '+DataBaseName+'.dbo.NaklR set Closed=1, PrintCondition=1  where NaklNo=:NaklNo ');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;

   Preview := (Application.MessageBox('Просмотреть?', 'Печать', MB_YESNO) = ID_YES);
   quPoint.ParamByName('PointNo').AsInteger:=PointNo;
   quPoint.Open;

   quNaklR.MacroByName('Base').AsString:=quPointDataBaseName.AsString;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;

   quRashod.MacroByName('Base').AsString:=quPointDataBaseName.AsString;
   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod.Open;

   quRashodTara.MacroByName('Base').AsString:=quPointDataBaseName.AsString;
   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashodTara.Open;

   ZRLabel48.Caption:=quNaklRNameLong.AsString;
   ZRLTime.Caption := DateTimeToStr(Data0.GetDateTime);
   if Preview then
    ZRComposite1.Preview
   else
    begin
     ZRComposite1.Print;
     ZRLabel118.Enabled:=True;
     ZRComposite1.Print;
    end
  end;
 finally
 zpCheckSklad.quRashod.Close;
 zpCheckSklad.quNaklR.Close;
 zpCheckSklad.quRashodTara.Close;
 zpCheckSklad.quPoint.Close;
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
    begin
     Value:=Value+'+('+FloatToStr(quRashodKol.AsCurrency-Trunc(quRashodKol.AsCurrency/quRashodKolPerPak.AsCurrency)*quRashodKolPerPak.AsCurrency)+')';
    end;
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
//  Value:=quNaklRSumma.AsCurrency+quNaklRSummaSaleTara.AsCurrency
// else
//  Value:=quNaklRSumma.AsCurrency;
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

procedure TzpCheckSklad.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
  if VarName='CarName'       then  Value:=quHodkaM2CarName.AsString;
  if VarName='Nom'           then  Value:=quHodkaM2Nom.AsString;
  if VarName='DriverName'    then  Value:=quHodkaM2DriverName.AsString;
  if VarName='DateHodka'     then  Value:=quHodkaM2DateHodka.AsDateTime;
  if VarName='ExpeditorName' then  Value:=quHodkaM2ExpeditorName.AsString;
  if VarName='HodkaNo'       then  Value:=quHodkaM2HodkaNo.AsInteger  ;


  if VarName='B0' then  Value:=GetNameBottle(0);
  if VarName='B1' then  Value:=GetNameBottle(1);
  if VarName='B2' then  Value:=GetNameBottle(2);
  if VarName='B3' then  Value:=GetNameBottle(3);
  if VarName='B4' then  Value:=GetNameBottle(4);
  if VarName='B5' then  Value:=GetNameBottle(5);
  if VarName='B6' then  Value:=GetNameBottle(6);
  if VarName='B7' then  Value:=GetNameBottle(7);
  if VarName='B8' then  Value:=GetNameBottle(8);
  if VarName='B9' then  Value:=GetNameBottle(9);
  if VarName='B10' then  Value:=GetNameBottle(10);
  if VarName='B11' then  Value:=GetNameBottle(11);
  if VarName='B12' then  Value:=GetNameBottle(12);
  if VarName='B13' then  Value:=GetNameBottle(13);
  if VarName='B14' then  Value:=GetNameBottle(14);
  if VarName='B15' then  Value:=GetNameBottle(15);
  if VarName='B16' then  Value:=GetNameBottle(16);
end;

end.
