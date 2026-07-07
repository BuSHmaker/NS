unit Otchets9;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, DBTables, RxQuery, frxDBSet, frxClass, PostForRashod0,Data;

type
  TfmOtchet9 = class(TForm)
    GroupBox1: TGroupBox;
    spColnPricePostOnCompany: TStoredProc;
    spColnPricePostOnCompanyName: TStringField;
    spColnPricePostOnCompanyOKPO: TStringField;
    spColnPricePostOnCompanyColnPriceNames: TStringField;
    dsColnPricePostOnCompany: TDataSource;
    frDBdsColnPricePostOnCompany: TfrxDBDataset;
    quCompany: TRxQuery;
    quCompanyCompanyName: TStringField;
    SaveDialogForExcel: TSaveDialog;
    GroupBox2: TGroupBox;
    frDBdsSalePostOnCompany: TfrxDBDataset;
    quSalePostOnCompany: TRxQuery;
    dsSalePostOnCompany: TDataSource;
    quSalePostOnCompanyName: TStringField;
    quSalePostOnCompanyAddress: TStringField;
    quSalePostOnCompanySumma: TBCDField;
    frxReportSalePostOnCompany: TfrxReport;
    frxReportColnPricePostOnCompany: TfrxReport;
    GroupBox3: TGroupBox;
    spSalaryAll: TStoredProc;
    spSalaryAllSotrudName: TStringField;
    spSalaryAllSotrudNo: TSmallintField;
    spSalaryAllSumma: TBCDField;
    spSalaryAllSummaSalaryClean: TBCDField;
    spSalaryAllSummaSalary: TBCDField;
    frxDBSalaryAll: TfrxDBDataset;
    frxSalaryAll: TfrxReport;
    GroupBox4: TGroupBox;
    spActSverkiAddressPost: TStoredProc;
    frDSActSverkiAddresPost: TfrxDBDataset;
    spActSverkiAddressPostDocNo: TIntegerField;
    spActSverkiAddressPostNomDoc: TStringField;
    spActSverkiAddressPostDateDoc: TDateTimeField;
    spActSverkiAddressPostSummaD: TBCDField;
    spActSverkiAddressPostSummaK: TBCDField;
    spActSverkiAddressPostSummaKPlatFull: TBCDField;
    spActSverkiAddressPostNameTipDoc: TStringField;
    spGetSaldoAddressPost: TStoredProc;
    spGetSaldoAddressPostSumma: TBCDField;
    GroupBox5: TGroupBox;
    spGetSaldoPost: TStoredProc;
    spGetSaldoPostSumma: TBCDField;
    spActSverki: TStoredProc;
    spActSverkiDateDoc: TDateTimeField;
    spActSverkiNomDoc: TStringField;
    spActSverkiSummaPrih: TBCDField;
    spActSverkiSummaRash: TBCDField;
    spActSverkiNameTipDoc: TStringField;
    spActSverkiTipDoc: TSmallintField;
    frxDBActSverki: TfrxDBDataset;
    qSelfPost: TQuery;
    qPost: TQuery;
    qPostPostNo: TSmallintField;
    qPostName: TStringField;
    qPostNameLong: TStringField;
    qPostNoSvidNDS: TStringField;
    qPostCodeNDS: TStringField;
    qPostAddress: TStringField;
    qPostAddressFact: TStringField;
    qPostPhone: TStringField;
    qPostRS: TStringField;
    qPostMFO: TStringField;
    qPostNameBank: TStringField;
    qPostAddressBank: TStringField;
    qPostOKPO: TStringField;
    qPostSotrud: TBooleanField;
    qPostDogovorName: TStringField;
    qPostDogovorNo: TStringField;
    qPostDateDogovor: TDateTimeField;
    qPostDopNo: TStringField;
    qPostDateDop: TDateTimeField;
    qPostLicenseNo: TStringField;
    qPostLicenseDate: TDateTimeField;
    qPostLicenseVidNo: TSmallintField;
    qPostLicenseEndDate: TDateTimeField;
    qPostSaldo: TBooleanField;
    qPostNotShowMonopol: TBooleanField;
    qPostArhiv: TBooleanField;
    qPostTipPost: TSmallintField;
    qPostNotCountDolg: TBooleanField;
    qPostTobacoLicenseNo: TStringField;
    qPostTobacoLicenseDate: TDateTimeField;
    qPostTobacoLicenseVidNo: TSmallintField;
    qPostTobacoLicenseEndDate: TDateTimeField;
    qPostNotPlatNDS: TBooleanField;
    qPostCategorNo: TSmallintField;
    qPostPointNo: TSmallintField;
    qPostWorkTime: TStringField;
    qPostDayDelay: TSmallintField;
    qPostTovarKredit: TBCDField;
    qPostAsk: TBooleanField;
    qPostCommentAsk: TStringField;
    qPostUserNoAdd: TSmallintField;
    qPostDayDelayKASSA: TSmallintField;
    qPostDayDelayBank: TSmallintField;
    qPostTipNDS: TSmallintField;
    qPostTitul: TStringField;
    qPostSurname: TStringField;
    qPostFirstname: TStringField;
    qPostPatronymic: TStringField;
    qPostFoundation: TStringField;
    qPostRateProfit: TBCDField;
    qPostFoundationProfit: TStringField;
    qPostTTN: TBooleanField;
    qPostEMail: TStringField;
    qPostDefaultTipTaraNo: TSmallintField;
    qSelfPostPostNo: TSmallintField;
    qSelfPostName: TStringField;
    qSelfPostNameLong: TStringField;
    qSelfPostNoSvidNDS: TStringField;
    qSelfPostCodeNDS: TStringField;
    qSelfPostAddress: TStringField;
    qSelfPostAddressFact: TStringField;
    qSelfPostPhone: TStringField;
    qSelfPostRS: TStringField;
    qSelfPostMFO: TStringField;
    qSelfPostNameBank: TStringField;
    qSelfPostAddressBank: TStringField;
    qSelfPostOKPO: TStringField;
    qSelfPostSotrud: TBooleanField;
    qSelfPostDogovorName: TStringField;
    qSelfPostDogovorNo: TStringField;
    qSelfPostDateDogovor: TDateTimeField;
    qSelfPostDopNo: TStringField;
    qSelfPostDateDop: TDateTimeField;
    qSelfPostLicenseNo: TStringField;
    qSelfPostLicenseDate: TDateTimeField;
    qSelfPostLicenseVidNo: TSmallintField;
    qSelfPostLicenseEndDate: TDateTimeField;
    qSelfPostSaldo: TBooleanField;
    qSelfPostNotShowMonopol: TBooleanField;
    qSelfPostArhiv: TBooleanField;
    qSelfPostTipPost: TSmallintField;
    qSelfPostNotCountDolg: TBooleanField;
    qSelfPostTobacoLicenseNo: TStringField;
    qSelfPostTobacoLicenseDate: TDateTimeField;
    qSelfPostTobacoLicenseVidNo: TSmallintField;
    qSelfPostTobacoLicenseEndDate: TDateTimeField;
    qSelfPostNotPlatNDS: TBooleanField;
    qSelfPostCategorNo: TSmallintField;
    qSelfPostPointNo: TSmallintField;
    qSelfPostWorkTime: TStringField;
    qSelfPostDayDelay: TSmallintField;
    qSelfPostTovarKredit: TBCDField;
    qSelfPostAsk: TBooleanField;
    qSelfPostCommentAsk: TStringField;
    qSelfPostUserNoAdd: TSmallintField;
    qSelfPostDayDelayKASSA: TSmallintField;
    qSelfPostDayDelayBank: TSmallintField;
    qSelfPostTipNDS: TSmallintField;
    qSelfPostTitul: TStringField;
    qSelfPostSurname: TStringField;
    qSelfPostFirstname: TStringField;
    qSelfPostPatronymic: TStringField;
    qSelfPostFoundation: TStringField;
    qSelfPostRateProfit: TBCDField;
    qSelfPostFoundationProfit: TStringField;
    qSelfPostTTN: TBooleanField;
    qSelfPostEMail: TStringField;
    qSelfPostDefaultTipTaraNo: TSmallintField;
    frxDSSelfPost: TfrxDBDataset;
    frxDSPost: TfrxDBDataset;
    frActSverkiAddresPost: TfrxReport;
    frxActSverki: TfrxReport;
    frxDBNaklRRet: TfrxDBDataset;
    quNaklRRet: TRxQuery;
    GroupBox6: TGroupBox;
    quNaklRRetNom: TStringField;
    quNaklRRetDateNakl: TDateTimeField;
    quNaklRRetSummaOut: TBCDField;
    quNaklRRetSummaRetTara: TBCDField;
    quNaklRRetSummaSaleTara: TBCDField;
    quNaklRRetName: TStringField;
    quNaklRRetTipName: TStringField;
    quNaklRRet2: TRxQuery;
    quNaklRRet2Nom: TStringField;
    quNaklRRet2DateNakl: TDateTimeField;
    quNaklRRet2Name: TStringField;
    quNaklRRet2TipName: TStringField;
    quNaklRRet2Rashod_NaklNo: TIntegerField;
    quNaklRRet2NomNaklR: TIntegerField;
    quNaklRRet2DateNaklR: TDateTimeField;
    quNaklRRet2Summa: TBCDField;
    frxDBNaklRRet2: TfrxDBDataset;
    frxReport1: TfrxReport;
    GroupBox7: TGroupBox;
    quReestrDemand: TRxQuery;
    quReestrDemandNaklNo: TIntegerField;
    quReestrDemandNom: TIntegerField;
    quReestrDemandName: TStringField;
    quReestrDemandDateNakl: TDateTimeField;
    quReestrDemandDateInsert: TDateTimeField;
    quReestrDemandDateTimeBegin: TDateTimeField;
    quReestrDemandDateTimeEnd: TDateTimeField;
    quReestrDemandDateTimeFact: TDateTimeField;
    quReestrDemandNaklPNo: TIntegerField;
    quReestrDemandNomNaklP: TIntegerField;
    quReestrDemandDateNaklP: TDateTimeField;
    quReestrDemandWeight: TBCDField;
    procedure frxReportColnPricePostOnCompanyGetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxSalaryAllGetValue(const VarName: String;
      var Value: Variant);
    procedure frActSverkiAddresPostGetValue(const VarName: String;
      var Value: Variant);
    procedure frxActSverkiGetValue(const VarName: String;
      var Value: Variant);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
     RepTitle :string;
     Companys :string;
     DatB,DatE:TDate;
     SaldoIn,SaldoOut:currency;
     AddrPost:TRetPostForRashod;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOtchet9: TfmOtchet9;
