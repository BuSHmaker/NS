unit PrintDoc0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, DBTables, RxQuery, frxClass, ZReport, ZRCtrls;

type
  TfmPrintDoc = class(TForm)
    quSetup: TRxQuery;
    quWork: TRxQuery;
    quNaklR: TRxQuery;
    quSelfPost: TRxQuery;
    quPostContracts: TRxQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    quRashod: TRxQuery;
    quRashodTip: TSmallintField;
    quRashodRN: TSmallintField;
    quRashodTovarNo: TSmallintField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodPriceWithOutNDS: TFloatField;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodVidName: TStringField;
    quRashodPrintAkziz: TSmallintField;
    quRashodSertificat: TStringField;
    quRashodBarCode: TStringField;
    quRashodTara: TRxQuery;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraNameTara: TStringField;
    quRashodTaraPriceWithOutNDS: TFloatField;
    quRashodTaraTaraNo: TSmallintField;
    quRashodTaraEdIzm: TStringField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNom: TIntegerField;
    quNaklRSumma: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRSummaBreak: TBCDField;
    quNaklRBuh: TSmallintField;
    quNaklRNameLong: TStringField;
    quNaklRServiceName: TStringField;
    quNaklRNaklNo: TIntegerField;
    quNaklROKPO: TStringField;
    quNaklRAddress: TStringField;
    quNaklRPhone: TStringField;
    quNaklRNameBank: TStringField;
    quNaklRRS: TStringField;
    quNaklRMFO: TStringField;
    quNaklRSummaRetTara: TBCDField;
    quNaklRSummaSaleTara: TBCDField;
    quNaklRNalogNom: TStringField;
    quNaklRDateReestr: TDateTimeField;
    quNaklRReestrNo: TIntegerField;
    quNaklRTara: TRxQuery;
    quTaraPak: TRxQuery;
    quSelfPostNameLong: TStringField;
    quSelfPostLicenseNo: TStringField;
    quSelfPostOKPO: TStringField;
    quSelfPostPhone: TStringField;
    quSelfPostRS: TStringField;
    quSelfPostNameBank: TStringField;
    quSelfPostAddress: TStringField;
    quSelfPostMFO: TStringField;
    ZRComposite1: TZRComposite;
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
    ZReport1: TZReport;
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
    zrvSummaWithOutNDS: TZRField;
    zrvServiceName: TZRField;
    zrvLicenseNo: TZRField;
    zrvOKPO: TZRField;
    zrvNameBuh: TZRExpression;
    zrvRealSumma: TZRExpression;
    zrvAddress: TZRField;
    zrvSertificat: TZRField;
    zrvNalogNom: TZRField;
    zrvSelfData: TZRExpression;
    ZReport1Header: TZRBand;
    ZRLabel38: TZRLabel;
    ZRLabel2: TZRLabel;
    ZRLabel3: TZRLabel;
    ZRLabel4: TZRLabel;
    ZRLabel5: TZRLabel;
    ZRLabel7: TZRLabel;
    ZRLabel39: TZRLabel;
    ZRLabel41: TZRLabel;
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
    ZRLabel16: TZRLabel;
    ZRLabel17: TZRLabel;
    ZRLabel18: TZRLabel;
    ZRLabel10: TZRLabel;
    ZRLabel27: TZRLabel;
    ZRLabel36: TZRLabel;
    ZRLabel42: TZRLabel;
    ZRLabel49: TZRLabel;
    ZRLabel64: TZRLabel;
    ZRLabel174: TZRLabel;
    ZRLabel175: TZRLabel;
    ZReport1Detail: TZRBand;
    ZRLabel51: TZRLabel;
    ZRLabel52: TZRLabel;
    ZRLabel55: TZRLabel;
    ZRLabel53: TZRLabel;
    ZRLabel54: TZRLabel;
    ZRLabel14: TZRLabel;
    ZRLabel15: TZRLabel;
    ZRSystemLabel1: TZRSystemLabel;
    ZRLabel65: TZRLabel;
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
    ZReport2: TZReport;
    zrvNameTara: TZRField;
    zrvPrice: TZRField;
    zrvPriceWithOutNDS0: TZRField;
    zrvKol0: TZRField;
    zrvSummaWihoutNDS: TZRExpression;
    zrvEdIzm0: TZRField;
    ZReport2DetailHeader: TZRBand;
    ZRLabel20: TZRLabel;
    ZRLabel21: TZRLabel;
    ZRLabel22: TZRLabel;
    ZRLabel23: TZRLabel;
    ZRLabel24: TZRLabel;
    ZRLabel26: TZRLabel;
    ZReport2Detail: TZRBand;
    ZRLabel19: TZRLabel;
    ZRSystemLabel2: TZRSystemLabel;
    ZRLabel28: TZRLabel;
    ZRLabel29: TZRLabel;
    ZRLabel43: TZRLabel;
    ZRLabel45: TZRLabel;
    ZReport2DetailFooter: TZRBand;
    ZRFrameLine2: TZRFrameLine;
    ZReport5: TZReport;
    zNameLong: TZRField;
    ZRExpression1: TZRExpression;
    ZRFNameLong: TZRField;
    ZRFOKPO: TZRField;
    ZRFSelfNameLong: TZRField;
    zrvNameTara0: TZRField;
    zrvPrice0: TZRField;
    zDateNakl: TZRField;
    zretAddress: TZRField;
    zrvfNom: TZRField;
    zrvDolg: TZRField;
    ZReport5Group: TZRGroup;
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
    ZRLabel134: TZRLabel;
    ZRLabel137: TZRLabel;
    ZRLabel148: TZRLabel;
    ZRLabel163: TZRLabel;
    ZRBand4: TZRBand;
    ZRLabel130: TZRLabel;
    ZRLabel132: TZRLabel;
    ZRLabel133: TZRLabel;
    ZRSystemLabel4: TZRSystemLabel;
    ZRLabel135: TZRLabel;
    ZRFrameLine7: TZRFrameLine;
    ZRLabel155: TZRLabel;
    ZRLabel173: TZRLabel;
    ZRBand5: TZRBand;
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
    ZRLabel25: TZRLabel;
    ZRLabel44: TZRLabel;
    ZRLabel146: TZRLabel;
    ZRLabel147: TZRLabel;
    ZReport4: TZReport;
    zrvAllSummaWithOutNDS: TZRExpression;
    zrvSummaString: TZRExpression;
    zrvKolString: TZRExpression;
    zrvSummaNakl: TZRExpression;
    zrvAllSummaNDS: TZRExpression;
    zrvDateNakl2: TZRField;
    zrvFIO: TZRExpression;
    zrvPlaceCreation: TZRExpression;
    ZReport4Group: TZRGroup;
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
    ZRLabel31: TZRLabel;
    ZRLabel37: TZRLabel;
    ZRLabel40: TZRLabel;
    ZRLabel176: TZRLabel;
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
    zrLabelAkziz2: TZRLabel;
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
    quRashodSummaWithOutNDS: TFloatField;
    quRashodSummaWithNDS: TFloatField;
    quRashod3: TRxQuery;
    quRashod3Tip: TSmallintField;
    quRashod3TovarNo: TSmallintField;
    quRashod3Kol: TBCDField;
    quRashod3PriceOut: TBCDField;
    quRashod3PriceWithOutNDS: TFloatField;
    quRashod3NameTovar: TStringField;
    quRashod3EdIzm: TStringField;
    quRashod3VidName: TStringField;
    quRashod3PrintAkziz: TSmallintField;
    quRashod3Sertificat: TStringField;
    quRashod3BarCode: TStringField;
    quRashod3SeriesNumber: TStringField;
    quRashod3InventoryNumber: TStringField;
    quIsAlcohol: TRxQuery;
    quIsAlcoholIsAlcohol: TBooleanField;
    quIsTaraForAlc: TRxQuery;
    quIsTaraForAlcDocDNo: TIntegerField;
    quRashodCodeUKT: TStringField;
    ZRLabel66: TZRLabel;
    ZRLabel67: TZRLabel;
    zrvCodeUKT: TZRField;
    ZRLabel68: TZRLabel;
    zrvFieldCodeUKT: TZRField;
    ZRLabel69: TZRLabel;
    ZRLabel30: TZRLabel;
    quNaklRPostNo: TSmallintField;
    quDoPrintQRcode: TRxQuery;
    procedure GetSetupParam(BaseSetup,PathFr3:string);
    procedure QueryOperation(Base:string; preview: boolean; PrintUserName:string; PrintUserNo: integer;NaklNo:integer;Blank:boolean);
    procedure PrintNaklTaraReturn_Global(NaklNoTara:integer; DataBaseName:string; FirstPageTara:boolean;LastPageTara: boolean; PathFr3: string; NaklRKassaReceiverName: string );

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
    PrintAkziz,IsTaraForAlc,Empty,PrintReturnTara: boolean;
    Kol:Currency;
    SummaNDS,SummaNakl, SummaTara :double;
    Spravka1,Spravka2,NamePriceWithNDS:string;
    FIONaklR, WorkNaklR, PlaceCreation, Path2QRCode:string;
    PrintingMode,InsertHistoryDoc,FirmNo,NaklRKassaSenderNo,InternetShopNo,PrintStamp,PrintQRcode :integer;
    NaklRKassaReceiverName: string;
    Buh: byte;
