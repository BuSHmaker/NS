unit zrPrintNaklR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ZRCtrls, ZReport, Db, DBTables;

type
  TfmzrPrintNaklR = class(TForm)
    ZReport1: TZReport;
    ZReport1Header: TZRBand;
    ZRLabel38: TZRLabel;
    ZRLabel2: TZRLabel;
    ZRLabel3: TZRLabel;
    ZRLabel4: TZRLabel;
    ZRLabel5: TZRLabel;
    ZRLabel7: TZRLabel;
    ZRLabel39: TZRLabel;
    ZRLabel41: TZRLabel;
    ZReport1Detail: TZRBand;
    ZRLabel1: TZRLabel;
    ZRLabel156: TZRLabel;
    ZRLabel157: TZRLabel;
    ZRLabel158: TZRLabel;
    ZRLabel159: TZRLabel;
    ZRLabel160: TZRLabel;
    ZRLabel161: TZRLabel;
    ZRLabel162: TZRLabel;
    ZRLabel6: TZRLabel;
    ZRLabel8: TZRLabel;
    ZRLabel11: TZRLabel;
    ZRLabel12: TZRLabel;
    ZRLabel13: TZRLabel;
    ZRLabel51: TZRLabel;
    ZRLabel52: TZRLabel;
    ZRLabel55: TZRLabel;
    ZRLabel53: TZRLabel;
    ZRLabel54: TZRLabel;
    ZRLabel14: TZRLabel;
    ZRLabel15: TZRLabel;
    quRashod: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodVidName: TStringField;
    quRashodTovarNo: TSmallintField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodPriceWithOutNDS: TFloatField;
    quRashodPrintAkziz: TSmallintField;
    quSelfPost: TQuery;
    quSelfPostNameLong: TStringField;
    quSelfPostLicenseNo: TStringField;
    quRashodTara: TQuery;
    quRashodTaraNameTara: TStringField;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraPriceWithOutNDS: TFloatField;
    quRashodTaraTaraNo: TSmallintField;
    quNaklR: TQuery;
    quNaklRNom: TIntegerField;
    quNaklRNameLong: TStringField;
    quNaklRBuh: TSmallintField;
    quNaklRDogovorNo: TStringField;
    quNaklRSumma: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRSummaBreak: TBCDField;
    quNaklRDateDogovor: TDateTimeField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRServiceName: TStringField;
    quNaklRNaklNo: TIntegerField;
    quNaklROKPO: TStringField;
    quNaklRDogovorName: TStringField;
    quWork: TQuery;
    zrvNameTovar: TZRField;
    zrvEdIzm: TZRField;
    zrvVidName: TZRField;
    zrvKol: TZRField;
    zrvPriceOut: TZRField;
    zrvPriceWithOutNDS: TZRField;
    zrvNameLong: TZRField;
    zrvSelfNameLong: TZRField;
    zrvNom: TZRField;
    zrvDateNakl: TZRField;
    ZRLabel16: TZRLabel;
    quRashodSummaWithOunNDS: TFloatField;
    zrvSummaWithOutNDS: TZRField;
    zrvServiceName: TZRField;
    zrvLicenseNo: TZRField;
    ZRLabel17: TZRLabel;
    zrvOKPO: TZRField;
    ZRSystemLabel1: TZRSystemLabel;
    ZRLabel18: TZRLabel;
    zrvAllSummaWithOutNDS: TZRExpression;
    zrvSummaString: TZRExpression;
    zrvKolString: TZRExpression;
    zrvSummaNakl: TZRExpression;
    ZReport2: TZReport;
    ZReport2Detail: TZRBand;
    ZReport2DetailHeader: TZRBand;
    ZRLabel19: TZRLabel;
    zrvNameTara: TZRField;
    zrvPrice: TZRField;
    zrvPriceWithOutNDS0: TZRField;
    zrvKol0: TZRField;
    ZRComposite1: TZRComposite;
    ZRLabel20: TZRLabel;
    ZRLabel21: TZRLabel;
    ZRLabel22: TZRLabel;
    ZRLabel23: TZRLabel;
    ZRLabel24: TZRLabel;
    ZRLabel26: TZRLabel;
    ZRSystemLabel2: TZRSystemLabel;
    ZRLabel28: TZRLabel;
    ZRLabel29: TZRLabel;
    ZRLabel43: TZRLabel;
    ZRLabel45: TZRLabel;
    ZReport2DetailFooter: TZRBand;
    ZRFrameLine2: TZRFrameLine;
    ZReport4: TZReport;
    ZReport4Header: TZRBand;
    ZRLabel46: TZRLabel;
    ZRLabel47: TZRLabel;
    ZRLabel48: TZRLabel;
    zrLabelAkziz: TZRLabel;
    ZRLabel50: TZRLabel;
    ZRLabel56: TZRLabel;
    ZRLabel57: TZRLabel;
    ZRLabel58: TZRLabel;
    ZRLabel59: TZRLabel;
    ZRLabel60: TZRLabel;
    ZRFrameLine3: TZRFrameLine;
    ZRLabel61: TZRLabel;
    ZRLabel62: TZRLabel;
    ZRLabel63: TZRLabel;
    ZRLabel9: TZRLabel;
    zrvAllSummaNDS: TZRExpression;
    ZRLabel10: TZRLabel;
    zrvNameBuh: TZRExpression;
    ZRLabel27: TZRLabel;
    zrvRealSumma: TZRExpression;
    ZRLabel30: TZRLabel;
    ZRFrameLine1: TZRFrameLine;
    ZRFrameLine4: TZRFrameLine;
    ZRLabel31: TZRLabel;
    ZRLabel32: TZRLabel;
    zrvDateNakl2: TZRField;
    ZRLabel33: TZRLabel;
    ZRLabel34: TZRLabel;
    ZRLabel35: TZRLabel;
    ZRLabel36: TZRLabel;
    ZRLabel37: TZRLabel;
    zrvSummaWihoutNDS: TZRExpression;
    ZRLabel40: TZRLabel;
    ZRLabel42: TZRLabel;
    ZRLabel49: TZRLabel;
    quNaklRAddress: TStringField;
    zrvAddress: TZRField;
    ZRLabel64: TZRLabel;
    ZRLabel65: TZRLabel;
    quRashodSertificat: TStringField;
    zrvSertificat: TZRField;
    ZReport3: TZReport;
    zrNameTara: TZRField;
    zrKol: TZRField;
    zrPrice: TZRField;
    zrPriceWithOutNDS: TZRField;
    zrSummaWihoutNDS: TZRExpression;
    ZRBand1: TZRBand;
    ZRLabel67: TZRLabel;
    ZRLabel68: TZRLabel;
    ZRLabel69: TZRLabel;
    ZRLabel70: TZRLabel;
    ZRLabel71: TZRLabel;
    ZRLabel74: TZRLabel;
    ZRLabel75: TZRLabel;
    ZRLabel76: TZRLabel;
    ZRLabel77: TZRLabel;
    ZRLabel78: TZRLabel;
    ZRLabel79: TZRLabel;
    ZRLabel80: TZRLabel;
    ZRLabel81: TZRLabel;
    ZRLabel82: TZRLabel;
    ZRLabel87: TZRLabel;
    ZRLabel88: TZRLabel;
    ZRLabel89: TZRLabel;
    ZRLabel90: TZRLabel;
    ZRLabel91: TZRLabel;
    ZRLabel92: TZRLabel;
    ZRLabel93: TZRLabel;
    ZRLabel94: TZRLabel;
    ZRBand2: TZRBand;
    ZRLabel66: TZRLabel;
    ZRLabel72: TZRLabel;
    ZRLabel73: TZRLabel;
    ZRLabel83: TZRLabel;
    ZRLabel84: TZRLabel;
    ZRLabel85: TZRLabel;
    ZRLabel86: TZRLabel;
    ZRLabel95: TZRLabel;
    ZRLabel96: TZRLabel;
    ZRLabel97: TZRLabel;
    ZRLabel98: TZRLabel;
    ZRLabel99: TZRLabel;
    ZRSystemLabel3: TZRSystemLabel;
    ZRLabel100: TZRLabel;
    ZReport3Footer: TZRBand;
    ZRFrameLine5: TZRFrameLine;
    zrNom: TZRField;
    zrDateNakl: TZRField;
    zrNameLong: TZRField;
    zrOKPO: TZRField;
    zrAddress: TZRField;
    zrServiceName: TZRField;
    zrSelfNameLong: TZRField;
    zrLicenseNo: TZRField;
    ZRComposite2: TZRComposite;
    ZReport5: TZReport;
    zNameLong: TZRField;
    ZRExpression1: TZRExpression;
    ZRFNameLong: TZRField;
    ZRFOKPO: TZRField;
    ZRFSelfNameLong: TZRField;
    ZRBand3: TZRBand;
    ZRLabel101: TZRLabel;
    ZRLabel102: TZRLabel;
    ZRLabel106: TZRLabel;
    ZRLabel107: TZRLabel;
    ZRLabel108: TZRLabel;
    ZRLabel109: TZRLabel;
    ZRLabel110: TZRLabel;
    ZRLabel115: TZRLabel;
    ZRLabel118: TZRLabel;
    ZRLabel123: TZRLabel;
    ZRLabel124: TZRLabel;
    ZRLabel126: TZRLabel;
    ZRLabel127: TZRLabel;
    ZRLabel129: TZRLabel;
    ZRBand4: TZRBand;
    ZRLabel130: TZRLabel;
    ZRLabel132: TZRLabel;
    ZRLabel133: TZRLabel;
    ZRSystemLabel4: TZRSystemLabel;
    ZRLabel135: TZRLabel;
    ZRBand5: TZRBand;
    quTaraPak1: TQuery;
    quTaraPak1TaraNo: TSmallintField;
    quTaraPak1NameTara: TStringField;
    quTaraPak1Price: TBCDField;
    quTaraPak1TipNo: TSmallintField;
    zrvNameTara0: TZRField;
    zrvPrice0: TZRField;
    ZRLabel103: TZRLabel;
    ZRLabel104: TZRLabel;
    ZRLabel105: TZRLabel;
    ZRLabel111: TZRLabel;
    ZRLabel112: TZRLabel;
    ZRLabel113: TZRLabel;
    ZRLabel114: TZRLabel;
    ZRLabel116: TZRLabel;
    ZRLabel117: TZRLabel;
    ZRLabel119: TZRLabel;
    ZRLabel120: TZRLabel;
    ZRLabel121: TZRLabel;
    ZRLabel122: TZRLabel;
    ZRFrameLine7: TZRFrameLine;
    ZReport5Group: TZRGroup;
    zDateNakl: TZRField;
    ZReport6: TZReport;
    zrAllSummaWithOutNDS: TZRExpression;
    zrSummaString: TZRExpression;
    zrKolString: TZRExpression;
    zrSummaNakl: TZRExpression;
    zrAllSummaNDS: TZRExpression;
    zrnDateNakl: TZRField;
    ZRBand6: TZRBand;
    ZRLabel125: TZRLabel;
    ZRLabel128: TZRLabel;
    ZRLabel131: TZRLabel;
    ZRLabel136: TZRLabel;
    ZRLabel138: TZRLabel;
    ZRLabel139: TZRLabel;
    ZRLabel140: TZRLabel;
    ZRLabel141: TZRLabel;
    ZRLabel142: TZRLabel;
    ZRLabel143: TZRLabel;
    ZRLabel144: TZRLabel;
    ZRLabel145: TZRLabel;
    ZRLabel153: TZRLabel;
    ZRComposite3: TZRComposite;
    quRashodWithTara: TQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    SmallintField1: TSmallintField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    FloatField1: TFloatField;
    SmallintField2: TSmallintField;
    FloatField2: TFloatField;
    StringField4: TStringField;
    IntegerField1: TIntegerField;
    SmallintField3: TSmallintField;
    quRashodTip: TIntegerField;
    ZRLabel134: TZRLabel;
    ZRLabel137: TZRLabel;
    zretAddress: TZRField;
    quSelfPostOKPO: TStringField;
    quSelfPostPhone: TStringField;
    quSelfPostRS: TStringField;
    quSelfPostNameBank: TStringField;
    quSelfPostAddress: TStringField;
    quSelfPostMFO: TStringField;
    quNaklRSummaSaleTara: TBCDField;
    quRashodRN: TSmallintField;
    quTaraPak: TStoredProc;
    quTaraPakTaraNo: TSmallintField;
    quTaraPakPrice: TBCDField;
    quTaraPakNameTara: TStringField;
    quTaraPakTipNo: TSmallintField;
    zrvfNom: TZRField;
    ZRLabel25: TZRLabel;
    ZRLabel44: TZRLabel;
    ZRLabel146: TZRLabel;
    ZRLabel147: TZRLabel;
    ZReport7: TZReport;
    ZRField1: TZRField;
    ZRField2: TZRField;
    ZRField3: TZRField;
    ZRField4: TZRField;
    ZRField5: TZRField;
    ZRField6: TZRField;
    ZRField7: TZRField;
    ZRField8: TZRField;
    ZRField9: TZRField;
    ZRField10: TZRField;
    ZRField11: TZRField;
    ZRField12: TZRField;
    ZRField13: TZRField;
    ZRField14: TZRField;
    ZRExpression2: TZRExpression;
    ZRExpression3: TZRExpression;
    ZRField15: TZRField;
    ZRField16: TZRField;
    ZRBand7: TZRBand;
    ZRLabel149: TZRLabel;
    ZRLabel150: TZRLabel;
    ZRLabel151: TZRLabel;
    ZRLabel152: TZRLabel;
    ZRLabel154: TZRLabel;
    ZRLabel164: TZRLabel;
    ZRLabel165: TZRLabel;
    ZRLabel166: TZRLabel;
    ZRLabel167: TZRLabel;
    ZRLabel168: TZRLabel;
    ZRLabel169: TZRLabel;
    ZRLabel170: TZRLabel;
    ZRLabel171: TZRLabel;
    ZRLabel172: TZRLabel;
    ZRLabel177: TZRLabel;
    ZRLabel178: TZRLabel;
    ZRLabel179: TZRLabel;
    ZRLabel180: TZRLabel;
    ZRLabel181: TZRLabel;
    ZRLabel182: TZRLabel;
    ZRLabel183: TZRLabel;
    ZRLabel184: TZRLabel;
    quRashodTaraEdIzm: TStringField;
    zrvEdIzm0: TZRField;
    quTaraPakDolg: TBCDField;
    ZRLabel148: TZRLabel;
    ZRLabel155: TZRLabel;
    zrvDolg: TZRField;
    ZRLabel163: TZRLabel;
    ZRLabel173: TZRLabel;
    quNaklRNalogNom: TStringField;
    ZRLabel174: TZRLabel;
    zrvNalogNom: TZRField;
    zrvFIO: TZRExpression;
    ZRLabel175: TZRLabel;
    ZRLabel176: TZRLabel;
    ZReport4Group: TZRGroup;
    zrvPlaceCreation: TZRExpression;
    ZReport8: TZReport;
    ZRField17: TZRField;
    ZRField18: TZRField;
    ZRField19: TZRField;
    ZRField20: TZRField;
    ZRField21: TZRField;
    ZRField22: TZRField;
    ZRField23: TZRField;
    ZRField24: TZRField;
    ZRField25: TZRField;
    ZRField26: TZRField;
    ZRField27: TZRField;
    ZRField28: TZRField;
    ZRField29: TZRField;
    ZRField30: TZRField;
    ZRExpression4: TZRExpression;
    ZRExpression5: TZRExpression;
    ZRField31: TZRField;
    ZRField32: TZRField;
    ZRField33: TZRField;
    ZRField34: TZRField;
    ZRBand8: TZRBand;
    ZRLabel185: TZRLabel;
    ZRLabel186: TZRLabel;
    ZRLabel187: TZRLabel;
    ZRLabel188: TZRLabel;
    ZRLabel189: TZRLabel;
    ZRLabel190: TZRLabel;
    ZRLabel191: TZRLabel;
    ZRLabel192: TZRLabel;
    ZRLabel193: TZRLabel;
    ZRLabel194: TZRLabel;
    ZRLabel195: TZRLabel;
    ZRLabel196: TZRLabel;
    ZRLabel197: TZRLabel;
    ZRLabel198: TZRLabel;
    ZRLabel199: TZRLabel;
    ZRLabel200: TZRLabel;
    ZRLabel201: TZRLabel;
    ZRLabel202: TZRLabel;
    ZRLabel204: TZRLabel;
    ZRLabel205: TZRLabel;
    ZRLabel206: TZRLabel;
    ZRLabel207: TZRLabel;
    ZRLabel208: TZRLabel;
    ZRLabel209: TZRLabel;
    ZRLabel210: TZRLabel;
    ZRLabel211: TZRLabel;
    ZRLabel212: TZRLabel;
    ZRLabel213: TZRLabel;
    ZRLabel214: TZRLabel;
    ZRLabel215: TZRLabel;
    ZRLabel216: TZRLabel;
    ZRBand9: TZRBand;
    ZRLabel218: TZRLabel;
    ZRLabel220: TZRLabel;
    ZRLabel221: TZRLabel;
    ZRLabel222: TZRLabel;
    ZRLabel223: TZRLabel;
    ZRSystemLabel5: TZRSystemLabel;
    ZRLabel224: TZRLabel;
    quRashodSummaWithNDS: TFloatField;
    ZReport9: TZReport;
    ZRExpression6: TZRExpression;
    ZRExpression7: TZRExpression;
    ZRExpression8: TZRExpression;
    ZRExpression9: TZRExpression;
    ZRExpression10: TZRExpression;
    ZRField35: TZRField;
    ZRExpression11: TZRExpression;
    ZRExpression12: TZRExpression;
    ZRGroup1: TZRGroup;
    ZRBand10: TZRBand;
    ZRLabel203: TZRLabel;
    ZRLabel217: TZRLabel;
    ZRLabel219: TZRLabel;
    ZRLabel225: TZRLabel;
    ZRLabel227: TZRLabel;
    ZRLabel228: TZRLabel;
    ZRLabel229: TZRLabel;
    ZRLabel230: TZRLabel;
    ZRLabel231: TZRLabel;
    ZRFrameLine6: TZRFrameLine;
    ZRLabel234: TZRLabel;
    ZRFrameLine8: TZRFrameLine;
    ZRFrameLine9: TZRFrameLine;
    ZRLabel237: TZRLabel;
    ZRLabel238: TZRLabel;
    ZRLabel239: TZRLabel;
    ZRLabel240: TZRLabel;
    ZRLabel241: TZRLabel;
    ZRLabel242: TZRLabel;
    ZRLabel243: TZRLabel;
    ZRLabel244: TZRLabel;
    zrvSelfData: TZRExpression;
    procedure quRashodCalcFields(DataSet: TDataSet);
    procedure zrvAllSummaWithOutNDSGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvSummaStringGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvKolStringGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvSummaNaklGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure ZRComposite1AddReports(Sender: TObject);
    procedure zrvAllSummaNDSGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvNameBuhGetValue(Sender: TZRVariable; var Value: Variant);
    procedure zrvRealSummaGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvSummaWihoutNDSGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure ZRComposite2AddReports(Sender: TObject);
    procedure ZRComposite3AddReports(Sender: TObject);
    procedure zrSummaNaklGetValue(Sender: TZRVariable; var Value: Variant);
    procedure zrAllSummaWithOutNDSGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrAllSummaNDSGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvFIOGetValue(Sender: TZRVariable; var Value: Variant);
    procedure zrvPlaceCreationGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvSelfDataGetValue(Sender: TZRVariable; var Value: Variant);
  private
    { Private declarations }
    RetNaklNo : integer;
    PrintAkziz:boolean;
    Kol,SummaNDS,SummaTara,SummaNakl:double;
    FIONaklR, WorkNaklR,PlaceCreation: string;
    Buh: integer;

  public
    { Public declarations }
  end;