procedure ColnPricePostOnCompany;
procedure ColnPricePostOnCompanyToExcel;
procedure SalePostOnCompany;
procedure SalePostOnCompanyToExcel;
procedure SalaryAll;
Procedure ActSverkiAddressPost;
procedure ActSverki(PostNo:integer);
procedure ReestrNaklRet(tip: byte);
procedure PrintReestrDemand(RetSelNakl:TRetSelNakl);

implementation

uses GetDate0, SelectCompany0, IUtils, SelectVidNakl0, Math, SelTip, Post0,
  post,dataPrint;

{$R *.DFM}

procedure ActSverki(PostNo:integer);
var
 Buhs:string;
 RetPost:TRetPost;
 RetPeriod:TPeriodDate;
begin
 if PostNo=-1 then
   RetPost:=EditPost(True,True)
 else
  RetPost.PostNo:=PostNo;

 RetPeriod:=ZapDate(3);
 if RetPeriod[1] = 0 then exit;
 buhs:=SelectTip(true);
 if buhs='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchet9:=TfmOtchet9.Create(Application);
 try
 with fmOtchet9 do
 begin
  DatB:=RetPeriod[1];
  DatE:=RetPeriod[2];

  qPost.Close;
  qPost.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
  qPost.Open;

  qSelfPost.Close;
  qSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
  qSelfPost.Open;

  spGetSaldoPost.ParamByName('@DateSaldo').AsDate:=RetPeriod[1];
  spGetSaldoPost.ParamByName('@PostNo').Asinteger:=qPostPostNo.AsInteger;
  spGetSaldoPost.ParamByName('@Buhs').AsString:=Buhs;
  spGetSaldoPost.Open;
  SaldoIn:=spGetSaldoPostSumma.AsCurrency;
  spGetSaldoPost.Close;

  spGetSaldoPost.ParamByName('@DateSaldo').AsDate:=RetPeriod[2]+1;
  spGetSaldoPost.ParamByName('@PostNo').AsInteger:=qPostPostNo.AsInteger;
  spGetSaldoPost.ParamByName('@Buhs').AsString:=Buhs;
  spGetSaldoPost.Open;
  SaldoOut:=spGetSaldoPostSumma.AsCurrency;
  spGetSaldoPost.Close;

  RepTitle:='Отчет по '+RetPost.NamePost+' за '+DateToStr(RetPeriod[1])+' - '+DateToStr(RetPeriod[2]);
  spActSverki.ParamByName('@DateBegin').AsDate:=RetPeriod[1];
  spActSverki.ParamByName('@DateEnd').AsDate:=RetPeriod[2];
  spActSverki.ParamByName('@PostNo').AsInteger:=qPostPostNo.AsInteger;
  spActSverki.ParamByName('@Buhs').AsString:=Buhs;
  spActSverki.Open;

  frxActSverki.LoadFromFile(PathFR3+'ActSverki0.fr3');
  Screen.Cursor:=crDefault;
  frxActSverki.ShowReport;
 end;
 finally
  Screen.Cursor:=crDefault;
  fmOtchet9.spActSverki.Close;
  fmOtchet9.qPost.Close;
  fmOtchet9.qSelfPost.Close;
  fmOtchet9.Free;
 end;
