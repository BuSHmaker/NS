unit Otchets3;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, frxClass, frxDBSet, frxExportXLS, IUtils, ComObj, Variants;

type
  TfmOtchets3 = class(TForm)
    quDetail: TRxQuery;
    quDetailNom: TIntegerField;
    quDetailSumma: TBCDField;
    quDetailSummaDolg: TBCDField;
    quDetailDateNakl: TDateTimeField;
    quDetailDateOpl: TDateTimeField;
    quDetailBuh: TSmallintField;
    quDetailName: TStringField;
    quDetailBuhName: TStringField;
    quDetailServiceName: TStringField;
    quDetailAsk: TBooleanField;
    quDetailSummaBonus: TBCDField;
    quDetailSummaSurPrice: TBCDField;
    quDetailDelta: TStringField;
    quDetailAddressNo: TSmallintField;
    quDetailGroupByName: TStringField;
    quDetailSummaAll: TBCDField;
    quDetailSummaTara: TBCDField;
    quSotrud: TQuery;
    quSotrudSotrudName: TStringField;
    frxDBDetail: TfrxDBDataset;
    dsDetail: TDataSource;
    quDetailIsVodka: TSmallintField;
    quDetailSummaTaraCalc: TBCDField;
    dsRashodPost: TDataSource;
    frxDBRashodPost: TfrxDBDataset;
    quRashodTovar: TRxQuery;
    quRashodTovarNaklNo: TIntegerField;
    quRashodTovarNom: TIntegerField;
    quRashodTovarDateNakl: TDateTimeField;
    quRashodTovarName: TStringField;
    quRashodTovarAddress: TStringField;
    quRashodTovarKol: TBCDField;
    quRashodTovarLiters: TBCDField;
    quRashodTovarSotrudName: TStringField;
    quRashodTovarSotrudNo: TSmallintField;
    dsRashodTovar: TDataSource;
    frxDBRashodTovar: TfrxDBDataset;
    quWork: TQuery;
    quRashodTovarSumma: TBCDField;
    spSuperOtchetSotrudCompany: TStoredProc;
    dsSuperOtchetSotrudCompany: TDataSource;
    frxDBSuperOtchetSotrudCompany: TfrxDBDataset;
    frxUserDataset1: TfrxUserDataset;
    quCompanyGroup: TQuery;
    quNaklRBreak: TQuery;
    dsNaklRBreak: TDataSource;
    frxDBNaklRBreak: TfrxDBDataset;
    quNaklRBreakNaklNo: TIntegerField;
    quNaklRBreakNom: TIntegerField;
    quNaklRBreakDateNakl: TDateTimeField;
    quNaklRBreakSumma: TBCDField;
    quNaklRBreakSummaBreak: TBCDField;
    quNaklRBreakSummaAdd: TBCDField;
    quNaklRBreakSummaSub: TBCDField;
    quNaklRBreakName: TStringField;
    quNaklRBreakKol: TBCDField;
    quNaklRBreakKolAdd: TBCDField;
    quNaklRBreakKolSub: TBCDField;
    quNaklRBreakNameTovar: TStringField;
    quNaklRBreakPostNo: TSmallintField;
    quNaklRBreakPriceOut: TBCDField;
    quCompanyGroupCompanyGroupName: TStringField;
    quDolgGroupSotrud: TRxQuery;
    quDolgGroupSotrudSotrudName: TStringField;
    quDolgGroupSotrudSotrudNo: TSmallintField;
    quDolgGroupSotrudSummaDolg: TBCDField;
    quDolgGroupSotrudGroupNo: TSmallintField;
    dsDolgGroupSotrud: TDataSource;
    quDolgGroupSotrudSummaDelta: TBCDField;
    frxDBDolgGroupSotrud: TfrxDBDataset;
    spOtchetPlan: TStoredProc;
    dsOtchetPlan: TDataSource;
    frxDBOtchetPlan: TfrxDBDataset;
    frxUserDataset2: TfrxUserDataset;
    quPivo: TQuery;
    quPivoNaklNo: TIntegerField;
    quPivoSumma: TBCDField;
    quDetailNaklNo: TIntegerField;
    quDetailSummaPivo: TBCDField;
    quTobaco: TQuery;
    IntegerField1: TIntegerField;
    BCDField1: TBCDField;
    quDetailSummaTobaco: TBCDField;
    quRashodVid: TRxQuery;
    quRashodVidVidName: TStringField;
    dsRashodVid: TDataSource;
    frxDBRashodVid: TfrxDBDataset;
    quRashodVidSumma: TBCDField;
    quPrevMonthRashod: TQuery;
    quPrevMonthRashodSotrudNo: TSmallintField;
    quPrevMonthRashodSumma: TBCDField;
    quDolgGroupSotrudSummaPrevMonth: TBCDField;
    quDolgGroupSotrudPredelSummaDolg: TBCDField;
    quNaklRBreakSkladName: TStringField;
    spRashodPostCross: TStoredProc;
    dsRashodPostCross: TDataSource;
    frxDBRashodPostCross: TfrxDBDataset;
    frxUserDataset3: TfrxUserDataset;
    quPrihodPost: TQuery;
    dsPrihodPost: TDataSource;
    frxDBPrihodPost: TfrxDBDataset;
    quPrihodPostCompanyName: TStringField;
    quPrihodPostNameTovar: TStringField;
    quPrihodPostKol: TBCDField;
    quPrihodPostSummaIn: TBCDField;
    quPrihodPostLiters: TBCDField;
    quPrihodPostWeight: TBCDField;
    quRashodVidLiters: TBCDField;
    quRashodVidWeight: TBCDField;
    quPrihodPostKolInPak: TBCDField;
    quDetailSummaSaleTara: TBCDField;
    quDetailSummaRetTara: TBCDField;
    frxUserDataset4: TfrxUserDataset;
    quTovar: TQuery;
    frxDBSuperOtchetSotrudTovars: TfrxDBDataset;
    dsSuperOtchetSotrudTovars: TDataSource;
    spSuperOtchetSotrudTovars: TStoredProc;
    quTovarNameTovar: TStringField;
    SaveDialogForExcel: TSaveDialog;
    frxDBSotrud: TfrxDBDataset;
    frxReport10: TfrxReport;
    frxReport9: TfrxReport;
    frxReport7: TfrxReport;
    frxReport4: TfrxReport;
    frxReport11: TfrxReport;
    quDolgGroupSotrudNameBuh: TStringField;
    quPrevMonthRashodBuh: TSmallintField;
    quDolgGroupSotrudBuh: TSmallintField;
    quDolgGroupSotrudGroupSotrudName: TStringField;
    quDolgGroupSotrudFactPercent: TBCDField;
    frxReport6: TfrxReport;
    quRashodVidSummaIn: TBCDField;
    frxReport8: TfrxReport;
    quDolgKEG: TQuery;
    quDolgKEGNaklNo: TIntegerField;
    quDetailCountKEGDolg: TIntegerField;
    quDolgKEGCountKEGDolg: TBCDField;
    frxReport1: TfrxReport;
    frxReport3: TfrxReport;
    frxReport5: TfrxReport;
    quNaklRAddSub: TQuery;
    dsNaklRAddSub: TDataSource;
    frxDBNaklRAddSub: TfrxDBDataset;
    frxXLSExport1: TfrxXLSExport;
    frxReport12: TfrxReport;
    quNaklRAddSubName: TStringField;
    quNaklRAddSubAddress: TStringField;
    quNaklRAddSubNameTovar: TStringField;
    quNaklRAddSubKolBreak: TBCDField;
    quNaklRAddSubSumBreak: TBCDField;
    quNaklRAddSubExpeditorName: TStringField;
    quNaklRAddSubKolSub: TBCDField;
    quNaklRAddSubSumSub: TBCDField;
    quNaklRAddSubKolAdd: TBCDField;
    quNaklRAddSubSumAdd: TBCDField;
    quNaklRAddSubTipName: TStringField;
    quNaklRAddSubLoaderName: TStringField;
    quNaklRAddSubKol: TBCDField;
    quNaklRAddSubKolFact: TBCDField;
    quNaklRAddSubDateTimeInsert: TDateTimeField;
    quNaklRAddSubDateHodka: TDateTimeField;
    quRashodPost: TRxQuery;
    frxReport2: TfrxReport;
    quRashodAddressPost: TRxQuery;
    dsRashodAddressPost: TDataSource;
    frxDBRashodAddressPost: TfrxDBDataset;
    frxReport13: TfrxReport;
    procedure quDetailCalcFields(DataSet: TDataSet);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxUserDataset1First(Sender: TObject);
    procedure frxUserDataset1Next(Sender: TObject);
    procedure frxUserDataset1CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxReport4GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport5GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxUserDataset2First(Sender: TObject);
    procedure frxUserDataset2Next(Sender: TObject);
    procedure frxUserDataset2CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxReport7GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport8GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quDolgGroupSotrudCalcFields(DataSet: TDataSet);
    procedure frxReport6GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxUserDataset3CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxUserDataset3First(Sender: TObject);
    procedure frxUserDataset3Next(Sender: TObject);
    procedure frxReport9GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxUserDataset4CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxReport11GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    PrevNaklNo:Integer;
    RepTitle,NameVidNakl,NameService:string;
    SummaDelta, Summa:Currency;
    Coln:integer;
  public
    { Public declarations }
  end;

