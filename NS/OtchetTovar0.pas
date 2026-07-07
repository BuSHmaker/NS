unit OtchetTovar0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, frxClass, frxDBSet, StrUtils, StdCtrls, rxStrUtils;

type
  TfmOtchetTovar = class(TForm)
    quRashod: TRxQuery;
    quPrihod: TRxQuery;
    quRashodSumma: TBCDField;
    quRashodKol: TBCDField;
    quRashodTovarNo: TSmallintField;
    quRashodNameTovar: TStringField;
    quPrihodSumma: TBCDField;
    quPrihodKol: TBCDField;
    quPrihodTovarNo: TSmallintField;
    quPrihodNameTovar: TStringField;
    dsPrihod: TDataSource;
    dsRashod: TDataSource;
    frxDBPrihod: TfrxDBDataset;
    frxDBRashod: TfrxDBDataset;
    spSelNaklRForOleg: TStoredProc;
    dsSelNaklRForOleg: TDataSource;
    frxDBSelNaklRForOleg: TfrxDBDataset;
    spSelNaklRForOlegDateNakl: TDateTimeField;
    spSelNaklRForOlegNom: TIntegerField;
    spSelNaklRForOlegName: TStringField;
    spSelNaklRForOlegSumma: TBCDField;
    spSelNaklRForOlegNaklNo: TIntegerField;
    spSelNaklRForOlegSummaReal: TBCDField;
    spSelNaklRForOlegSotrudName: TStringField;
    spSelNaklRForOlegPostNo: TSmallintField;
    spSelNaklRForOlegPostNoFirst: TSmallintField;
    spSelNaklRForOlegchanged: TStringField;
    spSaleCompanyPeriods: TStoredProc;
    dsSaleCompanyPeriods: TDataSource;
    frxDBSaleCompanyPeriods: TfrxDBDataset;
    frxUDS1: TfrxUserDataSet;
    spSelNaklRForOlegToArh: TSmallintField;
    Label1: TLabel;
    quNaklP: TQuery;
    dsNaklP: TDataSource;
    quNaklPDateNakl: TDateTimeField;
    quNaklPNom: TIntegerField;
    quNaklPName: TStringField;
    quNaklPSumma: TBCDField;
    quNaklMPrih: TQuery;
    dsNaklMPrih: TDataSource;
    frxDBNaklP: TfrxDBDataset;
    frxDBNaklMPrih: TfrxDBDataset;
    quNaklR: TQuery;
    dsNaklR: TDataSource;
    frxDBNaklR: TfrxDBDataset;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRSumma: TBCDField;
    quNaklRSummaBreak: TBCDField;
    quNaklRSummaAdd: TBCDField;
    quNaklRSummaSub: TBCDField;
    quNaklRName: TStringField;
    quRashodSklad: TQuery;
    quRashodSkladNaklNo: TIntegerField;
    quRashodSkladSumma: TBCDField;
    quNaklRNaklNo: TIntegerField;
    quNaklRSummaSklad: TBCDField;
    quWork: TQuery;
    quNaklMRash: TQuery;
    dsNaklMRash: TDataSource;
    frxDBNaklMRash: TfrxDBDataset;
    quNaklPNaklNo: TIntegerField;
    quNaklMPrihNaklNo: TIntegerField;
    quNaklMPrihDateNakl: TDateTimeField;
    quNaklMPrihNom: TStringField;
    quNaklMPrihSkladName: TStringField;
    quNaklMPrihSummaOut: TBCDField;
    quNaklMRashNaklNo: TIntegerField;
    quNaklMRashDateNakl: TDateTimeField;
    quNaklMRashNom: TStringField;
    quNaklMRashSkladName: TStringField;
    quNaklMRashSummaOut: TBCDField;
    quRashodSummaIn: TBCDField;
    quRashodCompanyName: TStringField;
    quRashodVidName: TStringField;
    frxReport3: TfrxReport;
    frxReport4: TfrxReport;
    frxReport2: TfrxReport;
    frxReport1: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure spSelNaklRForOlegCalcFields(DataSet: TDataSet);
    procedure frxUDS1First(Sender: TObject);
    procedure frxUDS1Next(Sender: TObject);
    procedure frxUDS1CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport4GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    RepTitle,SkladName:string;
    Coln:integer;
  public
    { Public declarations }
  end;