//    RetNaklNo:integer;
    Equipment: boolean;
    BaseId: integer ;

  {  NaklNo:integer;
    Base:string;
    preview: boolean;
    PrintUserName:string;
    PrintUserNo: integer;
    PathFr3: string;
    Blank:boolean;
    PrintReturnTara:boolean;
    FirstPage:boolean;
    Lastpage:boolean;  }

  public
    { Public declarations }
  end;

var
  fmPrintDoc: TfmPrintDoc;
  procedure PrintNaklRGlobal_FR (NaklNo:integer; Base:string; Preview: boolean; PrintUserName:string; PrintUserNo: integer; PathFr3: string; Blank:boolean; PrintReturnTara:boolean; FirstPage:boolean; Lastpage:boolean;pEquipment: boolean );
  procedure PrintNaklRGlobal_DOS(NaklNo:integer; Base:string; PrintUserName:string; PrintUserNo: integer; Osnovanie,Transport:string;Preview,Pusto:boolean);
  procedure ShowPreparedReport;

implementation
uses GetSpravka2, Utils, Math, dataPrint,PrintTTN0;

{$R *.dfm}
procedure   PrintNaklRGlobal_FR(NaklNo:integer; Base:string; Preview: boolean; PrintUserName:string; PrintUserNo: integer; PathFr3: string; Blank:boolean; PrintReturnTara:boolean; FirstPage:boolean; Lastpage:boolean;pEquipment: boolean);
var lReturnPrint : Boolean;
    FileFr3: string;
