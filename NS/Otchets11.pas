unit Otchets11;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, frxClass, frxDBSet, frxVariables, RxQuery, DateUtil, ADODB,
  StdCtrls;

type
  TfmOtchets11 = class(TForm)
    dsDebtOutOnPost: TDataSource;
    spDebtOutOnPost: TStoredProc;
    frxDBDebtOutOnPost: TfrxDBDataset;
    spDebtOutOnPostName: TStringField;
    spDebtOutOnPostTipName: TStringField;
    spDebtOutOnPostSummaDolg: TBCDField;
    spDebtOutOnPostDayOut: TSmallintField;
    spDebtOutOnPostMinDate: TDateTimeField;
    spDebtOutOnPostSummaSale: TBCDField;
    spDebtOutOnPostSummaOplat: TBCDField;
    spDebtOutOnPostSummaOplatV: TBCDField;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    quSaldo: TRxQuery;
    quNaklP: TRxQuery;
    quNaklPDateNakl: TDateTimeField;
    quNaklPNom: TIntegerField;
    quNaklPSumma: TBCDField;
    quNaklPSummaDolg: TBCDField;
    quNaklPTipTara: TSmallintField;
    quNaklPSummaTara: TBCDField;
    quNaklPBuhName: TStringField;
    quNaklPSummaBreak: TBCDField;
    quSaldoSaldoBegin: TBCDField;
    quNaklR: TRxQuery;
    quNaklRNaklNo: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNom: TIntegerField;
    quNaklRSummaDolg: TBCDField;
    quNaklRVidNaklName: TStringField;
    quNaklRSumma: TBCDField;
    quNaklRSummaSaleTara: TBCDField;
    quNaklRSummaRetTara: TBCDField;
    quNaklRSummaKor: TBCDField;
    quNaklRBuhName: TStringField;
    quPlatR: TRxQuery;
    quPlatRDatePlat: TDateTimeField;
    quPlatRNom: TIntegerField;
    quPlatRSumma: TBCDField;
    quPlatRSpravka: TStringField;
    quPlatRNameBuh: TStringField;
    quPlatP: TRxQuery;
    quPlatPNom: TIntegerField;
    quPlatPDatePlat: TDateTimeField;
    quPlatPSumma: TBCDField;
    quPlatPSpravka: TStringField;
    quPlatPNameBuh: TStringField;
    quOtherDocP: TRxQuery;
    quOtherDocPDateDoc: TDateTimeField;
    quOtherDocPNameTipOtherDoc: TStringField;
    quOtherDocPSumma: TBCDField;
    quOtherDocPSpravka: TStringField;
    quOtherDocR: TRxQuery;
    DateTimeField1: TDateTimeField;
    StringField1: TStringField;
    BCDField1: TBCDField;
    StringField2: TStringField;
    quNaklRRet: TRxQuery;
    quNaklRRetNom: TStringField;
    quNaklRRetDateNakl: TDateTimeField;
    quNaklRRetSumma: TBCDField;
    quNaklRRetTipName: TStringField;
    quNaklRRetSummaRetTara: TBCDField;
    frxReport1: TfrxReport;
    GroupBox3: TGroupBox;
    spErrorLogisticsList: TStoredProc;
    spErrorLogisticsListDateNakl: TDateTimeField;
    spErrorLogisticsListNaklNo: TIntegerField;
    spErrorLogisticsListNom: TIntegerField;
    spErrorLogisticsListBuhName: TStringField;
    spErrorLogisticsListPostName: TStringField;
    spErrorLogisticsListSumSub: TBCDField;
    spErrorLogisticsListSumAdd: TBCDField;
    spErrorLogisticsListReason: TStringField;
    spErrorLogisticsListSotrud1: TStringField;
    spErrorLogisticsListSumOnS1: TBCDField;
    spErrorLogisticsListSotrud2: TStringField;
    spErrorLogisticsListSumOnS2: TBCDField;
    spErrorLogisticsSotrudList: TStoredProc;
    spErrorLogisticsSotrudListTipSotrud: TStringField;
    spErrorLogisticsSotrudListSotrud: TStringField;
    spErrorLogisticsSotrudListDateNakl: TDateTimeField;
    spErrorLogisticsSotrudListNaklNo: TIntegerField;
    spErrorLogisticsSotrudListNom: TIntegerField;
    spErrorLogisticsSotrudListPostName: TStringField;
    spErrorLogisticsSotrudListSumOnS1: TBCDField;
    spErrorLogisticsSotrud: TStoredProc;
    spErrorLogisticsSotrudTipSotrud: TStringField;
    spErrorLogisticsSotrudSotrud: TStringField;
    spErrorLogisticsSotrudSumOnS1: TBCDField;
    GroupBox4: TGroupBox;
    spTurnoverKEG: TStoredProc;
    spTurnoverKEGName: TStringField;
    spTurnoverKEGAddress: TStringField;
    spTurnoverKEGNameTara: TStringField;
    spTurnoverKEGDolg: TBCDField;
    spTurnoverKEGRashod: TBCDField;
    spTurnoverKEGTotal: TStoredProc;
    StringField5: TStringField;
    BCDField2: TBCDField;
    BCDField3: TBCDField;
    GroupBox5: TGroupBox;
    quSaleTovarGroup: TRxQuery;
    quSaleTovarGroupSotrudName: TStringField;
    quSaleTovarGroupTovarGroupName: TStringField;
    quSaleTovarGroupNameTovar: TStringField;
    quSaleTovarGroupKol: TBCDField;
    quSaleTovarGroupMakeWeight: TBCDField;
    quSaleTovarGroupKoeff: TBCDField;
    GroupBox6: TGroupBox;
    quSaleTovarGroup2: TRxQuery;
    quSaleTovarGroup2SotrudName: TStringField;
    quSaleTovarGroup2TovarGroupName: TStringField;
    quSaleTovarGroup2Kol: TBCDField;
    quSaleTovarGroup2Summa: TBCDField;
    quSaleTovarGroup2KolTT: TIntegerField;
    GroupBox7: TGroupBox;
    quDolgPostGroup: TRxQuery;
    SaveDialogForExcel: TSaveDialog;
    quDolgPostGroupBDEDesigner: TIntegerField;
    quDolgPostGroupBDEDesigner2: TDateTimeField;
    quDolgPostGroupBDEDesigner3: TDateTimeField;
    quDolgPostGroupBDEDesigner4: TStringField;
    quDolgPostGroupBDEDesigner5: TStringField;
    quDolgPostGroupBDEDesigner6: TStringField;
    quDolgPostGroupBDEDesigner7: TBCDField;
    quDolgPostGroupBDEDesigner8: TBCDField;
    quDolgPostGroupBDEDesigner9: TStringField;
    GroupBox8: TGroupBox;
    spVisitsPlanFact: TStoredProc;
    GroupBox9: TGroupBox;
    quNaklRM: TRxQuery;
    quNaklRMNaklNo: TIntegerField;
    quNaklRMNom: TIntegerField;
    quNaklRMDateNakl: TDateTimeField;
    quNaklRMName: TStringField;
    quNaklRMAddress: TStringField;
    quNaklRMSumma: TBCDField;
    quNaklRMSummaTara: TBCDField;
    quNaklRMSotrudName: TStringField;
    quNaklRMVidNaklName: TStringField;
    quNaklRMSummaPr: TBCDField;
    GroupBox10: TGroupBox;
    quPlat: TRxQuery;
    quPlatPlatNo: TIntegerField;
    quPlatNom: TIntegerField;
    quPlatDatePlat: TDateTimeField;
    quPlatName: TStringField;
    quPlatSumma: TBCDField;
    quPlatSummaPN: TBCDField;
    quNaklRMTipName: TStringField;
    quPlatTipName: TStringField;
    quPlatSotrudName: TStringField;
    quPlatNaklNo: TIntegerField;
    quPlatNomRN: TIntegerField;
    quPlatDateNakl: TDateTimeField;
    GroupBox11: TGroupBox;
    quPlatGr: TRxQuery;
    quPlatGrGroupSotrudName: TStringField;
    quPlatGrSotrudName: TStringField;
    quPlatGrSummaKASSA: TBCDField;
    quPlatGrSummaBank: TBCDField;
    quPlatGrSumma: TBCDField;
    quSaleTovarGroupWeight: TBCDField;

  private
    { Private declarations }
     RepTitle:string;
     SDate:string;
  public
    { Public declarations }
  end;

