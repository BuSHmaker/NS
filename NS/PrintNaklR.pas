unit PrintNaklR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxClass, frxDBSet, Db, DBTables, StdCtrls,RxMemDS ;

type
  TfmPrintNaklR = class(TForm)
    frxDBRashod: TfrxDBDataset;
    quRashod: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodVidName: TStringField;
    dsRashod: TDataSource;
    quRashodTara: TQuery;
    dsRashodTara: TDataSource;
    quRashodTaraNameTara: TStringField;
    frxDBRashodTara: TfrxDBDataset;
    quRashodTovarNo: TSmallintField;
    quSelfPost: TQuery;
    quSelfPostNameLong: TStringField;
    quSelfPostLicenseNo: TStringField;
    quNaklR: TQuery;
    quNaklRNom: TIntegerField;
    quNaklRNameLong: TStringField;
    quNaklRBuh: TSmallintField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quNaklRSumma: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRSummaBreak: TBCDField;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRServiceName: TStringField;
    quRashodPriceWithOutNDS: TFloatField;
    quNaklR2: TQuery;
    quRashod2: TQuery;
    dsRashod2: TDataSource;
    quRashod2RasNo: TSmallintField;
    quRashod2TovarNo: TSmallintField;
    quRashod2Kol: TBCDField;
    quRashod2PriceOut: TBCDField;
    quRashod2PriceOutFirst: TBCDField;
    quRashod2NameTovar: TStringField;
    quRashod2EdIzm: TStringField;
    quRashod2VidName: TStringField;
    frxDBRashod2: TfrxDBDataset;
    quRashod2SurPrice: TBCDField;
    quWork: TQuery;
    quNaklR2SummaDo: TBCDField;
    quNaklR2SummaPosle: TBCDField;
    quNaklRNaklNo: TIntegerField;
    quRashod2KolBreak: TBCDField;
    quNaklROKPO: TStringField;
    quRashod2TovarTip: TSmallintField;
    quRashodTaraPriceWithOutNDS: TFloatField;
    quRashodTaraTaraNo: TSmallintField;
    quRashodPrintAkziz: TSmallintField;
    quNaklR3: TQuery;
    quNaklR3NameLong: TStringField;
    quNaklR3DateNakl: TDateTimeField;
    quPostContracts: TQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    quRashodSertificat: TStringField;
    quNaklRAddress: TStringField;
    quRashodTip: TIntegerField;
    quSelfPostOKPO: TStringField;
    quSelfPostPhone: TStringField;
    quSelfPostRS: TStringField;
    quSelfPostNameBank: TStringField;
    quSelfPostAddress: TStringField;
    quNaklRPhone: TStringField;
    quNaklRNameBank: TStringField;
    quNaklRRS: TStringField;
    quNaklRMFO: TStringField;
    quSelfPostMFO: TStringField;
    quNaklRSummaRetTara: TBCDField;
    quNaklRSummaSaleTara: TBCDField;
    frxDBNaklR3: TfrxDBDataset;
    frxDBSelfPost: TfrxDBDataset;
    frxDBNaklR: TfrxDBDataset;
    quRashodTaraEdIzm: TStringField;
    quSchet: TQuery;
    quSchetKol: TBCDField;
    quSchetPriceOut: TBCDField;
    quSchetNameTovar: TStringField;
    quSchetEdIzm: TStringField;
    quMSchet: TQuery;
    quMSchetNaklNo: TIntegerField;
    quMSchetNom: TIntegerField;
    quMSchetPostNo: TSmallintField;
    quMSchetName: TStringField;
    quMSchetDateNakl: TDateTimeField;
    quMSchetSumma: TBCDField;
    quMSchetSummaTara: TBCDField;
    quMSchetSummaAll: TBCDField;
    quMSchetSummaSaleTara: TBCDField;
    quPost: TQuery;
    frxDBPost: TfrxDBDataset;
    frxDBSchet: TfrxDBDataset;
    frxDBMSchet: TfrxDBDataset;
    quPostPostNo: TSmallintField;
    quPostName: TStringField;
    quPostNameLong: TStringField;
    quPostNoSvidNDS: TStringField;
    quPostCodeNDS: TStringField;
    quPostAddress: TStringField;
    quPostAddressFact: TStringField;
    quPostPhone: TStringField;
    quPostRS: TStringField;
    quPostMFO: TStringField;
    quPostNameBank: TStringField;
    quPostAddressBank: TStringField;
    quPostOKPO: TStringField;
    quPostSotrud: TBooleanField;
    quPostDogovorName: TStringField;
    quPostDogovorNo: TStringField;
    quPostDateDogovor: TDateTimeField;
    quPostDopNo: TStringField;
    quPostDateDop: TDateTimeField;
    quPostLicenseNo: TStringField;
    quPostLicenseDate: TDateTimeField;
    quPostLicenseVidNo: TSmallintField;
    quPostLicenseEndDate: TDateTimeField;
    quPostSaldo: TBooleanField;
    quPostNotShowMonopol: TBooleanField;
    quPostArhiv: TBooleanField;
    quPostTipPost: TSmallintField;
    quPostNotCountDolg: TBooleanField;
    quPostTobacoLicenseNo: TStringField;
    quPostTobacoLicenseDate: TDateTimeField;
    quPostTobacoLicenseVidNo: TSmallintField;
    quPostTobacoLicenseEndDate: TDateTimeField;
    quPostNotPlatNDS: TBooleanField;
    quPostCategorNo: TSmallintField;
    quPostPointNo: TSmallintField;
    quPostWorkTime: TStringField;
    quPostDayDelay: TSmallintField;
    quPostTovarKredit: TBCDField;
    quPostAsk: TBooleanField;
    quPostCommentAsk: TStringField;
    quPostUserNoAdd: TSmallintField;
    quPostDayDelayKASSA: TSmallintField;
    quPostDayDelayBank: TSmallintField;
    quPostTipNDS: TSmallintField;
    quPostTitul: TStringField;
    quPostSurname: TStringField;
    quPostFirstname: TStringField;
    quPostPatronymic: TStringField;
    quPostFoundation: TStringField;
    quPostRateProfit: TBCDField;
    quPostFoundationProfit: TStringField;
    quPostTTN: TBooleanField;
    quPostEMail: TStringField;
    quPostDefaultTipTaraNo: TSmallintField;
    quPost2: TQuery;
    SmallintField1: TSmallintField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    StringField10: TStringField;
    StringField11: TStringField;
    StringField12: TStringField;
    BooleanField1: TBooleanField;
    StringField13: TStringField;
    StringField14: TStringField;
    DateTimeField1: TDateTimeField;
    StringField15: TStringField;
    DateTimeField2: TDateTimeField;
    StringField16: TStringField;
    DateTimeField3: TDateTimeField;
    SmallintField2: TSmallintField;
    DateTimeField4: TDateTimeField;
    BooleanField2: TBooleanField;
    BooleanField3: TBooleanField;
    BooleanField4: TBooleanField;
    SmallintField3: TSmallintField;
    BooleanField5: TBooleanField;
    StringField17: TStringField;
    DateTimeField5: TDateTimeField;
    SmallintField4: TSmallintField;
    DateTimeField6: TDateTimeField;
    BooleanField6: TBooleanField;
    SmallintField5: TSmallintField;
    SmallintField6: TSmallintField;
    StringField18: TStringField;
    SmallintField7: TSmallintField;
    BCDField1: TBCDField;
    BooleanField7: TBooleanField;
    StringField19: TStringField;
    SmallintField8: TSmallintField;
    SmallintField9: TSmallintField;
    SmallintField10: TSmallintField;
    SmallintField11: TSmallintField;
    StringField20: TStringField;
    StringField21: TStringField;
    StringField22: TStringField;
    StringField23: TStringField;
    StringField24: TStringField;
    BCDField2: TBCDField;
    StringField25: TStringField;
    BooleanField8: TBooleanField;
    StringField26: TStringField;
    SmallintField12: TSmallintField;
    frxDBPost2: TfrxDBDataset;
    quRashodRN: TSmallintField;
    quRashodBarCode: TStringField;
    quRashod3: TQuery;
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
    quSchetPriceWithOutNDS: TFloatField;
    frxReport4: TfrxReport;
    frxReport5: TfrxReport;
    frxReport6: TfrxReport;
    quNaklRNalogNom: TStringField;
    quNaklRDateReestr: TDateTimeField;
    quNaklRReestrNo: TIntegerField;
    frxReport3: TfrxReport;
    frxReport2: TfrxReport;
    frxReport1: TfrxReport;
    quNaklRAddress2: TStringField;
    quContracts_: TQuery;
    quContracts_NameContract: TStringField;
    quContracts_NomContract: TStringField;
    quContracts_DateContract: TDateTimeField;
    frxDBContracts_: TfrxDBDataset;
    quPostInfo: TQuery;
    quPostInfoOKPO: TStringField;
    quPostInfoAddress: TStringField;
    quPostInfoPhone: TStringField;
    quPostInfoNameBank: TStringField;
    quPostInfoRS: TStringField;
    quPostInfoMFO: TStringField;
    quPostInfoAddress2: TStringField;
    quPostInfoNameLong: TStringField;
    frxDBRashodCarl: TfrxDBDataset;
    frxReport9: TfrxReport;
    frxReport7: TfrxReport;
    quPostInfoNom: TStringField;
    quPostInfoDateNakl: TDateTimeField;
    UpdateSQL1: TUpdateSQL;
    quContractActCarl: TQuery;
    quContractActCarlNameContract: TStringField;
    quContractActCarlNomContract: TStringField;
    quContractActCarlDateContract: TDateTimeField;
    frxReport8: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport4GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport5GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport6GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quMSchetCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    Spravka1,Spravka2,NamePriceWithNDS:string;
    SummaNakl,SummaTara,Kol,SummaNDS,SummaReal:double;
    PrintAkziz:boolean;
    FIONaklR, WorkNaklR, PlaceCreation: string;
  public
    { Public declarations }
  end;

