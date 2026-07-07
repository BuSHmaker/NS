unit Otchets2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, frxClass, frxDBSet, RxQuery, DateUtil, ADODB, WebAdapt,
  WebComp;

type
  TfmOtchets2 = class(TForm)
    spUsersKolNakl: TStoredProc;
    dsUsersKolNakl: TDataSource;
    frxDBUsersKolNakl: TfrxDBDataset;
    spUsersKolNaklUserName: TStringField;
    spUsersKolNaklKolNakl: TBCDField;
    spUsersKolNaklKolRas: TBCDField;
    spOstatokOnDate: TADOStoredProc;
    dsOstatokOnDate: TDataSource;
    frxDBOstatokOnDate: TfrxDBDataset;
    quCompany: TRxQuery;
    quCompanyCompanyName: TStringField;
    dsCompany: TDataSource;
    frxDBCompany: TfrxDBDataset;
    quNaklR: TRxQuery;
    quNaklRSummaAll: TFloatField;
    quNaklRSummaDolgCalc: TFloatField;
    quNaklRSummaTaraCalc: TFloatField;
    quNaklRNom: TIntegerField;
    quNaklRSumma: TBCDField;
    quNaklRSummaDolg: TBCDField;
    quNaklRBuh: TSmallintField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRSummaTara: TBCDField;
    quNaklRSummaBreak: TBCDField;
    quNaklRName: TStringField;
    quNaklRBuhName: TStringField;
    quNaklRSummaDolgTara: TBCDField;
    quNaklRServiceName: TStringField;
    quNaklRSummaIn: TBCDField;
    quNaklP: TRxQuery;
    quNaklPSummaAll: TFloatField;
    quNaklPSummaDolgCalc: TFloatField;
    quNaklPSummaTaraCalc: TFloatField;
    quNaklPNom: TIntegerField;
    quNaklPSumma: TBCDField;
    quNaklPSummaDolg: TBCDField;
    quNaklPBuh: TSmallintField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPSummaTara: TBCDField;
    quNaklPSummaBreak: TBCDField;
    quNaklPTipTara: TSmallintField;
    quNaklPName: TStringField;
    quNaklPBuhName: TStringField;
    quNaklPSummaDolgTara: TBCDField;
    quNaklPVidNaklName: TStringField;
    dsNaklR: TDataSource;
    dsNaklP: TDataSource;
    frxDBNaklR: TfrxDBDataset;
    frxDBNaklP: TfrxDBDataset;
    quService: TRxQuery;
    quServiceServiceName: TStringField;
    quNaklRVidNaklName: TStringField;
    spOtchetObolon: TStoredProc;
    dsOtchetObolon: TDataSource;
    frxDBOtchetObolon: TfrxDBDataset;
    spOtchetObolonNameLong: TStringField;
    spOtchetObolonAddress: TStringField;
    spOtchetObolonPhone: TStringField;
    spOtchetObolonSotrudName: TStringField;
    spOtchetObolonSummaC1: TBCDField;
    spOtchetObolonSummaC2: TBCDField;
    spOtchetObolonSummaC3: TBCDField;
    spOtchetObolonSummaC4: TBCDField;
    spOtchetObolonSummaP1: TBCDField;
    spOtchetObolonSummaP2: TBCDField;
    spOtchetObolonSummaP3: TBCDField;
    spOtchetObolonSummaP4: TBCDField;
    quPostObolon: TRxQuery;
    quPostObolonNameLong: TStringField;
    quPostObolonAddress: TStringField;
    quPostObolonPhone: TStringField;
    frxDBPostObolon: TfrxDBDataset;
    dsPostObolon: TDataSource;
    spOtchetObolonSumRozn: TStoredProc;
    spOtchetObolonSumRoznSummaC1: TBCDField;
    spOtchetObolonSumRoznSummaC2: TBCDField;
    spOtchetObolonSumRoznSummaC3: TBCDField;
    spOtchetObolonSumRoznSummaC4: TBCDField;
    spOtchetObolonSumRoznSummaP1: TBCDField;
    spOtchetObolonSumRoznSummaP2: TBCDField;
    spOtchetObolonSumRoznSummaP3: TBCDField;
    spOtchetObolonSumRoznSummaP4: TBCDField;
    quNaklRSummaAdd: TBCDField;
    quNaklRSummaSub: TBCDField;
    quBreakExpeditor: TQuery;
    dsBreakExpeditor: TDataSource;
    frxDBBreakExpeditor: TfrxDBDataset;
    quBreakExpeditorExpeditorName: TStringField;
    quBreakExpeditorKolBreak: TBCDField;
    quBreakExpeditorSummaBreak: TBCDField;
    quBreakExpeditorSummaNakl: TBCDField;
    quBreakExpeditorPercentBreak: TBCDField;
    quSotrudFirm: TRxQuery;
    dsSotrudFirm: TDataSource;
    quSotrudFirmName: TStringField;
    quSotrudFirmAddress: TStringField;
    quSotrudFirmCategorName: TStringField;
    quSotrudFirmDogovorNo: TStringField;
    quSotrudFirmDateDogovor: TDateTimeField;
    frxDBSotrudFirm: TfrxDBDataset;
    quWork: TQuery;
    quSotrudFirmLicenseEndDate: TDateTimeField;
    quSotrudFirmDopNo: TStringField;
    quSotrudFirmDateDop: TDateTimeField;
    quUsersNaklRCompany: TQuery;
    dsUsersNaklRCompany: TDataSource;
    frxDBUsersNaklRCompany: TfrxDBDataset;
    quUsersNaklRCompanyUserName: TStringField;
    quUsersNaklRCompanyCompanyName: TStringField;
    quUsersNaklRCompanyKol: TBCDField;
    quUsersNaklRCompanySumma: TBCDField;
    spOtchetObolonNew: TStoredProc;
    frxDBOtchetObolonNew: TfrxDBDataset;
    dsOtchetObolonKEG: TDataSource;
    spOtchetObolonNewNameLong: TStringField;
    spOtchetObolonNewAddress: TStringField;
    spOtchetObolonNewPhone: TStringField;
    spOtchetObolonNewSotrudName: TStringField;
    spOtchetObolonNewKEG1: TBCDField;
    spOtchetObolonNewKEG2: TBCDField;
    spOtchetObolonNewKEG3: TBCDField;
    spOtchetObolonNewKEG4: TBCDField;
    spOstatokOnDateNameTovar: TStringField;
    spOstatokOnDateLiters: TBCDField;
    spOstatokOnDateAvgPriceIn: TBCDField;
    spOstatokOnDateSumma: TBCDField;
    spOstatokOnDateSummaLiters: TBCDField;
    spOstatokOnDateCompanyName: TStringField;
    spOstatokOnDateKol: TBCDField;
    quRashodCompanyByPost: TRxQuery;
    quRashodCompanyByPostNameTovar: TStringField;
    quRashodCompanyByPostKol: TBCDField;
    quRashodCompanyByPostSumma: TBCDField;
    quRashodCompanyByPostLiters: TBCDField;
    quRashodCompanyByPostKolPak: TBCDField;
    quRashodCompanyByPostCompanyName: TStringField;
    quRashodCompanyByPostName: TStringField;
    frxDBRashodCompanyByPost: TfrxDBDataset;
    dsRashodCompanyByPost: TDataSource;
    spUsersKolNaklKolNaklK: TBCDField;
    spUsersKolNaklKolRasK: TBCDField;
    spUsersKolNaklKolNaklW: TBCDField;
    spUsersKolNaklKolRasW: TBCDField;
    quRashodCompanyByPostAddress: TRxQuery;
    StringField1: TStringField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    BCDField3: TBCDField;
    BCDField4: TBCDField;
    StringField2: TStringField;
    StringField3: TStringField;
    dsRashodCompanyByPostAddress: TDataSource;
    frxDBRashodCompanyByPostAddress: TfrxDBDataset;
    quRashodCompanyByPostAddressAddress: TStringField;
    quCountPoints: TRxQuery;
    quCountPointsCountPoints: TIntegerField;
    dsNaklTT: TDataSource;
    quNaklTT: TQuery;
    frxDBNaklTT: TfrxDBDataset;
    quNaklTTNom: TIntegerField;
    quNaklTTDateNakl: TDateTimeField;
    quNaklTTSumma: TBCDField;
    quNaklTTNomTT: TStringField;
    quNaklTTDopNomTT: TStringField;
    quNaklTTDateInsert: TDateTimeField;
    quNaklTTUserName: TStringField;
    quNaklTTKolDopList: TSmallintField;
    quNaklTTNaklNo: TIntegerField;
    quNaklTTName: TStringField;
    quNaklRTipTara: TSmallintField;
    quNaklRVidNaklNo: TSmallintField;
    quNaklRAllSumma: TBCDField;
    quNaklRSummaRetTara: TBCDField;
    quNaklPVidNaklNo: TSmallintField;
    quNaklPSummaIn: TBCDField;
    quNaklPSummaRetTara: TBCDField;
    frxDBNaklRBreak: TfrxDBDataset;
    dsNaklRBreak: TDataSource;
    quNaklRBreak: TRxQuery;
    quNaklRBreakDateNakl: TDateTimeField;
    quNaklRBreakSummaOut: TBCDField;
    quNaklRBreakNamePost: TStringField;
    quNaklRBreakVidNaklName: TStringField;
    quNaklRBreakVidNaklNo: TSmallintField;
    quNaklRBreakSummaCorrect: TBCDField;
    spOtchetObolonNewAddr: TStringField;
    spOtchetObolonNewGroupSotrudName: TStringField;
    SaveDialogForExcel: TSaveDialog;
    frxDBCountPoints: TfrxDBDataset;
    frxDBService: TfrxDBDataset;
    frxDBOtchetObolonSumRozn: TfrxDBDataset;
    frxReport9: TfrxReport;
    quSotrudFirmTipAddrName: TStringField;
    quNaklRBreakNom: TStringField;
    frxReport14: TfrxReport;
    QCompany: TQuery;
    spOstatokTovara: TStoredProc;
    frxDBOstatokTovara: TfrxDBDataset;
    spOstatokTovaraNameTovar: TStringField;
    spOstatokTovaraEdIzm: TStringField;
    spOstatokTovaraKol: TBCDField;
    spOstatokTovaraBalanStoimzaed: TBCDField;
    spOstatokTovaraPrice3: TBCDField;
    spOstatokTovaraExpDate: TDateTimeField;
    frxReport13: TfrxReport;
    spOtchetObolonNewKEG5: TBCDField;
    spOtchetObolonNewKEG6: TBCDField;
    spOtchetObolonNewKEG7: TBCDField;
    frxReport10: TfrxReport;
    frxROstatokTovara: TfrxReport;
    frxReport3: TfrxReport;
    frxReport4: TfrxReport;
    frxReport5: TfrxReport;
    frxReport6: TfrxReport;
    frxReport7: TfrxReport;
    frxReport1: TfrxReport;
    frxReport11: TfrxReport;
    frxReport12: TfrxReport;
    quSotrudFirmPhoneTT: TStringField;
    frxReport8: TfrxReport;
    frxReport2: TfrxReport;
    quOstatokOnDate: TRxQuery;
    quOstatokOnDateNameTovar: TStringField;
    quOstatokOnDateLiters: TBCDField;
    quOstatokOnDateAvgPriceIn: TBCDField;
    quOstatokOnDateSumma: TBCDField;
    quOstatokOnDateSummaLiters: TBCDField;
    quOstatokOnDateCompanyName: TStringField;
    quOstatokOnDateKol: TBCDField;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quNaklRCalcFields(DataSet: TDataSet);
    procedure quNaklPCalcFields(DataSet: TDataSet);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport4GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport5GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quBreakExpeditorCalcFields(DataSet: TDataSet);
    procedure frxReport11GetValue(const ParName: String;
      var ParValue: Variant);
    procedure FormCreate(Sender: TObject);
    procedure frxReport12GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport13GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport14GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport7GetValue(const VarName: String;
      var Value: Variant);
    procedure frxReport8GetValue(const VarName: String;
      var Value: Variant);
    procedure frxROstatokTovaraGetValue(const VarName: String;
      var Value: Variant);

  private
    { Private declarations }
    RepTitle:string;
    NamePeriodPrev,NamePeriodCurr:string;
    lWithKPK : Boolean;
    Data1: String;
  public
    { Public declarations }
  end;