var
  fmOtchets11: TfmOtchets11;
  Category:TfrxVariable;
procedure DebtOutOnPost;
procedure OtchetPostNew;
procedure OtchetSubNaklList;
procedure OtchetSubNaklSotrudList;
procedure OtchetSubNaklSotrud;
procedure TurnoverKEG;
procedure SaleTovarGroup;
procedure SaleTovarGroup2;
procedure DolgPostGroup;
procedure VisitsPlanFact(Mode: integer);
procedure OtchetSotrud;
procedure SotrudPlat;
procedure SotrudGroupPlat;

implementation

uses GetDate0, SelectCompany0, SelTip, SelService0, SelectPosts0, GetMonth0,
  Utils, data, SelectVidNakl0, SelectTaraTovar0, SelectVidNakl1,
  SelectItem0, SelectSotrud0, SelectGroupSotrud0, IUtils, Post, dataPrint, SelectTipReason0, Sotrud,SelectTovarGroup0,
  GroupPost0, Variants;

{$R *.dfm}
procedure DebtOutOnPost;
var
 Period:TPeriodDate;

begin
 Period:=ZapDate(1);
 if Period[1]=0 then exit;

 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 with   fmOtchets11 do
  begin
   spDebtOutOnPost.ParamByName('@DateBegin').AsDate:= Period[1];
   spDebtOutOnPost.ParamByName('@DateEnd').AsDate:= Date();