var
  fmPrintNaklR: TfmPrintNaklR;
  procedure PrintNaklRFR(NaklNo:integer);
  procedure PrintSurprice(NaklNo:integer);
  procedure PrintNaklPak(NaklNo:integer);
  procedure PrintActSpis(NaklNo:integer);
  procedure PrintNaklRAsActR(NaklNo:integer);
  procedure PrintNaklRAsActCarlsberg(NaklNo:integer);
  procedure PrintSchetFR3(NaklNo: integer);
  procedure PrintNaklREquipment(NaklNo:integer);
  procedure PrintNaklRAsActCarlsbergForAddressPost( PostNo:integer; AddressNo:integer);
  procedure PrintDopCarlsberg(NaklNo:integer);
implementation

uses data, GetSpravka2, Utils, PrintNaklRasTara0, math, dataPrint, IniFiles,
     IUtils, ShlObj,ComObj,EquipmentListAP0;

{$R *.DFM}
procedure PrintNaklRFR(NaklNo:integer);
var lPrintRetTara : boolean;
    Ini:TIniFile;
begin
 fmPrintNaklR:=TfmPrintNaklR.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 fmPrintNaklR.FIONaklR :=Ini.ReadString('Options','FIONaklR','');
 fmPrintNaklR.WorkNaklR:=Ini.ReadString('Options','WorkNaklR','');
 fmPrintNaklR.PlaceCreation:=INI.ReadString('Options','PlaceCreation','');
 Ini.Free;

 try
 with fmPrintNaklR do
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
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;



     quPostContracts.Close;
     quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
     quPostContracts.Open;
     fmGetSpravka2.cbxDogovor.Items.Clear;
     while not quPostContracts.Eof do
       begin