end;


procedure ColnPricePostOnCompanyToExcel;
var
 Period:TPeriodDate;
 CompanyNos : string;
 Excel : TExcel;
 i,nRow:integer;
begin
 Screen.Cursor:=crHourGlass;
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 CompanyNos := SelectCompany;
 if CompanyNos = '' then exit;

 fmOtchet9:=TfmOtchet9.Create(Application);
 try
 with fmOtchet9 do
  begin
   spColnPricePostOnCompany.Close;
   spColnPricePostOnCompany.ParamByName('@DateBegin').AsDate:=Period[1];
   spColnPricePostOnCompany.ParamByName('@DateEnd').AsDate:=Period[2];
   spColnPricePostOnCompany.ParamByName('@Companys').AsString := CompanyNos;
   spColnPricePostOnCompany.Open;
   quCompany.MacroByName('_Company').AsString := CompanyNos;
   quCompany.Open;
   Companys := '';
   while not quCompany.Eof do
     begin
      if  Companys <> '' then Companys := Companys +', ';
      Companys := Companys +   quCompanyCompanyName.AsString;
      quCompany.Next;
     end;
   quCompany.Close;
   if Period[1]<>Period[2] then
   RepTitle:='Список клиентов, с указанием колонки цен за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])
   else RepTitle:='Список клиентов, с у казанием колонки цен за '+DateToStr(Period[1]);
  RepTitle := RepTitle + '('+Companys+')';
  SaveDialogForExcel.FileName := RepTitle +'.xls';
  if SaveDialogForExcel.Execute then
  begin
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
      begin
       i:=1;
       NameSheet(1,'Список');
       Header(i,3, RepTitle);
       HeaderCol(i, 1, 1,5, ' № ');
       HeaderCol(i, 2, 1,50, 'Партнер');
       HeaderCol(i, 3, 1,40, 'Колонки цен');

       with spColnPricePostOnCompany do
         begin
           DisableConstraints;
           First;
           nRow := 5;
           while not EOF do
              begin
                    InsertCell(i, 1, nRow, IntToStr(nRow-4) );
                    InsertCell(i, 2, nRow,spColnPricePostOnCompanyName.AsString );
                    InsertCell(i, 3, nRow,spColnPricePostOnCompanyColnPriceNames.AsString );
                    nRow := nRow+1;
                Next;
             end;
           EnableControls;
         end;
       Show;
       Save;
       Excel.Free;
     end;
    end;
   ChDir(ExtractFilePath(ParamStr(0)));
   Screen.Cursor:=crDefault;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchet9.spColnPricePostOnCompany.Close;
 fmOtchet9.Free;
 end;
