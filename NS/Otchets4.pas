unit Otchets4;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxClass, frxDBSet, Db, DBTables, RxQuery, ZReport, ZRCtrls,GetDate0, DateUtil;

const
 CountColumnsInGroup = 3;
 FirstColumn = 5;
type
  TSumSotrud = class
               SumDog : Real;
               KolDog : integer;
               Name : string;
               constructor Create(Sum : Real;Kol : integer; N:string);
               procedure Add(Sum : Real;Kol : integer);
  end;
  TSumContract = class
               CP : Real;
               CF : Real;
               SP : Real;
               SF : Real;
               Oplata : Real;
               PlanOplata : Real;
               ContractNo : integer;
               constructor Create(_CP, _CF, _SP, _SF, _Oplata, _PlanOplata : Real;_ContractNo : integer);
               procedure Add(_CP, _CF, _SP, _SF, _Oplata, _PlanOplata : Real);
  end;
  TfmOtchets4 = class(TForm)
    spOrderAndRashod: TStoredProc;
    dsOrderAndRashod: TDataSource;
    frxDBOrderAndRashod: TfrxDBDataset;
    frxUserDataset1: TfrxUserDataset;
    quNotCompleteOrder: TQuery;
    dsNotCompleteOrder: TDataSource;
    frxDBNotCompleteOrder: TfrxDBDataset;
    quNotCompleteOrderNameTovar: TStringField;
    quNotCompleteOrderKolOrder: TBCDField;
    quNotCompleteOrderKolToNakl: TBCDField;
    quDolgKOplat: TRxQuery;
    dsDolgKOplat: TDataSource;
    quDolgKOplatSotrudName: TStringField;
    quDolgKOplatDateNakl: TDateTimeField;
    quDolgKOplatSumma: TBCDField;
    quDolgKOplatSummaDolg: TBCDField;
    quDolgKOplatName: TStringField;
    quDolgKOplatAddress: TStringField;
    quDolgKOplatNom: TIntegerField;
    frxDBDolgKOplat: TfrxDBDataset;
    quDolgKOplatExpeditorName: TStringField;
    quDolgKOplatFieldGroup: TStringField;
    quDolg: TQuery;
    quDolgNom: TIntegerField;
    quDolgDateNakl: TDateTimeField;
    quDolgSummaDolg: TBCDField;
    quDolgNameLong: TStringField;
    ZReport1: TZReport;
    ZReport1Detail: TZRBand;
    ZReport1SubDetail: TZRSubDetail;
    zrvName: TZRField;
    zrvAddress: TZRField;
    zrvNom: TZRField;
    zrvDateNakl: TZRField;
    zrvSummaDolg: TZRField;
    quDolgKOplatPostNo: TSmallintField;
    quDolgKOplatAddressNo: TSmallintField;
    ZRFrameLine6: TZRFrameLine;
    ZRFrameLine7: TZRFrameLine;
    ZRLabel71: TZRLabel;
    ZRLabel72: TZRLabel;
    ZRLabel73: TZRLabel;
    ZRLabel74: TZRLabel;
    ZRLabel75: TZRLabel;
    ZRLabel76: TZRLabel;
    ZRLabel77: TZRLabel;
    ZRLabel78: TZRLabel;
    ZRLabel79: TZRLabel;
    ZRLabel80: TZRLabel;
    ZRLabel51: TZRLabel;
    ZRLabel52: TZRLabel;
    ZRLabel53: TZRLabel;
    ZRLabel54: TZRLabel;
    ZRLabel55: TZRLabel;
    ZRLabel56: TZRLabel;
    ZRLabel60: TZRLabel;
    ZRLabel61: TZRLabel;
    ZRLabel63: TZRLabel;
    ZRLabel62: TZRLabel;
    ZRLabel64: TZRLabel;
    ZRLabel65: TZRLabel;
    quDolgKOplatNameLong: TStringField;
    zrvNameLong: TZRField;
    zrvMyNameLong: TZRExpression;
    ZReport1SubDetailGroup: TZRGroup;
    ZReport1SubDetailGroupFooter: TZRBand;
    ZRFrameLine5: TZRFrameLine;
    ZRLabel57: TZRLabel;
    ZRLabel59: TZRLabel;
    ZRLabel58: TZRLabel;
    ZRLabel69: TZRLabel;
    ZRTotalLabel3: TZRTotalLabel;
    ZRLabel66: TZRLabel;
    ZRLabel68: TZRLabel;
    ZRLabel67: TZRLabel;
    ZRLabel70: TZRLabel;
    ZRFrameLine8: TZRFrameLine;
    ZRTotalLabel4: TZRTotalLabel;
    zrvSumSummaDolg: TZRAggregator;
    quDolgPost: TRxQuery;
    dsDolgPost: TDataSource;
    quDolgPostPostNo: TSmallintField;
    quDolgPostName: TStringField;
    quDolgPostAddress: TStringField;
    quDolgPostNameLong: TStringField;
    quDolgPostAddressNo: TSmallintField;
    frxDBStoreCheckForGroup: TfrxDBDataset;
    spStoreCheckForGroup: TStoredProc;
    dsStoreCheckForGroup: TDataSource;
    frxDBStoreCheckForCompany: TfrxDBDataset;
    spStoreCheckForCompany: TStoredProc;
    dsStoreCheckForCompany: TDataSource;
    quSelfPost: TRxQuery;
    quSelfPostNameLong: TStringField;
    frxDBStoreCheckForAktForSotrud: TfrxDBDataset;
    quSelfPostAddress: TStringField;
    dsStoreCheckForAktForSotrud: TDataSource;
    spStoreCheckForAktForSotrud: TStoredProc;
    spStoreCheckForSelectedCompany: TStoredProc;
    dsStoreCheckForSelectedCompany: TDataSource;
    frxDBStoreCheckForSelectedCompany: TfrxDBDataset;
    spStoreCheckForGroupSotrudNo: TSmallintField;
    spStoreCheckForGroupCompanyNo: TSmallintField;
    spStoreCheckForGroupGroupSotrudName: TStringField;
    spStoreCheckForGroupGroupNo: TSmallintField;
    spStoreCheckForGroupDateContract: TDateTimeField;
    spStoreCheckForGroupNomContract: TStringField;
    spStoreCheckForGroupSotrudName: TStringField;
    spStoreCheckForGroupName: TStringField;
    spStoreCheckForGroupCompanyName: TStringField;
    spStoreCheckForGroupPostNo: TSmallintField;
    spStoreCheckForGroupAddressNo: TSmallintField;
    spStoreCheckForGroupPhotoExist: TBooleanField;
    spStoreCheckForGroupCP: TBCDField;
    spStoreCheckForGroupCF: TBCDField;
    spStoreCheckForGroupSP: TBCDField;
    spStoreCheckForGroupSF: TBCDField;
    spStoreCheckForGroupALLS: TBCDField;
    spStoreCheckForGroupALLSPrev: TBCDField;
    spStoreCheckForGroupOplata: TBCDField;
    spStoreCheckForGroupALLSP: TBCDField;
    spStoreCheckForGroupALLSPrevP: TBCDField;
    spStoreCheckForGroupALLSS: TBCDField;
    spStoreCheckForGroupALLSPrevS: TBCDField;
    spStoreCheckForGroupALLSG: TBCDField;
    spStoreCheckForGroupALLSPrevG: TBCDField;
    spStoreCheckForGroupALLSAll: TBCDField;
    spStoreCheckForGroupALLSPrevAll: TBCDField;
    spStoreCheckForVedomost: TStoredProc;
    dsStoreCheckForVedomost: TDataSource;
    frxDBStoreCheckForVedomost: TfrxDBDataset;
    SaveDialogForExcel: TSaveDialog;
    spNaklROnColnPrice: TStoredProc;
    dsNaklROnColnPrice: TDataSource;
    frxUserDataset2: TfrxUserDataset;
    frxDBNaklROnColnPrice: TfrxDBDataset;
    quGetColnPriceName: TQuery;
    quGetColnPriceNameColnPriceName: TStringField;
    quNotCompleteOrderSummaOut: TBCDField;
    frxDBSelfPost: TfrxDBDataset;
    spStoreCheckForGroupContractNo: TSmallintField;
    spStoreCheckForGroupAddress: TStringField;
    frxReport2: TfrxReport;
    frxReport9: TfrxReport;
    spStoreCheckForGroupSummaConst: TBCDField;
    spStoreCheckForGroupPercentOplat: TBCDField;
    spStoreCheckForGroupSummaOplat: TBCDField;
    spStoreCheckForGroupSummaOplatV: TBCDField;
    spStoreCheckForGroupBonusOnOplat: TBCDField;
    frxReport5: TfrxReport;
    frxReport4: TfrxReport;
    frxReport3: TfrxReport;
    frxReport1: TfrxReport;
    frxReport8: TfrxReport;
    quSelfPostSurname: TStringField;
    quSelfPostFirstname: TStringField;
    quSelfPostPatronymic: TStringField;
    quSelfPostTitul: TStringField;
    spStoreCheckForAktForSotrudCompanyNo: TSmallintField;
    spStoreCheckForAktForSotrudCompanyName: TStringField;
    spStoreCheckForAktForSotrudNameLong: TStringField;
    spStoreCheckForAktForSotrudAddress: TStringField;
    spStoreCheckForAktForSotrudDateContract: TDateTimeField;
    spStoreCheckForAktForSotrudNomContract: TStringField;
    spStoreCheckForAktForSotrudContractNo: TSmallintField;
    spStoreCheckForAktForSotrudSotrudNo: TIntegerField;
    spStoreCheckForAktForSotrudSotrudName: TStringField;
    spStoreCheckForAktForSotrudCP: TBCDField;
    spStoreCheckForAktForSotrudCF: TBCDField;
    spStoreCheckForAktForSotrudSP: TBCDField;
    spStoreCheckForAktForSotrudSF: TBCDField;
    spStoreCheckForAktForSotrudOplata: TBCDField;
    spStoreCheckForAktForSotrudPlanOplata: TBCDField;
    spStoreCheckForAktForSotrudSummaConst: TBCDField;
    spStoreCheckForAktForSotrudPercentOplat: TBCDField;
    spStoreCheckForAktForSotrudSummaOplat: TBCDField;
    spStoreCheckForAktForSotrudSummaOplatV: TBCDField;
    spStoreCheckForAktForSotrudBonusOnOplat: TBCDField;
    spStoreCheckForAktForSotrudPriceCount: TBCDField;
    spStoreCheckForAktForSotrudPercentCount: TBCDField;
    spStoreCheckForAktForSotrudITOG: TBCDField;
    frxReport7: TfrxReport;
    frxReport6: TfrxReport;
    procedure frxUserDataset1First(Sender: TObject);
    procedure frxUserDataset1Next(Sender: TObject);
    procedure frxUserDataset1CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure zrvMyNameLongGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure frxReport4GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport5GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport6GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport7GetValue(const ParName: String;
      var ParValue: Variant);
    Function FindIndex(ContractNo:integer): integer;
    procedure FormDestroy(Sender: TObject);
    procedure frxReport8GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxUserDataset2CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxUserDataset2First(Sender: TObject);
    procedure frxUserDataset2Next(Sender: TObject);
    procedure frxReport9GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    Coln:integer;
    CurrDateBegin:TDate;
    RepTitle:string;
    Period5:TPeriodDate;
    sDog : string;
  public
    arGroupValue : array of Double;
    Period4:TPeriodDate;
    SotrudIndex, ContractIndex : integer;
    SumSotrud : TSumSotrud;
    SumContract : TSumContract;
    sNameSotrud : string;
    nContractNo : integer;
    AllSumPrevS, AllSumPrevP, AllSumPrevG, AllSumPrevAll,
    AllSumS, AllSumP, AllSumG, AllSumAll, AllSum, AllSumPrev : Double;

    MonthTitle, MonthCurrent, MonthPrev : string;

    { Public declarations }
   function NameColnPrice(NameField:string):string;
  end;