//   fmGetSpravka2.edDogovor.Text:=format('%s № %s от %s',
//                                        [fmPrintNaklR.quNaklRDogovorName.AsString,
//                                         fmPrintNaklR.quNaklRDogovorNo.AsString,
//                                         fmPrintNaklR.quNaklRDateDogovor.AsString]);


          fmGetSpravka2.cbxDogovor.Items.Add(Format('%s № %s от %s',
                              [quPostContractsNameContract.AsString,
                               quPostContractsNomContract.AsString,
                               quPostContractsDateContract.AsString]));
          quPostContracts.Next;
       end;
    if fmGetSpravka2.cbxDogovor.Items.Count > 0 then fmGetSpravka2.cbxDogovor.Text := fmGetSpravka2.cbxDogovor.Items[0];

//   fmPrintNaklR.frxReport1.Title:='Расх. нак. '+fmPrintNaklR.quNaklRNameLong.AsString;
   if fmGetSpravka2.ShowModal=mrOk then
    begin
     fmPrintNaklR.Spravka1:=fmGetSpravka2.cbxDogovor.Text;
     fmPrintNaklR.Spravka2:=fmGetSpravka2.edTransport.Text;
    end;
   Screen.Cursor:=crHourGlass;
   fmPrintNaklR.quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   fmPrintNaklR.quRashod.Open;
   fmPrintNaklR.PrintAkziz:=False;
   fmPrintNaklR.Kol:=0; fmPrintNaklR.SummaNDS:=0; fmPrintNaklR.SummaNakl:=0;
   fmPrintNaklR.quRashod.First;
   while not fmPrintNaklR.quRashod.Eof do
    begin
     if (fmPrintNaklR.quRashodPrintAkziz.AsInteger=1) then
      fmPrintNaklR.PrintAkziz:=True;
     fmPrintNaklR.Kol:=fmPrintNaklR.Kol+fmPrintNaklR.quRashodKol.AsFloat;
     fmPrintNaklR.SummaNDS:=fmPrintNaklR.SummaNDS+(fmPrintNaklR.quRashodKol.AsFloat*(fmPrintNaklR.quRashodPriceOut.AsFloat-fmPrintNaklR.quRashodPriceWithOutNDS.AsFloat));
     fmPrintNaklR.SummaNakl:=fmPrintNaklR.SummaNakl+(fmPrintNaklR.quRashodKol.AsFloat*fmPrintNaklR.quRashodPriceOut.AsFloat);
     fmPrintNaklR.quRashod.Next;
    end;
   fmPrintNaklR.quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
{   if fmPrintNaklR.quNaklRTipTara.AsInteger>=3 then
    begin
     fmPrintNaklR.quRashodTara.ParamByName('PercentNDS').AsFloat:=dmDataModule.PercentNDS;
     NamePriceWithNDS:='Ціна з ПДВ';
    end
   else
    begin}
     fmPrintNaklR.quRashodTara.ParamByName('PercentNDS').AsFloat:=0;
     NamePriceWithNDS:='Ціна без ПДВ';
//    end;
   fmPrintNaklR.quRashodTara.Open;
{   case fmPrintNaklR.quNaklRTipTara.AsInteger of
    2://не официальная
      begin
       fmPrintNaklR.SummaTara:=0;
       fmPrintNaklR.SummaNakl:=fmPrintNaklR.quNaklRSumma.AsFloat;
      end;
    1:
      begin
       fmPrintNaklR.SummaNakl:=fmPrintNaklR.quNaklRSumma.AsFloat+fmPrintNaklR.quNaklRSummaTara.AsFloat;
       fmPrintNaklR.SummaTara:=fmPrintNaklR.quNaklRSummaTara.AsFloat;
      end;
    3,4:
      begin
       fmPrintNaklR.SummaNakl:=fmPrintNaklR.quNaklRSumma.AsFloat+fmPrintNaklR.quNaklRSummaTara.AsFloat;
       fmPrintNaklR.SummaTara:=0;
      end;
    5  :
      begin
       fmPrintNaklR.SummaNakl:=fmPrintNaklR.quNaklRSumma.AsFloat;
      end;
   end;}
   while not fmPrintNaklR.quRashodTara.Eof do
    begin
     fmPrintNaklR.SummaTara:=fmPrintNaklR.SummaTara+(fmPrintNaklR.quRashodTaraKol.AsFloat*fmPrintNaklR.quRashodTaraPrice.AsFloat);
     fmPrintNaklR.Kol:=fmPrintNaklR.Kol+fmPrintNaklR.quRashodTaraKol.AsFloat;
{     if fmPrintNaklR.quNaklRTipTara.AsInteger>=3 then //тара с НДС
      begin
       fmPrintNaklR.SummaNDS:=fmPrintNaklR.SummaNDS+(fmPrintNaklR.quRashodTaraKol.AsFloat*(fmPrintNaklR.quRashodTaraPrice.AsFloat/6));
      end;}
     fmPrintNaklR.quRashodTara.Next;
    end;
   ChDir(ExtractFilePath(ParamStr(0)));
   fmPrintNaklR.frxReport1.LoadFromFile(PathFR3+'RashNakl0.fr3');
   fmPrintNaklR.frxReport1.PrepareReport(true);