end;


procedure ColnPricePostOnCompany;
var
 Period:TPeriodDate;
 CompanyNos : string;
begin
 Screen.Cursor:=crHourGlass;
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 CompanyNos := SelectCompany;
 if CompanyNos = '' then exit;

 fmOtchet9:=TfmOtchet9.Create(Application);
 try
 with fmOtchet9 do
  begin
   spColnPricePostOnCompany.Close;
   spColnPricePostOnCompany.ParamByName('@DateBegin').AsDate:=Period[1];
   spColnPricePostOnCompany.ParamByName('@DateEnd').AsDate:=Period[2];
   spColnPricePostOnCompany.ParamByName('@Companys').AsString := CompanyNos;
   spColnPricePostOnCompany.Open;
   quCompany.MacroByName('_Company').AsString := CompanyNos;
   quCompany.Open;
   Companys := '';
   while not quCompany.Eof do
     begin
      if  Companys <> '' then Companys := Companys +', ';
      Companys := Companys +   quCompanyCompanyName.AsString;
      quCompany.Next;
     end;
   quCompany.Close;
   if Period[1]<>Period[2] then
   RepTitle:='Список клиентов, с указанием колонки цен за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])
   else RepTitle:='Список клиентов, с у казанием колонки цен за '+DateToStr(Period[1]);
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReportColnPricePostOnCompany.LoadFromFile(PathFR3+'ColnPricePostCompany0.fr3');
   Screen.Cursor:=crDefault;
   frxReportColnPricePostOnCompany.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchet9.spColnPricePostOnCompany.Close;
 fmOtchet9.Free;
 end;