var
  fmOtchets4: TfmOtchets4;
  ListSumSotrud, ListSumContract : TList;
  Period6:TPeriodDate;

  procedure OrderAndRashod;
  procedure OrderAndRashodExcel;
  procedure NotCompleteOrder;
  procedure VedKOplatNal;
  procedure OtchetStoreCheckForGroup;
  procedure OtchetStoreCheckForCompany;
  procedure OtchetStoreCheckForSelectCompany;
  procedure OtchetStoreCheckVedomost;
  procedure OtchetStoreCheckVedomostSmall;
  procedure AktStoreCheckForSotrud;
  procedure NaklROnColnPrice;
implementation

uses  SelectItem0, data, SelectGroupSotrud0, SelectSotrud0, SelectCompany0,
  GetMonth0, Utils, IUtils, SelService0, SelNakl0;

{$R *.DFM}
procedure OrderAndRashodExcel;
var
 Excel : TExcel;
 nSheet,nRow,nRowFirst, nWCol:integer;
 KolDay, sColHeader:String;
 i,KolDayI:integer;
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 if RetSelNakl.PostNo=-1 then exit;
 if RetSelNakl.DateBegin=0 then
  begin
   ShowMessage('Не задан период!');
   exit;
  end;

 KolDay:='7';
 if not InputQuery('Заказы и отгрузка','Введите длительность промежутка (дней)',KolDay) then exit;
 KolDayI:=StrToInt(KolDay);

 Screen.Cursor:=crHourGlass;
 fmOtchets4:=TfmOtchets4.Create(Application);
 try
 with fmOtchets4 do
  begin
   SaveDialogForExcel.FileName := 'Заказы и отгрузка за '+DateToStr(RetselNakl.DateBegin)+' - '+DateToStr(RetSelNakl.DateEnd) + '.xls';
   if SaveDialogForExcel.Execute then
    begin
      spOrderAndRashod.ParamByName('@DateBegin').AsDate:=RetSelNakl.DateBegin;
      spOrderAndRashod.ParamByName('@DateEnd').AsDate:=RetSelNakl.DateEnd;
      spOrderAndRashod.ParamByName('@PostNo').AsInteger:=RetSelNakl.PostNo;
      spOrderAndRashod.ParamByName('@KolDay').AsString:=KolDay;
      spOrderAndRashod.Open;
      i:=2; CurrDateBegin:=RetSelNakl.DateBegin;
      Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
      with Excel do
       begin
         nSheet :=1;
         nWCol := 7;
         NameSheet(nSheet,'Заказы и отгрузка');
         nRow := 4;
         Header(nSheet, spOrderAndRashod.Fields.Count-1, 'Заказы и отгрузка за '+DateToStr(RetSelNakl.DateBegin)+' - '+DateToStr(RetSelNakl.DateEnd) );
         HeaderCol(nSheet, 1, 1 ,25, 'Наименование');
         XLApp.WorkBooks[1].WorkSheets[nSheet].Range['A'+IntToStr(nRow)+':' + 'A'+IntToStr(nRow+2)].Merge;
        repeat
        if KolDayI=1 then
            sColHeader :=FormatDateTime('dd/mm',CurrDateBegin)+'-'+ShortDayNames[DayOfWeek(CurrDateBegin)]
        else
            sColHeader:=FormatDateTime('dd/mm',CurrDateBegin)+'-'+FormatDateTime('dd/mm',CurrDateBegin+KolDayI-1);
          HeaderCol(nSheet, i, 4, nWCol,sColHeader );
          XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('B')+i-2)+IntToStr(nRow)+':' + chr(ord('B')+i)+IntToStr(nRow)].Merge;
          HeaderColRow(nSheet, i, 4, nWCol,'Заказ',nRow+1);
          HeaderColRow(nSheet, i+1, 4, nWCol,'Отгруз',nRow+1);
          HeaderColRow(nSheet, i+2, 4, nWCol,'Остаток',nRow+1);
          CurrDateBegin:=CurrDateBegin+KolDayI;
          Inc(i,3);
        until i>=spOrderAndRashod.Fields.Count;
         with spOrderAndRashod do
          begin
           First;
           nRowFirst := 7;
           nRow := nRowFirst;
           while not EOF do
            begin
              InsertCell(nSheet, 1, nRow, FieldByName('NameTovar').AsString);
              i:=2;
              repeat
               InsertCell(nSheet, i, nRow, ReplaceStr(Fields[i].AsString,',','.'));
               i:=i+1;
              until i>=spOrderAndRashod.Fields.Count;
              nRow := nRow+1;
              Next;
            end;
            BoldRow(nSheet, nRow);
            InsertCell(nSheet, 1, nRow,'ИТОГО:');
           end;
         Screen.Cursor:=crDefault;
         Show;
         Save;
       end;
     Excel.Free;
    end;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets4.spOrderAndRashod.Close;
 fmOtchets4.Free;
 ChDir(ExtractFilePath(ParamStr(0)));
 end;