var
  fmOtchets3: TfmOtchets3;
  procedure DolgSotrud;
  procedure DolgSotrudSelect;
  procedure RashodPost;
  procedure RashodAddressPost;
  procedure PrihodPostToExcel;
  procedure KartTovarRashod;
  procedure SuperOtchetSotrudCompany;
  procedure OtchetBreak;
  procedure DolgGroupSotrud;
  procedure OtchetPlan;
  procedure RashodVid;
  procedure RashodPostCross;
  procedure PrihodPost;
  procedure RashodCompanyPostCross;
  procedure SuperOtchetSotrudTovars;
implementation

uses Sotrud, SelectItem0, post, GetDate0, Tovar0, SelectSotrud0,
  SelectCompany0, SelectCompanyGroups0, SelectGroupSotrud0, Utils,
  SelService0, SelectVidNakl0, SelTip, data;

{$R *.DFM}
procedure DolgSotrud;
Var
 i:integer;
 RetSotrud:TRetSotrud;
 S:string;
 Year,Month,Day:word;
 Percent,SummaPred:Currency;
begin
 RetSotrud:=EditSotrud(True);
 if RetSotrud.SotrudNo=-1 then exit;

 S:=format('%.2f',[40.00]);
 if not InputQuery('Долги по агенту','Введите допустимый % долга от отгрузки прошлого месяца',S) then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   try
   Percent:=StrToFloat(S);
   except
    raise EConvertError.Create('Ошибочное значение!');
   end;
   DecodeDate(Date(),Year,Month,Day);
   quPrevMonthRashod.ParamByName('DateEnd').AsDate:=EncodeDate(Year,Month,1)-1;
   if Month=1 then
    quPrevMonthRashod.ParamByName('DateBegin').AsDate:=EncodeDate(Year-1,12,1)
   else
    quPrevMonthRashod.ParamByName('DateBegin').AsDate:=EncodeDate(Year,Month-1,1);
   quPrevMonthRashod.Open;

   if quPrevMonthRashod.Locate('SotrudNo',RetSotrud.SotrudNo,[]) and (Percent<>0) then
    SummaPred:=quPrevMonthRashodSumma.AsCurrency*(Percent/100)
   else
    SummaPred:=0;

   RepTitle:=format('%.2n %% от суммы отгрузки предыдущего месяца %.2n',[Percent,SummaPred]);

   i:=SelectItem('Сортировать',['По дате','По фирмам','По типу']);
   case i of
    -1:exit;
     0: quDetail.MacroByName('_order').AsString:='NaklR.DateNakl,Post.Name';
     1: quDetail.MacroByName('_order').AsString:='Post.Name,NaklR.DateNakl';
     2: quDetail.MacroByName('_order').AsString:='Buh,NaklR.DateNakl,Post.Name';
   end;
   quSotrud.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quSotrud.Open;
   quPivo.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quPivo.Open;
   quTobaco.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quTobaco.Open;
   quDolgKEG.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quDolgKEG.Open;
   while not quDolgKEG.Eof do  quDolgKEG.Next;
   quDetail.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quDetail.Open;

   SummaDelta:=0;
   while not quDetail.Eof do
    begin
     if Pos('(',quDetailDelta.AsString)<>0 then
      SummaDelta:=SummaDelta+quDetailSummaDolg.AsCurrency;
     quDetail.Next;
    end;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'SotrudDolg0.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.quDetail.Close;
 fmOtchets3.quPivo.Open;
 fmOtchets3.quSotrud.Close;
 fmOtchets3.quPrevMonthRashod.Close;
 fmOtchets3.Free;
 end;
end;
procedure DolgSotrudSelect;
Var
 i, j, k:integer;
 Sotruds : string;
 S:string;
 Year,Month,Day:word;
 Percent,SummaPred:Currency;
 ListSotrud : TList;
 No : ^Integer;
 RetSotrud:TRetSotrud;