var
  fmOtchets2: TfmOtchets2;
  procedure UsersKolNakl(WithKPK:Boolean=False);
  procedure OtchetNaklTT;
  procedure OstatokOnDay(All:Boolean);
  procedure OtchetNaklP;
  procedure OtchetNaklPFull;
  procedure OtchetNaklR;
  procedure OtchetNaklRCorrect;
  procedure OtchetNaklRFull;
  procedure OtchetObolon;
  procedure OtchetObolonFull;
  procedure OtchetObolonKEG;
  procedure BreakExpeditors;
  procedure SotrudFirm(Sotruds:string);
  procedure UsersNaklRCompany;
  procedure SaleCompanyTovarGroupByPost;
  procedure SaleCompanyTovarGroupByPostAddress;
  procedure SaleCompanyTovarGroupByPostAddressKEG; 
  procedure OstatokTovara() ;
implementation

uses GetDate0, SelectCompany0, SelTip, SelService0, SelectPosts0, GetMonth0,
  Utils, data, SelectVidNakl0, SelectTaraTovar0, SelectVidNakl1,
  SelectItem0, SelectSotrud0, SelectGroupSotrud0, IUtils;

{$R *.DFM}

procedure OstatokTovara() ;
var
 Period:TPeriodDate;
 CompanyNo: ansistring;