var
  fmzrPrintNaklR: TfmzrPrintNaklR;
 procedure PrintNaklRDOS(NaklNo:integer;Osnovanie,Transport:string;Preview,Pusto:boolean);
 procedure PrintNaklRTaraDOS(NaklNo:integer;Osnovanie,Transport:string;Preview,Pusto:boolean);
 procedure PrintNaklTaraReturnDOS(NaklNo:integer;Osnovanie,Transport:string;Preview,Pusto:boolean);

implementation

uses GetSpravka2, data, Utils, Math, IniFiles, PrintNaklRnal0;

{$R *.DFM}

procedure PrintNaklTaraReturnDOS(NaklNo:integer;Osnovanie,Transport:string;Preview,Pusto:boolean);
begin
 fmzrPrintNaklR:=TfmzrPrintNaklR.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);

try
  fmzrPrintNaklR.RetNaklNo := NaklNo;
 with fmzrPrintNaklR do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('update NaklR set Closed=1 where NaklNo=:NaklNo and Closed=0');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;
   if data.InsertHistoryDoc then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('insert into HistoryDoc '+
                    ' (TipDoc,DocNo,Spravka,UserNo, TipChange) '+
                    'values '+
                    ' (2,:NaklNo,''Печать тарной накладной'',:UserNo,15)');
     quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
   end;
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   ZRComposite2.Title:='Тарная расходная накладная '+quNaklRNameLong.AsString;
   if Osnovanie=chr(0) then
    begin
     fmGetSpravka2.cbxDogovor.Items.Add(format('%s № %s от %s',
                                        [quNaklRDogovorName.AsString,
                                         quNaklRDogovorNo.AsString,
                                         quNaklRDateDogovor.AsString]));
     Osnovanie:=fmGetSpravka2.cbxDogovor.Text;
     Transport:=fmGetSpravka2.edTransport.Text;
    end;
   ZRLabel89.Caption:=Osnovanie;
   ZRLabel82.Caption:=Transport;
   Screen.Cursor:=crHourGlass;
  // quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
  // quRashod.Open;
{   PrintAkziz:=False;
   Kol:=0; SummaNDS:=0; SummaNakl:=0;
   while not quRashod.Eof do
    begin
     if (quRashodPrintAkziz.AsInteger=1) then
      PrintAkziz:=True;
     Kol:=Kol+quRashodKol.AsFloat;
     SummaNDS:=SummaNDS+(quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat));
     SummaNakl:=SummaNakl+quRashodKol.AsFloat*quRashodPriceOut.AsFloat;
     quRashod.Next;
    end;}