begin
 Sotruds := SelectSotrud;
 if Sotruds='' then exit;

 ListSotrud := GetListFromString(Sotruds);

 S:=format('%.2f',[40.00]);
 if not InputQuery('Долги по агенту','Введите допустимый % долга от отгрузки прошлого месяца',S) then exit;

 i:=SelectItem('Печать',['Просмотр','Печать']);
 if i = -1 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   k:=SelectItem('Сортировать',['По дате','По фирмам','По типу']);
   case k of
    -1:exit;
     0: quDetail.MacroByName('_order').AsString:='NaklR.DateNakl,Post.Name';
     1: quDetail.MacroByName('_order').AsString:='Post.Name,NaklR.DateNakl';
     2: quDetail.MacroByName('_order').AsString:='Buh,NaklR.DateNakl,Post.Name';
   end;

   for j := 0 to ListSotrud.Count-1 do
   begin
   No := ListSotrud[j];
   RetSotrud.SotrudNo := No^;
   try
   Percent:=StrToFloat(S);
   except
    raise EConvertError.Create('Ошибочное значение!');
   end;
   quPrevMonthRashod.Close;
   DecodeDate(Date(),Year,Month,Day);
   quPrevMonthRashod.ParamByName('DateEnd').AsDate:=EncodeDate(Year,Month,1)-1;
   if Month=1 then
    quPrevMonthRashod.ParamByName('DateBegin').AsDate:=EncodeDate(Year-1,12,1)
   else
    quPrevMonthRashod.ParamByName('DateBegin').AsDate:=EncodeDate(Year,Month-1,1);
   quPrevMonthRashod.Open;

   if quPrevMonthRashod.Locate('SotrudNo',RetSotrud.SotrudNo,[]) and (Percent<>0) then
    SummaPred:=quPrevMonthRashodSumma.AsCurrency*(Percent/100)
   else
    SummaPred:=0;

   RepTitle:=format('%.2n %% от суммы отгрузки предыдущего месяца %.2n',[Percent,SummaPred]);
   quDetail.Close;
   quPivo.Close;
   quSotrud.Close;
   quDolgKEG.Close;
   quTobaco.Close;
   quSotrud.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quSotrud.Open;
   quPivo.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quPivo.Open;
   quTobaco.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quTobaco.Open;
   quDolgKEG.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quDolgKEG.Open;
   while not quDolgKEG.Eof do  quDolgKEG.Next;
   quDetail.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quDetail.Open;

   SummaDelta:=0;
   while not quDetail.Eof do
    begin
     if Pos('(',quDetailDelta.AsString)<>0 then
      SummaDelta:=SummaDelta+quDetailSummaDolg.AsCurrency;
     quDetail.Next;
    end;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'SotrudDolg0.fr3');
   Screen.Cursor:=crDefault;
   case i of
    -1:exit;
     0:frxReport1.ShowReport;
     1:frxReport1.Print;
   end;

   end;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.quDetail.Close;
 fmOtchets3.quPivo.Open;
 fmOtchets3.quSotrud.Close;
 fmOtchets3.quPrevMonthRashod.Close;
 fmOtchets3.Free;
 end;
end;


procedure TfmOtchets3.quDetailCalcFields(DataSet: TDataSet);
begin
 {if (quDetailTipTara.AsInteger=3) and (quDetailBuh.AsInteger=3) then
  quDetailSummaAll.AsCurrency:=quDetailSumma.AsCurrency+quDetailSummaTara.AsCurrency
 else
  quDetailSummaAll.AsCurrency:=quDetailSumma.AsCurrency;
  }
 quDetailSummaAll.AsCurrency:=quDetailSumma.AsCurrency+quDetailSummaSaleTara.AsCurrency;


 if (quDetailSummaBonus.AsFloat>0) and
    (quDetailSummaSurPrice.AsFloat=0) and
    (quDetailBuh.AsInteger=1) then
  quDetailIsVodka.AsInteger:=1
 else
  quDetailIsVodka.AsInteger:=0;

 {if (quDetailTipTara.AsInteger<3) and
    (quDetailSummaTara.AsCurrency>0) then
  quDetailSummaTaraCalc.AsCurrency:=quDetailSummaTara.AsCurrency
 else
  quDetailSummaTaraCalc.AsCurrency:=0;}

 quDetailSummaTaraCalc.AsCurrency:=quDetailSummaRetTara.AsCurrency; 
end;

procedure TfmOtchets3.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='NameAsk' then
  begin
   if quDetailAsk.AsBoolean then
    ParValue:='?'
   else
    ParValue:='';
  end;

 if ParName='SummaTara' then
  begin
   ParValue:='';
   if quDetailSummaTaraCalc.AsCurrency>0 then
    ParValue:=format('%.2n',[quDetailSummaTaraCalc.AsCurrency]);
  end;

 if ParName='SumDelta' then
  ParValue:=SummaDelta;

 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;


procedure RashodPost;
var
 RetPost:TRetPost;
 Period:TPeriodDate;
 Vidnakl,Tip,Sotruds: string;
 j: integer;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Tip:=SelectTip(data.CodeAccess<3);
 if Tip='' then exit;

 Vidnakl:=SelectVidNakl;
 if Vidnakl='' then exit;

 if data.UsersGroups <> '' then
  begin
   Sotruds:=SelectSotrud;
   if Sotruds='' then exit;
  end;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:=RetPost.NamePost+' '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   quRashodPost.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quRashodPost.ParamByName('DateBegin').AsDate:=Period[1];
   quRashodPost.ParamByName('DateEnd').AsDate:=Period[2];
   quRashodPost.MacroByName('_Buh').AsString:=Tip;
   quRashodPost.MacroByName('_VidNaklR').AsString:=VidNakl;
   if data.UsersGroups = '' then
    quRashodPost.MacroByName('_Sotruds').AsString:= ' 0=0'
   else
    quRashodPost.MacroByName('_Sotruds').AsString:= ' NaklR.SotrudNo in '+ Sotruds;
   quRashodPost.Open;

   j:=SelectItem('Вывод на печать',['Отчет','Excel']);
   if j=0 then
    begin
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport2.LoadFromFile(PathFR3+'RashodPost0.fr3');
     frxReport2.ShowReport;
    end
   else
     CreateAndShowExcel('Продажи по партнеру '+RetPost.NamePost,RetPost.NamePost,quRashodPost);

  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.quRashodPost.Close;
 fmOtchets3.Free;
 end;
end;

procedure TfmOtchets3.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:=RepTitle;
  end;

end;



procedure KartTovarRashod;
var
 Period:TPeriodDate;
 RetTovar:TRetTovar;
 Sotruds:string;
begin
 RetTovar:=Tovar(True);
 if RetTovar.TovarNo=0 then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Sotruds:=SelectSotrud;
 if Sotruds='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:='Движение по '+RetTovar.NameTovar+' за '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   quRashodTovar.ParamByName('DateBegin').AsDate:=Period[1];
   quRashodTovar.ParamByName('DateEnd').AsDate:=Period[2];
   quRashodTovar.ParamByName('TovarNo').AsInteger:=RetTovar.TovarNo;
   quRashodTovar.MacroByName('Sotruds').AsString:=Sotruds;
   quRashodTovar.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport3.LoadFromFile(PathFR3+'RashodTovar0.fr3');
   Screen.Cursor:=crDefault;
   frxReport3.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.quRashodTovar.Close;
 fmOtchets3.Free;
 end;
end;

procedure TfmOtchets3.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

end;