end;

procedure OrderAndRashod;
var
 RetSelNakl:TRetSelNakl;
 KolDay:String;
 i,KolDayI:integer;
begin
 RetSelNakl:=SelectNakl;
 if RetSelNakl.PostNo=-1 then exit;
 if RetSelNakl.DateBegin=0 then
  begin
   ShowMessage('Не задан период!');
   exit;
  end;

 KolDay:='7';
 if not InputQuery('Заказы и отгрузка','Введите длительность промежутка (дней)',KolDay) then exit;
 KolDayI:=StrToInt(KolDay);

 Screen.Cursor:=crHourGlass;
 fmOtchets4:=TfmOtchets4.Create(Application);
 try
 with fmOtchets4 do
  begin
   RepTitle:='Заказы и отгрузка за '+DateToStr(RetSelNakl.DateBegin)+' - '+DateToStr(RetSelNakl.DateEnd);
   spOrderAndRashod.ParamByName('@DateBegin').AsDate:=RetSelNakl.DateBegin;
   spOrderAndRashod.ParamByName('@DateEnd').AsDate:=RetSelNakl.DateEnd;
   spOrderAndRashod.ParamByName('@PostNo').AsInteger:=RetSelNakl.PostNo;


   spOrderAndRashod.ParamByName('@KolDay').AsString:=KolDay;
   spOrderAndRashod.Open;
   i:=2; CurrDateBegin:=RetSelNakl.DateBegin;
   repeat
    if KolDayI=1 then
     spOrderAndRashod.Fields[i].DisplayLabel:=FormatDateTime('dd/mm',CurrDateBegin)+'-'+ShortDayNames[DayOfWeek(CurrDateBegin)]
    else
     spOrderAndRashod.Fields[i].DisplayLabel:=FormatDateTime('dd/mm',CurrDateBegin)+'-'+FormatDateTime('dd/mm',CurrDateBegin+KolDayI-1);
    CurrDateBegin:=CurrDateBegin+KolDayI;
    Inc(i,3);
   until i>=spOrderAndRashod.Fields.Count;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'OrderAndRashod0.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets4.spOrderAndRashod.Close;
 fmOtchets4.Free;
 end;