//   Application.MessageBox(Period[1],'',0);
   spDebtOutOnPost.Open;

   frxReport1.LoadFromFile(PathFR3+'DebtOutOnPost.fr3');

   frxReport1.Variables.Clear;
//   Category := frxReport1.Variables.Add;
//   Category.Name := ' '+'C1';
//   frxReport1.Variables['RepTitle']:= ''''+'Дебеторы за период с '+DateToStr(Period[1])+' по '+DateToStr(Date())+'''';
   frxReport1.Script.Variables['RepTitle']:= 'Дебеторы за период с '+DateToStr(Period[1])+' по '+DateToStr(Date());


   frxReport1.ShowReport;
   end;
 finally
  fmOtchets11.spDebtOutOnPost.Close;
  fmOtchets11.Free;
 end


end;

procedure OtchetPostNew;
var
 RetPost:TRetPost;
 Tip:string;
 Period:TPeriodDate;
 PostNo:integer;
 NamePost:string;
 SaldoBegin:double;
 SaldoEnd:double;

 // DateBegin,DateEnd:TDateTime;


begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;
 tip:=SelectTip(data.CodeAccess<=2);
 if Tip='' then exit;
 Period:=ZapDate(4);
 if Period[1]=0 then exit;
 //create
 Screen.Cursor:=crHourGlass;
 fmOtchets11:= TfmOtchets11.Create(Application);

 try
 //
 PostNo:=RetPost.PostNo;
 NamePost:=RetPost.NamePost;