end;
procedure SalePostOnCompanyToExcel;
var
 Period:TPeriodDate;
 CompanyNos, VidNakls : string;
  Excel : TExcel;
  i,nRow:integer;
  Summa : Double;
begin
 Screen.Cursor:=crHourGlass;
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 CompanyNos := SelectCompany;
 if CompanyNos = '' then exit;

 VidNakls := SelectVidNakl;
 if VidNakls = '' then exit;

 fmOtchet9:=TfmOtchet9.Create(Application);
 try
 with fmOtchet9 do
  begin
   quSalePostOnCompany.Close;
   quSalePostOnCompany.ParamByName('DateBegin').AsDate:=Period[1];
   quSalePostOnCompany.ParamByName('DateEnd').AsDate:=Period[2];
   quSalePostOnCompany.MacroByName('Companys').AsString := CompanyNos;
   quSalePostOnCompany.MacroByName('VidNakls').AsString := VidNakls;
   quSalePostOnCompany.Open;

   quCompany.MacroByName('_Company').AsString := CompanyNos;
   quCompany.Open;
   Companys := '';
   while not quCompany.Eof do
     begin
      if  Companys <> '' then Companys := Companys +', ';
      Companys := Companys + quCompanyCompanyName.AsString;
      quCompany.Next;
     end;
   quCompany.Close;
   RepTitle:='Список клиентов, с указанием суммы продаж ';
   if Period[1]<>Period[2] then
   RepTitle:=RepTitle +'за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])
   else RepTitle:=RepTitle +'за '+DateToStr(Period[1]);

  RepTitle := RepTitle + '('+Companys+')';
  SaveDialogForExcel.FileName := RepTitle +'.xls';
  if SaveDialogForExcel.Execute then
  begin
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
      begin
       i:=1;
       NameSheet(1,'Список');
       Header(i,4, RepTitle);
       HeaderCol(i, 1, 1,5, ' № ');
       HeaderCol(i, 2, 1,35, 'Партнер');
       HeaderCol(i, 3, 1,40, 'Адрес');
       HeaderCol(i, 4, 4,15, 'Сумма, грн.');

       with quSalePostOnCompany do
         begin
           DisableConstraints;
           First;
           nRow := 5;
           Summa := 0;
           while not EOF do
              begin
                    Summa := Summa + quSalePostOnCompanySumma.AsFloat;
                    InsertCell(i, 1, nRow, IntToStr(nRow-4) );
                    InsertCell(i, 2, nRow,quSalePostOnCompanyName.AsString );
                    InsertCell(i, 3, nRow,quSalePostOnCompanyAddress.AsString );
                    InsertCell(i, 4, nRow,ReplaceStr(quSalePostOnCompanySumma.AsString ,',','.') );
                    nRow := nRow+1;
                Next;
             end;

           BoldRow(i, nRow);
           InsertCell(i, 3, nRow,'ИТОГО:');
           InsertCell(i, 4, nRow,ReplaceStr(Format('%8.2f',[Summa]),',','.'));
           EnableControls;
         end;
       Show;
       Save;
       Excel.Free;
     end;
    end;
   ChDir(ExtractFilePath(ParamStr(0)));
   Screen.Cursor:=crDefault;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchet9.quSalePostOnCompany.Close;
 fmOtchet9.Free;
 end;