end;

procedure TfmOtchets4.frxUserDataset1First(Sender: TObject);
begin
 Coln:=2;
end;

procedure TfmOtchets4.frxUserDataset1Next(Sender: TObject);
begin
 Inc(Coln,3);
end;

procedure TfmOtchets4.frxUserDataset1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(Coln=spOrderAndRashod.FieldCount);
end;

procedure TfmOtchets4.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='CellZ' then
  ParValue:=spOrderAndRashod.Fields[Coln].AsFloat;

 if ParName='CellR' then
  ParValue:=spOrderAndRashod.Fields[Coln+1].AsFloat;

 if ParName='CellO' then
  ParValue:=spOrderAndRashod.Fields[Coln+2].AsFloat;

 if ParName='NameColn' then
  ParValue:=spOrderAndRashod.Fields[Coln].DisplayLabel;
end;

procedure NotCompleteOrder;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets4:=TfmOtchets4.Create(Application);
 try
 with fmOtchets4 do
  begin
   RepTitle:='Невыполненные заказы за '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   quNotCompleteOrder.ParamByName('DateBegin').AsDate:=Period[1];
   quNotCompleteOrder.ParamByName('DateEnd').AsDate:=Period[2];
   quNotCompleteOrder.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport2.LoadFromFile(PathFR3+'NotCompleteOrder0.fr3');
   Screen.Cursor:=crDefault;
   frxReport2.ShowReport;
  end;
 finally
 fmOtchets4.quNotCompleteOrder.Close;
 fmOtchets4.Free;
 end;
end;


procedure TfmOtchets4.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:=RepTitle;
  end;
end;

procedure VedKOplatNal;
var
 Period:TPeriodDate;
 i:integer;
begin
 Period:=ZapDate(1);
 if Period[1]=0 then exit;

 i:=SelectItem('Печать',['Для агентов','Для экспедиторов','Сводная']);
 if i=-1 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets4:=TfmOtchets4.Create(Application);
 try
 with fmOtchets4 do
  begin
   RepTitle:='К оплате на '+DateToStr(Period[1]);
   case i of
    0:begin
       quDolgKOplat.MacroByName('_where').AsString:='not exists(select * from NaklR NR where DateNakl=:DateNakl and NR.PostNo=NaklR.PostNo and NR.AddressNo=NaklR.AddressNo)';
       quDolgKOplat.MacroByName('_order').AsSTring:='Sotrud.SotrudName,Post.Name,AddressPost.Address,NaklR.DateNakl';
       quDolgKOplat.MacroByName('FieldGroup').AsString:='Sotrud.SotrudName';

       quDolgPost.MacroByName('_where').AsString:='not exists(select * from NaklR NR where DateNakl=:DateNakl and NR.PostNo=NaklR.PostNo and NR.AddressNo=NaklR.AddressNo)';
      end;
    1:begin
       quDolgKOplat.MacroByName('_where').AsString:=' exists(select * from NaklR NR where DateNakl=:DateNakl and NR.PostNo=NaklR.PostNo and NR.AddressNo=NaklR.AddressNo)';
       quDolgKOplat.MacroByName('_order').AsSTring:='Expeditors.ExpeditorName,Post.Name,AddressPost.Address,NaklR.DateNakl';
       quDolgKOplat.MacroByName('FieldGroup').AsString:='Expeditors.ExpeditorName';

       quDolgPost.MacroByName('_where').AsString:=' exists(select * from NaklR NR where DateNakl=:DateNakl and NR.PostNo=NaklR.PostNo and NR.AddressNo=NaklR.AddressNo)';
      end;
    2:begin
       quDolgKOplat.MacroByName('_where').AsString:='0=0';
       quDolgKOplat.MacroByName('_order').AsSTring:='Sotrud.SotrudName,Post.Name,AddressPost.Address,NaklR.DateNakl';
       quDolgKOplat.MacroByName('FieldGroup').AsString:='Sotrud.SotrudName';

       quDolgPost.MacroByName('_where').AsString:='0=0';
      end;
   end;
   quDolgKOplat.ParamByName('DateNakl').AsDate:=Period[1];
   quDolgKOplat.Open;

   quDolg.ParamByName('DateNakl').AsDate:=Period[1];
   quDolg.Open;

   quDolgPost.ParamByName('DateNakl').AsDate:=Period[1];
   quDolgPost.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport3.LoadFromFile(PathFR3+'VedKOplatNal0.fr3');
   frxReport3.ShowReport;
   ZReport1.Preview;
  end;
 finally
 fmOtchets4.quDolgKOplat.Close;
 fmOtchets4.quDolgPost.Close;
 fmOtchets4.Free;
 end;
end;
 
procedure TfmOtchets4.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:=RepTitle;
  end;