// DateBegin:=Period[1];
// DateEnd  :=Period[2];
 with fmOtchets11 do
  begin
   quSaldo.ParamByName('DateBegin').AsDate:=Period[1];
   quSaldo.ParamByName('PostNo').AsInteger:=PostNo;
   quSaldo.MacroByName('Tip').AsString:=Tip;
   quSaldo.Open;
   SaldoBegin:=quSaldo.FieldByName('SaldoBegin').AsFloat;
   quSaldo.Close;

   quSaldo.ParamByName('DateBegin').AsDate:=Period[2]+1;
   quSaldo.ParamByName('PostNo').AsInteger:=PostNo;
   quSaldo.MacroByName('Tip').AsString:=Tip;
   quSaldo.Open;
   SaldoEnd:=quSaldo.FieldByName('SaldoBegin').AsFloat;
   quSaldo.Close;

   quNaklP.ParamByName('PostNo').AsInteger:=PostNo;
   quNaklP.ParamByName('DateBegin').AsDateTime:=Period[1];
   quNaklP.ParamByName('DateEnd').AsDateTime:=Period[2];
   quNaklP.MacroByName('Tip').AsString:=Tip;
   quNaklP.Open;

   quNaklR.ParamByName('PostNo').AsInteger:=PostNo;
   quNaklR.ParamByName('DateBegin').AsDateTime:=Period[1];
   quNaklR.ParamByName('DateEnd').AsDateTime:=Period[2];
   quNaklR.MacroByName('Tip').AsString:=Tip;
   quNaklR.Open;

   quPlatR.ParamByName('PostNo').AsInteger:=PostNo;
   quPlatR.ParamByName('DateBegin').AsDateTime:=Period[1];
   quPlatR.ParamByName('DateEnd').AsDateTime:=Period[2];
   quPlatR.MacroByName('Tip').AsString:=Tip;
   quPlatR.Open;

   quPlatP.ParamByName('PostNo').AsInteger:=PostNo;
   quPlatP.ParamByName('DateBegin').AsDateTime:=Period[1];
   quPlatP.ParamByName('DateEnd').AsDateTime:=Period[2];
   quPlatP.MacroByName('Tip').AsString:=Tip;
   quPlatP.Open;

   quOtherDocP.ParamByName('PostNo').AsInteger:=PostNo;
   quOtherDocP.ParamByName('DateBegin').AsDate:=Period[1];
   quOtherDocP.ParamByName('DateEnd').AsDate:=Period[2];
   quOtherDocP.MacroByName('Tip').AsString:=Tip;
   quOtherDocP.Open;

   quOtherDocR.ParamByName('PostNo').AsInteger:=PostNo;
   quOtherDocR.ParamByName('DateBegin').AsDate:=Period[1];
   quOtherDocR.ParamByName('DateEnd').AsDate:=Period[2];
   quOtherDocR.MacroByName('Tip').AsString:=Tip;
   quOtherDocR.Open;

   quNaklRRet.ParamByName('PostNo').AsInteger:=PostNo;
   quNaklRRet.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklRRet.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklRRet.MacroByName('_Buh').AsString:=Tip;
   quNaklRRet.Open;

   dmPrint.frxReport1.LoadFromFile(PathFR3+'SaldoPost_Saldo.fr3');
   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['SaldoBegin']:= SaldoBegin;
   dmPrint.frxReport1.Script.Variables['DateBegin']:= Period[1];
   dmPrint.frxReport1.PrepareReport;

   if (not quNaklP.IsEmpty) then
    begin
     dmPrint.frxDBData1.DataSet := quNaklP;
     dmPrint.frxReport1.LoadFromFile(PathFR3+'SaldoPost_Prih.fr3');
     dmPrint.frxReport1.Variables.Clear;
     dmPrint.frxReport1.Script.Variables['NamePost']:= NamePost;
     dmPrint.frxReport1.PrepareReport(False);
    end;

   if (not quNaklR.IsEmpty) then
    begin
     dmPrint.frxDBData1.DataSet := quNaklR;
     dmPrint.frxReport1.LoadFromFile(PathFR3+'SaldoPost_Ras.fr3');
     dmPrint.frxReport1.Variables.Clear;
     dmPrint.frxReport1.Script.Variables['NamePost']:= NamePost;
     dmPrint.frxReport1.PrepareReport(False);
    end;

   if (not quPlatR.IsEmpty) then
    begin
     dmPrint.frxDBData1.DataSet := quPlatR;
     dmPrint.frxReport1.LoadFromFile(PathFR3+'SaldoPost_Plat.fr3');
     dmPrint.frxReport1.Variables.Clear;
     dmPrint.frxReport1.Script.Variables['NamePost']:= NamePost;
     dmPrint.frxReport1.Script.Variables['Tip']:= 'Платежи расход';
     dmPrint.frxReport1.PrepareReport(False);
    end;

   if (not quPlatP.IsEmpty) then
    begin
     dmPrint.frxDBData1.DataSet := quPlatP;
     dmPrint.frxReport1.LoadFromFile(PathFR3+'SaldoPost_Plat.fr3');
     dmPrint.frxReport1.Variables.Clear;
     dmPrint.frxReport1.Script.Variables['NamePost']:= NamePost;
     dmPrint.frxReport1.Script.Variables['Tip']:= 'Платежи приход';
     dmPrint.frxReport1.PrepareReport(False);
    end;

   if (not quOtherDocP.IsEmpty) then
    begin
     dmPrint.frxDBData1.DataSet := quOtherDocP;
     dmPrint.frxReport1.LoadFromFile(PathFR3+'SaldoPost_Other.fr3');
     dmPrint.frxReport1.Variables.Clear;
     dmPrint.frxReport1.Script.Variables['NamePost']:= NamePost;
     dmPrint.frxReport1.Script.Variables['Tip']:= 'Прочие документы приход';
     dmPrint.frxReport1.PrepareReport(False);
    end;

   if (not quOtherDocR.IsEmpty) then
    begin
     dmPrint.frxDBData1.DataSet := quOtherDocR;
     dmPrint.frxReport1.LoadFromFile(PathFR3+'SaldoPost_Other.fr3');
     dmPrint.frxReport1.Variables.Clear;
     dmPrint.frxReport1.Script.Variables['NamePost']:= NamePost;
     dmPrint.frxReport1.Script.Variables['Tip']:= 'Прочие документы расход';
     dmPrint.frxReport1.PrepareReport(False);
    end;

   if (not quNaklRRet.IsEmpty) then
    begin
     dmPrint.frxDBData1.DataSet := quNaklRRet;
     dmPrint.frxReport1.LoadFromFile(PathFR3+'SaldoPost_Ret.fr3');
     dmPrint.frxReport1.Variables.Clear;
     dmPrint.frxReport1.Script.Variables['NamePost']:= NamePost;
     dmPrint.frxReport1.PrepareReport(False);
    end;

   dmPrint.frxReport1.LoadFromFile(PathFR3+'SaldoPost_Saldo.fr3');
   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['SaldoBegin']:= SaldoEnd;
   dmPrint.frxReport1.Script.Variables['DateBegin']:= Period[2];
   dmPrint.frxReport1.PrepareReport(False);

   dmPrint.frxReport1.ShowPreparedReport;
   Screen.Cursor:=crDefault;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets11.quSaldo.close;
 fmOtchets11.quNaklP.close;
 fmOtchets11.quNaklR.close;
 fmOtchets11.quPlatR.close;
 fmOtchets11.quPlatP.close;
 fmOtchets11.quOtherDocR.close;
 fmOtchets11.quOtherDocP.close;
 fmOtchets11.quNaklRRet.close;

 fmOtchets11.Free;

 end;