begin
 Screen.Cursor:=crHourGlass;
 fmPrintDoc:=TfmPrintDoc.Create(Application);
 if preview
   then  fmGetSpravka2:=TfmGetSpravka2.Create(Application)
 else
   fmGetSpravka2:=nil;

 try
 with fmPrintDoc do
  begin
   Equipment:= pEquipment;
   GetSetupParam(Base,PathFr3);
   QueryOperation(Base,preview,PrintUserName,PrintUserNo,NaklNo,Blank );

  //----------------------------------------------------------------------------
   dmPrint.frxDBNaklR.DataSet := quNaklR;
   if Equipment then
    dmPrint.frxDBRashod.DataSet := quRashod3
   else
    dmPrint.frxDBRashod.DataSet := quRashod;

   dmPrint.frxDBRashodTara.DataSet := quRashodTara;
   dmPrint.frDBTaraPak.DataSet := quTaraPak;

   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['DateNakl']:= quNaklRDateNakl.AsVariant;

   dmPrint.frxReport1.Script.Variables['FirmName']:= quSelfPostNameLong.AsString;
   if Empty then dmPrint.frxReport1.Script.Variables['FirmName']:='';

   if (Buh <> 3) then
    dmPrint.frxReport1.Script.Variables['FirmData']:= quSelfPostAddress.AsString+', код за ЄДРПОУ '+quSelfPostOKPO.AsString
   else
    dmPrint.frxReport1.Script.Variables['FirmData']:= quSelfPostAddress.AsString;
   if Empty then dmPrint.frxReport1.Script.Variables['FirmData']:='';

   dmPrint.frxReport1.Script.Variables['LicenseNo']:= 'Ліцензія '+ quSelfPostLicenseNo.AsString;
   if Empty then dmPrint.frxReport1.Script.Variables['LicenseNo']:='';

   dmPrint.frxReport1.Script.Variables['Spravka1']:= 'Підстава: '+Spravka1;
   if Empty then dmPrint.frxReport1.Script.Variables['Spravka1']:='';
   if (Buh=3) and (PrintingMode=2) then dmPrint.frxReport1.Script.Variables['Spravka1']:='';

   dmPrint.frxReport1.Script.Variables['Spravka2']:= 'Транспорт: '+Spravka2;
   if Empty then dmPrint.frxReport1.Script.Variables['Spravka2']:='';

   dmPrint.frxReport1.Script.Variables['От кого:']:= 'Від кого:';
   if Empty then dmPrint.frxReport1.Script.Variables['От кого:']:='';

   dmPrint.frxReport1.Script.Variables['NaklNomDate']:= 'Видаткова накладна № '+quNaklRNom.AsString+' від '+ quNaklRDateNakl.AsString;
   if Empty then dmPrint.frxReport1.Script.Variables['NaklNomDate']:='№ '+quNaklRNom.AsString+' від '+quNaklRDateNakl.AsString;

   dmPrint.frxReport1.Script.Variables['NameBank']:= '*';
   if Buh=2 then dmPrint.frxReport1.Script.Variables['NameBank']:='';

   dmPrint.frxReport1.Script.Variables['SummaReal']:= '';
   dmPrint.frxReport1.Script.Variables['NamePriceWithNDS']:= NamePriceWithNDS;
   dmPrint.frxReport1.Script.Variables['Summa']:=RoundTo(SummaNakl +0.00000001,-2)+SummaTara ;

  { if quNaklRSummaBreak.AsFloat>0 then
    dmPrint.frxReport1.Script.Variables['SummaBreak']:= format('Сума боя %.2f',[quNaklRSummaBreak.AsFloat])
   else   }
    dmPrint.frxReport1.Script.Variables['SummaBreak']:='';

   if SummaTara>0 then
    dmPrint.frxReport1.Script.Variables['SummaTara']:= format('Зворотня тара: %.2n',[SummaTara])
   else
    dmPrint.frxReport1.Script.Variables['SummaTara']:='';

   dmPrint.frxReport1.Script.Variables['SummaWithOutNDS']:= RoundTo(SummaNakl+0.00000001,-2)-RoundTo(SummaNDS,-2);
   dmPrint.frxReport1.Script.Variables['NDS']:=RoundTo(SummaNDS,-2);
   dmPrint.frxReport1.Script.Variables['SummaString']:=IntToStringUkr(Trunc(RoundTo(SummaNakl +0.00000001,-2)+SummaTara))+format('грн. %.2d коп',[Round(Frac(RoundTo(SummaNakl+0.00000001,-2)+SummaTara)*100)]);
   dmPrint.frxReport1.Script.Variables['KolString']:=format('%.2n (%s)',[Kol,IntToStringUkr(Trunc(Kol))]);

   if (buh <> 3) then
    dmPrint.frxReport1.Script.Variables['Отпустил']:='Відпустив '
   else
    dmPrint.frxReport1.Script.Variables['Отпустил']:='Відпустив____________________';
   if Empty then dmPrint.frxReport1.Script.Variables['Отпустил']:='';

   dmPrint.frxReport1.Script.Variables['Должность']:=WorkNaklR;
   if (Empty) or (Buh=3)  then dmPrint.frxReport1.Script.Variables['Должность']:='';

   dmPrint.frxReport1.Script.Variables['ФИО2']:='_________________'+FIONaklR;
   if (Empty) or (Buh=3) then dmPrint.frxReport1.Script.Variables['ФИО2']:='';

   dmPrint.frxReport1.Script.Variables['Получил']:='Отримав____________________';;
   if Empty then dmPrint.frxReport1.Script.Variables['Получил']:='';

   dmPrint.frxReport1.Script.Variables['фио']:='/П.І.Б/';
   if Empty then dmPrint.frxReport1.Script.Variables['фио']:='';

   dmPrint.frxReport1.Script.Variables['АктБоя']:='Акт бою додається';
   if Empty then dmPrint.frxReport1.Script.Variables['АктБоя']:='';

   dmPrint.frxReport1.Script.Variables['Pr']:='Претензій по кількості  і якості немає';
   if Empty then dmPrint.frxReport1.Script.Variables['Pr']:='';

   if PrintAkziz then dmPrint.frxReport1.Script.Variables['Akciz']:= 'Акцизний збір сплачено виробником'
   else dmPrint.frxReport1.Script.Variables['Akciz']:='';

   if ((buh = 3) and Empty) then dmPrint.frxReport1.Script.Variables['Служба']:= quNaklRServiceName.AsString
   else dmPrint.frxReport1.Script.Variables['Служба']:= '';

   dmPrint.frxReport1.Script.Variables['НомерНалоговой']:=quNaklRNalogNom.AsString;
   if (Buh=3) then dmPrint.frxReport1.Script.Variables['НомерНалоговой']:='';
   dmPrint.frxReport1.Script.Variables['МестоСоставления']:=PlaceCreation;

   dmPrint.frxReport1.Script.Variables['BC']:= '20'+ Format('%.3d',[BaseId])+'02'+Format('%.9d',[quNaklRNaklNo.AsInteger]);
   if Empty then dmPrint.frxReport1.Script.Variables['BC']:='';

   dmPrint.frxReport1.Script.Variables['PathStamp']:= PathFR3;
   dmPrint.frxReport1.Script.Variables['PrintStamp']:= PrintStamp;
   if Empty then dmPrint.frxReport1.Script.Variables['PrintStamp']:= 0;

   dmPrint.frxReport1.Script.Variables['PathQRcode']:= PathFR3+Path2QRCode;