//   if not PrintAkziz then
//    ZRLabelAkziz.Caption:='';

   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
  { if (quNaklRTipTara.AsInteger>=3) and (quNaklRBuh.AsInteger<>3) then
    begin
     ZRLabel85.Caption:='Цена с НДС';
     quRashodTara.ParamByName('PercentNDS').AsFloat:=dmDataModule.PercentNDS
    end
   else
    begin                                }
     ZRLabel85.Caption:='Цена без НДС';
     quRashodTara.ParamByName('PercentNDS').AsFloat:=0;
{    end;}
   quRashodTara.Open;
  { case quNaklRTipTara.AsInteger of
    2://не официальная
      begin
       SummaTara:=0;
       //SummaNakl:=quNaklRSumma.AsFloat;
      end;
    1:
      begin                                          }
       SummaNakl:=SummaNakl+quNaklRSummaTara.AsFloat;
       SummaTara:=quNaklRSummaTara.AsFloat;
{      end;
    3,4:
      begin
       SummaNakl:=SummaNakl+quNaklRSummaTara.AsFloat;
       SummaTara:=0;
      end;
   end;}
   SummaTara:=0;
   while not quRashodTara.Eof do
    begin
     SummaTara:=SummaTara+quRashodTaraKol.AsFloat*quRashodTaraPrice.AsFloat;
     Kol:=Kol+quRashodTaraKol.AsFloat;
{     if (quNaklRTipTara.AsInteger>=3) and (quNaklRBuh.AsInteger<>3) then //тара с НДС
      begin
       SummaNDS:=SummaNDS+(quRashodTaraKol.AsFloat*(quRashodTaraPrice.AsFloat/6));
      end;}
     quRashodTara.Next;
    end;

   ZRLabel27.Enabled:=Pusto;

   ZRLabel92.Caption:=quSelfPostNameLong.AsString+' является плательщиком налога на прибыль по ставке 25%';
  { if quNaklRSummaBreak.AsFloat>0 then
    ZRLabel37.Caption:=format('Сумма боя %.2f',[quNaklRSummaBreak.AsFloat])
   else
    ZRLabel37.Caption:='';}
   ZRLabel37.Caption:='';
   ZRLabel91.Caption:='';

   if {(quNaklRSummaTara.AsCurrency>0) and }(not quRashodTara.IsEmpty) {and
      ((quNaklRTipTara.AsInteger<>3) or (quNaklRBuh.AsInteger=3))}  then
    ZRLabel153.Caption:=format('Возвратная тара %.2f',[SummaTara]{[quNaklRSummaTara.AsFloat]})
   else
    ZRLabel153.Caption:='';

   if Pusto then
    begin
     SummaNakl:=quNaklRSumma.AsCurrency+quNaklRSummaSaleTara.AsCurrency;
     SummaNDS:=(quNaklRSumma.AsCurrency+quNaklRSummaSaleTara.AsCurrency)/6;
    end;
   quRashodTara.First;
  // quTaraPak.Open;
   Screen.Cursor:=crDefault;
   if Preview then
    begin
     ZRComposite3.Preview;
    end
   else
    begin
     ZRComposite3.Print;
    end;
  end;
 finally
 fmzrPrintNaklR.quRashod.Close;
 fmzrPrintNaklR.quRashodTara.Close;
 fmzrPrintNaklR.quSelfPost.Close;
 fmzrPrintNaklR.quNaklR.Close;
 fmGetSpravka2.Free;
 fmzrPrintNaklR.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure PrintNaklRTaraDOS(NaklNo:integer;Osnovanie,Transport:string;Preview,Pusto:boolean);