end;

procedure TfmOtchets4.zrvMyNameLongGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 dmDataModule.quGetPost.Close;
 dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
 dmDataModule.quGetPost.Open;
 Value:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
 dmDataModule.quGetPost.Close;
end;

procedure OtchetStoreCheckForGroup;
var
 GroupsSotrud: string;
 Date1,Date2,Date3 : TDateTime;
 Year,Month,Day:word;
 Period : TPeriodDate;
begin
  Period :=GetMonth;
  if Period[1]=0 then exit;

  GroupsSotrud:=SelectGroupSotrud;
  if GroupsSotrud='' then exit;

  fmOtchets4:=TfmOtchets4.Create(Application);

  Date2 := Period[1];
  DecodeDate(Date2, Year, Month, Day);
  fmOtchets4.MonthTitle := MonthToString(Month,False)+' '+IntToStr(Year)+' г.';
  fmOtchets4.MonthCurrent := MonthToString(Month,False);
  if Month = 1 then
                begin
                  Year := Year-1;
                  Month := 12;
                end else Month := Month-1;
  Date1 := EncodeDate(Year , Month, 1);
  fmOtchets4.MonthPrev := MonthToString(Month,False);
  DecodeDate(Date2,Year,Month,Day);
  if Month = 12 then
                begin
                  Year := Year+1;
                  Month := 1;
                end else Month := Month + 1;
  Date3 := EncodeDate(Year ,Month,1)-1;
  Date2 := Date2;

 fmOtchets4.Period4:=Period;
{ if fmOtchets4.Period4[1]=0 then exit;}

 Screen.Cursor:=crHourGlass;
 try
 with fmOtchets4 do
  begin
   spStoreCheckForGroup.Close;
   spStoreCheckForGroup.ParamByName('@DateBegin').AsDate:=Date2;
   spStoreCheckForGroup.ParamByName('@DateEnd').AsDate:=Date3;
   spStoreCheckForGroup.ParamByName('@DatePrev').AsDate:=Date1;
   spStoreCheckForGroup.ParamByName('@GroupNo').AsString:=GroupsSotrud;
   spStoreCheckForGroup.Open;
   AllSum := spStoreCheckForGroupALLS.AsFloat;
   AllSumPrev := spStoreCheckForGroupALLSPrev.AsFloat;
   AllSumS := spStoreCheckForGroupALLSS.AsFloat;
   AllSumP := spStoreCheckForGroupALLSP.AsFloat;
   AllSumG := spStoreCheckForGroupALLSG.AsFloat;
   AllSumAll := spStoreCheckForGroupALLSAll.AsFloat;
   AllSumPrevS := spStoreCheckForGroupALLSPrevS.AsFloat;
   AllSumPrevP := spStoreCheckForGroupALLSPrevP.AsFloat;
   AllSumPrevG := spStoreCheckForGroupALLSPrevG.AsFloat;
   AllSumPrevAll := spStoreCheckForGroupALLSPrevAll.AsFloat;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport4.LoadFromFile(PathFR3+'StoreCheckForGroup0.fr3');
   Screen.Cursor:=crDefault;
   frxReport4.ShowReport;
  end;
 finally
 fmOtchets4.spStoreCheckForGroup.Close;
 fmOtchets4.Free;
 end;
end;

procedure TfmOtchets4.frxReport4GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then  ParValue:='Договора по группам менеджеров за '+ MonthTitle;
 if ParName='MonthPrev' then  ParValue:=MonthPrev;
 if ParName='Month' then  ParValue:=MonthCurrent;
 if ParName='AllSum' then
   begin
     ParValue:={ AllSum;
     AllSum := }spStoreCheckForGroupALLS.AsFloat;
   end;
 if ParName='AllSumPrev' then
   begin
     ParValue:={ AllSumPrev;
     AllSumPrev := }spStoreCheckForGroupALLSPrev.AsFloat;
   end;

 if ParName='AllSumS' then
   begin
     ParValue:= {AllSumS;
     AllSumS := }spStoreCheckForGroupALLSS.AsFloat;
   end;
 if ParName='AllSumP' then
   begin
     ParValue:={ AllSumP;
     AllSumP := }spStoreCheckForGroupALLSP.AsFloat;
   end;
 if ParName='AllSumG' then
   begin
     ParValue:={ AllSumG;
     AllSumG := }spStoreCheckForGroupALLSG.AsFloat;
   end;
 if ParName='AllSumAll' then
   begin
     ParValue:= AllSumAll;
   end;
 if ParName='AllSumPrevS' then
   begin
     ParValue:={ AllSumPrevS;
     AllSumPrevS := }spStoreCheckForGroupALLSPrevS.AsFloat;
   end;
 if ParName='AllSumPrevP' then
   begin
     ParValue:={ AllSumPrevP;
     AllSumPrevP := }spStoreCheckForGroupALLSPrevP.AsFloat;
   end;
 if ParName='AllSumPrevG' then
   begin
     ParValue:={ AllSumPrevG;
     AllSumPrevG := }spStoreCheckForGroupALLSPrevG.AsFloat;
   end;
 if ParName='AllSumPrevAll' then
   begin
     ParValue:= AllSumPrevAll;
   end;

end;

procedure OtchetStoreCheckForSelectCompany;
var Companys : string;
begin
 fmOtchets4:=TfmOtchets4.Create(Application);
 fmOtchets4.Period5:=ZapDate(4);

 if fmOtchets4.Period5[1]=0 then exit;
 Companys := SelectCompany;
 if Companys = '' then exit;
 Screen.Cursor:=crHourGlass;
 try
 with fmOtchets4 do
  begin
   spStoreCheckForSelectedCompany.Close;
   spStoreCheckForSelectedCompany.ParamByName('@DateBegin').AsDate:=Period5[1];
   spStoreCheckForSelectedCompany.ParamByName('@DateEnd').AsDate:=Period5[2];
   spStoreCheckForSelectedCompany.ParamByName('@Companys').AsString:=Companys;
   spStoreCheckForSelectedCompany.Open;
   Screen.Cursor:=crDefault;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport8.LoadFromFile(PathFR3+'StoreCheckForSelectCompany0.fr3');
   frxReport8.ShowReport;
  end;
 finally
 fmOtchets4.spStoreCheckForSelectedCompany.Close;
 fmOtchets4.Free;
 end;