//   if fmPrintNaklR.quNaklRTipTara.AsInteger=2 then
//    fmPrintNaklR.frxReport2.LoadFromFile(PathFR3+'RashNakl2.fr3')
//   else

   //fmPrintNaklR.frxReport1.Reports.Clear;
   //fmPrintNaklR.frxReport1.Reports.Add(fmPrintNaklR.frxReport1);
   //fmPrintNaklR.frxReport1.ShowReport(true);
 {  if fmPrintNaklR.quNaklRTipTara.AsInteger=2 then
    begin
     fmPrintNaklR.frxReport1.Reports.Add(fmPrintNaklR.frxReport3);
     fmPrintNaklR.frxReport1.Reports.Add(fmPrintNaklR.frxReport2);
    end
   else
    begin }

     if not quRashodTara.IsEmpty then
      begin
       fmPrintNaklR.frxReport1.LoadFromFile(PathFR3+'RashNakl1.fr3');
       fmPrintNaklR.frxReport1.PrepareReport(false);
      end;
     fmPrintNaklR.frxReport1.LoadFromFile(PathFR3+'RashNakl3.fr3');
     fmPrintNaklR.frxReport1.PrepareReport(false);
     fmPrintNaklR.frxReport1.ShowPreparedReport;
    Screen.Cursor:=crDefault;
   lPrintRetTara := (not quRashodTara.IsEmpty) or (quNaklRSummaSaleTara.AsFloat > 0) or (quNaklRBuh.AsInteger = 3);
  end;
 finally
 fmPrintNaklR.quRashod.Close;
 fmPrintNaklR.quPostContracts.Close;
 fmPrintNaklR.quRashodTara.Close;
 fmPrintNaklR.quSelfPost.Close;
 fmPrintNaklR.quNaklR.Close;
 fmGetSpravka2.Free;
 fmPrintNaklR.Free;
 Screen.Cursor:=crDefault;
 end;
 if lPrintRetTara  then PrintNaklTaraReturn(NaklNo);
end;