//   ShowMessage(IntToStr(PrintQRcode));
   dmPrint.frxReport1.Script.Variables['PrintQRcode']:= PrintQRcode;
   if Empty then dmPrint.frxReport1.Script.Variables['PrintQRcode']:= 0;

  //----------------------------------------------------------------------------
   lReturnPrint := PrintReturnTara and ((not quRashodTara.IsEmpty) or (quNaklRSummaSaleTara.AsFloat > 0));

   if (Buh <> 3) then
    begin
    if Equipment then FileFr3:= 'RashNaklEquipment0.fr3' else FileFr3:= 'RashNakl0.fr3';
    dmPrint.frxReport1.LoadFromFile(PathFR3+FileFr3);
    dmPrint.frxReport1.PrepareReport(FirstPage);
     if not quRashodTara.IsEmpty then
      begin
       dmPrint.frxReport1.LoadFromFile(PathFR3+'RashNakl1.fr3');
       dmPrint.frxReport1.PrepareReport(false);
      end;
     if Equipment then FileFr3:= 'RashNaklEquipment3.fr3' else FileFr3:= 'RashNakl3.fr3';
     dmPrint.frxReport1.LoadFromFile(PathFR3+FileFr3);
     dmPrint.frxReport1.PrepareReport(false);
    end;

   if (Buh = 3) then Begin
    if (PrintingMode = 0) or ((PrintingMode=3) and (PrintAkziz or IsTaraForAlc)) then
     FileFr3:='RashNakl0.fr3'
    else
     FileFr3:='RashNaklKassa0.fr3' ;

    if Equipment then FileFr3:= 'RashNaklEquipment0.fr3' ;

    dmPrint.frxReport1.LoadFromFile(PathFR3+FileFr3) ;
    dmPrint.frxReport1.PrepareReport(FirstPage);
    if not quRashodTara.IsEmpty then
     Begin
      dmPrint.frxReport1.LoadFromFile(PathFR3+'RashNakl1.fr3');
      dmPrint.frxReport1.PrepareReport(False);
     end;

    if (PrintingMode = 0) or ((PrintingMode=3) and (PrintAkziz or IsTaraForAlc) ) then
     FileFr3:='RashNakl3.fr3'
    else
     FileFr3:='RashNaklKassa3.fr3';

    if Equipment then FileFr3:= 'RashNaklEquipment3.fr3' ;

    dmPrint.frxReport1.LoadFromFile(PathFR3+FileFr3);
    dmPrint.frxReport1.PrepareReport(False);
   end;

   if {(lReturnPrint) and }(not quTaraPak.IsEmpty) and PrintReturnTara then
    begin
     dmPrint.frxReport1.LoadFromFile(PathFR3+'RashNaklTaraRet0.fr3');
     dmPrint.frxReport1.PrepareReport(false);
    end;  


   if (FirstPage and LastPage) then  // ------- печать одной накладаной  -----
    begin
     dmPrint.frxReport1.ShowPreparedReport;
     dmPrint.frxReport1.Clear;
 //    if lReturnPrint then PrintNaklTaraReturn_Global(NaklNo, Base, true,true, PathFr3, NaklRKassaReceiverName);
     Screen.Cursor:=crDefault;
    end;

 // --------- групповая печать --------------
 // вар.1 последняя страница
   if ((not FirstPage) and LastPage) then
  //   if lReturnPrint then
  //    PrintNaklTaraReturn_Global(NaklNo, Base, false,true, PathFr3, NaklRKassaReceiverName)
  //   else
      dmPrint.frxReport1.ShowPreparedReport;