end;

procedure OtchetSubNaklList;
var
 Period:TPeriodDate;
 TipReason:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 TipReason:=SelectTipReason;
 if TipReason='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 with fmOtchets11 do
  begin
   RepTitle:='Недовозы за '+DateToStr(Period[1])+'-'+DateToStr(Period[2]);
   spErrorLogisticsList.ParamByName('@DateBegin').AsDate:=Period[1];
   spErrorLogisticsList.ParamByName('@DateEnd').AsDate:=Period[2];
   spErrorLogisticsList.ParamByName('@TipReason').AsString:=TipReason;
   spErrorLogisticsList.Open;
   ChDir(ExtractFilePath(ParamStr(0)));

   dmPrint.frxDBData1.DataSet := spErrorLogisticsList;
   dmPrint.frxReport1.LoadFromFile(PathFR3+'OtchetSubNaklList.fr3');
   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['RepTitle']:= RepTitle;

   Screen.Cursor:=crDefault;
   dmPrint.frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets11.spErrorLogisticsList.Close;
 fmOtchets11.Free;
 end;
end;


procedure OtchetSubNaklSotrudList;
var
 Period:TPeriodDate;
 TipReason:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 TipReason:=SelectTipReason;
 if TipReason='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 with fmOtchets11 do
  begin
   RepTitle:='Недовозы по сотрудникам за '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   spErrorLogisticsSotrudList.ParamByName('@DateBegin').AsDate:=Period[1];
   spErrorLogisticsSotrudList.ParamByName('@DateEnd').AsDate:=Period[2];
   spErrorLogisticsSotrudList.ParamByName('@TipReason').AsString:=TipReason;
   spErrorLogisticsSotrudList.Open;
   ChDir(ExtractFilePath(ParamStr(0)));

   dmPrint.frxDBData1.DataSet := spErrorLogisticsSotrudList;
   dmPrint.frxReport1.LoadFromFile(PathFR3+'OtchetSubNaklSotrudList.fr3');
   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['RepTitle']:= RepTitle;

   Screen.Cursor:=crDefault;
   dmPrint.frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets11.spErrorLogisticsSotrudList.Close;
 fmOtchets11.Free;
 end;
end;

procedure OtchetSubNaklSotrud;
var
 Period:TPeriodDate;
 TipReason:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 TipReason:=SelectTipReason;
 if TipReason='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 with fmOtchets11 do
  begin
   RepTitle:='Недовозы по сотрудникам за '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   spErrorLogisticsSotrud.ParamByName('@DateBegin').AsDate:=Period[1];
   spErrorLogisticsSotrud.ParamByName('@DateEnd').AsDate:=Period[2];
   spErrorLogisticsSotrud.ParamByName('@TipReason').AsString:=TipReason;
   spErrorLogisticsSotrud.Open;
   ChDir(ExtractFilePath(ParamStr(0)));

   dmPrint.frxDBData1.DataSet := spErrorLogisticsSotrud;
   dmPrint.frxReport1.LoadFromFile(PathFR3+'OtchetSubNaklSotrud.fr3');
   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['RepTitle']:= RepTitle;

   Screen.Cursor:=crDefault;
   dmPrint.frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets11.spErrorLogisticsSotrud.Close;
 fmOtchets11.Free;
 end;
end;