procedure TfmPrintNaklR.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
  if ParName='DateNakl' then
  begin
   ParValue:=quNaklRDateNakl.AsVariant;
  end;

 if ParName='FirmName' then
  begin
   ParValue:=quSelfPostNameLong.AsString;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='FirmData' then
  begin
   ParValue:=quSelfPostAddress.AsString+', код по ЕГРПОУ '+quSelfPostOKPO.AsString;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='LicenseNo' then
  begin
   ParValue:='Лицензия '+ quSelfPostLicenseNo.AsString;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Spravka1' then
  begin
   ParValue:='Основание: '+fmPrintNaklR.Spravka1;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Spravka2' then
  begin
   ParValue:='Транспорт: '+fmPrintNaklR.Spravka2;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;


 if ParName='От кого:' then
  begin
   ParValue:='От кого:';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='NaklNomDate' then
  begin
   ParValue:='Расходная накладная № '+quNaklRNom.AsString+' от '+
              quNaklRDateNakl.AsString;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

  if ParName='NameBank' then
   begin
    if quNaklRBuh.AsInteger=2 then
     ParValue:=''
    else
     ParValue:='*'
   end;

  if ParName='SummaReal' then
   begin
    ParValue:='';
    if fmGetSpravka2.cbTitle.Checked then
     begin
      quWork.SQL.Clear;
      quWork.SQL.Add('select Sum(Kol*SurPrice) SummaReal       '+
                     'from Rashod,Tovar                        '+
                     'where (NaklNo=:NaklNo) and               '+
                     '      (Tovar.TovarNo=Rashod.TovarNo) and '+
                     '      (Tovar.Tip=2)                      ');
      quWork.ParamByName('NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
      quWork.Open;
      ParValue:='Код № '+format('%d/%.2d',[Trunc(quWork.FieldByName('SummaReal').AsFloat),
                                           Trunc(Frac(quWork.FieldByName('SummaReal').AsFloat)*100)]);
      quWork.Close;
     end;
   end;
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  if ParName='NamePriceWithNDS' then
  ParValue:=NamePriceWithNDS;
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
 if ParName='Summa' then
  ParValue:=RoundTo(SummaNakl +0.00000001,-2)+SummaTara;

 if ParName='SummaBreak' then
  if quNaklRSummaBreak.AsFloat>0 then
   ParValue:=format('Сумма боя %.2f',[quNaklRSummaBreak.AsFloat])
  else
   ParValue:='';

 if ParName='SummaTara' then
  begin
   if SummaTara>0 then
    ParValue:=format('Возвратная тара %.2n',[SummaTara])
   else
    ParValue:='';
  end;


 if ParName='SummaWithOutNDS' then
  begin
   ParValue:=RoundTo(SummaNakl+0.00000001,-2)-RoundTo(SummaNDS,-2);
//   if quNaklRTipTara.AsInteger<>3 then
//    ParValue:=ParValue-quNaklRSummaTara.AsCurrency;
  end;

 if ParName='NDS' then
  ParValue:=RoundTo(SummaNDS,-2);

 if ParName='SummaString' then
  ParValue:=IntToString(Trunc(SummaNakl+SummaTara))+format('грн. %.2d коп',[Round(Frac(RoundTo(SummaNakl+0.00000001,-2)+SummaTara)*100)]);

 if ParName='KolString' then
  ParValue:=format('%.2n (%s)',[Kol,IntToString(Trunc(Kol))]);

 if ParName='Отпустил' then
  begin
   ParValue:='Отпустил ';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Должность' then
  begin
   ParValue:= fmPrintNaklR.WorkNaklR;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='ФИО2' then
  begin
   ParValue:='_________________'+fmPrintNaklR.FIONaklR;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;


 if ParName='Получил' then
  begin
   ParValue:='Получил____________________';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='фио' then
  begin
   ParValue:='/Ф.И.О/';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Akciz' then
  begin
   ParValue:='';
   if PrintAkziz then
    ParValue:='Акцизный сбор уплачен производителем';
  end;

 if ParName='Служба' then
   ParValue:='';

 if ParName='НомерНалоговой' then
   ParValue:=quNaklRNalogNom.AsString;

 if ParName='МестоСоставления' then
  ParValue:=fmPrintNaklR.PlaceCreation;

end;

procedure TfmPrintNaklR.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='Summa' then
  ParValue:=SummaNakl+SummaTara;

 if ParName='SummaBreak' then
  if quNaklRSummaBreak.AsFloat>0 then
   ParValue:=format('Сумма боя %.2f',[quNaklRSummaBreak.AsFloat])
  else
   ParValue:='';

 if ParName='SummaTara' then
  begin
   if SummaTara>0 then
    ParValue:=format('Возвратная тара %.2n',[SummaTara])
   else
    ParValue:='';
  end;

 if ParName='SummaWithOutNDS' then
  begin
   ParValue:=SummaNakl-SummaNDS;
//   if quNaklRTipTara.AsInteger<>3 then
//    ParValue:=ParValue-quNaklRSummaTara.AsCurrency;
  end; 

 if ParName='NDS' then
  ParValue:=SummaNDS;

 if ParName='SummaString' then
  ParValue:=IntToString(Trunc(SummaNakl))+format('грн. %.2d коп',[Round(Frac(SummaNakl)*100)]);

 if ParName='KolString' then
  ParValue:=format('%.2n (%s)',[Kol,IntToString(Trunc(Kol))]);

 if ParName='Отпустил' then
  begin
   ParValue:='Отпустил____________________';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Получил' then
  begin
   ParValue:='Получил____________________';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='фио' then
  begin
   ParValue:='/Ф.И.О/';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Akciz' then
  begin
   ParValue:='';
   if PrintAkziz then
    ParValue:='Акцизный сбор уплачен производителем';
  end;
  
    if ParName='DateNakl' then
  begin
   ParValue:=quNaklRDateNakl.AsVariant;
  end;


end;


procedure PrintSurprice(NaklNo:integer);
begin
 fmPrintNaklR:=TfmPrintNaklR.Create(Application);
 try
 with fmPrintNaklR do
  begin
   quRashod2.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod2.Open;
   SummaReal:=0;
   while not quRashod2.Eof do
    begin
     if quRashod2TovarTip.AsInteger=2 then
       SummaReal:=SummaReal+quRashod2SurPrice.AsFloat*(quRashod2Kol.AsFloat-quRashod2KolBreak.AsFloat);
     quRashod2.Next;
    end;
   quRashod2.First;
   quNaklR2.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR2.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport4.LoadFromFile(PathFR3+'NaklRSurprice0.fr3');
   frxReport4.ShowReport;
  end;
 finally
 fmPrintNaklR.quRashod2.Close;
 fmPrintNaklR.quNaklR2.Close;
 fmPrintNaklR.Free;
 end;
end;

procedure TfmPrintNaklR.frxReport4GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='SummaDo' then
  begin
   ParValue:=quNaklR2SummaDo.AsFloat;
  end;

 if ParName='SummaPosle' then
  ParValue:=quNaklR2SummaPosle.AsFloat;

 if ParName='RealPrice' then
  begin
   if quRashod2TovarTip.AsInteger<>2 then
    ParValue:=''
   else
    begin
     ParValue:=format('%.2f',[quRashod2SurPrice.AsFloat]);
    end;
  end;
 if ParName='SummaReal' then
  ParValue:=SummaReal;

end;

procedure PrintNaklPak(NaklNo:integer);
begin
 fmPrintNaklR:=TfmPrintNaklR.Create(Application);
 try
 with fmPrintNaklR do
  begin
   quNaklR3.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR3.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'BlankPak.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmPrintNaklR.quNaklR3.Close;
 fmPrintNaklR.Free;
 end;
end;

procedure PrintActSpis(NaklNo:integer);
begin
 fmPrintNaklR:=TfmPrintNaklR.Create(Application);
 try
 with fmPrintNaklR do
  begin
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   //fmPrintNaklR.frxReport1.Title:='Акт списания '+fmPrintNaklR.quNaklRNameLong.AsString;
   Screen.Cursor:=crHourGlass;
   fmPrintNaklR.quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   fmPrintNaklR.quRashod.Open;
   fmPrintNaklR.Kol:=0; fmPrintNaklR.SummaNDS:=0;
   fmPrintNaklR.SummaNakl:=quNaklRSumma.AsCurrency;
   while not fmPrintNaklR.quRashod.Eof do
    begin
     fmPrintNaklR.Kol:=fmPrintNaklR.Kol+fmPrintNaklR.quRashodKol.AsFloat;
     fmPrintNaklR.SummaNDS:=fmPrintNaklR.SummaNDS+(fmPrintNaklR.quRashodKol.AsFloat*(fmPrintNaklR.quRashodPriceOut.AsFloat-fmPrintNaklR.quRashodPriceWithOutNDS.AsFloat));
     fmPrintNaklR.quRashod.Next;
    end;
   ChDir(ExtractFilePath(ParamStr(0)));
   fmPrintNaklR.frxReport5.LoadFromFile(PathFR3+'ActSpis0.fr3');
   Screen.Cursor:=crDefault;
   fmPrintNaklR.frxReport5.ShowReport;
  end;
 finally
 fmPrintNaklR.quRashod.Close;
 fmPrintNaklR.quSelfPost.Close;
 fmPrintNaklR.quNaklR.Close;
 fmPrintNaklR.Free;
 Screen.Cursor:=crDefault;
 end;
end;


procedure TfmPrintNaklR.frxReport5GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='Summa' then
  ParValue:=SummaNakl;

 if ParName='SummaWithOutNDS' then
  ParValue:=SummaNakl-SummaNDS;

 if ParName='NDS' then
  ParValue:=SummaNDS;

 if ParName='SummaString' then
  ParValue:=IntToString(Trunc(SummaNakl))+format('грн. %.2d коп',[Round(Frac(SummaNakl)*100)]);

 if ParName='KolString' then
  ParValue:=format('%.2n (%s)',[Kol,IntToString(Trunc(Kol))]);

end;

procedure TfmPrintNaklR.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='NamePriceWithNDS' then
  ParValue:=NamePriceWithNDS;
end;


procedure PrintNaklRAsActR(NaklNo:integer);
begin
 fmPrintNaklR:=TfmPrintNaklR.Create(Application);
 try
 with fmPrintNaklR do
  begin
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod.Open;
   SummaNakl:=quNaklRSumma.AsCurrency+quNaklRSummaSaleTara.AsCurrency;
   SummaNDS:=(quNaklRSumma.AsCurrency+quNaklRSummaSaleTara.AsCurrency)/6;

   frxReport6.LoadFromFile(PathFR3+'ActRNaklR0.fr3');
   Screen.Cursor:=crDefault;
   frxReport6.ShowReport;
  end;
 finally
 fmPrintNaklR.quRashod.Close;
 fmPrintNaklR.quSelfPost.Close;
 fmPrintNaklR.quNaklR.Close;
 fmPrintNaklR.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmPrintNaklR.frxReport6GetValue(const ParName: String;
  var ParValue: Variant);
var
 Year,Month,Day:word;
begin
 if Parname='DateStr' then
  begin
   DecodeDate(quNaklRDateNakl.AsDateTime,Year,Month,Day);
   ParValue:=format('%.d %s %d',[Day,MonthToString(Month,False),Year]);
  end;

 if ParName='SummaNakl' then
  ParValue:=SummaNakl;

 if ParName='SummaNDS' then
  ParValue:=SummaNDS;

 if ParName='SummaStr' then
  begin
   ParValue:=IntToString(Trunc(SummaNakl))+format('грн. %.2d коп',[Round(Frac(SummaNakl)*100)]);
  end;
end;

procedure PrintSchetFR3(NaklNo: integer);
Begin
 fmPrintNaklR:=TfmPrintNaklR.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
 try
  fmGetSpravka2.Label2.Caption:='';
  fmGetSpravka2.cbxDogovor.Text:='Рахунок дійсний протягом 2-банківських днів';
  fmGetSpravka2.ShowModal;
  with fmPrintNaklR do
  begin
   quMSchet.close;
   quMSchet.ParamByName('NaklNo').AsInteger:=NaklNo;
   quMSchet.Open;
   quSchet.Close;
   quSchet.ParamByName('NaklNo').AsInteger:=NaklNo;
   quSchet.Open;
   quSchet.First;
   SummaNDS := 0;
   while not quSchet.Eof do
    begin
     SummaNDS := SummaNDS + quSchetKol.AsFloat*(quSchetPriceOut.AsFloat-quSchetPriceWithOutNDS.AsFloat);
     quSchet.Next;
    end;
   quPost.Close;
   quPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quPost.Open;
   quPost2.Close;
   quPost2.ParamByName('PostNo').AsInteger:=quMSchetPostNo.AsInteger;
   quPost2.Open;
   with dmPrint do
    begin
     frxDBData1.DataSet := quSchet;
     frxDBData2.DataSet := quMSchet;
     frxDBData3.DataSet := quPost;
     frxDBData4.DataSet := quPost2;

     frxReport1.LoadFromFile(PathFR3+'schot0.fr3',true);
     frxReport1.Variables.Clear;
     frxReport1.Script.Variables['Summa']:= quMSchetSummaAll.AsCurrency;
     frxReport1.Script.Variables['SummaNDS']:= RoundTo(SummaNDS,-2);
     frxReport1.Script.Variables['SummaWithOutNDS']:= quMSchetSummaAll.AsCurrency - RoundTo(SummaNDS,-2);
     frxReport1.Script.Variables['dogovor']:= fmGetSpravka2.cbxDogovor.Text;
     frxReport1.Script.Variables['sumstr']:=  IntToStringUkr(Trunc(Round(quMSchetSummaAll.AsCurrency*100)/100))+
                        format('грн. %.2d коп',[Round(Frac(Round(quMSchetSummaAll.AsCurrency*100)/100)*100)]);

     frxReport1.ShowReport;
    end;  // with2
  end;    // with1

 finally
  fmPrintNaklR.quPost2.Close;
  fmPrintNaklR.quPost.Close;
  fmPrintNaklR.quSchet.Close;
  fmPrintNaklR.quMSchet.Close;
  fmPrintNaklR.Free;
  fmGetSpravka2.Free;
 end;

end;

{procedure TfmPrintNaklR.frxReport7GetValue(const VarName: String;
  var Value: Variant);
//var SumWithOutNDS: Currency;
begin
if varName='dogovor' then
  value:=fmGetSpravka2.cbxDogovor.Text;

if varName='SummaNDS' then
  value:=RoundTo(SummaNDS,-2);

if varName='SummaWithOutNDS' then
  value:=quMSchetSummaAll.AsCurrency - RoundTo(SummaNDS,-2);


if varName='sumstr' then
// value:=IntToString(Trunc(quMSchetSummaAll.AsFloat))+' грн. '+ format('%.2d',[Round(Frac(quMSchetSummaAll.AsFloat)*100)])+' коп.';
   Value:=IntToStringUkr(Trunc(Round(quMSchetSummaAll.AsCurrency*100)/100))+
                        format('грн. %.2d коп',[Round(Frac(Round(quMSchetSummaAll.AsCurrency*100)/100)*100)]);

end; }

procedure TfmPrintNaklR.quMSchetCalcFields(DataSet: TDataSet);
begin
  quMSchetSummaAll.AsFloat:=quMSchetSumma.AsCurrency+quMSchetSummaSaleTara.AsCurrency;
end;

procedure PrintNaklREquipment(NaklNo:integer);
begin
 fmPrintNaklR:=TfmPrintNaklR.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
 try
 with fmPrintNaklR do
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
                    ' (2,:NaklNo,''Печать накладной оборудование'',:UserNo,12)');
     quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
    end;
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;

   quPostContracts.Close;
   quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
   quPostContracts.Open;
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

   if fmGetSpravka2.ShowModal=mrOk then
    begin
     fmPrintNaklR.Spravka1:=fmGetSpravka2.cbxDogovor.Text;
     fmPrintNaklR.Spravka2:=fmGetSpravka2.edTransport.Text;
    end;
   Screen.Cursor:=crHourGlass;
   fmPrintNaklR.quRashod3.ParamByName('NaklNo').AsInteger:=NaklNo;
   fmPrintNaklR.quRashod3.Open;
   fmPrintNaklR.PrintAkziz:=False;
   fmPrintNaklR.Kol:=0; fmPrintNaklR.SummaNDS:=0;
   fmPrintNaklR.quRashod3.First;
   while not fmPrintNaklR.quRashod3.Eof do
    begin
     if (fmPrintNaklR.quRashodPrintAkziz.AsInteger=1) then
      fmPrintNaklR.PrintAkziz:=True;
     fmPrintNaklR.Kol:=fmPrintNaklR.Kol+fmPrintNaklR.quRashod3Kol.AsFloat;
     fmPrintNaklR.SummaNDS:=fmPrintNaklR.SummaNDS+(fmPrintNaklR.quRashod3Kol.AsFloat*(fmPrintNaklR.quRashod3PriceOut.AsFloat-fmPrintNaklR.quRashod3PriceWithOutNDS.AsFloat));
     fmPrintNaklR.SummaNakl:=fmPrintNaklR.SummaNakl+(fmPrintNaklR.quRashod3Kol.AsFloat*fmPrintNaklR.quRashod3PriceOut.AsFloat);
     fmPrintNaklR.quRashod3.Next;
    end;
   fmPrintNaklR.quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   fmPrintNaklR.quRashodTara.Open;
   NamePriceWithNDS:='Ціна без ПДВ';
   while not fmPrintNaklR.quRashodTara.Eof do
    begin
     fmPrintNaklR.SummaTara:=fmPrintNaklR.SummaTara+(fmPrintNaklR.quRashodTaraKol.AsFloat*fmPrintNaklR.quRashodTaraPrice.AsFloat);
     fmPrintNaklR.Kol:=fmPrintNaklR.Kol+fmPrintNaklR.quRashodTaraKol.AsFloat;
     fmPrintNaklR.quRashodTara.Next;
    end;
   ChDir(ExtractFilePath(ParamStr(0)));
   fmPrintNaklR.frxReport1.LoadFromFile(PathFR3+'RashNaklEquipment0.fr3');
   fmPrintNaklR.frxReport1.PrepareReport(true);

     if not quRashodTara.IsEmpty then
      begin
       fmPrintNaklR.frxReport1.LoadFromFile(PathFR3+'RashNakl1.fr3');
       fmPrintNaklR.frxReport1.PrepareReport(false);
      end;
     fmPrintNaklR.frxReport1.LoadFromFile(PathFR3+'RashNaklEquipment3.fr3');
     fmPrintNaklR.frxReport1.PrepareReport(false);
     fmPrintNaklR.frxReport1.ShowPreparedReport;
    Screen.Cursor:=crDefault;