// вар.2 не последняя страница
  // if (not LastPage) then
  //   if lReturnPrint then
  //     PrintNaklTaraReturn_Global(NaklNo, Base, false,false, PathFr3, NaklRKassaReceiverName);

  end;
 finally
 Screen.Cursor:=crDefault;
 fmPrintDoc.quSetup.Close;
 fmPrintDoc.quNaklR.Close;
 fmPrintDoc.quSelfPost.Close;
 fmPrintDoc.quPostContracts.Close;
 fmPrintDoc.quRashod.Close;
 fmPrintDoc.quRashod3.Close;
 fmPrintDoc.quRashodTara.Close;
 fmPrintDoc.quIsTaraForAlc.Close;
 fmPrintDoc.quIsAlcohol.Close;
 if assigned(fmGetSpravka2)
    then fmGetSpravka2.Free;
 fmPrintDoc.Free;
 end;

end;

procedure ShowPreparedReport;
begin
  dmPrint.frxReport1.ShowPreparedReport;
end;

procedure TfmPrintDoc.PrintNaklTaraReturn_Global(NaklNoTara:integer; DataBaseName:string; FirstPageTara:boolean;LastPageTara: boolean; PathFr3: string; NaklRKassaReceiverName: string );
begin
 try
 quIsAlcohol.MacroByName('DataBaseName').AsString := DataBaseName;
 quIsAlcohol.ParamByName('NaklNo').AsInteger:=NaklNoTara;
 quIsAlcohol.Open;
 PrintAkziz:= quIsAlcohol.FieldByName('IsAlcohol').AsBoolean;
 quIsAlcohol.Close;

 quIsTaraForAlc.MacroByName('DataBaseName').AsString := DataBaseName;
 quIsTaraForAlc.ParamByName('NaklNo').AsInteger:=NaklNoTara;
 quIsTaraForAlc.Open;
 if quIsTaraForAlc.RecordCount > 0 Then IsTaraForAlc:=true else IsTaraForAlc:=false;
 quIsTaraForAlc.Close;

 if (PrintingMode <> 2)   then NaklRKassaReceiverName:= '';
 quNaklRTara.MacroByName('DataBaseName').AsString := DataBaseName;
 quNaklRTara.ParamByName('NaklNo').AsInteger:=NaklNoTara;
 quNaklRTara.ParamByName('ReceiverName').AsString:=NaklRKassaReceiverName;
 quNaklRTara.Open;
 Buh:= quNaklRTara.FieldByName('Buh').AsInteger;

 quTaraPak.MacroByName('DataBaseName').AsString := DataBaseName;
 quTaraPak.ParamByName('NaklNo').AsInteger:=NaklNoTara;
 quTaraPak.Open;
 ChDir(ExtractFilePath(ParamStr(0)));
 if not quTaraPak.IsEmpty then
   begin
    dmPrint.frDBTaraPak.DataSet := quTaraPak;
    dmPrint.frxDBNaklRTara.DataSet := quNaklRTara;
    dmPrint.frxReport1.Variables.Clear;

    quSelfPost.Close;
    quSelfPost.MacroByName('DataBaseName').AsString := DataBaseName;
    if (PrintingMode = 0) or (Buh <> 3) or ((PrintingMode=3) and (PrintAkziz or IsTaraForAlc)) then
      quSelfPost.ParamByName('PostNo').AsInteger:=FirmNo
     else
      quSelfPost.ParamByName('PostNo').AsInteger:=NaklRKassaSenderNo;
    quSelfPost.Open;
    dmPrint.frxReport1.Script.Variables['FirmName']:= quSelfPostNameLong.AsString;

    dmPrint.frxReport1.LoadFromFile(PathFR3+'RashNaklTara3.fr3');
    dmPrint.frxReport1.PrepareReport(FirstPageTara);
    if LastPageTara then dmPrint.frxReport1.ShowPreparedReport;
   end;

 // при пакетной печати (not FirstPageTara), если последняя страница и quTaraPak.IsEmpty, выводим на экран подготовленный отчет
 if LastPageTara and (not FirstPageTara) and quTaraPak.IsEmpty then dmPrint.frxReport1.ShowPreparedReport;
 // --------

 finally
 quTaraPak.Close;
 quNaklRTara.Close;
 quSelfPost.Close;
 end;
end;