type PSummaPeriod=^TSummaPeriod;
     TSummaPeriod=record
      Period:string;
      Summa :double;
end;

var
  fmOtchetTovar: TfmOtchetTovar;
  ListSum:TList;
  P:PSummaPeriod;
  procedure OtchetPrihodRashod(PrihRash:SmallInt);
  procedure SelNaklForOleg;
  procedure SaleCompanyPeriod;
  procedure OtchetSklad;
implementation

uses GetDate0, SelTip, Sotrud, data, SelService0, SelectOtdel0,
  SelectVidNakl0;

{$R *.DFM}
procedure OtchetPrihodRashod(PrihRash:SmallInt);
var
 Period:TPeriodDate;
 Tip,Services,VidNakl:string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Tip:=SelectTip(data.CodeAccess<3);
 if Tip='' then exit;

 if PrihRash=2 then
  begin
   Services:=SelectService;
   if Services='' then exit;

   VidNakl:=SelectVidNakl;
   if VidNakl='' then exit;
  end; 


 Screen.Cursor:=crHourGlass;
 fmOtchetTovar:=TfmOtchetTovar.Create(Application);
 try
 with fmOtchetTovar do
  begin
   RepTitle:='Отчет по товару';
   if Period[1]=Period[2] then
    RepTitle:=RepTitle+' за '+DateToStr(Period[1])
   else
    RepTitle:=RepTitle+' c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);

   quPrihod.ParamByName('DateBegin').AsDate:=Period[1];
   quPrihod.ParamByName('DateEnd').AsDate:=Period[2];
   quPrihod.MacroByName('Tip').AsString:=Tip;

   quRashod.ParamByName('DateBegin').AsDate:=Period[1];
   quRashod.ParamByName('DateEnd').AsDate:=Period[2];
   quRashod.MacroByName('Tip').AsString:=Tip;
   quRashod.MacroByName('Vidnakl').AsString:=VidNakl;
   quRashod.MacroByName('Service').AsString:=Services;

   case PrihRash of
    1:begin
       quPrihod.Open;
       ChDir(ExtractFilePath(ParamStr(0)));
       frxReport1.LoadFromFile(PathFR3+'OtchetTovar0.fr3');
      end;
    2:begin
       quRashod.Open;
       ChDir(ExtractFilePath(ParamStr(0)));
       frxReport1.LoadFromFile(PathFR3+'OtchetTovar1.fr3');
      end;
   end;
   frxReport1.ShowReport;
  end;
 Screen.Cursor:=crDefault;
 finally
 fmOtchetTovar.quRashod.Close;
 fmOtchetTovar.quPrihod.Close;
 fmOtchetTovar.Free;
 end;
end;

procedure TfmOtchetTovar.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

procedure SelNaklForOleg;
var
 Period:TPeriodDate;
 RetSotrud:TRetSotrud;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 if Application.MessageBox('По всем менеджерам?','Дешевая водка',MB_YESNO)<>IDYES then
  begin
   RetSotrud:=EditSotrud(True);
   if RetSotrud.SotrudNo=-1 then exit;
  end;

 Screen.Cursor:=crHourGlass;
 fmOtchetTovar:=TfmOtchetTovar.Create(Application);
 try
 with fmOtchetTovar do
  begin
   RepTitle:='Отчет по накладным ';
   if Period[1]=Period[2] then
    RepTitle:=RepTitle+' за '+DateToStr(Period[1])
   else
    RepTitle:=RepTitle+' c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   spSelNaklRForOleg.ParamByName('@DateBegin').AsDate:=Period[1];
   spSelNaklRForOleg.ParamByName('@DateEnd').AsDate:=Period[2];
   spSelNaklRForOleg.ParamByName('@SotrudNo').AsSmallInt:=RetSotrud.SotrudNo;
   spSelNaklRForOleg.Open;
   Screen.Cursor:=crDefault;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport2.LoadFromFile(PathFR3+'SelNaklForOleg0.fr3');
   frxReport2.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchetTovar.spSelNaklRForOleg.Close;
 fmOtchetTovar.Free;
 end;