begin
 fmzrPrintNaklR:=TfmzrPrintNaklR.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
try
  fmzrPrintNaklR.RetNaklNo := NaklNo;

 with fmzrPrintNaklR do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('update NaklR set Closed=1 where NaklNo=:NaklNo and Closed=0');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;
   if data.InsertHistoryDoc then
    begin

     quWork.SQL.Clear;
     quWork.SQL.Add('insert into HistoryDoc '+
                    ' (TipDoc,DocNo,Spravka,UserNo, TipChange) '+
                    'values '+
                    ' (2,:NaklNo,''Печать тарной накладной'',:UserNo,15)');
     quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
   end;
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   ZRComposite2.Title:='Тарная расходная накладная '+quNaklRNameLong.AsString;
   if Osnovanie=chr(0) then
    begin
     fmGetSpravka2.cbxDogovor.Items.Add(format('%s № %s от %s',
                                        [quNaklRDogovorName.AsString,
                                         quNaklRDogovorNo.AsString,
                                         quNaklRDateDogovor.AsString]));
     Osnovanie:=fmGetSpravka2.cbxDogovor.Text;
     Transport:=fmGetSpravka2.edTransport.Text;
    end;
   ZRLabel89.Caption:=Osnovanie;
   ZRLabel82.Caption:=Transport;
   Screen.Cursor:=crHourGlass;
  // quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
  // quRashod.Open;
{   PrintAkziz:=False;
   Kol:=0; SummaNDS:=0; SummaNakl:=0;
   while not quRashod.Eof do
    begin
     if (quRashodPrintAkziz.AsInteger=1) then
      PrintAkziz:=True;
     Kol:=Kol+quRashodKol.AsFloat;
     SummaNDS:=SummaNDS+(quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat));
     SummaNakl:=SummaNakl+quRashodKol.AsFloat*quRashodPriceOut.AsFloat;
     quRashod.Next;
    end;}