procedure TfmPrintDoc.GetSetupParam(BaseSetup,PathFr3:string);
begin
   quSetup.Close;
   quSetup.MacroByName('DataBaseName').AsString := BaseSetup;
   quSetup.Open;
   quSetup.First;
   PrintQRcode:=0;
   Path2QRCode:='';
   while (not quSetup.Eof) do begin
    if (quSetup.FieldByName('SetupName').AsString = 'PlaceCreation')         then PlaceCreation     := quSetup.FieldByName('ValueStr').AsString;
    if (quSetup.FieldByName('SetupName').AsString = 'FIONaklR')              then FIONaklR          := quSetup.FieldByName('ValueStr').AsString;
    if (quSetup.FieldByName('SetupName').AsString = 'WorkNaklR')             then WorkNaklR         := quSetup.FieldByName('ValueStr').AsString;
    if (quSetup.FieldByName('SetupName').AsString = 'InsertHistoryDocPrint') then InsertHistoryDoc  := quSetup.FieldByName('ValueInt').AsInteger;
    if (quSetup.FieldByName('SetupName').AsString = 'PrintNaklRKASSA')       then PrintingMode      := quSetup.FieldByName('ValueInt').AsInteger;
    if (quSetup.FieldByName('SetupName').AsString = 'NaklRKassaSender')      then NaklRKassaSenderNo:= quSetup.FieldByName('ValueInt').AsInteger;
    if (quSetup.FieldByName('SetupName').AsString = 'NaklRKassaReceiver')    then NaklRKassaReceiverName:= quSetup.FieldByName('ValueStr').AsString;
    if (quSetup.FieldByName('SetupName').AsString = 'FirmNo')                then FirmNo            := quSetup.FieldByName('ValueInt').AsInteger;
    if (quSetup.FieldByName('SetupName').AsString = 'BaseID')                then BaseId            := quSetup.FieldByName('ValueInt').AsInteger;
    if (quSetup.FieldByName('SetupName').AsString = 'InternetShopNo')        then InternetShopNo    := quSetup.FieldByName('ValueInt').AsInteger;
    if (quSetup.FieldByName('SetupName').AsString = 'PrintStamp')            then PrintStamp        := quSetup.FieldByName('ValueInt').AsInteger;
    if (quSetup.FieldByName('SetupName').AsString = 'PrintQRcode')           then begin PrintQRcode := quSetup.FieldByName('ValueInt').AsInteger; Path2QRCode := quSetup.FieldByName('ValueStr').AsString; end;

    quSetup.Next;
   end;

   if (InsertHistoryDoc = -1) then InsertHistoryDoc:=1;
   if (PrintingMode = -1)     then PrintingMode:=0;
   if (FirmNo = -1)           then FirmNo:=1;
   if (InternetShopNo = -1)   then InternetShopNo:=0;
   if (PrintStamp = -1)       then PrintStamp :=0;
   if (PrintQRcode = -1) or (Path2QRCode = '')  or ( not (FileExists(PathFr3+Path2QRCode))) then PrintQRcode :=0;

   if (PrintingMode = 1) or (PrintingMode = 2) or (PrintingMode = 3) then
    if  NaklRKassaSenderNo =-1 then NaklRKassaSenderNo := FirmNo;

   if (PrintingMode = 2)  then
    if  NaklRKassaReceiverName = '' then NaklRKassaReceiverName:= 'Конечный потребитель';

   quSetup.Close;

end;

procedure TfmPrintDoc.QueryOperation(Base:string; preview: boolean; PrintUserName:string; PrintUserNo: integer;NaklNo:integer;Blank:boolean);
begin
   quWork.SQL.Clear;
   quWork.SQL.Add('update '+Base+'.dbo.NaklR set Closed=1 where NaklNo=:NaklNo and Closed=0');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;

   if InsertHistoryDoc=1 then  begin
     quWork.SQL.Clear;
     quWork.SQL.Add('insert into '+Base+'.dbo.HistoryDoc '+
                    ' (TipDoc,DocNo,Spravka,UserNo, TipChange) '+
                    'values '+
                    ' (2,:NaklNo,''Печать накладной ''+:UserName,:UserNo,12)');
     quWork.ParamByName('NaklNo').AsInteger := NaklNo;
     if (PrintUserName = '') then
      begin
       quWork.ParamByName('UserNo').AsInteger := PrintUserNo;
       quWork.ParamByName('UserName').AsString := '';
      end
     else
      begin
       quWork.ParamByName('UserNo').AsInteger := -1;
       quWork.ParamByName('UserName').AsString := PrintUserName;
      end;
     quWork.ExecSQL;
   end;

   //---------------------------------------------------------------------
   if PrintQRcode > 0 then
    begin
     quDoPrintQRcode.MacroByName('DataBaseName').AsString := Base;
     quDoPrintQRcode.ParamByName('NaklNo').AsInteger:=NaklNo;
     quDoPrintQRcode.Open;
     if quDoPrintQRcode.RecordCount = 0 then
      PrintQRcode:=0;
     quDoPrintQRcode.Close;
    end;

   quIsAlcohol.MacroByName('DataBaseName').AsString := Base;
   quIsAlcohol.ParamByName('NaklNo').AsInteger:=NaklNo;
   quIsAlcohol.Open;
   PrintAkziz:= quIsAlcohol.FieldByName('IsAlcohol').AsBoolean;
   quIsAlcohol.Close;

   quIsTaraForAlc.MacroByName('DataBaseName').AsString := Base;
   quIsTaraForAlc.ParamByName('NaklNo').AsInteger:=NaklNo;
   quIsTaraForAlc.Open;
   if quIsTaraForAlc.RecordCount > 0 Then IsTaraForAlc:=true else IsTaraForAlc:=false;
   quIsTaraForAlc.Close;

//   if (PrintingMode <> 2)   then NaklRKassaReceiverName:= '';
   quNaklR.MacroByName('DataBaseName').AsString := Base;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.ParamByName('ReceiverName').AsString:=NaklRKassaReceiverName;
   quNaklR.ParamByName('InternetShopNo').AsInteger:=InternetShopNo;
   quNaklR.ParamByName('PrintingMode').AsInteger:=PrintingMode;
   quNaklR.Open;
   Buh:= quNaklR.FieldByName('Buh').AsInteger;

   quSelfPost.Close;
   quSelfPost.MacroByName('DataBaseName').AsString := Base;
   if (PrintingMode = 0) or (Buh <> 3) or ((PrintingMode=3) and (PrintAkziz or IsTaraForAlc)) then
     quSelfPost.ParamByName('PostNo').AsInteger:=FirmNo
    else
     quSelfPost.ParamByName('PostNo').AsInteger:=NaklRKassaSenderNo;

   if (quNaklR.FieldByName('PostNo').AsInteger = InternetShopNo)  then // покупатель - интернет магазин
    {if (Buh=3) then
     quSelfPost.ParamByName('PostNo').AsInteger:=NaklRKassaSenderNo
    else  }
     quSelfPost.ParamByName('PostNo').AsInteger:=InternetShopNo;

   quSelfPost.Open;

   quPostContracts.MacroByName('DataBaseName').AsString := Base;
   quPostContracts.Close;
   quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
   quPostContracts.Open;

 //  ShowMessage(quPostContracts.FieldByName('NomContract').asString);

   if preview then
    begin
     fmGetSpravka2.cbxDogovor.Items.Clear;
       while not quPostContracts.Eof do
         begin
         fmGetSpravka2.cbxDogovor.Items.Add(Format('%s № %s от %s',
                                [quPostContractsNameContract.AsString,
                                 quPostContractsNomContract.AsString,
                                 quPostContractsDateContract.AsString]));
            quPostContracts.Next;
         end;
      if fmGetSpravka2.cbxDogovor.Items.Count > 0 then fmGetSpravka2.cbxDogovor.Text := fmGetSpravka2.cbxDogovor.Items[0];