procedure SuperOtchetSotrudCompany;
var
 Period:TPeriodDate;
 Companyes:string;
 RetSotrud:TRetSotrud;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 RetSotrud:=EditSotrud(True);
 if RetSotrud.SotrudNo=-1 then exit;

 Companyes:=SelectCompanyGroups;
 if Companyes='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:='Супер-отчет за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])+' '+
              RetSotrud.SotrudName;
   spSuperOtchetSotrudCompany.ParamByName('@DateBegin').AsDate:=Period[1];
   spSuperOtchetSotrudCompany.ParamByName('@DateEnd').AsDate:=Period[2];
   spSuperOtchetSotrudCompany.ParamByName('@SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   spSuperOtchetSotrudCompany.ParamByName('@CompanyGroups').AsString:=Companyes;
   spSuperOtchetSotrudCompany.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport4.LoadFromFile(PathFR3+'SuperOtchetSotrudCompany0.fr3');
   Screen.Cursor:=crDefault;
   frxReport4.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.spSuperOtchetSotrudCompany.Close;
 fmOtchets3.Free;
 end;
end;



procedure TfmOtchets3.frxUserDataset1First(Sender: TObject);
begin
 Coln:=4;
end;

procedure TfmOtchets3.frxUserDataset1Next(Sender: TObject);
begin
 Inc(Coln,4);
end;

procedure TfmOtchets3.frxUserDataset1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(Coln>=spSuperOtchetSotrudCompany.FieldCount);
end;

procedure TfmOtchets3.frxReport4GetValue(const ParName: String;
  var ParValue: Variant);
var
 Rec:TBookmarkStr;
 i:integer;
begin
 if ParName='Cell1' then
  ParValue:=spSuperOtchetSotrudCompany.Fields[Coln].AsCurrency;

 if ParName='CellPrev' then
  ParValue:=spSuperOtchetSotrudCompany.Fields[Coln+1].AsCurrency;

 if ParName='CompanyName' then
  begin
   if (Copy(spSuperOtchetSotrudCompany.Fields[Coln].FieldName,1,1)='C') or
      (Copy(spSuperOtchetSotrudCompany.Fields[Coln].FieldName,1,1)='P') or
      (Copy(spSuperOtchetSotrudCompany.Fields[Coln].FieldName,1,1)='V') or
      (Copy(spSuperOtchetSotrudCompany.Fields[Coln].FieldName,1,1)='B') then
    begin
     quCompanyGroup.ParamByName('CompanyGroupNo').AsString:=Copy(spSuperOtchetSotrudCompany.Fields[Coln].FieldName,2,10);
     quCompanyGroup.Open;
     ParValue:=quCompanyGroupCompanyGroupName.AsString;
     quCompanyGroup.Close;
    end;
  end;

 if ParName='SUMCell' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudCompany.Bookmark;
   spSuperOtchetSotrudCompany.First;
   while not spSuperOtchetSotrudCompany.Eof do
    begin
     ParValue:=ParValue+spSuperOtchetSotrudCompany.Fields[Coln].AsCurrency;
     spSuperOtchetSotrudCompany.Next;
    end;
   spSuperOtchetSotrudCompany.Bookmark:=Rec;
  end;

 if ParName='SUMCellPrev' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudCompany.Bookmark;
   spSuperOtchetSotrudCompany.First;
   while not spSuperOtchetSotrudCompany.Eof do
    begin
     ParValue:=ParValue+spSuperOtchetSotrudCompany.Fields[Coln+1].AsCurrency;
     spSuperOtchetSotrudCompany.Next;
    end;
   spSuperOtchetSotrudCompany.Bookmark:=Rec;
  end;

 if ParName='SUMCellRow' then
  begin
   ParValue:=0.00;
   i:=4;
   while i<=(spSuperOtchetSotrudCompany.FieldCount-1) do
    begin
     ParValue:=ParValue+spSuperOtchetSotrudCompany.Fields[i].AsCurrency;
     Inc(i,4);
    end;
  end;

 if ParName='SUMCellRowPrev' then
  begin
   ParValue:=0.00;
   i:=5;
   while i<=(spSuperOtchetSotrudCompany.FieldCount-1) do
    begin
     ParValue:=ParValue+spSuperOtchetSotrudCompany.Fields[i].AsCurrency;
     Inc(i,4);
    end;
  end;

 if ParName='SUMAllCell' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudCompany.Bookmark;
   spSuperOtchetSotrudCompany.First;
   while not spSuperOtchetSotrudCompany.Eof do
    begin
     i:=4;
     while i<=(spSuperOtchetSotrudCompany.FieldCount-1) do
      begin
       ParValue:=ParValue+spSuperOtchetSotrudCompany.Fields[i].AsCurrency;
       Inc(i,4);
      end;
     spSuperOtchetSotrudCompany.Next;
    end;
   spSuperOtchetSotrudCompany.Bookmark:=Rec;
  end;

 if ParName='SUMAllCellPrev' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudCompany.Bookmark;
   spSuperOtchetSotrudCompany.First;
   while not spSuperOtchetSotrudCompany.Eof do
    begin
     i:=5;
     while i<=(spSuperOtchetSotrudCompany.FieldCount-1) do
      begin
       ParValue:=ParValue+spSuperOtchetSotrudCompany.Fields[i].AsCurrency;
       Inc(i,4);
      end;
     spSuperOtchetSotrudCompany.Next;
    end;
   spSuperOtchetSotrudCompany.Bookmark:=Rec;
  end;


 if ParName='RepTitle' then
  begin
   ParValue:=RepTitle;
  end;

 if ParName='SUMCellKol' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudCompany.Bookmark;
   spSuperOtchetSotrudCompany.First;
   while not spSuperOtchetSotrudCompany.Eof do
    begin
     if spSuperOtchetSotrudCompany.Fields[Coln].AsCurrency>0 then
      ParValue:=ParValue+1;
     spSuperOtchetSotrudCompany.Next;
    end;
   spSuperOtchetSotrudCompany.Bookmark:=Rec;
  end;

 if ParName='SUMCellKolPrev' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudCompany.Bookmark;
   spSuperOtchetSotrudCompany.First;
   while not spSuperOtchetSotrudCompany.Eof do
    begin
     if spSuperOtchetSotrudCompany.Fields[Coln+1].AsCurrency>0 then
      ParValue:=ParValue+1;
     spSuperOtchetSotrudCompany.Next;
    end;
   spSuperOtchetSotrudCompany.Bookmark:=Rec;
  end;

 if ParName='CellCountCurr' then
  begin
   ParValue:=spSuperOtchetSotrudCompany.Fields[Coln+2].AsCurrency;
  end;

 if ParName='CellCountPrev' then
  begin
   ParValue:=spSuperOtchetSotrudCompany.Fields[Coln+3].AsCurrency;
  end;

 if ParName='SumC0' then
 Begin
  ParValue:=0;
  spSuperOtchetSotrudCompany.First;
  while not(spSuperOtchetSotrudCompany.Eof) do
  begin
   ParValue:=ParValue+spSuperOtchetSotrudCompany.fieldByName('C0').AsCurrency;
   spSuperOtchetSotrudCompany.Next;
  end;    // while
 end;

 if ParName='SumP0' then
 Begin
  ParValue:=0;
  spSuperOtchetSotrudCompany.First;
  while not(spSuperOtchetSotrudCompany.Eof) do
  begin
   ParValue:=ParValue+spSuperOtchetSotrudCompany.fieldByName('P0').AsCurrency;
   spSuperOtchetSotrudCompany.Next;
  end;    // while
 end;

end;

procedure SuperOtchetSotrudTovars;
var
 Period:TPeriodDate;
 Tovars:string;
 Tovar : TTovar;
 ListTovars : TList;
 i:integer;
 RetSotrud:TRetSotrud;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 RetSotrud:=EditSotrud(True);
 if RetSotrud.SotrudNo=-1 then exit;

 
 ListTovars := TovarMultiSelect;
 if ListTovars.Count = 0 then exit;
 Tovars := '(';
 for i:= 0 to ListTovars.Count-1 do
  begin
   Tovar := ListTovars[i];
   if Tovars <> '(' then Tovars := Tovars +  ',';
   Tovars := Tovars+ IntToStr(Tovar.TovarNo);
  end;
   Tovars := Tovars + ')';

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:='Супер-отчет по выбранным товарам за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])+' '+
              RetSotrud.SotrudName;
   spSuperOtchetSotrudTovars.ParamByName('@DateBegin').AsDate:=Period[1];
   spSuperOtchetSotrudTovars.ParamByName('@DateEnd').AsDate:=Period[2];
   spSuperOtchetSotrudTovars.ParamByName('@SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   spSuperOtchetSotrudTovars.ParamByName('@Tovars').AsString:=Tovars;
   spSuperOtchetSotrudTovars.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport11.LoadFromFile(PathFR3+'SuperOtchetSotrudTovar0.fr3');
   Screen.Cursor:=crDefault;
   frxReport11.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.spSuperOtchetSotrudTovars.Close;
 fmOtchets3.Free;
 end;
end;


procedure OtchetBreak;
const
 HeaderName: array[1..16] of string = ('Дата ходки','Покупатель','Адрес','Товар','Бой кол-во','Бой сумма','Экспедитор',
                                       'Недовоз кол-во','Недовоз сумма','Излишек кол-во','Излишек сумма','Причина несоответсвия',
                                       'Контролер склада','Кол-во в накл','Кол-во при сборке','Время сборки') ;
var Excel : TExcel;
    i,j,nRow,nCol:integer;
    TempStr:string;
    FData: Variant;
    Sheet,Range: Variant;
    Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
{   RepTitle:='Отчет по бою и недовозу за ';
   if Period[1]=Period[2] then
    RepTitle:=RepTitle+DateToStr(Period[1])
   else
    RepTitle:=RepTitle+DateToStr(Period[1])+' - ' +DateToStr(Period[2]);

   quNaklRBreak.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklRBreak.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklRBreak.Open;

   Summa := 0;
   quNaklRBreak.First;
   while    not quNaklRBreak.Eof do
     begin
      Summa := Summa + quNaklRBreakKolSub.AsCurrency * quNaklRBreakPriceOut.AsCurrency;
      quNaklRBreak.Next;
     end;
   quNaklRBreak.First;
   Screen.Cursor:=crDefault;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport5.LoadFromFile(PathFR3+'OtchetBreak0.fr3');
   frxReport5.ShowReport;     }

 {  quNaklRAddSub.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklRAddSub.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklRAddSub.Open;
   frxReport12.LoadFromFile(PathFR3+'OtchetAddSubBreak0.fr3');
   Screen.Cursor:=crDefault;
   frxReport12.PrepareReport;
   frxReport12.Export(frxXLSExport1);   }

  if not CheckExcelInstall then begin
    ShowMessage('EXCEL не установлен');
    exit;
  end;
  Screen.Cursor:=crHourGlass;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Отчет по недовозам.xls';
  if SaveDialogForExcel.Execute then
   begin
    quNaklRAddSub.Close;
    quNaklRAddSub.ParamByName('DateBegin').AsDate:=Period[1];
    quNaklRAddSub.ParamByName('DateEnd').AsDate:=Period[2];
    quNaklRAddSub.Open;

    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);

    with Excel do
    begin
     NameSheet(1,'Отчет по недовозам');
     nRow:=1; nCol:=1;
     Sheet:=XLApp.WorkBooks[1].WorkSheets[1];
     Sheet.Rows[nRow].Font.Bold := True;

     for i:=1 to quNaklRAddSub.FieldCount do
      begin
       Sheet.Cells[nRow,nCol] := HeaderName[i];
  //     Sheet.Columns[nCol].AutoFit;
       inc(nCol) ;
      end;

     FData:=VarArrayCreate([1,quNaklRAddSub.RecordCount,1,quNaklRAddSub.FieldCount],varVariant);
     i:=1;
     quNaklRAddSub.First;
     while not quNaklRAddSub.EOF do  begin
      for j:=0 to quNaklRAddSub.FieldCount-1 do begin
        if (quNaklRAddSub.Fields.Fields[j].ClassType.ClassName = 'TBCDField') then
         TempStr:= ReplaceStr(quNaklRAddSub.Fields.Fields[j].AsString,',','.')
        else
         TempStr:= quNaklRAddSub.Fields.Fields[j].AsString;
         FData[i,j+1]:= TempStr;
      end;
      quNaklRAddSub.Next;
      inc(i);
     end;

     //выделяем диапазон для вставки данных
     Range:=Sheet.Range[Sheet.Cells[nRow+1,1],Sheet.Cells[VarArrayHighBound(FData,1)+nRow,VarArrayHighBound(FData,2)]];
     //вставляем данные
     Range.Value:=FData;

     for i:=1 to quNaklRAddSub.FieldCount do
       Sheet.Columns[i].AutoFit;

     Show;
     Save;
//     Excel.Free;
    end;

   end;
  Screen.Cursor:=crDefault;

  end
 finally
 Screen.Cursor:=crDefault;
 Excel.Free;
 fmOtchets3.quNaklRBreak.Close;
 fmOtchets3.quNaklRAddSub.Close;
 fmOtchets3.Free;
 end;

end;

procedure TfmOtchets3.frxReport5GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='NamePost' then
  begin
   if PrevNaklNo<>quNaklRBreakNaklNo.AsInteger then
    begin
     ParValue:=quNaklRBreakName.AsString;//+' накл №'+quNaklRBreakNom.AsString+' от '+
//               quNaklRBreakDateNakl.AsString;
     PrevNaklNo:=quNaklRBreakNaklNo.AsInteger;
    end
   else
    begin
     ParValue:='';
    end;
  end;

//[SUM(quNaklRBreak."KolSub"*quNaklRBreak."PriceOut")]

 if ParName='Summa' then
  begin
   ParValue:=Summa;
  end;

 if ParName='RepTitle' then
  begin
   ParValue:=RepTitle;
  end;

end;

procedure DolgGroupSotrud;
var
 GroupsSotrud:string;
 Year,Month,Day:word;
 S:string;
begin
 GroupsSotrud:= GetGroupSotrudDefault;
 if GroupsSotrud='' then GroupsSotrud:=SelectGroupSotrud;
 if GroupsSotrud='' then exit;

 S:=format('%.2f',[40.00]);
 if not InputQuery('Долги по группам','Введите допустимый % долга от отгрузки прошлого месяца',S) then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   try
   SummaDelta:=StrToFloat(S);
   except
    raise EConvertError.Create('Ошибочное значение!');
   end;
   DecodeDate(Date(),Year,Month,Day);
   quPrevMonthRashod.ParamByName('DateEnd').AsDate:=EncodeDate(Year,Month,1)-1;
   if Month=1 then
    quPrevMonthRashod.ParamByName('DateBegin').AsDate:=EncodeDate(Year-1,12,1)
   else
    quPrevMonthRashod.ParamByName('DateBegin').AsDate:=EncodeDate(Year,Month-1,1);
   quPrevMonthRashod.Open;
   quDolgGroupSotrud.MacroByName('Groups').AsString:=GroupsSotrud;
   quDolgGroupSotrud.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport6.LoadFromFile(PathFR3+'DolgGroupSotrud0.fr3');
   Screen.Cursor:=crDefault;
   frxReport6.ShowReport;
  end
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.quDolgGroupSotrud.Close;
 fmOtchets3.quPrevMonthRashod.Close;
 fmOtchets3.Free;
 end;

end;

procedure OtchetPlan;
var
 Period:TPeriodDate;
 GroupsSotrud:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 GroupsSotrud:=SelectGroupSotrud;
 if GroupsSotrud='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:=DateToStr(Period[1])+' '+DateToStr(Period[2]);
   spOtchetPlan.ParamByName('@DateBegin').AsDate:=Period[1];
   spOtchetPlan.ParamByName('@DateEnd').AsDate:=Period[2];
   spOtchetPlan.ParamByName('@Groups').AsString:=GroupsSotrud;
   spOtchetPlan.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport7.LoadFromFile(PathFR3+'OtchetPlan0.fr3');
   Screen.Cursor:=crDefault;
   frxReport7.ShowReport;
  end
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.spOtchetPlan.Close;
 fmOtchets3.Free;
 end;
end;

procedure TfmOtchets3.frxUserDataset2First(Sender: TObject);
begin
 Coln:=2;
end;

procedure TfmOtchets3.frxUserDataset2Next(Sender: TObject);
begin
 Inc(Coln,2);
end;

procedure TfmOtchets3.frxUserDataset2CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(Coln>=spOtchetPlan.FieldCount);
end;

procedure TfmOtchets3.frxReport7GetValue(const ParName: String;
  var ParValue: Variant);
var
 i,Month:integer;
 Rec:TBookmarkStr;
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

 if ParName='CellPlan' then
  begin
   ParValue:=spOtchetPlan.Fields[Coln+1].AsCurrency;
  end;

 if ParName='CellFact' then
  begin
   ParValue:=spOtchetPlan.Fields[Coln].AsCurrency;
  end;

 if ParName='NameMonth' then
  begin
   ParValue:='';
   i:=Pos('_',spOtchetPlan.Fields[Coln].FieldName);
   if i>0 then
    begin
     Month:=StrToInt(Copy(spOtchetPlan.Fields[Coln].FieldName,2,i-2));
     ParValue:=MonthToString(Month,False);
    end;
  end;

 if ParName='SummaCellPlan' then
  begin
   ParValue:=0.00;
   Rec:=spOtchetPlan.Bookmark;
   spOtchetPlan.First;
   while not spOtchetPlan.Eof do
    begin
     ParValue:=ParValue+spOtchetPlan.Fields[Coln+1].AsCurrency;
     spOtchetPlan.Next;
    end;
   spOtchetPlan.Bookmark:=Rec;
  end;

 if ParName='SummaCellFact' then
  begin
   ParValue:=0.00;
   Rec:=spOtchetPlan.Bookmark;
   spOtchetPlan.First;
   while not spOtchetPlan.Eof do
    begin
     ParValue:=ParValue+spOtchetPlan.Fields[Coln].AsCurrency;
     spOtchetPlan.Next;
    end;
   spOtchetPlan.Bookmark:=Rec;
  end;

end;

procedure RashodVid;
var
 Period:TPeriodDate;
 Tip,Service,VidNakl:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Tip:=SelectTip(True);
 if Tip='' then exit;

 Service:=SelectService;
 if Service='' then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 Screen.Cursor:=crHourGlass;

 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:='Отпущено за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   quWork.SQL.Clear;
   quWork.SQL.Add('select ServiceName from Service where ServiceNo in '+Service);
   NameService:='';
   quWork.Open;
   while not quWork.Eof do
    begin
     NameService:=NameService+' '+quWork.FieldByName('ServiceName').AsString;
     quWork.Next;
    end;
   quWork.Close;

   quWork.SQL.Clear;
   quWork.SQL.Add('select VidNaklName from VidNaklR where VidNaklno in '+VidNakl);
   quWork.Open;
   while not quWork.Eof do
    begin
     NameVidNakl:=NameVidNakl+' '+quWork.FieldByName('VidNaklName').AsString;
     quWork.Next;
    end;
    quWork.Close;

   quRashodVid.ParamByName('DateBegin').AsDate:=Period[1];
   quRashodVid.ParamByName('DateEnd').AsDate:=Period[2];
   quRashodVid.MacroByName('Tip').AsString:=Tip;
   quRashodVid.MacroByName('Service').AsString:=Service;
   quRashodVid.MacroByName('VidNakl').AsString:=VidNakl;
   quRashodVid.Open;
   Screen.Cursor:=crDefault;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport8.LoadFromFile(PathFR3+'RashodVid0.fr3');
   frxReport8.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.quRashodVid.Close;
 fmOtchets3.Free;
 end;
end;

procedure TfmOtchets3.frxReport8GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

 if ParName='VidNakl' then
  ParValue:=NameVidNakl;

 if ParName='Service' then
  ParValue:=NameService;
end;

procedure TfmOtchets3.quDolgGroupSotrudCalcFields(DataSet: TDataSet);
begin
 if SummaDelta<>0 then
  quDolgGroupSotrudPredelSummaDolg.AsCurrency:=quDolgGroupSotrudSummaPrevMonth.AsCurrency*(SummaDelta/100);

 if quDolgGroupSotrudSummaDolg.AsCurrency<>0 then
  quDolgGroupSotrudFactPercent.AsCurrency:=(quDolgGroupSotrudSummaDelta.AsCurrency/quDolgGroupSotrudSummaDolg.AsCurrency)*100;
end;

procedure TfmOtchets3.frxReport6GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='NamePredel' then
  ParValue:=format('%% %.2n',[SummaDelta])
end;

procedure RashodCompanyPostCross;
var
 RetPost:TRetPost;
 Period:TPeriodDate;
 KolDay:string;
 KolDayI,i:Integer;
 CurrDateBegin:TDate;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 KolDay:='7';
 if not InputQuery('Отгрузка','Введите длительность промежутка (дней)',KolDay) then exit;
 KolDayI:=StrToInt(KolDay);

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:=RetPost.NamePost+' '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   spRashodPostCross.ParamByName('@DateBegin').AsDate:=Period[1];
   spRashodPostCross.ParamByName('@DateEnd').AsDate:=Period[2];
   spRashodPostCross.ParamByName('@PostNo').AsInteger:=RetPost.PostNo;
   spRashodPostCross.ParamByName('@KolDay').AsInteger:=KolDayI;
   spRashodPostCross.Open;
   i:=2; CurrDateBegin:=Period[1];
   repeat
    if KolDayI=1 then
     spRashodPostCross.Fields[i].DisplayLabel:=FormatDateTime('dd/mm',CurrDateBegin)+'-'+ShortDayNames[DayOfWeek(CurrDateBegin)]
    else
     spRashodPostCross.Fields[i].DisplayLabel:=FormatDateTime('dd/mm',CurrDateBegin)+'-'+FormatDateTime('dd/mm',CurrDateBegin+KolDayI-1);
    CurrDateBegin:=CurrDateBegin+KolDayI;
    Inc(i,1);
   until i>=spRashodPostCross.Fields.Count;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport9.LoadFromFile(PathFR3+'RashodPostCross0.fr3');
   Screen.Cursor:=crDefault;
   frxReport9.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.spRashodPostCross.Close;
 fmOtchets3.Free;
 end;
end;

procedure RashodPostCross;
var
 RetPost:TRetPost;
 Period:TPeriodDate;
 KolDay,Tip,VidNakl,Sotruds:string;
 KolDayI,i,j:Integer;
 CurrDateBegin:TDate;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Tip:=SelectTip(data.CodeAccess<3);
 if Tip='' then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 KolDay:='7';
 if not InputQuery('Отгрузка','Введите длительность промежутка (дней)',KolDay) then exit;
 KolDayI:=StrToInt(KolDay);

 if data.UsersGroups <> '' then
  begin
   Sotruds:=SelectSotrud;
   if Sotruds='' then exit;
  end;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:=RetPost.NamePost+' '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   spRashodPostCross.ParamByName('@DateBegin').AsDate:=Period[1];
   spRashodPostCross.ParamByName('@DateEnd').AsDate:=Period[2];
   spRashodPostCross.ParamByName('@PostNo').AsInteger:=RetPost.PostNo;
   spRashodPostCross.ParamByName('@KolDay').AsInteger:=KolDayI;
   spRashodPostCross.ParamByName('@Buh').asString:=Tip;
   spRashodPostCross.ParamByName('@VidNaklR').asString:=VidNakl;
   if data.UsersGroups = '' then
    spRashodPostCross.ParamByName('@Sotruds').asMemo:=''
   else
    spRashodPostCross.ParamByName('@Sotruds').AsMemo :=Sotruds;
     
   spRashodPostCross.Open;
   i:=2; CurrDateBegin:=Period[1];
   repeat
    if KolDayI=1 then
     spRashodPostCross.Fields[i].DisplayLabel:=FormatDateTime('dd/mm',CurrDateBegin)+'-'+ShortDayNames[DayOfWeek(CurrDateBegin)]
    else
     spRashodPostCross.Fields[i].DisplayLabel:=FormatDateTime('dd/mm',CurrDateBegin)+'-'+FormatDateTime('dd/mm',CurrDateBegin+KolDayI-1);
    CurrDateBegin:=CurrDateBegin+KolDayI;
    Inc(i,1);
   until i>=spRashodPostCross.Fields.Count;

   j:=SelectItem('Вывод на печать',['Отчет','Excel']);
   if j=0 then
    begin
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport9.LoadFromFile(PathFR3+'RashodPostCross0.fr3');
     Screen.Cursor:=crDefault;
     frxReport9.ShowReport;
    end
   else
    begin
      CreateAndShowExcel('Продажи развернуто по партнеру '+RetPost.NamePost,RetPost.NamePost,spRashodPostCross);
    end;

  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.spRashodPostCross.Close;
 fmOtchets3.Free;
 end;
end;

procedure TfmOtchets3.frxUserDataset3CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(Coln=spRashodPostCross.FieldCount);
end;

procedure TfmOtchets3.frxUserDataset3First(Sender: TObject);
begin
 Coln:=2;
end;

procedure TfmOtchets3.frxUserDataset3Next(Sender: TObject);
begin
 Inc(Coln);
end;

procedure TfmOtchets3.frxReport9GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

 if ParName='Cell' then
  ParValue:=spRashodPostCross.Fields[Coln].AsCurrency;

 if ParName='CellHeader' then
  ParValue:=spRashodPostCross.Fields[Coln].DisplayLabel;

end;



procedure PrihodPost;
var
 RetPost:TRetPost;
 Period:TPeriodDate;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:=RetPost.NamePost+' '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   quPrihodPost.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quPrihodPost.ParamByName('DateBegin').AsDate:=Period[1];
   quPrihodPost.ParamByName('DateEnd').AsDate:=Period[2];
   quPrihodPost.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport10.LoadFromFile(PathFR3+'PrihodPost0.fr3');
   Screen.Cursor:=crDefault;
   frxReport10.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.quPrihodPost.Close;
 fmOtchets3.Free;
 end;
end;

procedure PrihodPostToExcel;
var
 RetPost:TRetPost;
 Period:TPeriodDate;
 Excel : TExcel;
 i,nRow:integer;
 AllWeight, AllSum, AllLitters : Real;
 CurrentFolder: string;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:='Ассортимент по '+ RetPost.NamePost+' '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   quPrihodPost.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quPrihodPost.ParamByName('DateBegin').AsDate:=Period[1];
   quPrihodPost.ParamByName('DateEnd').AsDate:=Period[2];
   quPrihodPost.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   SaveDialogForExcel.FileName := RepTitle +'.xls';
   if SaveDialogForExcel.Execute then
     begin
      Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
      with Excel do
      begin
       i:=1;
       NameSheet(1,RetPost.NamePost);
       Header(i,6, RepTitle);
       HeaderCol(i, 1, 1,25, 'Наименование');
       HeaderCol(i, 2, 1,20, 'Производитель');
       HeaderCol(i, 3, 4,10, 'Кол-во');
       HeaderCol(i, 4, 4,10, 'Сумма');
       HeaderCol(i, 5, 4,10, 'Объем, л');
       HeaderCol(i, 6, 4,10, 'Вес, кг');
       with quPrihodPost do
         begin
           DisableConstraints;
           First;
           nRow := 5;
           AllWeight := 0;
           AllSum := 0;
           AllLitters :=0;
           while not EOF do
              begin
                AllWeight  := AllWeight+quPrihodPostWeight.AsFloat;
                AllSum     := AllSum+quPrihodPostSummaIn.AsFloat;
                AllLitters := AllLitters+quPrihodPostLiters.AsFloat;
                InsertCell(i, 1, nRow,quPrihodPostNameTovar.AsString );
                InsertCell(i, 2, nRow,quPrihodPostCompanyName.AsString );
                InsertCell(i, 3, nRow,ReplaceStr(quPrihodPostKol.AsString,',','.') );
                InsertCell(i, 4, nRow,ReplaceStr(quPrihodPostSummaIn.AsString,',','.'));
                InsertCell(i, 5, nRow,ReplaceStr(quPrihodPostLiters.AsString,',','.'));
                InsertCell(i, 6, nRow,ReplaceStr(quPrihodPostWeight.AsString,',','.') );

                nRow := nRow+1;
                Next;
             end;
          BoldRow(i, nRow);
          InsertCell(i, 2, nRow,'ИТОГО');
          InsertCell(i, 4, nRow,ReplaceStr(Format('%8.2f',[AllSum]),',','.'));
          InsertCell(i, 5, nRow,ReplaceStr(Format('%8.2f',[AllWeight]),',','.'));
          InsertCell(i, 6, nRow,ReplaceStr(Format('%8.2f',[AllLitters]),',','.'));
          EnableControls;
         end;
       Show;
       Save;
       Excel.Free;
 end;
end;
CurrentFolder := ExtractFilePath(ParamStr(0));
ChDir(CurrentFolder);

 Screen.Cursor:=crDefault;

  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.quPrihodPost.Close;
 fmOtchets3.Free;
 end;
end;




procedure TfmOtchets3.frxUserDataset4CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(Coln>=spSuperOtchetSotrudTovars.FieldCount);
end;

procedure TfmOtchets3.frxReport11GetValue(const ParName: String;
  var ParValue: Variant);
var
 Rec:TBookmarkStr;
 i:integer;
begin
 if ParName='Cell1' then
  ParValue:=spSuperOtchetSotrudTovars.Fields[Coln].AsCurrency;

 if ParName='CellPrev' then
  ParValue:=spSuperOtchetSotrudTovars.Fields[Coln+1].AsCurrency;

 if ParName='TovarName' then
  begin
   if (Copy(spSuperOtchetSotrudTovars.Fields[Coln].FieldName,1,1)='C') or
      (Copy(spSuperOtchetSotrudTovars.Fields[Coln].FieldName,1,1)='P') or
      (Copy(spSuperOtchetSotrudTovars.Fields[Coln].FieldName,1,1)='V') or
      (Copy(spSuperOtchetSotrudTovars.Fields[Coln].FieldName,1,1)='B') then
    begin
     quTovar.ParamByName('TovarNo').AsString:=Copy(spSuperOtchetSotrudTovars.Fields[Coln].FieldName,2,10);
     quTovar.Open;
     ParValue:=quTovarNameTovar.AsString;
     quTovar.Close;
    end;
  end;

 if ParName='SUMCell' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudTovars.Bookmark;
   spSuperOtchetSotrudTovars.First;
   while not spSuperOtchetSotrudTovars.Eof do
    begin
     ParValue:=ParValue+spSuperOtchetSotrudTovars.Fields[Coln].AsCurrency;
     spSuperOtchetSotrudTovars.Next;
    end;
   spSuperOtchetSotrudTovars.Bookmark:=Rec;
  end;

 if ParName='SUMCellPrev' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudTovars.Bookmark;
   spSuperOtchetSotrudTovars.First;
   while not spSuperOtchetSotrudTovars.Eof do
    begin
     ParValue:=ParValue+spSuperOtchetSotrudTovars.Fields[Coln+1].AsCurrency;
     spSuperOtchetSotrudTovars.Next;
    end;
   spSuperOtchetSotrudTovars.Bookmark:=Rec;
  end;

 if ParName='SUMCellRow' then
  begin
   ParValue:=0.00;
   i:=4;
   while i<=(spSuperOtchetSotrudTovars.FieldCount-1) do
    begin
     ParValue:=ParValue+spSuperOtchetSotrudTovars.Fields[i].AsCurrency;
     Inc(i,4);
    end;
  end;

 if ParName='SUMCellRowPrev' then
  begin
   ParValue:=0.00;
   i:=5;
   while i<=(spSuperOtchetSotrudTovars.FieldCount-1) do
    begin
     ParValue:=ParValue+spSuperOtchetSotrudTovars.Fields[i].AsCurrency;
     Inc(i,4);
    end;
  end;

 if ParName='SUMAllCell' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudTovars.Bookmark;
   spSuperOtchetSotrudTovars.First;
   while not spSuperOtchetSotrudTovars.Eof do
    begin
     i:=4;
     while i<=(spSuperOtchetSotrudTovars.FieldCount-1) do
      begin
       ParValue:=ParValue+spSuperOtchetSotrudTovars.Fields[i].AsCurrency;
       Inc(i,4);
      end;
     spSuperOtchetSotrudTovars.Next;
    end;
   spSuperOtchetSotrudTovars.Bookmark:=Rec;
  end;

 if ParName='SUMAllCellPrev' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudTovars.Bookmark;
   spSuperOtchetSotrudTovars.First;
   while not spSuperOtchetSotrudTovars.Eof do
    begin
     i:=5;
     while i<=(spSuperOtchetSotrudTovars.FieldCount-1) do
      begin
       ParValue:=ParValue+spSuperOtchetSotrudTovars.Fields[i].AsCurrency;
       Inc(i,4);
      end;
     spSuperOtchetSotrudTovars.Next;
    end;
   spSuperOtchetSotrudTovars.Bookmark:=Rec;
  end;


 if ParName='RepTitle' then
  begin
   ParValue:=RepTitle;
  end;

 if ParName='SUMCellKol' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudTovars.Bookmark;
   spSuperOtchetSotrudTovars.First;
   while not spSuperOtchetSotrudTovars.Eof do
    begin
     if spSuperOtchetSotrudTovars.Fields[Coln].AsCurrency>0 then
      ParValue:=ParValue+1;
     spSuperOtchetSotrudTovars.Next;
    end;
   spSuperOtchetSotrudTovars.Bookmark:=Rec;
  end;

 if ParName='SUMCellKolPrev' then
  begin
   ParValue:=0.00;
   Rec:=spSuperOtchetSotrudTovars.Bookmark;
   spSuperOtchetSotrudTovars.First;
   while not spSuperOtchetSotrudTovars.Eof do
    begin
     if spSuperOtchetSotrudTovars.Fields[Coln+1].AsCurrency>0 then
      ParValue:=ParValue+1;
     spSuperOtchetSotrudTovars.Next;
    end;
   spSuperOtchetSotrudTovars.Bookmark:=Rec;
  end;

 if ParName='CellCountCurr' then
  begin
   ParValue:=spSuperOtchetSotrudTovars.Fields[Coln+2].AsCurrency;
  end;

 if ParName='CellCountPrev' then
  begin
   ParValue:=spSuperOtchetSotrudTovars.Fields[Coln+3].AsCurrency;
  end;

 if ParName='SumC0' then
 Begin
  ParValue:=0;
  spSuperOtchetSotrudTovars.First;
  while not(spSuperOtchetSotrudTovars.Eof) do
  begin
   ParValue:=ParValue+spSuperOtchetSotrudTovars.fieldByName('C0').AsCurrency;
   spSuperOtchetSotrudTovars.Next;
  end;    // while
 end;

 if ParName='SumP0' then
 Begin
  ParValue:=0;
  spSuperOtchetSotrudTovars.First;
  while not(spSuperOtchetSotrudTovars.Eof) do
  begin
   ParValue:=ParValue+spSuperOtchetSotrudTovars.fieldByName('P0').AsCurrency;
   spSuperOtchetSotrudTovars.Next;
  end;    // while
 end;

end;

procedure RashodAddressPost;
var
 RetPost:TRetPost;
 Period:TPeriodDate;
 Vidnakl,Tip,Sotruds: string;
 j: integer;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Tip:=SelectTip(data.CodeAccess<3);
 if Tip='' then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 if data.UsersGroups <> '' then
  begin
   Sotruds:=SelectSotrud;
   if Sotruds='' then exit;
  end;

 Screen.Cursor:=crHourGlass;
 fmOtchets3:=TfmOtchets3.Create(Application);
 try
 with fmOtchets3 do
  begin
   RepTitle:=RetPost.NamePost+' '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   quRashodAddressPost.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quRashodAddressPost.ParamByName('DateBegin').AsDate:=Period[1];
   quRashodAddressPost.ParamByName('DateEnd').AsDate:=Period[2];
   quRashodAddressPost.MacroByName('_Buh').AsString:=Tip;
   quRashodAddressPost.MacroByName('_VidNaklR').AsString:=VidNakl;
   if data.UsersGroups = '' then
    quRashodAddressPost.MacroByName('_Sotruds').AsString:= ' 0=0'
   else
    quRashodAddressPost.MacroByName('_Sotruds').AsString:= ' NaklR.SotrudNo in '+ Sotruds;

   quRashodAddressPost.Open;

   j:=SelectItem('Вывод на печать',['Отчет','Excel']);
   if j=0 then
    begin
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport13.LoadFromFile(PathFR3+'RashodAddressPost0.fr3');
     frxReport13.ShowReport;
    end
   else
     CreateAndShowExcel('Продажи по партнеру '+RetPost.NamePost,RetPost.NamePost,quRashodAddressPost);

  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets3.quRashodAddressPost.Close;
 fmOtchets3.Free;
 end;
end;

end.