end;

procedure SalePostOnCompany;
var
 Period:TPeriodDate;
 CompanyNos, VidNakls : string;
begin
 Screen.Cursor:=crHourGlass;
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 CompanyNos := SelectCompany;
 if CompanyNos = '' then exit;

 VidNakls := SelectVidNakl;
 if VidNakls = '' then exit;

 fmOtchet9:=TfmOtchet9.Create(Application);
 try
 with fmOtchet9 do
  begin
   quSalePostOnCompany.Close;
   quSalePostOnCompany.ParamByName('DateBegin').AsDate:=Period[1];
   quSalePostOnCompany.ParamByName('DateEnd').AsDate:=Period[2];
   quSalePostOnCompany.MacroByName('Companys').AsString := CompanyNos;
   quSalePostOnCompany.MacroByName('VidNakls').AsString := VidNakls;
   quSalePostOnCompany.Open;

   quCompany.MacroByName('_Company').AsString := CompanyNos;
   quCompany.Open;
   Companys := '';
   while not quCompany.Eof do
     begin
      if  Companys <> '' then Companys := Companys +', ';
      Companys := Companys + quCompanyCompanyName.AsString;
      quCompany.Next;
     end;
   quCompany.Close;
   RepTitle:='Список клиентов, с указанием суммы продаж ';
   if Period[1]<>Period[2] then
   RepTitle:=RepTitle +'за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])
   else RepTitle:=RepTitle +'за '+DateToStr(Period[1]);
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReportSalePostOnCompany.LoadFromFile(PathFR3+'SalePostCompany0.fr3');
   Screen.Cursor:=crDefault;
   frxReportSalePostOnCompany.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchet9.quSalePostOnCompany.Close;
 fmOtchet9.Free;
 end;
end;


procedure TfmOtchet9.frxReportColnPricePostOnCompanyGetValue(
  const ParName: String; var ParValue: Variant);
begin
 if ParName = 'RepTitle' then  ParValue:=RepTitle;
 if ParName = 'Companys' then  ParValue:=Companys;
 
end;

procedure SalaryAll;
var Period:TPeriodDate;
Begin
try
 fmOtchet9:=TfmOtchet9.Create(Application);
 With fmOtchet9 do
 Begin
  Period:=ZapDate(4);
  if Period[1]=0 then exit;
  DatB:=Period[1];
  DatE:=Period[2];
  spSalaryAll.Close;
  spSalaryAll.ParamByName('@DateBegin').AsDate:=DatB;
  spSalaryAll.ParamByName('@DateEnd').AsDate:=DatE;
  spSalaryAll.Open;
  frxSalaryAll.LoadFromFile(PathFR3+'SalaryAll.fr3');
  frxSalaryAll.ShowReport(true);
 end;
finally
 fmOtchet9.Free;
end;
end;

procedure TfmOtchet9.frxSalaryAllGetValue(const VarName: String;
  var Value: Variant);
begin
if VarName= 'DateBegin' then
 Value:=fmOtchet9.DatB;
if VarName= 'DateEnd' then
 Value:=fmOtchet9.DatE;
end;

Procedure ActSverkiAddressPost;
var
 Period:TPeriodDate;