end;

procedure TfmOtchetTovar.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

procedure TfmOtchetTovar.spSelNaklRForOlegCalcFields(DataSet: TDataSet);
begin
 if (spSelNaklRForOlegPostNo.AsInteger<>spSelNaklRForOlegPostNoFirst.AsInteger) or
    (spSelNaklRForOlegToArh.AsInteger=1) then
  spSelNaklRForOlegchanged.AsString:='*'
 else
  spSelNaklRForOlegchanged.AsString:='';
end;

procedure SaleCompanyPeriod;
var
 Period:TPeriodDate;
 i:integer;
 KolDay,Services,VidNakl:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Services:=SelectService;
 if Services='' then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 KolDay:='7';
 if not InputQuery('Продажи по производителям','Введите длительность промежутка (дней)',KolDay) then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchetTovar:=TfmOtchetTovar.Create(Application);
 ListSum:=TList.Create;
 try
 with fmOtchetTovar do
  begin
   RepTitle:='Отчет по производителям ';
   if Period[1]=Period[2] then
    RepTitle:=RepTitle+' за '+DateToStr(Period[1])
   else
    RepTitle:=RepTitle+' c '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   spSaleCompanyPeriods.ParamByName('@DateBegin').AsDate:=Period[1];
   spSaleCompanyPeriods.ParamByName('@DateEnd').AsDate:=Period[2];
   spSaleCompanyPeriods.ParamByName('@KolDay').AsString:=KolDay;
   spSaleCompanyPeriods.ParamByName('@Services').AsString:=Services;
   spSaleCompanyPeriods.ParamByName('@VidNakl').AsString:=VidNakl;
   spSaleCompanyPeriods.Open;
   Screen.Cursor:=crDefault;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport3.LoadFromFile(PathFR3+'SaleCompanyPeriod0.fr3');
   frxReport3.ShowReport;
  end;
 finally
 for i:=0 to ListSum.Count-1 do
  FreeMem(ListSum.Items[i]);

 Screen.Cursor:=crDefault;
 fmOtchetTovar.spSaleCompanyPeriods.Close;
 fmOtchetTovar.Free;
 end;
end;

procedure TfmOtchetTovar.frxUDS1First(Sender: TObject);
begin
 Coln:=4;
end;

procedure TfmOtchetTovar.frxUDS1Next(Sender: TObject);
begin
 Inc(Coln);
end;

procedure TfmOtchetTovar.frxUDS1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(Coln=spSaleCompanyPeriods.FieldCount);
end;