end;

procedure OtchetStoreCheckForCompany;
begin
 fmOtchets4:=TfmOtchets4.Create(Application);
 fmOtchets4.Period5:=ZapDate(4);

 if fmOtchets4.Period5[1]=0 then exit;
 Screen.Cursor:=crHourGlass;
 try
 with fmOtchets4 do
  begin
   spStoreCheckForCompany.Close;
   spStoreCheckForCompany.ParamByName('@DateBegin').AsDate:=Period5[1];
   spStoreCheckForCompany.ParamByName('@DateEnd').AsDate:=Period5[2];
   spStoreCheckForCompany.Open;
   Screen.Cursor:=crDefault;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport5.LoadFromFile(PathFR3+'StoreCheckForCompany0.fr3');
   frxReport5.ShowReport;
  end;
 finally
 fmOtchets4.spStoreCheckForCompany.Close;
 fmOtchets4.Free;
 end;

end;
procedure TfmOtchets4.frxReport5GetValue(const ParName: String;
  var ParValue: Variant);
begin
    if ParName='RepTitle' then  ParValue:='Объемы продаж по производителям c ' +
    DateToStr(Period5[1])+ ' по '+DateToStr(Period5[2]) ;
end;

 procedure OtchetStoreCheckVedomost;
var
 GroupsSotrud: string;
begin
 fmOtchets4:=TfmOtchets4.Create(Application);
 fmOtchets4.Period4:=ZapDate(4);
 if fmOtchets4.Period4[1]=0 then exit;

 GroupsSotrud:=SelectGroupSotrud;
 if GroupsSotrud='' then exit;
 Screen.Cursor:=crHourGlass;
 try
 with fmOtchets4 do
  begin
   spStoreCheckForVedomost.Close;
   spStoreCheckForVedomost.ParamByName('@DateBegin').AsDate:=Period4[1];
   spStoreCheckForVedomost.ParamByName('@DateEnd').AsDate:=Period4[2];
   spStoreCheckForVedomost.ParamByName('@GroupNo').AsString:=GroupsSotrud;
   spStoreCheckForVedomost.Open;
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;
   sDog := spStoreCheckForVedomost.FieldByName('Name').AsString + ' договор № '+spStoreCheckForGroup.FieldByName('NomContract').AsString+' от '+spStoreCheckForVedomost.FieldByName('DateContract').AsString;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport6.LoadFromFile(PathFR3+'StoreCheckForVedomost.fr3');
   Screen.Cursor:=crDefault;
   frxReport6.ShowReport;
  end;
 finally
 fmOtchets4.spStoreCheckForVedomost.Close;
 fmOtchets4.quSelfPost.Open;
 fmOtchets4.Free;
 end;
end;

procedure TfmOtchets4.frxReport6GetValue(const ParName: String;
  var ParValue: Variant);
begin
//StoreCheckForVedomost
 if ParName='RepTitle' then  ParValue:='Ведомость выплаты по договорам мерчендайзинга с '+
 DateToStr(Period4[1])+' по '+DateToStr(Period4[2]);
 if ParName='DOGOVOR' then
  begin
   ParValue:=spStoreCheckForVedomost.FieldByName('Name').AsString + ' //'+spStoreCheckForVedomost.FieldByName('Address').AsString
//   ParValue:=spStoreCheckForVedomost.FieldByName('Name').AsString + ' договор № '+spStoreCheckForVedomost.FieldByName('NomContract').AsString+' от '+spStoreCheckForVedomost.FieldByName('DateContract').AsString
//   ParValue:=sDog;
//   sDog := spStoreCheckForVedomost.FieldByName('Name').AsString + ' договор № '+spStoreCheckForGroup.FieldByName('NomContract').AsString+' от '+spStoreCheckForVedomost.FieldByName('DateContract').AsString
  end;
end;
procedure OtchetStoreCheckVedomostSmall;
var
 GroupsSotrud: string;
begin
 fmOtchets4:=TfmOtchets4.Create(Application);
 fmOtchets4.Period4:=ZapDate(4);
 if fmOtchets4.Period4[1]=0 then exit;

 GroupsSotrud:=SelectGroupSotrud;
 if GroupsSotrud='' then exit;
 Screen.Cursor:=crHourGlass;
 try
 with fmOtchets4 do
  begin
   spStoreCheckForVedomost.Close;
   spStoreCheckForVedomost.ParamByName('@DateBegin').AsDate:=Period4[1];
   spStoreCheckForVedomost.ParamByName('@DateEnd').AsDate:=Period4[2];
   spStoreCheckForVedomost.ParamByName('@GroupNo').AsString:=GroupsSotrud;
   spStoreCheckForVedomost.Open;
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;

   sDog := spStoreCheckForVedomost.FieldByName('Name').AsString + ' договор № '+spStoreCheckForVedomost.FieldByName('NomContract').AsString+' от '+spStoreCheckForGroup.FieldByName('DateContract').AsString;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport6.LoadFromFile(PathFR3+'StoreCheckForVedomostSmall.fr3');
   Screen.Cursor:=crDefault;
   frxReport6.ShowReport;
  end;
 finally
 fmOtchets4.quSelfPost.Close;
 fmOtchets4.spStoreCheckForVedomost.Close;
 fmOtchets4.Free;
 end;
end;

procedure AktStoreCheckForSotrud;
var
 SotrudName, Sotruds: string;
 ContractNo : integer;