//     fmGetSpravka2.ShowModal;

     if fmGetSpravka2.ShowModal=mrOk then begin
       Spravka1:=fmGetSpravka2.cbxDogovor.Text;
       Spravka2:=fmGetSpravka2.edTransport.Text;
     end;
     Empty:=fmGetSpravka2.cbTitle.Checked;
     PrintReturnTara:=fmGetSpravka2.cbReturnTara.Checked;
    end
   else
    begin
     PrintReturnTara:=true;
     if Buh <> 3 then begin
      quPostContracts.First;
      Spravka1:=Format('%s № %s от %s',[quPostContractsNameContract.AsString,quPostContractsNomContract.AsString,quPostContractsDateContract.AsString]);
     end
      else Empty:=Blank;
    end;

//   PrintAkziz:=False;
   SummaNDS:=0;
   SummaNakl:=0;
   SummaTara:=0;

   if not Equipment then begin
    quRashod.MacroByName('DataBaseName').AsString := Base;
    quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
    quRashod.Open;
    quRashod.First;
    while not quRashod.Eof do
     begin
//      if (quRashodPrintAkziz.AsInteger=1) then
//       PrintAkziz:=True;
      Kol:=Kol+quRashodKol.AsFloat;
      SummaNDS:=SummaNDS+(quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat));
      SummaNakl:=SummaNakl+quRashodKol.AsFloat*quRashodPriceOut.AsFloat;
      quRashod.Next;
     end;
   end;

   if Equipment then begin
    quRashod3.MacroByName('DataBaseName').AsString := Base;
    quRashod3.ParamByName('NaklNo').AsInteger:=NaklNo;
    quRashod3.Open;
    quRashod3.First;
    while not quRashod3.Eof do
     begin
      Kol:=Kol+quRashod3Kol.AsFloat;
      SummaNDS:=SummaNDS+(quRashod3Kol.AsFloat*(quRashod3PriceOut.AsFloat-quRashod3PriceWithOutNDS.AsFloat));
      SummaNakl:=SummaNakl+quRashod3Kol.AsFloat*quRashod3PriceOut.AsFloat;
      quRashod3.Next;
     end;
   end;
   quRashodTara.MacroByName('DataBaseName').AsString := Base;
   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   NamePriceWithNDS:='Ціна без ПДВ';
   quRashodTara.ParamByName('PercentNDS').AsFloat:=0;

   quRashodTara.Open;
   quRashodTara.First;
   while not quRashodTara.Eof do
    begin
     SummaTara:=SummaTara+quRashodTaraKol.AsFloat*quRashodTaraPrice.AsFloat;
     Kol:=Kol+quRashodTaraKol.AsFloat;
     quRashodTara.Next;
    end;

   quTaraPak.Close;
   quTaraPak.MacroByName('DataBaseName').AsString := Base;
   quTaraPak.ParamByName('NaklNo').AsInteger:=NaklNo;
   quTaraPak.Open;

end;

procedure PrintNaklRGlobal_DOS(NaklNo:integer;Base:string;PrintUserName:string; PrintUserNo: integer;Osnovanie,Transport:string;Preview,Pusto:boolean);
begin
 fmPrintDoc:=TfmPrintDoc.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);

 try

 with fmPrintDoc do
  begin
   GetSetupParam(Base,'');
   QueryOperation(Base,false,PrintUserName,PrintUserNo,NaklNo,Pusto );

 {  RetNaklNo := NaklNo;
   quTaraPak.MacroByName('DataBaseName').AsString := Base;
   quTaraPak.ParamByName('NaklNo').AsInteger:=RetNaklNo;
   quTaraPak.Open;     }

   ZRComposite1.Title:='Вид. нак. '+quNaklRNameLong.AsString;
   if Osnovanie = '' then
    Osnovanie:=Spravka1;
   ZRLabel18.Caption:=Osnovanie;
   ZRLabel6.Caption:=Transport;


   ZRLabel179.Caption:=Osnovanie;
   ZRLabel172.Caption:=Transport;


   Screen.Cursor:=crHourGlass;
   if not PrintAkziz then
    begin
     ZRLabelAkziz.Caption:='';
     ZRLabelAkziz2.Caption:='';
    end;

  {---- метки ZReport1 -----------}
   ZRLabel2.Enabled:=not Pusto;
   ZRLabel1.Enabled:=not Pusto;
   ZRLabel56.Enabled:=not Pusto;
  // ZRLabel16.Enabled:=not Pusto;  //дата накладной
   ZRLabel3.Enabled:=not Pusto;
   ZRLabel156.Enabled:=not Pusto;
   ZRLabel158.Enabled:=not Pusto;
   ZRLabel175.Enabled:=not Pusto;
   ZRLabel4.Enabled:=not Pusto;
   ZRLabel17.Enabled:=not Pusto;
   ZRLabel5.Enabled:=not Pusto;
   ZRLabel6.Enabled:= not Pusto;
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
  // ZRLabel206.Enabled:=not Pusto;    //дата накладной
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


  {---- метки ZReport7 -----------}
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
 //  ZRLabel177.Enabled:=not Pusto;  //дата накладной

   {-------------------------------}


   ZRLabel36.Caption:=quSelfPostNameLong.AsString+' є платником податку на прибуток за ставкою 25%';
   ZRLabel182.Caption := ZRLabel36.Caption;
   if quNaklRSummaBreak.AsFloat>0 then
    ZRLabel37.Caption:=format('Сума бою %.2f',[quNaklRSummaBreak.AsFloat])
   else
    ZRLabel37.Caption:='';

   if (quNaklRSummaTara.AsCurrency>0) and ((not quRashodTara.IsEmpty)){ or
      (quNaklRTipTara.AsInteger<>3) or (quNaklRBuh.AsInteger=3)) } then
       begin
        ZRLabel40.Caption:=format('Зворотня тара %.2f',[SummaTara]{[quNaklRSummaTara.AsFloat]});
       end
   else
    ZRLabel40.Caption:='';