begin
 Period:=ZapDate(1);
 fmOtchets2:=TfmOtchets2.Create(Application);
 fmOtchets2.Data1:=DateToStr(Period[1]);
 fmOtchets2.QCompany.Active:=false;
 fmOtchets2.QCompany.Active:=true;
 Screen.Cursor:=crHourGlass;
 CompanyNo:='';
 While Not fmOtchets2.QCompany.Eof do
      begin
      CompanyNo:=CompanyNo+','+IntToStr(fmOtchets2.QCompany.FieldValues['CompanyNo']);
      fmOtchets2.QCompany.Next;
      end;
 Delete(CompanyNo,1,1);
 //CompanyNo:='('+CompanyNo+')';
 fmOtchets2.spOstatokTovara.ParamByName('@DateOst').AsDate:=Period[1];
 //fmOtchets2.spOstatokTovara.ParamByName('@Companyes').Size:=2000;
 fmOtchets2.spOstatokTovara.ParamByName('@Companyes').AsString:=CompanyNo;
 fmOtchets2.spOstatokTovara.Open;
 Screen.Cursor:=crDefault;
 fmOtchets2.frxROstatokTovara.LoadFromFile(PathFR3+'OstatokTovara.fr3');
 fmOtchets2.frxROstatokTovara.ShowReport(true);
 fmOtchets2.Free;

end;
procedure OtchetNaklTT;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   RepTitle:='Отчет по печати товарно-транспортных накладных за ';
   if Period[1] = Period[2] then RepTitle:= RepTitle+ DateToStr(Period[1]) + ' г.'
   else RepTitle:= RepTitle+ ' период с ' +DateToStr(Period[1])+' по '+DateToStr(Period[2])+ ' г.';
   quNaklTT.Close;
   quNaklTT.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklTT.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklTT.Open;
   frxReport13.LoadFromFile(PathFR3+'OtchetNaklTT0.fr3');
   Screen.Cursor:=crDefault;
   frxReport13.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quNaklTT.close;
 fmOtchets2.Free;
 end;
end;

procedure SaleCompanyTovarGroupByPostAddress;
var
 Period:TPeriodDate;
 Companyes,Vidnakl,Sotruds:string;
 i:integer;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Companyes:=SelectCompany;
 if Companyes='' then exit;

 Vidnakl:=SelectVidNakl;
 if Vidnakl='' then exit;

 if data.UsersGroups <> '' then
  begin
   Sotruds:=SelectSotrud;
   if Sotruds='' then exit;
  end
 else
  begin
   i:=SelectItem('Выбор',['Без выбора ТП','С выбором ТП']);
    if i=1 then
     begin
      Sotruds:=SelectSotrud;
      if Sotruds='' then exit;
     end
    else
     Sotruds:='-1';
  end;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   RepTitle:='Отпуск за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   quCompany.MacroByName('Companyes').AsString:=Companyes;
   quCompany.Open;
   quRashodCompanyByPostAddress.ParamByName('DateBegin').AsDate:=Period[1];
   quRashodCompanyByPostAddress.ParamByName('DateEnd').AsDate:=Period[2];
   quRashodCompanyByPostAddress.MacroByName('VidNakl').AsString:=Vidnakl;
   quRashodCompanyByPostAddress.MacroByName('Companyes').AsString:=Companyes;
   quRashodCompanyByPostAddress.MacroByName('_Sotruds').AsString:= iif(Sotruds = '-1','',' and NaklR.SotrudNo in '+Sotruds);
   quRashodCompanyByPostAddress.Open;

   quCountPoints.ParamByName('DateBegin').AsDate:=Period[1];
   quCountPoints.ParamByName('DateEnd').AsDate:=Period[2];
   quCountPoints.MacroByName('VidNakl').AsString:=Vidnakl;
   quCountPoints.MacroByName('Companyes').AsString:=Companyes;
   quCountPoints.Open;


   frxReport12.LoadFromFile(PathFR3+'SaleCompanyByPostAddress0.fr3');
   Screen.Cursor:=crDefault;
   frxReport12.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quCountPoints.close;
 fmOtchets2.quRashodCompanyByPostAddress.Close;
 fmOtchets2.quCompany.Close;
 fmOtchets2.Free;
 end;