procedure TfmOtchetTovar.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
var
 i:integer;
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

 if ParName='Cell' then
  begin
   ParValue:=spSaleCompanyPeriods.Fields[Coln].AsFloat;
   for i:=0 to ListSum.Count-1 do
    begin
     if PSummaPeriod(ListSum.Items[i])^.Period=spSaleCompanyPeriods.Fields[Coln].FieldName then
      begin
        PSummaPeriod(ListSum.Items[i])^.Summa:=PSummaPeriod(ListSum.Items[i])^.Summa+spSaleCompanyPeriods.Fields[Coln].AsFloat;
        break;
      end;
    end;
  end;

 if ParName='CellHead' then
  begin
   ParValue:='';
   i:=Pos('E',spSaleCompanyPeriods.Fields[Coln].FieldName);
   ParValue:=Copy(spSaleCompanyPeriods.Fields[Coln].FieldName,2,i-2);
   ParValue:=DateToStr(StrToDate(ReplaceStr(ParValue,'_',SysUtils.DateSeparator)));
   ParValue:=ParValue+' '+DateToStr(StrToDate(ReplaceStr(Copy(spSaleCompanyPeriods.Fields[Coln].FieldName,i+1,10),'_',SysUtils.DateSeparator)));

   New(P);
   P^.Period:=spSaleCompanyPeriods.Fields[Coln].FieldName;
   P^.Summa:=0;
   ListSum.Add(P);
  end;

 if ParName='SummaRow' then
  begin
   ParValue:=0.00;
   for i:=4 to spSaleCompanyPeriods.FieldCount-1 do
    begin
     ParValue:=ParValue+spSaleCompanyPeriods.Fields[i].AsFloat;
    end;
  end;

 if ParName='SummaCol' then
  begin
   ParValue:=0.00;
   for i:=0 to ListSum.Count-1 do
    begin
     if PSummaPeriod(ListSum.Items[i])^.Period=spSaleCompanyPeriods.Fields[Coln].FieldName then
      begin
       Parvalue:=PSummaPeriod(ListSum.Items[i])^.Summa;
       break;
      end;
    end;
  end;

 if ParName='SummaItog' then
  begin
   ParValue:=0.00;
   for i:=0 to ListSum.Count-1 do
    begin
     Parvalue:=Parvalue+PSummaPeriod(ListSum.Items[i])^.Summa;
    end;
  end;
end;

procedure OtchetSklad;
var
 Period:TPeriodDate;
 SkladNo:integer;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 SkladNo:=SelectOtdel(True);
 if SkladNo=0 then exit;

 fmOtchetTovar:=TfmOtchetTovar.Create(Application);
 try
 with fmOtchetTovar do
  begin

   quWork.SQL.Clear;
   quWork.SQL.Add('select SkladName from Sklads where SkladNo=:SkladNo');
   quWork.ParamByName('SkladNo').AsInteger:=SkladNo;
   quWork.Open;
   RepTitle:='Отчет по '+quWork.FieldByName('SkladName').AsString+
                        DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   SkladName:=quWork.FieldByName('SkladName').AsString;
   quWork.Close;
   quNaklP.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklP.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklP.ParamByName('SkladNo').AsInteger:=SkladNo;
   quNaklP.Open;

   quNaklMPrih.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklMPrih.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklMPrih.ParamByName('SkladNo').AsInteger:=SkladNo;
   quNaklMPrih.Open;

   quRashodSklad.ParamByName('SkladNo').AsInteger:=SkladNo;
   quRashodSklad.ParamByName('DateBegin').AsDate:=Period[1];
   quRashodSklad.ParamByName('DateEnd').AsDate:=Period[2];

   quNaklR.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklR.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklR.ParamByName('SkladNo').AsInteger:=SkladNo;
   quNaklR.Open;

   quNaklMRash.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklMRash.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklMRash.ParamByName('SkladNo').AsInteger:=SkladNo;
   quNaklMRash.Open;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport4.LoadFromFile(PathFR3+'OtchetSklad0.fr3');
   frxReport4.ShowReport;
  end;
 finally
 fmOtchetTovar.quNaklP.Close;
 fmOtchetTovar.quNaklMPrih.Close;
 fmOtchetTovar.quNaklR.Close;
 fmOtchetTovar.quRashodSklad.Close;
 fmOtchetTovar.quNaklMRash.Close;
 fmOtchetTovar.Free;
 end;
end;

procedure TfmOtchetTovar.frxReport4GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:=RepTitle;
  end;

 if ParName='SkladName' then
  ParValue:=SkladName;
end;

end.