//   lPrintRetTara := (not quRashodTara.IsEmpty) or (quNaklRSummaSaleTara.AsFloat > 0) or (quNaklRBuh.AsInteger = 3);
  end;
 finally
 fmPrintNaklR.quRashod3.Close;
 fmPrintNaklR.quPostContracts.Close;
 fmPrintNaklR.quRashodTara.Close;
 fmPrintNaklR.quSelfPost.Close;
 fmPrintNaklR.quNaklR.Close;
 fmGetSpravka2.Free;
 fmPrintNaklR.Free;
 Screen.Cursor:=crDefault;
 end;
 //if lPrintRetTara  then PrintNaklTaraReturn(NaklNo);
end;


procedure PrintNaklRAsActCarlsberg(NaklNo:integer);
begin
 fmPrintNaklR:=TfmPrintNaklR.Create(Application);
 try
 with fmPrintNaklR do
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
                    ' (2,:NaklNo,''Печать накладной оборудование'',:UserNo,12)');
     quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
    end;

   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   quRashod3.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod3.Open;
   quContracts_.Close;
   quContracts_.ParamByName('NaklNo').AsInteger:=NaklNo;
   quContracts_.Open;
   quContracts_.First;

   frxReport8.LoadFromFile(PathFR3+'ActCarlsberg0.fr3');
   Screen.Cursor:=crDefault;
   frxReport8.ShowReport;
  end;
 finally
 fmPrintNaklR.quRashod3.Close;
 fmPrintNaklR.quSelfPost.Close;
 fmPrintNaklR.quNaklR.Close;
 fmPrintNaklR.quContracts_.Close;
 fmPrintNaklR.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure PrintNaklRAsActCarlsbergForAddressPost( PostNo:integer; AddressNo:integer);