procedure TurnoverKEG;
var
 Period:TPeriodDate;
 RetSotrud:TRetSotrud;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 RetSotrud:=EditSotrud(True);
 if RetSotrud.SotrudNo=-1 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets11:=TfmOtchets11.Create(Application);

 try
 with fmOtchets11 do
  begin
   RepTitle:= RetSotrud.SotrudName+chr(10)+chr(13)+ 'Оборачиваемость КЕГ за '+
              DateToStr(Period[1])+' - '+DateToStr(Period[2])+
              ' ('+IntToStr(Trunc(Period[2])-Trunc(Period[1])+1)+' дней)';
   spTurnoverKEG.ParamByName('@DateBegin').AsDate:=Period[1];
   spTurnoverKEG.ParamByName('@DateEnd').AsDate:=Period[2];
   spTurnoverKEG.ParamByName('@SotrudNo').AsInteger:= RetSotrud.SotrudNo;
   spTurnoverKEG.ParamByName('@Pr').AsBoolean:= True;
   spTurnoverKEG.Open;
   spTurnoverKEGTotal.ParamByName('@DateBegin').AsDate:=Period[1];
   spTurnoverKEGTotal.ParamByName('@DateEnd').AsDate:=Period[2];
   spTurnoverKEGTotal.ParamByName('@SotrudNo').AsInteger:= RetSotrud.SotrudNo;
   spTurnoverKEGTotal.ParamByName('@Pr').AsBoolean:= False;
   spTurnoverKEGTotal.Open;

   ChDir(ExtractFilePath(ParamStr(0)));

   dmPrint.frxDBData1.DataSet := spTurnoverKEG;
   dmPrint.frxDBData2.DataSet := spTurnoverKEGTotal;

   dmPrint.frxReport1.LoadFromFile(PathFR3+'TurnoverKEG.fr3');
   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['RepTitle']:= RepTitle;
   dmPrint.frxReport1.Script.Variables['Period']:= Trunc(Period[2]-Period[1])+1;
//   showmessage(IntToStr(Trunc(Period[2]-Period[1])+1));

   Screen.Cursor:=crDefault;
   dmPrint.frxReport1.ShowReport;

  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets11.spTurnoverKEG.close;
 fmOtchets11.spTurnoverKEGTotal.close;
 fmOtchets11.Free;
 end;
end;


procedure SaleTovarGroup;
var
 Period:TPeriodDate;
 Companyes,Sotruds,VidNakl:string;
begin
 Companyes:=SelectCompany;
 if Companyes='' then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Sotruds:=SelectSotrud;
 if Sotruds='' then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 with fmOtchets11 do
  begin
   RepTitle:='Отчет по товарным группам за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   quSaleTovarGroup.ParamByName('DateBegin').AsDate:=Period[1];
   quSaleTovarGroup.ParamByName('DateEnd').AsDate:=Period[2];
   quSaleTovarGroup.MacroByName('VidNakl').AsString:=VidNakl;
   quSaleTovarGroup.MacroByName('Companyes').AsString:=Companyes;
   quSaleTovarGroup.MacroByName('Sotruds').AsString:=Sotruds;
   quSaleTovarGroup.Open;

   ChDir(ExtractFilePath(ParamStr(0)));

   dmPrint.frxDBData1.DataSet := quSaleTovarGroup;

   dmPrint.frxReport1.LoadFromFile(PathFR3+'SaleTovarGroup.fr3');
   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['RepTitle']:= RepTitle;

   Screen.Cursor:=crDefault;
   dmPrint.frxReport1.ShowReport;

  end;

 Screen.Cursor:=crDefault;

 finally
 Screen.Cursor:=crDefault;
 fmOtchets11.quSaleTovarGroup.Close;
 fmOtchets11.Free;
 end;
end;

procedure SaleTovarGroup2;
var
 Period:TPeriodDate;
 TovarGroup,Sotruds,VidNakl:string;
begin
 TovarGroup:=SelectTovarGroup;
 if TovarGroup='' then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Sotruds:=SelectSotrud;
 if Sotruds='' then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 with fmOtchets11 do
  begin
   RepTitle:='Отчет по товарным группам за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   quSaleTovarGroup2.ParamByName('DateBegin').AsDate:=Period[1];
   quSaleTovarGroup2.ParamByName('DateEnd').AsDate:=Period[2];
   quSaleTovarGroup2.MacroByName('VidNakl').AsString:=VidNakl;
   quSaleTovarGroup2.MacroByName('Companyes').AsString:=TovarGroup;
   quSaleTovarGroup2.MacroByName('Sotruds').AsString:=Sotruds;
   quSaleTovarGroup2.Open;

   ChDir(ExtractFilePath(ParamStr(0)));

   dmPrint.frxDBData1.DataSet := quSaleTovarGroup2;

   dmPrint.frxReport1.LoadFromFile(PathFR3+'SaleTovarGroup2.fr3');
   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['RepTitle']:= RepTitle;

   Screen.Cursor:=crDefault;
   dmPrint.frxReport1.ShowReport;

  end;

 Screen.Cursor:=crDefault;

 finally
 Screen.Cursor:=crDefault;
 fmOtchets11.quSaleTovarGroup2.Close;
 fmOtchets11.Free;
 end;