Begin
try
 fmOtchet9:=TfmOtchet9.Create(Application);
 With fmOtchet9 do
 Begin
  Period:=ZapDate(4);
  if Period[1]=0 then exit;
  DatB:=Period[1];
  DatE:=Period[2];
  AddrPost:=PostForRashod(0);
  spActSverkiAddressPost.Close;
  spActSverkiAddressPost.ParamByName('@PostNo').AsInteger:=AddrPost.PostNo;
  spActSverkiAddressPost.ParamByName('@AddressNo').AsInteger:=AddrPost.AddressNo;
  spActSverkiAddressPost.ParamByName('@DateBegin').AsDateTime:=DatB;
  spActSverkiAddressPost.ParamByName('@DateEnd').AsDateTime:=DatE;
  spActSverkiAddressPost.Open;

  spGetSaldoAddressPost.ParamByName('@PostNo').AsInteger:=AddrPost.PostNo;
  spGetSaldoAddressPost.ParamByName('@AddressNo').AsInteger:=AddrPost.AddressNo;
  spGetSaldoAddressPost.ParamByName('@DateBegin').AsDateTime:=DatB;
  spGetSaldoAddressPost.Open;


  frActSverkiAddresPost.LoadFromFile(PathFR3+'ActSverkiAddressPost.fr3',True);
  frActSverkiAddresPost.ShowReport(true);
 end;
finally
 fmOtchet9.spActSverkiAddressPost.Close;
 fmOtchet9.Free;
end;

end;

procedure TfmOtchet9.frActSverkiAddresPostGetValue(const VarName: String;
  var Value: Variant);
begin
if VarName='Title' then
 Value:='Акт сверки по партнёру : '+AddrPost.NamePost+
        ' Адресс : '+AddrPost.Address+#13+
        ' c '+Datetostr(DatB)+' по '+ DateToStr(DatE);

 if VarName='DateBegin' then
  begin
   Value:=DatB;
  end;

 if VarName='SaldoInD' then
  begin
   if spGetSaldoAddressPostSumma.AsCurrency>=0 then
    Value:=format('%.2n',[spGetSaldoAddressPostSumma.AsCurrency])
   else
    Value:=''
  end;

 if VarName='SaldoInK' then
  begin
   if spGetSaldoAddressPostSumma.AsCurrency<0 then
    Value:=format('%.2n',[-spGetSaldoAddressPostSumma.AsCurrency])
   else
    Value:=''
  end;

 if VarName='SaldoOutD' then
  begin
   spGetSaldoAddressPost.Close;
   spGetSaldoAddressPost.ParamByName('@DateBegin').AsDate:=DatE+1;
   spGetSaldoAddressPost.Open;
   if spGetSaldoAddressPostSumma.AsCurrency>=0 then
    Value:=format('%.2n',[spGetSaldoAddressPostSumma.AsCurrency])
   else
    Value:=''
  end;

 if VarName='SaldoOutK' then
  begin
   spGetSaldoAddressPost.Close;
   spGetSaldoAddressPost.ParamByName('@DateBegin').AsDate:=DatE+1;
   spGetSaldoAddressPost.Open;
   if spGetSaldoAddressPostSumma.AsCurrency<0 then
    Value:=format('%.2n',[-spGetSaldoAddressPostSumma.AsCurrency])
   else
    Value:=''
  end;

end;

procedure TfmOtchet9.frxActSverkiGetValue(const VarName: String;
  var Value: Variant);
begin
//
 if VarName='RepTitle' then
  Value:=RepTitle;

 if VarName='DateBegin' then
  begin
   Value:=DatB;
  end;

 if VarName='DateEnd' then
  begin
   Value:=DatE;
  end;

 {if VarName='SummaPrih' then
  begin
   if spActSverkiSummaPrih.AsCurrency<>0 then
    Value:=format('%.2n',[spActSverkiSummaPrih.AsCurrency])
   else
    Value:='';
  end;

 if VarName='SummaRash' then
  begin
   if spActSverkiSummaRash.AsCurrency<>0 then
    Value:=format('%.2n',[spActSverkiSummaRash.AsCurrency])
   else
    Value:='';
  end;}

 if VarName='SaldoIn' then
  begin
   Value:=SaldoIn;
  end;

 if VarName='SaldoOut' then
  begin
   Value:=ABS(SaldoOut);
  end;

 if VarName='VPolzu' then
  begin
   Value:='';
   if SaldoOut>0 then
    Value:='в пользу '+qSelfPost.FieldByName('NameLong').AsString;
   if SaldoOut<0 then
    Value:='в пользу '+qPost.FieldByName('NameLong').AsString;
  end;