begin
 fmPrintNaklR:=TfmPrintNaklR.Create(Application);
 try
 with fmPrintNaklR do
  begin

   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;

   quPostInfo.ParamByName('PostNo').AsInteger:=PostNo;
   quPostInfo.ParamByName('AddressNo').AsInteger:=AddressNo;
   quPostInfo.Open;
   frxDBNaklR.DataSet:=  quPostInfo;

   quRashod3.ParamByName('NaklNo').AsInteger:=0;
   quRashod3.Open;
   fmEquipmentListAP.mdTovar.First ;
   while not fmEquipmentListAP.mdTovar.Eof do
    begin
     if  fmEquipmentListAP.mdTovarIsPrint.AsBoolean then
      begin
       quRashod3.Append;
       quRashod3NameTovar.AsString:= fmEquipmentListAP.mdTovarNameTovar.AsString;
       quRashod3SeriesNumber.AsString:= fmEquipmentListAP.mdTovarSeriesNumber.AsString;
       quRashod3InventoryNumber.AsString:= fmEquipmentListAP.mdTovarInventoryNumber.AsString;
       quRashod3PriceOut.asBCD:= fmEquipmentListAP.mdTovarPriceIn.asBCD;
       quRashod3.Post;
      end;
     fmEquipmentListAP.mdTovar.Next;
    end;
   if quRashod3.RecordCount = 0 then begin
    ShowMessage('Не выбрано или оборудование');
    exit;
   end;

   quContractActCarl.Close;
   quContractActCarl.ParamByName('PostNo').AsInteger:=PostNo;
   quContractActCarl.Open;
   quContractActCarl.First;
   frxDBContracts_.DataSet:=quContractActCarl;
      
   frxReport8.LoadFromFile(PathFR3+'ActCarlsberg0.fr3');
   frxReport8.PrepareReport(True);
   Screen.Cursor:=crDefault;
   frxReport8.ShowReport;
  end;
 finally
 fmPrintNaklR.quPostInfo.Close;
 fmPrintNaklR.quRashod3.Close;
 fmPrintNaklR.quSelfPost.Close;
 fmPrintNaklR.quContractActCarl.Close;
 fmPrintNaklR.Free;
 Screen.Cursor:=crDefault;
 end;