end;

procedure UsersKolNakl(WithKPK:Boolean=False);
var
 Period:TPeriodDate;
begin

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   lWithKPK := WithKPK;
   RepTitle:=DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   spUsersKolNakl.ParamByName('@DateBegin').AsDate:=Period[1];
   spUsersKolNakl.ParamByName('@DateEnd').AsDate:=Period[2];
   spUsersKolNakl.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   if lWithKPK then frxReport1.LoadFromFile(PathFR3+'UsersKolNakl1.fr3')
               else frxReport1.LoadFromFile(PathFR3+'UsersKolNakl0.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmOtchets2.spUsersKolNakl.Close;
 fmOtchets2.Free;
 end
end;

procedure TfmOtchets2.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  if lWithKPK then ParValue:=RepTitle+'(c учетом наборки с КПК)'
              else ParValue:=RepTitle;
end;


procedure OstatokOnDay(All:Boolean);
var
 Period:TPeriodDate;
 Companyes:ansistring;
begin
 Period:=ZapDate(1);
 if Period[1]=0 then exit;
if not All then
            Companyes:=SelectCompany
           else Companyes := '(SELECT CompanyNo FROM Company)';
 if Companyes='' then exit;
 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   RepTitle:='Остаток на '+DateToStr(Period[1]);
   quCompany.MacroByName('Companyes').AsString:=Companyes;
   quCompany.Open;
   //quOstatokOnDate.Close;
   //quOstatokOnDate.SQL.Clear;
   spOstatokOnDate.Parameters.FindParam('@DateOst').Value:=Period[1];
   spOstatokOnDate.Parameters.FindParam('@Companyes').Value:=Companyes;
   spOstatokOnDate.Open;
   //spOstatokOnDate.ExecProc;
   Screen.Cursor:=crDefault;
   frxReport2.LoadFromFile(PathFR3+'OstatokOnDate1.fr3',True);
   frxReport2.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quCompany.Close;
 fmOtchets2.spOstatokOnDate.Close;
 fmOtchets2.Free;
 end;
end;

procedure OtchetNaklP;
var
 Period:TPeriodDate;
 Tip:string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Tip:=SelectTip(data.CodeAccess<=2);
 if Tip='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   if Period[1]=Period[2] then
    RepTitle:='за '+DateToStr(Period[1])
   else
    RepTitle:='c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

   quNaklP.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklP.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklP.MacroByName('Tip').AsString:=Tip;

   quNaklP.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport4.LoadFromFile(PathFR3+'OtchetNaklP0.fr3');
   Screen.Cursor:=crDefault;
   frxReport4.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quNaklP.Close;
 fmOtchets2.Free;
 end;
end;

procedure OtchetNaklPFull;
var
 Period:TPeriodDate;
 Tip,VidNakl :string;
 TipSelect : integer;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Tip:=SelectTip(data.CodeAccess<=2);
 if Tip='' then exit;

 VidNakl:=SelectVidNaklP;
  if VidNakl='' then exit;

 TipSelect := SelectTaraTovar;
  if TipSelect = -1 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   if Period[1]=Period[2] then
    RepTitle:='за '+DateToStr(Period[1])
   else
    RepTitle:='c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

   quNaklP.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklP.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklP.MacroByName('Tip').AsString:=Tip;
   quNaklP.MacroByName('_where').AsString := '(NaklP.VidNaklNo IN ' +VidNakl+') ';

   case TipSelect of
    0: quNaklP.MacroByName('_where').AsString := quNaklP.MacroByName('_where').AsString +
     ' and (exists(select * from Prihod where NaklP.NaklNo=Prihod.NaklNo)) '; // с товаром
    1: quNaklP.MacroByName('_where').AsString := quNaklP.MacroByName('_where').AsString +
     ' and (exists(select * from PrihodTara where NaklP.NaklNo=PrihodTara.NaklNo))';// с тарой
    2:  ;// Все
    3: quNaklP.MacroByName('_where').AsString := quNaklP.MacroByName('_where').AsString +
     ' and (not (exists(select * from Prihod where NaklP.NaklNo=Prihod.NaklNo)))'; // только тара
    4: quNaklP.MacroByName('_where').AsString := quNaklP.MacroByName('_where').AsString +
     ' and (not (exists(select * from PrihodTara where NaklP.NaklNo=PrihodTara.NaklNo)))';// только товар
   end;
   quNaklP.MacroByName('_order').AsString := ' VidNaklP.VidNaklNo, DateNakl,Nom';

   quNaklP.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport4.LoadFromFile(PathFR3+'OtchetNaklP1.fr3');
   Screen.Cursor:=crDefault;
   frxReport4.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quNaklP.Close;
 fmOtchets2.Free;
 end;
end;

procedure OtchetNaklR;
var
 Period:TPeriodDate;
 Tip,Services:string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Tip:=SelectTip(data.CodeAccess<=2);
 if Tip='' then exit;

 Services:=SelectService;
 if Services='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   if Period[1]=Period[2] then
    RepTitle:='за '+DateToStr(Period[1])
   else
    RepTitle:='c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

   quNaklR.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklR.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklR.MacroByName('Tip').AsString:=Tip;
   quNaklR.MacroByName('Services').AsString:=Services;

   quService.MacroByName('Services').AsString:=Services;
   quService.Open;

   quNaklR.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport3.LoadFromFile(PathFR3+'OtchetNaklR0.fr3');
   Screen.Cursor:=crDefault;
   frxReport3.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quNaklR.Close;
 fmOtchets2.quService.Close;
 fmOtchets2.Free;
 end;
end;

procedure OtchetNaklRFull;
var
 Period:TPeriodDate;
 Tip,Services,VidNakl :string;
 TipSelect : integer;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Tip:=SelectTip(data.CodeAccess<=2);
 if Tip='' then exit;

 Services:=SelectService;
 if Services='' then exit;

  VidNakl:=SelectVidNakl;
  if VidNakl='' then exit;

  TipSelect := SelectTaraTovar;
  if TipSelect = -1 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   if Period[1]=Period[2] then
    RepTitle:='за '+DateToStr(Period[1])
   else
    RepTitle:='c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

   quNaklR.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklR.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklR.MacroByName('Tip').AsString:=Tip;
   quNaklR.MacroByName('Services').AsString:=Services;
   quNaklR.MacroByName('_where').AsString := '(NaklR.VidNaklNo IN ' +VidNakl+') ';
   case TipSelect of
    0: quNaklR.MacroByName('_where').AsString := quNaklR.MacroByName('_where').AsString +
     ' and (exists(select * from Rashod where NaklR.NaklNo=Rashod.NaklNo)) '; // с товаром
    1: quNaklR.MacroByName('_where').AsString := quNaklR.MacroByName('_where').AsString +
     ' and (exists(select * from RashodTara where NaklR.NaklNo=RashodTara.NaklNo))';// с тарой
    2:  ;// Все
    3: quNaklR.MacroByName('_where').AsString := quNaklR.MacroByName('_where').AsString +
     ' and (not (exists(select * from Rashod where NaklR.NaklNo=Rashod.NaklNo)))'; // только тара
    4: quNaklR.MacroByName('_where').AsString := quNaklR.MacroByName('_where').AsString +
     ' and (not (exists(select * from RashodTara where NaklR.NaklNo=RashodTara.NaklNo)))';// только товар
   end;
   quService.MacroByName('Services').AsString:=Services;
   quService.Open;

   quNaklR.MacroByName('_order').AsString := ' VidNaklR.VidNaklNo, DateNakl,Nom';

   quNaklR.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport3.LoadFromFile(PathFR3+'OtchetNaklR1.fr3');
   Screen.Cursor:=crDefault;
   frxReport3.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quNaklR.Close;
 fmOtchets2.quService.Close;
 fmOtchets2.Free;
 end;
end;

procedure TfmOtchets2.quNaklRCalcFields(DataSet: TDataSet);
begin
 case quNaklRTipTara.AsInteger of
 1: //официальная
  begin
   quNaklRSummaAll.AsFloat:=quNaklRSumma.AsFloat+quNaklRSummaTara.AsFloat;
   quNaklRSummaDolgCalc.AsFloat:=quNaklRSummaDolg.AsFloat+quNaklRSummaDolgTara.AsFloat;
   quNaklRSummaTaraCalc.AsFloat:=quNaklRSummaTara.AsFloat;
  end;
 2,5:
  begin
   quNaklRSummaAll.AsFloat:=quNaklRSumma.AsFloat;
   quNaklRSummaDolgCalc.AsFloat:=quNaklRSummaDolg.AsFloat;
   quNaklRSummaTaraCalc.AsFloat:=0;
  end;
 3,4://продажа и на долг
  begin
   quNaklRSummaAll.AsFloat:=quNaklRSumma.AsFloat+quNaklRSummaTara.AsFloat;
   quNaklRSummaDolgCalc.AsFloat:=quNaklRSummaDolg.AsFloat;
   quNaklRSummaTaraCalc.AsFloat:=0;
  end;
 end;
end;

procedure TfmOtchets2.quNaklPCalcFields(DataSet: TDataSet);
begin
 if quNaklPTipTara.AsInteger=1 then
  begin
   quNaklPSummaAll.AsFloat:=quNaklPSumma.AsFloat+quNaklPSummaTara.AsFloat;
   quNaklPSummaDolgCalc.AsFloat:=quNaklPSummaDolg.AsFloat+quNaklPSummaDolgTara.AsFloat;
   quNaklPSummaTaraCalc.AsFloat:=quNaklPSummaTara.AsFloat;
  end
 else
  begin
   quNaklPSummaAll.AsFloat:=quNaklPSumma.AsFloat;
   quNaklPSummaDolgCalc.AsFloat:=quNaklPSummaDolg.AsFloat;
   quNaklPSummaTaraCalc.AsFloat:=0;
  end;
end;

procedure TfmOtchets2.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:='Отчет по расходным накладным '+RepTitle;
  end;

 if ParName='RepTitle1' then
  begin
   ParValue:='Реестр расходных накладных '+RepTitle;
  end;

//quNaklR."SummaRetTara"
 if ParName='sRetTara' then
  begin
   if quNaklRSummaRetTara.asFloat <> 0 then
               ParValue:=format('%.2f',[quNaklRSummaRetTara.asFloat])
               else ParValue:='';
  end;
//quNaklR."SummaBreak"

 if ParName='sSummaBreak' then
  begin
   if quNaklRSummaBreak.asFloat <> 0 then
               ParValue:=format('%.2f',[quNaklRSummaBreak.asFloat])
               else ParValue:='';
  end;
//quNaklR."SummaSub"

 if ParName='sSummaSub' then
  begin
   if quNaklRSummaSub.asFloat <> 0 then
               ParValue:=format('%.2f',[quNaklRSummaSub.asFloat])
               else ParValue:='';
  end;

//quNaklR."SummaAdd"

 if ParName='sSummaAdd' then
  begin
   if quNaklRSummaAdd.asFloat <> 0 then
               ParValue:=format('%.2f',[quNaklRSummaAdd.asFloat])
               else ParValue:='';
  end;



 if ParName='ServiceNames' then
  begin
   ParValue:='';
   quService.First;
   while not quService.Eof do
    begin
     ParValue:=ParValue+quServiceServiceName.AsString+' ';
     quService.Next;
    end;
  end;
end;

procedure TfmOtchets2.frxReport4GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:='Отчет по приходным накладным '+RepTitle;
  end;
 if ParName='RepTitle1' then
  begin
   ParValue:='Реестр приходных накладных '+RepTitle;
  end;
 if ParName='SummaIn' then
  begin
   if quNaklPSummaIn.asFloat <> 0 then
               ParValue:=format('%.2f',[quNaklPSummaIn.asFloat])
               else ParValue:='';
  end;

 if ParName='SummaRetTara' then
  begin
   if quNaklPSummaRetTara.asFloat <> 0 then
               ParValue:=format('%.2f',[quNaklPSummaRetTara.asFloat])
               else ParValue:='';
  end;

end;

procedure OtchetObolon;
var
 Posts:string;
 Period:TPeriodDate;
 Year,Month,Day:word;
begin
 Period:=GetMonth;
 //Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Posts:=SelectPosts;
 if Posts='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   spOtchetObolon.ParamByName('@DateBegin').AsDate:=Period[1];
   spOtchetObolon.ParamByName('@DateEnd').AsDate:=Period[2];
   spOtchetObolon.ParamByName('@DateEndP').AsDate:=IncMonth(Period[2],-1);

   spOtchetObolonSumRozn.ParamByName('@DateBegin').AsDate:=Period[1];
   spOtchetObolonSumRozn.ParamByName('@DateEnd').AsDate:=Period[2];
   spOtchetObolonSumRozn.ParamByName('@DateEndP').AsDate:=IncMonth(Period[2],-1);


   DecodeDate(Period[1],Year,Month,Day);
   if Period[2]=(Period[1]+DaysPerMonth(Year,Month)-1) then
    NamePeriodCurr:=format('%s %d',[MonthToString(Month,False),Year])
   else
    NamePeriodCurr:=DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   if Month=1 then
    begin
     if Period[2]=(Period[1]+DaysPerMonth(Year,Month)-1) then
      NamePeriodPrev:=format('%s %d',[MonthToString(12,False),Year-1])
     else
      NamePeriodPrev:=DateToStr(EncodeDate(Year-1,12,Day))+' - '+DateToStr(IncMonth(Period[2],-1));
     spOtchetObolon.ParamByName('@DateBeginP').AsDate:=EncodeDate(Year-1,12,Day);
     spOtchetObolonSumRozn.ParamByName('@DateBeginP').AsDate:=EncodeDate(Year-1,12,Day)
    end
   else
    begin
     if Period[2]=(Period[1]+DaysPerMonth(Year,Month)-1) then
      NamePeriodPrev:=format('%s %d',[MonthToString(Month-1,False),Year])
     else
      NamePeriodPrev:=DateToStr(EncodeDate(Year,Month-1,Day))+' - '+DateToStr(IncMonth(Period[2],-1));
     spOtchetObolon.ParamByName('@DateBeginP').AsDate:=EncodeDate(Year,Month-1,Day);
     spOtchetObolonSumRozn.ParamByName('@DateBeginP').AsDate:=EncodeDate(Year,Month-1,Day);
    end;
   spOtchetObolon.ParamByName('@Posts').AsString :=Posts;
   spOtchetObolonSumRozn.ParamByName('@Posts').AsString:=Posts;
   spOtchetObolon.Open;
   spOtchetObolonSumRozn.Open;

   quPostObolon.ParamByName('DateBegin').AsDate:=Period[1];
   quPostObolon.ParamByName('DateEnd').AsDate:=Period[2];
   quPostObolon.MacroByName('Posts').AsString:=Posts;
   quPostObolon.Open;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport5.LoadFromFile(PathFR3+'OtchetObolon0.fr3');
   Screen.Cursor:=crDefault;
   frxReport5.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.spOtchetObolon.Close;
 fmOtchets2.spOtchetObolonSumRozn.Close;
 fmOtchets2.quPostObolon.Close;
 fmOtchets2.Free;
 end;
end;

procedure OtchetObolonFull;
var
 Period:TPeriodDate;
 Year,Month,Day:word;
begin
 Period:=GetMonth;
 //Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   spOtchetObolon.ParamByName('@DateBegin').AsDate:=Period[1];
   spOtchetObolon.ParamByName('@DateEnd').AsDate:=Period[2];
   spOtchetObolon.ParamByName('@DateEndP').AsDate:=IncMonth(Period[2],-1);

   DecodeDate(Period[1],Year,Month,Day);
   if Period[2]=(Period[1]+DaysPerMonth(Year,Month)-1) then
    NamePeriodCurr:=format('%s %d',[MonthToString(Month,False),Year])
   else
    NamePeriodCurr:=DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   if Month=1 then
    begin
     if Period[2]=(Period[1]+DaysPerMonth(Year,Month)-1) then
      NamePeriodPrev:=format('%s %d',[MonthToString(12,False),Year-1])
     else
      NamePeriodPrev:=DateToStr(EncodeDate(Year-1,12,Day))+' - '+DateToStr(IncMonth(Period[2],-1));
     spOtchetObolon.ParamByName('@DateBeginP').AsDate:=EncodeDate(Year-1,12,Day);
    end
   else
    begin
     if Period[2]=(Period[1]+DaysPerMonth(Year,Month)-1) then
      NamePeriodPrev:=format('%s %d',[MonthToString(Month-1,False),Year])
     else
      NamePeriodPrev:=DateToStr(EncodeDate(Year,Month-1,Day))+' - '+DateToStr(IncMonth(Period[2],-1));
     spOtchetObolon.ParamByName('@DateBeginP').AsDate:=EncodeDate(Year,Month-1,Day);
    end;
   spOtchetObolon.ParamByName('@Posts').AsString :='(select PostNo from Post)';
   spOtchetObolon.Open;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport5.LoadFromFile(PathFR3+'OtchetObolon1.fr3');
   Screen.Cursor:=crDefault;
   frxReport5.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.spOtchetObolon.Close;
 fmOtchets2.Free;
 end;
end;

procedure OtchetObolonKeg;
var
 Period   : TPeriodDate;
 i        : integer;
 Sotruds, GroupSotruds  : string;
begin
 // Period:=GetMonth;
 Period:=ZapDate(3);
 if Period[1]=0 then exit;
 GroupSotruds:= '';
 Sotruds := '';
 i:= SelectItem('Выбор',[' По всем агентам ',' По выбранным группам ',' По выбранным агентам ']);
 case i of
  0 : Sotruds := '';
  1 : begin
       GroupSotruds := SelectGroupSotrud;
       if GroupSotruds = '' then Exit;
      end;
  2 : begin
       Sotruds := SelectSotrud;
       if Sotruds = '' then Exit;
      end
 else Exit;
 end;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   if i = 1 then
     begin
       quWork.SQL.Clear;
       quWork.SQL.Add(' SELECT SotrudNo FROM Sotrud '+
                      ' WHERE Sotrud.GroupNo IN ' +  GroupSotruds);
       quWork.Open;
       Sotruds := '';
       while not quWork.Eof do
         begin
           if Sotruds <> '' then Sotruds := Sotruds + ',';
           Sotruds := Sotruds + quWork.FieldByName('SotrudNo').AsString;
           quWork.Next;
         end;
       Sotruds := '('+Sotruds+')';
     end;
   NamePeriodCurr:=DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   spOtchetObolonNew.ParamByName('@Sotruds').AsString:=Sotruds;
   spOtchetObolonNew.ParamByName('@DateBegin').AsDate:=Period[1];
   spOtchetObolonNew.ParamByName('@DateEnd').AsDate:=Period[2];
   spOtchetObolonNew.Open;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport10.LoadFromFile(PathFR3+'OtchetObolonKeg0.fr3', true);
   Screen.Cursor:=crDefault;
   frxReport10.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.spOtchetObolonNew.Close;
 fmOtchets2.Free;
 end;
end;

procedure TfmOtchets2.frxReport5GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='NamePeriodCurr' then
  ParValue:=NamePeriodCurr;

 if ParName='NamePeriodPrev' then
  ParValue:=NamePeriodPrev;

end;


procedure BreakExpeditors;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   RepTitle:='Отчет по бою '+DateToStr(Period[1]);
   if Period[1]<>Period[2] then
    RepTitle:=RepTitle+' - '+DateToStr(Period[2]);
   quBreakExpeditor.ParamByName('DateBegin').AsDate:=Period[1];
   quBreakExpeditor.ParamByName('DateEnd').AsDate:=Period[2];
   quBreakExpeditor.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport7.LoadFromFile(PathFR3+'ExpeditorBreak0.fr3');
   Screen.Cursor:=crDefault;
   frxReport7.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quBreakExpeditor.Close;
 fmOtchets2.Free;
 end;
end;

procedure TfmOtchets2.quBreakExpeditorCalcFields(DataSet: TDataSet);
begin
 quBreakExpeditorPercentBreak.AsCurrency:=(quBreakExpeditorSummaBreak.AsCurrency/quBreakExpeditorSummaNakl.AsCurrency)*100;
end;

procedure SotrudFirm(Sotruds:string);
begin
 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select SotrudName from Sotrud where SotrudNo in '+Sotruds);
   quWork.Open;
   if quWork.RecordCount>1 then
    RepTitle:='Список фирм закрепленных за торговыми агентами :'
   else
    RepTitle:='Список фирм закрепленных за торговым агентом :';
   while not quWork.Eof do
    begin
     RepTitle:=RepTitle+quWork.FieldByName('SotrudName').AsString+',';
     quWork.Next;
    end;
   quWork.Close;
   RepTitle[Length(RepTitle)]:=' ';
   quSotrudFirm.MacroByName('_sotruds').AsString:=Sotruds;
   quSotrudFirm.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport8.LoadFromFile(PathFR3+'SotrudFirm0.fr3');
   Screen.Cursor:=crDefault;
   frxReport8.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quSotrudFirm.Close;
 fmOtchets2.Free;
 end;
end;

procedure UsersNaklRCompany;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   RepTitle:='Отчет по наборке '+DateToStr(Period[1]);
   if Period[1]<>Period[2] then
    RepTitle:=RepTitle+' - '+DateToStr(Period[2]);
   quUsersNaklRCompany.ParamByName('DateBegin').AsDate:=Period[1];
   quUsersNaklRCompany.ParamByName('DateEnd').AsDate:=Period[2];
   quUsersNaklRCompany.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport9.LoadFromFile(PathFR3+'UsersNaklRCompany0.fr3');
   Screen.Cursor:=crDefault;
   frxReport9.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.Free;
 end;
end;

procedure SaleCompanyTovarGroupByPost;
var
 Period:TPeriodDate;
 Companyes,Vidnakl,Buhs,Sotruds:string;
 i:integer;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Companyes:=SelectCompany;
 if Companyes='' then exit;

 Buhs:=SelectTip(data.CodeAccess<=2);
 if Buhs='' then exit;

 Vidnakl:=SelectVidNakl;
 if Vidnakl='' then exit;

 if data.UsersGroups <> '' then
  begin
   Sotruds:=SelectSotrud;
   if Sotruds='' then exit;
  end
 else
  begin
   i:=SelectItem('Выбор',['Без выбора ТП','С выбором ТП']);
    if i=1 then
     begin
      Sotruds:=SelectSotrud;
      if Sotruds='' then exit;
     end
    else
     Sotruds:='-1';
  end;

 //ShowMessage(Sotruds);

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   RepTitle:='Отпуск за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   quCompany.MacroByName('Companyes').AsString:=Companyes;
   quCompany.Open;
   quRashodCompanyByPost.ParamByName('DateBegin').AsDate:=Period[1];
   quRashodCompanyByPost.ParamByName('DateEnd').AsDate:=Period[2];
   quRashodCompanyByPost.MacroByName('VidNakl').AsString:=Vidnakl;
   quRashodCompanyByPost.MacroByName('Companyes').AsString:=Companyes;
   quRashodCompanyByPost.MacroByName('Buhs').AsString:=Buhs;
   quRashodCompanyByPost.MacroByName('_Sotruds').AsString:= iif(Sotruds = '-1','',' and NaklR.SotrudNo in '+Sotruds);
   quRashodCompanyByPost.Open;

   frxReport11.LoadFromFile(PathFR3+'SaleCompanyByPost0.fr3');
   Screen.Cursor:=crDefault;
   frxReport11.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quRashodCompanyByPost.Close;
 fmOtchets2.quCompany.Close;
 fmOtchets2.Free;
 end;
end;

procedure TfmOtchets2.frxReport11GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

procedure TfmOtchets2.FormCreate(Sender: TObject);
begin
 lWithKPK := False;
end;

procedure TfmOtchets2.frxReport12GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
 if ParName='COUNTPOINTS' then
  ParValue:=quCountPointsCountPoints.asInteger;

end;

procedure TfmOtchets2.frxReport13GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
   ParValue:=RepTitle;
 if ParName='CountNakl' then
   ParValue:=quNaklTT.RecordCount;

end;
procedure OtchetNaklRCorrect;
var
 Period:TPeriodDate;
 Buhs,VidNakl :string;
 i : integer;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Buhs:=SelectTip(data.CodeAccess<=2);
 if Buhs='' then exit;


 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 i:=SelectItem('Сортировка',['По дате','По покупателям']);
 if i=-1 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   if Period[1]=Period[2] then
    RepTitle:='за '+DateToStr(Period[1])
   else
    RepTitle:='c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
    quNaklRBreak.MacroByName('Vidnakls').AsString:=Vidnakl;
    quNaklRBreak.MacroByName('Buhs').AsString:=Buhs;
    quNaklRBreak.ParamByName('DateBegin').AsDate:=Period[1];
    quNaklRBreak.ParamByName('DateEnd').AsDate:=Period[2];
   ChDir(ExtractFilePath(ParamStr(0)));
   case i of
    0:begin
       quNaklRBreak.MacroByName('_order').AsString:='NaklR.VidNaklNo,NaklR.DateNakl,NaklR.Nom';
       frxReport14.LoadFromFile(PathFR3+'OtchetNaklR3.fr3');
      end;
    1:begin
       quNaklRBreak.MacroByName('_order').AsString:='NaklR.VidNaklNo,Post.Name,NaklR.DateNakl,NaklR.Nom';
       frxReport14.LoadFromFile(PathFR3+'OtchetNaklR2.fr3');
      end;
   end;

   quNaklRBreak.Open;
   Screen.Cursor:=crDefault;
   frxReport14.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quNaklRBreak.Close;
 fmOtchets2.Free;
 end;
end;


procedure TfmOtchets2.frxReport14GetValue(const ParName: String;
  var ParValue: Variant);
begin
   if ParName='RepTitle' then
   ParValue:='Реестр корретировок '+RepTitle;

end;

procedure TfmOtchets2.frxReport7GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='RepTitle' then
  begin
   Value:=RepTitle;
  end;
end;

procedure TfmOtchets2.frxReport8GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='RepTitle' then
  begin
   Value:=RepTitle;
  end;
end;

procedure TfmOtchets2.frxROstatokTovaraGetValue(const VarName: String;
  var Value: Variant);
begin
  if VarName='data' then
  begin
   Value:='Остатки на дату: '+Data1 ;
  end;
end;

procedure SaleCompanyTovarGroupByPostAddressKEG;
var
 Period:TPeriodDate;
 Companyes,Vidnakl:string;

begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Vidnakl:=SelectVidNakl;
 if Vidnakl='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets2:=TfmOtchets2.Create(Application);
 try
 with fmOtchets2 do
  begin
   Companyes:='';
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT CompanyNo FROM Tovar,Tara,TaraToTovar TTT WHERE Tovar.TovarNo=TTT.TovarNo'+
                  ' and Tara.TaraNo=TTT.TaraNo and Tara.TipTaraNo =3');
   quWork.Open;
   while not quWork.Eof do
    begin
     Companyes:=Companyes+','+quWork.FieldByName('CompanyNo').AsString;
     quWork.Next;
    end;
   if Companyes<> '' then
    begin
     Delete(Companyes,1,1);
     Companyes:='('+Companyes+')';
    end
   else
    Companyes:='(0)';

   RepTitle:='Отпуск за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   quCompany.MacroByName('Companyes').AsString:=Companyes;
   quCompany.Open;
   quRashodCompanyByPostAddress.ParamByName('DateBegin').AsDate:=Period[1];
   quRashodCompanyByPostAddress.ParamByName('DateEnd').AsDate:=Period[2];
   quRashodCompanyByPostAddress.MacroByName('VidNakl').AsString:=Vidnakl;
   quRashodCompanyByPostAddress.MacroByName('Companyes').AsString:=Companyes;
   quRashodCompanyByPostAddress.MacroByName('_Sotruds').AsString:= '';
   quRashodCompanyByPostAddress.Open;

   quCountPoints.ParamByName('DateBegin').AsDate:=Period[1];
   quCountPoints.ParamByName('DateEnd').AsDate:=Period[2];
   quCountPoints.MacroByName('VidNakl').AsString:=Vidnakl;
   quCountPoints.MacroByName('Companyes').AsString:=Companyes;
   quCountPoints.Open;


   frxReport12.LoadFromFile(PathFR3+'SaleCompanyByPostAddress0.fr3');
   Screen.Cursor:=crDefault;
   frxReport12.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets2.quWork.Close;
 fmOtchets2.quCountPoints.close;
 fmOtchets2.quRashodCompanyByPostAddress.Close;
 fmOtchets2.quCompany.Close;
 fmOtchets2.Free;
 end;
end;


end.