end;

procedure DolgPostGroup;
var
 SelGroupPost,Buhs:string;
 Excel : TExcel;
 i,j,nRow:integer;
 TempStr:string;
 FData: Variant;
 Sheet,Range: Variant;
begin

 Buhs:=SelectTip(true);
 if Buhs='' then exit;

 SelGroupPost:= GroupPost();
 if SelGroupPost = '' then
  begin
   ShowMessage('Не была выбрана ни одна группа');
   exit;
  end;

// i:=SelectItem('Отчет',['По брендам','По товарам']);

 Screen.Cursor:=crHourGlass;
 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 with fmOtchets11 do
  begin
   quDolgPostGroup.MacroByName('_Buh').AsString :=Buhs;
   quDolgPostGroup.MacroByName('_Group').AsMemo := SelGroupPost;

   if not CheckExcelInstall then begin
     ShowMessage('EXCEL не установлен');
     exit;
   end;
///////////
  Screen.Cursor:=crHourGlass;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Долги по группам клиентов.xls';
  if SaveDialogForExcel.Execute then
   begin
    quDolgPostGroup.Open;
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
    begin
     NameSheet(1,'Долги');
     nRow:=1;
     Sheet:=XLApp.WorkBooks[1].WorkSheets[1];
     Sheet.Rows[nRow].Font.Bold := True;

     for i:=0 to quDolgPostGroup.FieldCount -1 do
       Sheet.Cells[nRow,i+1] :=quDolgPostGroup.Fields[i].DisplayName;

     FData:=VarArrayCreate([1,quDolgPostGroup.RecordCount,1,quDolgPostGroup.FieldCount],varVariant);
     i:=1;

     quDolgPostGroup.First;
     while not quDolgPostGroup.EOF do  begin
      for j:=0 to quDolgPostGroup.FieldCount-1 do begin
        if (quDolgPostGroup.Fields.Fields[j].ClassType.ClassName = 'TBCDField') or
           (quDolgPostGroup.Fields.Fields[j].ClassType.ClassName = 'TIntegerField') then
         begin
          TempStr:= ReplaceStr(quDolgPostGroup.Fields.Fields[j].AsString,',','.');
          if TempStr='0' then TempStr:=''
         end
        else
         TempStr:= quDolgPostGroup.Fields.Fields[j].AsString;

        FData[i,j+1]:= TempStr;
      end;
      quDolgPostGroup.Next;
      inc(i);
     end;

     //выделяем диапазон для вставки данных
     Range:=Sheet.Range[Sheet.Cells[nRow+1,1],Sheet.Cells[VarArrayHighBound(FData,1)+nRow,VarArrayHighBound(FData,2)]];
     //вставляем данные
     Range.Value:=FData;

     for i:=1 to quDolgPostGroup.FieldCount do
       Sheet.Columns[i].AutoFit;

     Show;
     Save;
     Excel.Free;
    end;
   end;

///////////


     Screen.Cursor:=crDefault;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets11.quDolgPostGroup.Close;
 fmOtchets11.Free;
 end;   
end;

procedure VisitsPlanFact(Mode: integer);
var
 Period:TPeriodDate;
 Sotruds:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Sotruds:=SelectSotrud;
 if Sotruds='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 with fmOtchets11 do
  begin
   spVisitsPlanFact.ParamByName('@DateBegin').AsDate:=Period[1];
   spVisitsPlanFact.ParamByName('@DateEnd').AsDate:=Period[2];
   spVisitsPlanFact.ParamByName('@Mode').AsInteger:=Mode;
   spVisitsPlanFact.ParamByName('@Sotrud').AsMemo:=Sotruds;
   spVisitsPlanFact.Open;

   dmPrint.frxDBData1.DataSet := spVisitsPlanFact;
   if Mode=1 then dmPrint.frxReport1.LoadFromFile(PathFR3+'VisitsPlanFact0.fr3');
   if Mode=2 then dmPrint.frxReport1.LoadFromFile(PathFR3+'VisitsPlanFactDetail0.fr3');
   if Mode=3 then dmPrint.frxReport1.LoadFromFile(PathFR3+'VisitsFotoPlanFact0.fr3');

   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['RepTitle']:= 'Отчет по посещениям  за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   dmPrint.frxReport1.ShowReport;

  end ;
 Screen.Cursor:=crDefault;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets11.spVisitsPlanFact.Close;
 fmOtchets11.Free;

 end;
end;

procedure OtchetSotrud;
var Period:TPeriodDate;
    Tip,VidNakl:string;