end;

procedure ReestrNaklRet(tip: byte);
var
 Period:TPeriodDate;
 Buhs:string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Buhs:=SelectTip(data.CodeAccess<=2);
 if Buhs='' then exit;

 fmOtchet9:=TfmOtchet9.Create(Application);
 try
 with fmOtchet9 do
  begin
   if (tip = 0) then begin
    quNaklRRet.ParamByName('DateBegin').AsDate:=Period[1];
    quNaklRRet.ParamByName('DateEnd').AsDate:=Period[2];
    quNaklRRet.MacroByName('Buhs').AsString:=Buhs;
    RepTitle:='Реестр возвратов от покупателей '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
    quNaklRRet.Open;
    frxReport1.LoadFromFile(PathFR3+'ReestrNaklRRet0.fr3',True);
    frxReport1.ShowReport();
    quNaklRRet.Close;
   end;
   if (tip = 1) then begin
    quNaklRRet2.ParamByName('DateBegin').AsDate:=Period[1];
    quNaklRRet2.ParamByName('DateEnd').AsDate:=Period[2];
    quNaklRRet2.MacroByName('Buhs').AsString:=Buhs;
    RepTitle:='Реестр возвратов от покупателей '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
    quNaklRRet2.Open;
    frxReport1.LoadFromFile(PathFR3+'ReestrNaklRRet1.fr3',True);
    frxReport1.ShowReport();
    quNaklRRet2.Close;
   end;

  end;
 finally
 fmOtchet9.quNaklRRet.Close;
 fmOtchet9.quNaklRRet2.Close;
 fmOtchet9.Free;
 end;
end;

procedure TfmOtchet9.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='RepTitle' then
  Value:=RepTitle;
end;

procedure PrintReestrDemand(RetSelNakl:TRetSelNakl);
var
  RepTitle,TmpSql:string;
begin

 Screen.Cursor:=crHourGlass;
 fmOtchet9:=TfmOtchet9.Create(Application);
 try
 with fmOtchet9 do
  begin
   RepTitle:='Реестр закупок ';
   if RetSelNakl.DateBegin>0 then
    RepTitle:=RepTitle+DateToStr(RetSelNakl.DateBegin)+' - '+DateToStr(RetSelNakl.DateEnd);

   TmpSql:='';
   if RetSelNakl.PostNo>0 then
    TmpSql:='Post.PostNo='+IntToStr(RetSelNakl.PostNo);

   if RetSelNakl.DateBegin>0 then
    begin
     if TmpSql<>'' then
      TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' DateTimeBegin between CONVERT(datetime,:DateBegin) and DATEADD(s,-1,DATEADD(day,1,CONVERT(datetime,:DateEnd)))   ';
    end;

   if TmpSql<>'' then
    begin
     quReestrDemand.MacroByName('_where').AsString:=TmpSql;
     quReestrDemand.Prepare;
    end;

   if RetSelNakl.DateBegin>0 then
    begin
     quReestrDemand.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     quReestrDemand.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end;

//   quPrintReestr.ParamByName('DateBegin').AsDate:=Period[1];
//   quPrintReestr.ParamByName('DateEnd').AsDate:=Period[2];

   quReestrDemand.Open;

   with dmPrint do
    begin
     frxDBData1.DataSet := quReestrDemand;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport1.LoadFromFile(PathFR3+'ReestrDemand.fr3');
     frxReport1.Variables.Clear;
     frxReport1.Script.Variables['RepTitle']:= RepTitle;
     Screen.Cursor:=crDefault;
     frxReport1.ShowReport;
    end;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchet9.quReestrDemand.Close;
 fmOtchet9.Free;
 end;
end;


end.