begin
 fmOtchets4:=TfmOtchets4.Create(Application);
 fmOtchets4.Period4:=ZapDate(4);
 if fmOtchets4.Period4[1]=0 then exit;

 Sotruds:=SelectSotrud;
 if Sotruds='' then exit;

 Screen.Cursor:=crHourGlass;
 try
 with fmOtchets4 do
  begin
   spStoreCheckForAktForSotrud.Close;
   spStoreCheckForAktForSotrud.ParamByName('@DateBegin').AsDateTime:=Period4[1];
   spStoreCheckForAktForSotrud.ParamByName('@DateEnd').AsDateTime:=Period4[2];
   spStoreCheckForAktForSotrud.ParamByName('@Sotruds').AsString:=Sotruds;
   spStoreCheckForAktForSotrud.Open;
   with spStoreCheckForAktForSotrud do
      begin
        First;
        SotrudName := '-1';
        ContractNo := -1;
        ListSumContract := TList.Create;
        ListSumSotrud := TList.Create;
        while not EOF do
           begin
            if ContractNo <> spStoreCheckForAktForSotrudContractNo.AsInteger then
              begin
               if ContractNo <> -1 then
                begin
                 ListSumContract.Add(SumContract);
                 SumSotrud.Add(0,1);
                end;
               ContractNo := spStoreCheckForAktForSotrudContractNo.AsInteger;
               SumContract := TSumContract.Create(
               spStoreCheckForAktForSotrudCP.AsFloat,
               spStoreCheckForAktForSotrudCF.AsFloat,
               spStoreCheckForAktForSotrudSP.AsFloat,
               spStoreCheckForAktForSotrudSF.AsFloat,
               spStoreCheckForAktForSotrudItog.AsFloat,
               spStoreCheckForAktForSotrudPlanOplata.AsFloat,
               ContractNo);
              end
              else
               SumContract.Add(
               spStoreCheckForAktForSotrudCP.AsFloat,
               spStoreCheckForAktForSotrudCF.AsFloat,
               spStoreCheckForAktForSotrudSP.AsFloat,
               spStoreCheckForAktForSotrudSF.AsFloat,
               spStoreCheckForAktForSotrudItog.AsFloat,
               spStoreCheckForAktForSotrudPlanOplata.AsFloat);
            if SotrudName <> spStoreCheckForAktForSotrudSotrudName.AsString then
              begin
               if SotrudName <> '-1' then ListSumSotrud.Add(SumSotrud);
               SotrudName := spStoreCheckForAktForSotrudSotrudName.AsString;
               SumSotrud := TSumSotrud.Create(spStoreCheckForAktForSotrudItog.AsFloat,0,SotrudName);
              end
              else
               SumSotrud.Add(spStoreCheckForAktForSotrudItog.AsFloat,0);
            Next;
           end;
        First;
      end;
   if ContractNo <> -1 then
    begin
     ListSumContract.Add(SumContract);
     SumSotrud.Add(0,1);
    end;
   if SotrudName <> '-1' then ListSumSotrud.Add(SumSotrud);
   SotrudIndex := 0;
   ContractIndex := 0;
   if ListSumSotrud.Count > 0 then
      begin
       fmOtchets4.SumSotrud := ListSumSotrud[SotrudIndex];
       fmOtchets4.SumContract := ListSumContract[ContractIndex];
       spStoreCheckForAktForSotrud.Filter := 'PriceCount >= 0';
       spStoreCheckForAktForSotrud.Filtered := True;
       spStoreCheckForAktForSotrud.First;
       nContractNo := spStoreCheckForAktForSotrudContractNo.AsInteger;
       quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
       quSelfPost.Open;
       ChDir(ExtractFilePath(ParamStr(0)));
       frxReport7.LoadFromFile(PathFR3+'AktStoreCheckForContract0.fr3');
       Screen.Cursor:=crDefault;
       frxReport7.ShowReport;
      end else Application.MessageBox('У этого сотрудника договоров мерчендайзинга нет', 'Внимание!', MB_OK);
  end;
 finally
 fmOtchets4.spStoreCheckForAktForSotrud.Close;
 fmOtchets4.quSelfPost.Close;
 ListSumContract.Free;
 ListSumSotrud.Free;
 fmOtchets4.Free;
 end;
end;


procedure TfmOtchets4.frxReport7GetValue(const ParName: String;
  var ParValue: Variant);
begin
  if nContractNo <> spStoreCheckForAktForSotrudContractNo.AsInteger then
       begin
        ContractIndex := FindIndex(spStoreCheckForAktForSotrudContractNo.AsInteger);
 //       ContractIndex := ContractIndex+1;
        if ContractIndex < ListSumContract.Count then
        SumContract := ListSumContract[ContractIndex];
       end;
  if ParName='MANAGER' then  ParValue:= SumSotrud.Name;
  if ParName='KOLDOG' then  ParValue:= IntToStr(SumSotrud.KolDog);
  if ParName='SUMDOG' then
    begin
     ParValue:= FloatToStr(SumSotrud.SumDog);
     SotrudIndex := SotrudIndex+1;
     if SotrudIndex < ListSumSotrud.Count then
       SumSotrud := ListSumSotrud[SotrudIndex];
    end;
  if ParName='SUMCP' then  ParValue:= FloatToStr(SumContract.CP);
  if ParName='SUMCF' then  ParValue:= FloatToStr(SumContract.CF);
  if ParName='SUMSP' then  ParValue:= FloatToStr(SumContract.SP);
  if ParName='SUMSF' then  ParValue:= FloatToStr(SumContract.SF);
  if ParName='SUMPlanOplata' then  ParValue:= FloatToStr(SumContract.PlanOplata);
  if ParName='SUMOplata' then  ParValue:= FloatToStr(SumContract.Oplata);
  if ParName='SUMOplata1' then  ParValue:= FloatToStr(SumContract.Oplata);
end;

{ TSumSotrud }

constructor TSumContract.Create(_CP, _CF, _SP, _SF, _Oplata, _PlanOplata: Real;
_ContractNo: integer);
begin
  CP := _CP;
  CF := _CF;
  SP := _SP;
  SF := _SF;
  Oplata := _Oplata;
  PlanOplata := _PlanOplata;
  ContractNo := _ContractNo;