//   if not PrintAkziz then
//    ZRLabelAkziz.Caption:='';

   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
{   if (quNaklRTipTara.AsInteger>=3) and (quNaklRBuh.AsInteger<>3) then
    begin
     ZRLabel85.Caption:='Цена с НДС';
     quRashodTara.ParamByName('PercentNDS').AsFloat:=dmDataModule.PercentNDS
    end
   else
    begin}
     ZRLabel85.Caption:='Цена без НДС';
     quRashodTara.ParamByName('PercentNDS').AsFloat:=0;
{    end;            }
   quRashodTara.Open;
{   case quNaklRTipTara.AsInteger of
    2://не официальная
      begin
       SummaTara:=0;
       //SummaNakl:=quNaklRSumma.AsFloat;
      end;
    1:
      begin}
       SummaNakl:=SummaNakl+quNaklRSummaTara.AsFloat;
       SummaTara:=quNaklRSummaTara.AsFloat;
{      end;
    3,4:
      begin
       SummaNakl:=SummaNakl+quNaklRSummaTara.AsFloat;
       SummaTara:=0;
      end;
   end;}
   while not quRashodTara.Eof do
    begin
     Kol:=Kol+quRashodTaraKol.AsFloat;
     if {(quNaklRTipTara.AsInteger>=3) and} (quNaklRBuh.AsInteger<>3) then //тара с НДС
      begin
       SummaNDS:=SummaNDS+(quRashodTaraKol.AsFloat*(quRashodTaraPrice.AsFloat/6));
      end;
     quRashodTara.Next;
    end;

   ZRLabel27.Enabled:=Pusto;

   ZRLabel92.Caption:=quSelfPostNameLong.AsString+' является плательщиком налога на прибыль по ставке 25%';
  { if quNaklRSummaBreak.AsFloat>0 then
    ZRLabel37.Caption:=format('Сумма боя %.2f',[quNaklRSummaBreak.AsFloat])
   else
    ZRLabel37.Caption:='';}
   ZRLabel37.Caption:='';
   ZRLabel91.Caption:='';

   if (quNaklRSummaTara.AsCurrency>0) and (not quRashodTara.IsEmpty) and
      ({(quNaklRTipTara.AsInteger<>3) or }(quNaklRBuh.AsInteger=3))  then
    ZRLabel153.Caption:=format('Возвратная тара %.2f',[quNaklRSummaTara.AsFloat])
   else
    ZRLabel153.Caption:='';

   if Pusto then
    begin
     SummaNakl:=quNaklRSumma.AsCurrency+quNaklRSummaTara.AsCurrency;
     if {(quNaklRTipTara.AsInteger=3) and} (quNaklrBuh.AsInteger<>3) then
      SummaNDS:=(quNaklRSumma.AsCurrency+quNaklRSummaTara.AsCurrency)/6
     else
      SummaNDS:=(quNaklRSumma.AsCurrency)/6;
    end;
   quRashodTara.First;