begin

 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Tip:=SelectTip(True);
 if Tip='' then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 if Period[1]=Period[2] then
  fmOtchets11.SDate:='за '+DateToStr(Period[1])
 else
  fmOtchets11.SDate:='c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

 fmOtchets11.quNaklRM.ParamByName('DateBegin').AsDate:=Period[1];
 fmOtchets11.quNaklRM.ParamByName('DateEnd').AsDate:=Period[2];
 fmOtchets11.quNaklRM.MacroByName('_Buh').AsString:=Tip;
 fmOtchets11.quNaklRM.MacroByName('_VidNakl').AsString:=VidNakl;
 if data.UsersGroups = '' then
  fmOtchets11.quNaklRM.MacroByName('_Sotruds').AsString:= ' 0=0'
 else
  fmOtchets11.quNaklRM.MacroByName('_Sotruds').AsString:= ' Sotrud.GroupNo in '+ data.UsersGroups;

 Screen.Cursor:=crHourGlass;
 fmOtchets11.quNaklRM.Open;
 Screen.Cursor:=crDefault;

 dmPrint.frxDBData1.DataSet := fmOtchets11.quNaklRM;
 dmPrint.frxReport1.LoadFromFile(PathFR3+'SotrudNaklRList0.fr3');
 dmPrint.frxReport1.Variables.Clear;
 dmPrint.frxReport1.Script.Variables['RepTitle']:= 'Отчет по накладным '+fmOtchets11.SDate;
 dmPrint.frxReport1.ShowReport;

 finally
 fmOtchets11.quNaklRM.Close;
 fmOtchets11.Free;
 end;
end;

procedure SotrudPlat;
var Period:TPeriodDate;
    Tip:string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Tip:=SelectTip(True);
 if Tip='' then exit;

 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 if Period[1]=Period[2] then
  fmOtchets11.SDate:='за '+DateToStr(Period[1])
 else
  fmOtchets11.SDate:='c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

 fmOtchets11.quPlat.ParamByName('DateBegin').AsDate:=Period[1];
 fmOtchets11.quPlat.ParamByName('DateEnd').AsDate:=Period[2];
 fmOtchets11.quPlat.MacroByName('_Buh').AsString:=Tip;
 if data.UsersGroups = '' then
  fmOtchets11.quPlat.MacroByName('_Sotruds').AsString:= ' 0=0'
 else
  fmOtchets11.quPlat.MacroByName('_Sotruds').AsString:= ' Sotrud.GroupNo in '+ data.UsersGroups;

 Screen.Cursor:=crHourGlass;
 fmOtchets11.quNaklRM.Open;
 Screen.Cursor:=crDefault;

 dmPrint.frxDBData1.DataSet := fmOtchets11.quPlat;
 dmPrint.frxReport1.LoadFromFile(PathFR3+'SotrudPlat0.fr3');
 dmPrint.frxReport1.Variables.Clear;
 dmPrint.frxReport1.Script.Variables['RepTitle']:= 'Отчет по платежам '+fmOtchets11.SDate;
 dmPrint.frxReport1.ShowReport;

 finally
 fmOtchets11.quPlat.Close;
 fmOtchets11.Free;
 end;
end;

procedure SotrudGroupPlat;
var Period:TPeriodDate;
    GroupSotruds:string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 GroupSotruds := SelectGroupSotrud;
 if GroupSotruds='' then exit;

 fmOtchets11:=TfmOtchets11.Create(Application);
 try
 if Period[1]=Period[2] then
  fmOtchets11.SDate:='за '+DateToStr(Period[1])
 else
  fmOtchets11.SDate:='c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

 fmOtchets11.quPlatGr.ParamByName('DateBegin').AsDate:=Period[1];
 fmOtchets11.quPlatGr.ParamByName('DateEnd').AsDate:=Period[2];
 fmOtchets11.quPlatGr.MacroByName('_Groups').AsString:= GroupSotruds;

 Screen.Cursor:=crHourGlass;
 fmOtchets11.quPlatGr.Open;
 Screen.Cursor:=crDefault;

 dmPrint.frxDBData1.DataSet := fmOtchets11.quPlatGr;
 dmPrint.frxReport1.LoadFromFile(PathFR3+'SotrudGroupPlat0.fr3');
 dmPrint.frxReport1.Variables.Clear;
 dmPrint.frxReport1.Script.Variables['RepTitle']:= 'Отчет по платежам по группам '+fmOtchets11.SDate;
 dmPrint.frxReport1.ShowReport;

 finally
 fmOtchets11.quPlatGr.Close;
 fmOtchets11.Free;
 end;
end;


end.