end;

procedure TSumContract.Add(_CP, _CF, _SP, _SF, _Oplata, _PlanOplata: Real);
begin
  CP := CP + _CP;
  CF := CF + _CF;
  SP := SP + _SP;
  SF := SF + _SF;
  Oplata := Oplata + _Oplata;
  PlanOplata := PlanOplata + _PlanOplata;
end;

{ TSumSotrud }

constructor TSumSotrud.Create(Sum: Real; Kol: integer; N : string);
begin
 SumDog := Sum;
 KolDog := Kol;
 Name := N;
end;

procedure TSumSotrud.Add(Sum: Real; Kol: integer);
begin
 SumDog := SumDog + Sum;
 KolDog := KolDog + Kol;
end;

function TfmOtchets4.FindIndex(ContractNo: integer): integer;
var i : integer;
 SumContract:TSumContract;
begin
  i := 0;
  if ListSumContract.Count > 0 then
  begin
    SumContract := ListSumContract[i];
    while  (SumContract.ContractNo <> ContractNo) and (i < ListSumContract.Count-1) do
      begin
       i := i+1;
       SumContract := ListSumContract[i];
      end;
    {if spStoreCheckForAktForSotrud.Eof or (i=0) then }Result := i
                                             {   else Result := i-1;}
  end else Result := 1000;
end;

procedure TfmOtchets4.FormDestroy(Sender: TObject);
begin
//ListSumContract.Free;
//ListSumSotrud.Free;
end;

procedure TfmOtchets4.frxReport8GetValue(const ParName: String;
  var ParValue: Variant);
begin
    if ParName='RepTitle' then  ParValue:='Контракты по услугам мерчендайзинга по выбранным производителям за период c ' +
    DateToStr(Period5[1])+ ' по '+DateToStr(Period5[2]) ;
end;

procedure TfmOtchets4.frxUserDataset2CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
EOF := (Coln=spNaklROnColnPrice.FieldCount);
end;

procedure TfmOtchets4.frxUserDataset2First(Sender: TObject);
begin
Coln:= FirstColumn;
end;

procedure TfmOtchets4.frxUserDataset2Next(Sender: TObject);
begin
 Inc(Coln,CountColumnsInGroup);
end;
procedure NaklROnColnPrice;
var
 Service:String;
 i:integer;
begin
 Period6:=ZapDate(4);
 if Period6[1]=0 then exit;
 Service:=SelectService;
 if Service='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets4:=TfmOtchets4.Create(Application);
 try
 with fmOtchets4 do
  begin
  with spNaklROnColnPrice do
     begin
       ParamByName('@DateBegin').AsDate:=Period6[1];
       ParamByName('@DateEnd').AsDate:=Period6[2];
       ParamByName('@Services').AsString:=Service;
       Open;
       i:=FirstColumn;
       repeat
         Fields[i].DisplayLabel:= NameColnPrice(Fields[i].FieldName);
         Inc(i,CountColumnsInGroup);
       until i>=Fields.Count;
       SetLength(arGroupValue,FieldCount);
       for i:= 0 to FieldCount-1 do arGroupValue[i] := 0;
       AllSum :=0;
      end;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport9.LoadFromFile(PathFR3+'NaklROnColnPrice0.fr3');
   Screen.Cursor:=crDefault;
   frxReport9.ShowReport;
  end;
 finally
 fmOtchets4.spNaklROnColnPrice.Close;
 fmOtchets4.Free;
 end;
end;

function TfmOtchets4.NameColnPrice(NameField: string): string;
begin
quGetColnPriceName.Close;
quGetColnPriceName.ParamByName('ColnPriceNo').asInteger := StrToInt(Copy(NameField,2,Length(NameField)));
quGetColnPriceName.Open;
Result :=  quGetColnPriceNameColnPriceName.AsString;
quGetColnPriceName.Close;
end;

procedure TfmOtchets4.frxReport9GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='TitleRep' then
   ParValue:='Расчет прибыли с учетом типа цен за период с '+
   DateToStr(Period6[1])+ ' по '+ DateToStr(Period6[2]);

 if ParName='NameColn' then ParValue:=spNaklROnColnPrice.Fields[Coln].DisplayLabel;

 if ParName='I' then
   begin
     ParValue:=spNaklROnColnPrice.Fields[Coln].AsFloat;
     arGroupValue[Coln-FirstColumn] :=arGroupValue[Coln-FirstColumn] +
     spNaklROnColnPrice.Fields[Coln].AsFloat;
   end;

 if ParName='E' then
    begin
     ParValue:=spNaklROnColnPrice.Fields[Coln+1].AsFloat;
     arGroupValue[Coln-FirstColumn+1] :=arGroupValue[Coln-FirstColumn+1] +
     spNaklROnColnPrice.Fields[Coln+1].AsFloat;
    end;

 if ParName='P' then
    begin
      ParValue:=spNaklROnColnPrice.Fields[Coln+2].AsFloat;
      arGroupValue[Coln-FirstColumn+2] :=arGroupValue[Coln-FirstColumn+2] +
      spNaklROnColnPrice.Fields[Coln+2].AsFloat;
      AllSum := AllSum + spNaklROnColnPrice.Fields[Coln+2].AsFloat;
    end;

 if ParName='SUM_I' then ParValue:=arGroupValue[Coln-FirstColumn];
 if ParName='SUM_E' then ParValue:=arGroupValue[Coln-FirstColumn+1];
 if ParName='SUM_P' then ParValue:=arGroupValue[Coln-FirstColumn+2];
 if ParName='SUM_ALLP' then  ParValue:=AllSum;
 if ParName='ItogoSum' then
 Begin
  ParValue:=0;
  spNaklROnColnPrice.First;
  while not(spNaklROnColnPrice.Eof) do
    begin
       ParValue:=ParValue+spNaklROnColnPrice.fieldByName('Summa').AsCurrency;
       spNaklROnColnPrice.Next;
    end;    // while
 end;
   
end;

end.