//   quTaraPak.Open;
   Screen.Cursor:=crDefault;
   if Preview then
    begin
     ZRComposite2.Preview;
    end
   else
    begin
     //ZRComposite1.Options.Copies:=2;
     ZRComposite2.Print;
    end;
  end;
 finally
 fmzrPrintNaklR.quRashod.Close;
 fmzrPrintNaklR.quRashodTara.Close;
 fmzrPrintNaklR.quSelfPost.Close;
 fmzrPrintNaklR.quNaklR.Close;
 fmGetSpravka2.Free;
 fmzrPrintNaklR.Free;
 Screen.Cursor:=crDefault;
 end;
end;




procedure PrintNaklRDOS(NaklNo:integer;Osnovanie,Transport:string;Preview,Pusto:boolean);
var Ini:TIniFile;
begin
 fmzrPrintNaklR:=TfmzrPrintNaklR.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 fmzrPrintNaklR.FIONaklR :=Ini.ReadString('Options','FIONaklR','');
 fmzrPrintNaklR.WorkNaklR:=Ini.ReadString('Options','WorkNaklR','');
 fmzrPrintNaklR.PlaceCreation:=INI.ReadString('Options','PlaceCreation','');

 try
  fmzrPrintNaklR.RetNaklNo := NaklNo;

 with fmzrPrintNaklR do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('update NaklR set Closed=1 where NaklNo=:NaklNo and Closed=0');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;
   if data.InsertHistoryDoc then
     begin

     quWork.SQL.Clear;
     quWork.SQL.Add('insert into HistoryDoc '+
                    ' (TipDoc,DocNo,Spravka,UserNo, TipChange) '+
                    'values '+
                    ' (2,:NaklNo,''Печать накладной'',:UserNo,12)');
     quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
   end;
 // -----------------------------------------------------------------------------------
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.ParamByName('ReceiverName').AsString:=dmDataModule.NaklRKassaReceiverName;
   quNaklR.Open;
   buh:= quNaklR.FieldByName('Buh').AsInteger;

   if (buh = 3) and (dmDataModule.PrintingMode <> 0) then
    quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.NaklRKassaSenderNo
   else
    quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;

   ZRComposite1.Title:='Расх. нак. '+quNaklRNameLong.AsString;
   if Osnovanie=chr(0) then
    begin
     fmGetSpravka2.cbxDogovor.Text:=format('%s № %s от %s',
                                        [quNaklRDogovorName.AsString,
                                         quNaklRDogovorNo.AsString,
                                         quNaklRDateDogovor.AsString]);
     Osnovanie:=fmGetSpravka2.cbxDogovor.Text;
     Transport:=fmGetSpravka2.edTransport.Text;
    end;
   ZRLabel18.Caption:=Osnovanie;
   ZRLabel6.Caption:=Transport;


   ZRLabel179.Caption:=Osnovanie;
   ZRLabel172.Caption:=Transport;


   Screen.Cursor:=crHourGlass;
   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod.Open;
   PrintAkziz:=False;
   Kol:=0; SummaNDS:=0; SummaNakl:=0;
   while not quRashod.Eof do
    begin
     if (quRashodPrintAkziz.AsInteger=1) then
      PrintAkziz:=True;
     Kol:=Kol+quRashodKol.AsFloat;
     SummaNDS:=SummaNDS+(quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat));
     SummaNakl:=SummaNakl+quRashodKol.AsFloat*quRashodPriceOut.AsFloat;
     quRashod.Next;
    end;
   if not PrintAkziz then
    ZRLabelAkziz.Caption:='';

   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashodTara.Open;

   SummaTara:=0;
   while not quRashodTara.Eof do
    begin
     SummaTara:=SummaTara+quRashodTaraKol.AsFloat*quRashodTaraPrice.AsFloat;
     Kol:=Kol+quRashodTaraKol.AsFloat;
     quRashodTara.Next;
    end;


   ZRLabel2.Enabled:=not Pusto;
   ZRLabel1.Enabled:=not Pusto;
   ZRLabel56.Enabled:=not Pusto;
   ZRLabel16.Enabled:=not Pusto;
   ZRLabel3.Enabled:=not Pusto;
   ZRLabel156.Enabled:=not Pusto;
   ZRLabel158.Enabled:=not Pusto;
   ZRLabel175.Enabled:=not Pusto;
   ZRLabel4.Enabled:=not Pusto;
   ZRLabel17.Enabled:=not Pusto;
   ZRLabel5.Enabled:=not Pusto;
   ZRLabel6.Enabled:=not Pusto;
   ZRLabel7.Enabled:=not Pusto;
   ZRLabel18.Enabled:=not Pusto;

   ZRLabel46.Enabled:=not Pusto;
   ZRLabel59.Enabled:=not Pusto;
   ZRLabel60.Enabled:=not Pusto;
   ZRLabel36.Enabled:=not Pusto;

   ZRLabel27.Enabled:=Pusto;
   {---- метки ZReport8 -----------}
   ZRLabel186.Enabled:=not Pusto;
   ZRLabel193.Enabled:=not Pusto;
   ZRLabel194.Enabled:=not Pusto;
   ZRLabel206.Enabled:=not Pusto;
   ZRLabel207.Enabled:=not Pusto;
   ZRLabel187.Enabled:=not Pusto;
   ZRLabel196.Enabled:=not Pusto;
   ZRLabel188.Enabled:=not Pusto;
   ZRLabel216.Enabled:=not Pusto;
   ZRLabel198.Enabled:=not Pusto;
   ZRLabel199.Enabled:=not Pusto;
   ZRLabel210.Enabled:=not Pusto;
   ZRLabel189.Enabled:=not Pusto;
   ZRLabel208.Enabled:=not Pusto;
   ZRLabel190.Enabled:=not Pusto;
   ZRLabel201.Enabled:=not Pusto;


   {-------------------------------}
   ZRLabel164.Enabled:=not Pusto;
   ZRLabel149.Enabled:=not Pusto;

   ZRLabel150.Enabled:=not Pusto;
   ZRLabel167.Enabled:=not Pusto;
   ZRLabel182.Enabled:=not Pusto;
   ZRLabel151.Enabled:=not Pusto;
   ZRLabel178.Enabled:=not Pusto;
   ZRLabel169.Enabled:=not Pusto;
   ZRLabel170.Enabled:=not Pusto;
   ZRLabel165.Enabled:=not Pusto;
   ZRLabel177.Enabled:=not Pusto;

   {-------------------------------}






   ZRLabel36.Caption:=quSelfPostNameLong.AsString+' является плательщиком налога на прибыль по ставке 25%';
   ZRLabel182.Caption := ZRLabel36.Caption;