end;


procedure  PrintDopCarlsberg(NaklNo:integer);
var APPWord:TWord;
    i:byte;
  //  FileNameContract, CreatedFile, sPribil:string;
begin
 fmPrintNaklR:=TfmPrintNaklR.Create(Application);
 APPWord:=TWord.Create;
 try
 with fmPrintNaklR do
  begin
   ChDir(ExtractFilePath(ParamStr(0)));
   APPWord.OpenReadOnly(PathFR3+'DopCarlsberg.doc');

   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   quContracts_.Close;
   quContracts_.ParamByName('NaklNo').AsInteger:=NaklNo;
   quContracts_.Open;
   quContracts_.First;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;

   APPWord.SaveAs(GetSpecialPath(CSIDL_PERSONAL)+'\DopCarlsberg.doc');
   for i:=1 to 2 do begin
    APPWord.Replace('[NomContract]', IIf(quContracts_.FieldByName('NomContract').asString <> '', quContracts_.FieldByName('NomContract').asString, '_______________'));
    APPWord.Replace('[DateContract]', IIf(quContracts_.FieldByName('NomContract').asString <> '', quContracts_.FieldByName('DateContract').asString, '__________'));
   end;
   APPWord.Replace('[DateNakl]', quNaklR.FieldByName('DateNakl').asString);
   APPWord.Replace('[NameLongSelf]', quSelfPost.FieldByName('NameLong').asString);
   APPWord.Replace('[NameLong]', quNaklR.FieldByName('NameLong').asString);

   APPWord.Save;
   APPWord.Show;
   APPWord.Free;

   quSelfPost.Close;
   quNaklR.Close;
   quContracts_.Close;
   fmPrintNaklR.Free;
   Screen.Cursor:=crDefault;

  // frxReport9.LoadFromFile(PathFR3+'DopCarlsberg0.fr3');
  // Screen.Cursor:=crDefault;
  // frxReport9.ShowReport;
  end;
 except
   on E: Exception do
    begin
     Application.MessageBox(PChar(E.Message),'Ошибка!',MB_OK);
     APPWord.XWord.Quit;
     fmPrintNaklR.quSelfPost.Close;
     fmPrintNaklR.quNaklR.Close;
     fmPrintNaklR.quContracts_.Close;
     fmPrintNaklR.Free;
     Screen.Cursor:=crDefault;

    end;
 end;

end;


end.