//------------------------------------------------------------------------------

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
 fmPrintDoc.quSetup.Close;
 fmPrintDoc.quNaklR.Close;
 fmPrintDoc.quSelfPost.Close;
 fmPrintDoc.quPostContracts.Close;
 fmPrintDoc.quRashod.Close;
 fmPrintDoc.quRashod3.Close;
 fmPrintDoc.quRashodTara.Close;
 fmGetSpravka2.Free;
 fmPrintDoc.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmPrintDoc.quRashodCalcFields(DataSet: TDataSet);
begin
 quRashodSummaWithOutNDS.AsFloat:=quRashodPriceWithOutNDS.AsFloat*quRashodKol.AsFloat;
 quRashodSummaWithNDS.AsFloat   :=quRashodPriceOut.AsFloat*quRashodKol.AsFloat;
end;

procedure TfmPrintDoc.zrvAllSummaWithOutNDSGetValue(
  Sender: TZRVariable; var Value: Variant);
begin
 Value:=RoundTo(SummaNakl+0.00000001,-2)-RoundTo(SummaNDS,-2);
end;

procedure TfmPrintDoc.zrvSummaStringGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
// Value:=IntToString(Trunc(SummaNakl))+format('грн. %.2d коп',[Round(Frac(RoundTo(SummaNakl+0.00000001,-2))*100)]);
   Value:=IntToStringUkr(Trunc(RoundTo(SummaNakl+0.00000001,-2)+SummaTara))+format('грн. %.2d коп',[Round(Frac(RoundTo(SummaNakl+0.00000001,-2)+SummaTara)*100)]);
end;

procedure TfmPrintDoc.zrvKolStringGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=format('%.2n (%s)',[Kol,IntToStringUkr(Trunc(Kol))]);
end;

procedure TfmPrintDoc.zrvSummaNaklGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=RoundTo(SummaNakl+0.00000001,-2) + SummaTara;
end;

procedure TfmPrintDoc.ZRComposite1AddReports(Sender: TObject);
begin
 if ((PrintingMode <> 0) and (PrintingMode <> 3) and (buh = 3)) or ((PrintingMode=3) and (buh =3) and (not(PrintAkziz or IsTaraForAlc))) then
  ZRComposite1.Reports.Add(ZReport8)
 else
  if not quRashod.IsEmpty then ZRComposite1.Reports.Add(ZReport1)
                          else ZRComposite1.Reports.Add(ZReport7);
 ZRComposite1.Reports.Add(ZReport2);
 if (PrintingMode <> 0) and (PrintingMode <> 3) and (buh = 3) or ((PrintingMode=3) and (buh =3)  and  (not(PrintAkziz or IsTaraForAlc))) then
  ZRComposite1.Reports.Add(ZReport9)
 else
  ZRComposite1.Reports.Add(ZReport4);
 if (not quTaraPak.IsEmpty) then ZRComposite1.Reports.Add(ZReport5);

end;

procedure TfmPrintDoc.zrvAllSummaNDSGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=RoundTo(SummaNDS,-2);
end;

procedure TfmPrintDoc.zrvNameBuhGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 case quNaklRBuh.AsInteger of
  1:Value:='*';
  2:Value:='';
  3:Value:='**';
 end
end;

procedure TfmPrintDoc.zrvRealSummaGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:='Код № '+format('%d/%.2d',[Trunc(quNaklRSumma.AsFloat),
                                   Round(Frac(quNaklRSumma.AsFloat)*100)]);
end;

procedure TfmPrintDoc.zrvSummaWihoutNDSGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=quRashodTaraKol.AsCurrency*quRashodTaraPriceWithOutNDS.AsCurrency;
end;


procedure TfmPrintDoc.zrSummaNaklGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=SummaNakl;
end;

procedure TfmPrintDoc.zrAllSummaWithOutNDSGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=SummaNakl;
end;

procedure TfmPrintDoc.zrAllSummaNDSGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=0;
end;

procedure TfmPrintDoc.zrvFIOGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 if not Empty then
  Value:= 'Відпустив '+WorkNaklR+' _____________________ '+FIONaklR
 else
  Value:= 'Відпустив  _____________________ ';
end;

procedure TfmPrintDoc.zrvPlaceCreationGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:= 'Місце складання: '+PlaceCreation;
end;

procedure TfmPrintDoc.zrvSelfDataGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:= quSelfPostAddress.AsString+', код по ЄГРПОУ '+quSelfPostOKPO.AsString;
end;


end.