//   ZRLabel17.Caption:=quSelfPostLicenseNo.AsString;
   if quNaklRSummaBreak.AsFloat>0 then
    ZRLabel37.Caption:=format('Сумма боя %.2f',[quNaklRSummaBreak.AsFloat])
   else
    ZRLabel37.Caption:='';

   if (quNaklRSummaTara.AsCurrency>0) and ((not quRashodTara.IsEmpty)){ or
      (quNaklRTipTara.AsInteger<>3) or (quNaklRBuh.AsInteger=3)) } then
       begin
        ZRLabel40.Caption:=format('Возвратная тара %.2f',[SummaTara]{[quNaklRSummaTara.AsFloat]});
       end
   else
    ZRLabel40.Caption:='';

  // quTaraPak.ParamByName('@NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
  // quTaraPak.Open;

  { if Pusto then
    begin
     SummaNakl:=quNaklRSumma.AsCurrency+quNaklRSummaTara.AsCurrency;
     if (quNaklrBuh.AsInteger<>3) then
      SummaNDS:=(quNaklRSumma.AsCurrency+quNaklRSummaTara.AsCurrency)/6
     else
      SummaNDS:=(quNaklRSumma.AsCurrency)/6;
    end;
   }
   Screen.Cursor:=crDefault;
   if Preview then
    begin
     ZRComposite1.Preview;
    end
   else
    begin
     ZRComposite1.Print;
    end;
  end;
 finally
 fmzrPrintNaklR.quRashod.Close;
 fmzrPrintNaklR.quRashodTara.Close;
 fmzrPrintNaklR.quSelfPost.Close;
 fmzrPrintNaklR.quNaklR.Close;
 fmGetSpravka2.Free;
 fmzrPrintNaklR.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmzrPrintNaklR.quRashodCalcFields(DataSet: TDataSet);
begin
 quRashodSummaWithOunNDS.AsFloat:=quRashodPriceWithOutNDS.AsFloat*quRashodKol.AsFloat;
 quRashodSummaWithNDS.AsFloat   :=quRashodPriceOut.AsFloat*quRashodKol.AsFloat;
end;

procedure TfmzrPrintNaklR.zrvAllSummaWithOutNDSGetValue(
  Sender: TZRVariable; var Value: Variant);
begin
 Value:=RoundTo(SummaNakl+0.00000001,-2)-RoundTo(SummaNDS,-2);
{ if (quNaklRTipTara.AsInteger<>3) or (quNaklRBuh.AsInteger=3) then
  Value:=Value-quNaklRSummaTara.AsCurrency;}
end;

procedure TfmzrPrintNaklR.zrvSummaStringGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=IntToString(Trunc(SummaNakl))+format('грн. %.2d коп',[Round(Frac(RoundTo(SummaNakl+0.00000001,-2))*100)]);
end;

procedure TfmzrPrintNaklR.zrvKolStringGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=format('%.2n (%s)',[Kol,IntToString(Trunc(Kol))]);
end;

procedure TfmzrPrintNaklR.zrvSummaNaklGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=RoundTo(SummaNakl+0.00000001,-2) + SummaTara;
end;

procedure TfmzrPrintNaklR.ZRComposite1AddReports(Sender: TObject);
begin
 quTaraPak.ParamByName('@NaklNo').AsInteger:=  fmzrPrintNaklR.RetNaklNo;
 quTaraPak.Open;
 if (dmDataModule.PrintingMode <> 0) and (buh = 3) then
  ZRComposite1.Reports.Add(ZReport8)
 else
  if not quRashod.IsEmpty then ZRComposite1.Reports.Add(ZReport1)
                          else ZRComposite1.Reports.Add(ZReport7);
 ZRComposite1.Reports.Add(ZReport2);
 if (dmDataModule.PrintingMode <> 0) and (buh = 3) then
  ZRComposite1.Reports.Add(ZReport9)
 else
  ZRComposite1.Reports.Add(ZReport4);
 if (not quTaraPak.IsEmpty) then ZRComposite1.Reports.Add(ZReport5);
end;

procedure TfmzrPrintNaklR.zrvAllSummaNDSGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=RoundTo(SummaNDS,-2);
end;

procedure TfmzrPrintNaklR.zrvNameBuhGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 case quNaklRBuh.AsInteger of
  1:Value:='*';
  2:Value:='';
  3:Value:='**';
 end
end;

procedure TfmzrPrintNaklR.zrvRealSummaGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:='Код № '+format('%d/%.2d',[Trunc(quNaklRSumma.AsFloat),
                                   Round(Frac(quNaklRSumma.AsFloat)*100)]);
end;

procedure TfmzrPrintNaklR.zrvSummaWihoutNDSGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=quRashodTaraKol.AsCurrency*quRashodTaraPriceWithOutNDS.AsCurrency;
end;

procedure TfmzrPrintNaklR.ZRComposite2AddReports(Sender: TObject);
begin
 quTaraPak.ParamByName('@NaklNo').AsInteger:=fmzrPrintNaklR.RetNaklNo;
 quTaraPak.Open;
 ZRComposite2.Reports.Add(ZReport3);
 ZRComposite2.Reports.Add(ZReport6);
 if (not quTaraPak.IsEmpty) then
 ZRComposite2.Reports.Add(ZReport5);
end;

procedure TfmzrPrintNaklR.ZRComposite3AddReports(Sender: TObject);
begin
 ZRComposite3.Reports.Add(ZReport5);
end;

procedure TfmzrPrintNaklR.zrSummaNaklGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=SummaNakl;
end;

procedure TfmzrPrintNaklR.zrAllSummaWithOutNDSGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=SummaNakl;
end;

procedure TfmzrPrintNaklR.zrAllSummaNDSGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=0;
end;

procedure TfmzrPrintNaklR.zrvFIOGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:= 'Отпустил '+fmzrPrintNaklR.WorkNaklR+' _____________________ '+fmzrPrintNaklR.FIONaklR;
end;

procedure TfmzrPrintNaklR.zrvPlaceCreationGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:= 'Место составления: '+fmzrPrintNaklR.PlaceCreation;
end;

procedure TfmzrPrintNaklR.zrvSelfDataGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:= quSelfPostAddress.AsString+', код по ЕГРПОУ '+quSelfPostOKPO.AsString;
end;

end.
