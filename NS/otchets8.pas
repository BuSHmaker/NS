unit otchets8;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, frxDBSet, frxClass, StdCtrls, DBTables, RxQuery;

type
  TfmOtchet8 = class(TForm)
    quNaklR: TQuery;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNameLong: TStringField;
    quNaklRServiceName: TStringField;
    quNaklRBuh: TSmallintField;
    quNaklRSumma: TBCDField;
    quNaklRAddress: TStringField;
    quNaklRSummaDolg: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRAddTaraAuto: TBooleanField;
    quRashod: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodIsTara: TBooleanField;
    quRashodVidName: TStringField;
    quRashodCompanyName: TStringField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodTovarNo: TSmallintField;
    quRashodKolPerPak: TBCDField;
    quRashodBarCode: TStringField;
    quRashodWeight: TBCDField;
    quWork: TQuery;
    GroupBox1: TGroupBox;
    quRashodTara: TQuery;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraNameTara: TStringField;
    frDBdsRashod: TfrxDBDataset;
    frDBdsRashodTara: TfrxDBDataset;
    dsRashod: TDataSource;
    dsRashodTara: TDataSource;
    quRashodNameTara: TStringField;
    quRashodTaraGR: TIntegerField;
    GroupBox2: TGroupBox;
    quPrihodTaraOnHodki: TRxQuery;
    frDBdsPrihodTaraOnHodki: TfrxDBDataset;
    dsPrihodTaraOnHodki: TDataSource;
    quPrihodTaraOnHodkiCarName: TStringField;
    quPrihodTaraOnHodkiExpeditorName: TStringField;
    quPrihodTaraOnHodkiHodkaNo: TIntegerField;
    quPrihodTaraOnHodkiNom: TIntegerField;
    quPrihodTaraOnHodkiDateHodka: TDateTimeField;
    quPrihodTaraOnHodkiNameTara: TStringField;
    quPrihodTaraOnHodkiNameOtdel: TStringField;
    quPrihodTaraOnHodkiSumKol: TBCDField;
    quPrihodTaraOnHodkiSumma: TBCDField;
    quPrihodOnSklads: TRxQuery;
    frDBdsPrihodOnSklads: TfrxDBDataset;
    dsPrihodOnSklads: TDataSource;
    quPrihodOnSkladsSumKol: TBCDField;
    quPrihodOnSkladsSumma: TBCDField;
    quPrihodOnSkladsNameTara: TStringField;
    quPrihodOnSkladsNameOtdel: TStringField;
    GroupBox3: TGroupBox;
    quNaklPNotDemand: TRxQuery;
    dsNaklPNotDemand: TDataSource;
    frDBdsNaklPNotDemand: TfrxDBDataset;
    quNaklPNotDemandNaklNo: TIntegerField;
    quNaklPNotDemandNom: TIntegerField;
    quNaklPNotDemandDateNakl: TDateTimeField;
    quNaklPNotDemandSumma: TBCDField;
    quNaklPNotDemandDateInsert: TDateTimeField;
    quNaklPNotDemandUserName: TStringField;
    quNaklPNotDemandName: TStringField;
    quRashodExpDate: TDateTimeField;
    frxReportNaklPNotDemand: TfrxReport;
    frxDBNaklR: TfrxDBDataset;
    frxReportPrihodTaraOnHodki: TfrxReport;
    quRashodVolume: TFloatField;
    quNaklRName: TStringField;
    quRashodPlaceDisl: TStringField;
    GroupBox4: TGroupBox;
    quRashodLoad: TRxQuery;
    quNaklRSummaLoad: TRxQuery;
    quNaklRSummaLoadNom: TIntegerField;
    quNaklRSummaLoadDateNakl: TDateTimeField;
    quNaklRSummaLoadSumma: TBCDField;
    quNaklRSummaLoadName: TStringField;
    quNaklRSummaLoadAddress: TStringField;
    dsRashodLoad: TDataSource;
    dsRashodTaraLoad: TDataSource;
    frxDBRashodLoad: TfrxDBDataset;
    frxDBRashodTaraLoad: TfrxDBDataset;
    quRashodLoadKol: TBCDField;
    quRashodLoadNameTovar: TStringField;
    quRashodLoadCompanyName: TStringField;
    quRashodLoadTovarNo: TSmallintField;
    quRashodLoadKolPerPak: TBCDField;
    quRashodLoadVidName: TStringField;
    quRashodLoadWeight: TBCDField;
    quRashodLoadPlaceDisl: TStringField;
    quRashodTaraLoad: TRxQuery;
    quRashodLoadVolume: TFloatField;
    quRashodLoadBarCode: TStringField;
    quRashodLoadNameTara: TStringField;
    frxReportCheck: TfrxReport;
    frxReportLoad: TfrxReport;
    procedure frxReportCheckGetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReportPrihodTaraOnHodkiGetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReportNaklPNotDemandGetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReportLoadGetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
  public
     RepTitle :string;
    { Public declarations }
  end;

var
  fmOtchet8: TfmOtchet8;
  KolPak, AllWeight, AllVolume : Double;
  CountNakl : integer;
procedure TaraOnHodka;
procedure PrintCheckSkladFRF(NaklNo:integer);
procedure NaklPNotDemand;
procedure LoadCarNew(ListNakl:TStringList);

implementation

uses data, GetDate0, FiltrForLoad0;

{$R *.DFM}
procedure TaraOnHodka;
var
 Period:TPeriodDate;
begin
 Screen.Cursor:=crHourGlass;
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 fmOtchet8:=TfmOtchet8.Create(Application);
 try
 with fmOtchet8 do
  begin
   quPrihodTaraOnHodki.Close;
   quPrihodTaraOnHodki.ParamByName('DateBegin').AsDate:=Period[1];
   quPrihodTaraOnHodki.ParamByName('DateEnd').AsDate:=Period[2];
   quPrihodTaraOnHodki.Open;

   quPrihodOnSklads.Close;
   quPrihodOnSklads.ParamByName('DateBegin').AsDate:=Period[1];
   quPrihodOnSklads.ParamByName('DateEnd').AsDate:=Period[2];
   quPrihodOnSklads.Open;

   if Period[1]<>Period[2] then
   RepTitle:='Приход тары по ходкам за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])
   else RepTitle:='Приход тары по ходкам за '+DateToStr(Period[1]);
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReportPrihodTaraOnHodki.LoadFromFile(PathFR3+'TaraOnHodka0.fr3');
   Screen.Cursor:=crDefault;
   frxReportPrihodTaraOnHodki.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchet8.quPrihodTaraOnHodki.Close;
 fmOtchet8.quPrihodOnSklads.Close;
 fmOtchet8.Free;
 end;
end;

procedure NaklPNotDemand;
var
 Period:TPeriodDate;
begin
 Screen.Cursor:=crHourGlass;
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 fmOtchet8:=TfmOtchet8.Create(Application);
 try
 with fmOtchet8 do
  begin
   quNaklPNotDemand.Close;
   quNaklPNotDemand.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklPNotDemand.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklPNotDemand.Open;
   CountNakl := 0;
   while not quNaklPNotDemand.eof do
       begin
         CountNakl := CountNakl +1;
         quNaklPNotDemand.Next;
       end;
   quNaklPNotDemand.First;

   if Period[1]<>Period[2] then
   RepTitle:='Приходные накладные, сделанные не из закупок, за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])
   else RepTitle:='Приходные накладные, сделанные не из закупок, за '+DateToStr(Period[1]);
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReportNaklPNotDemand.LoadFromFile(PathFR3+'NaklPNotDemand0.fr3');
   Screen.Cursor:=crDefault;
   frxReportNaklPNotDemand.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchet8.quNaklPNotDemand.Close;
 fmOtchet8.Free;
 end;
end;

procedure PrintCheckSkladFRF(NaklNo:integer);
begin
 Screen.Cursor:=crHourGlass;
 fmOtchet8:=TfmOtchet8.Create(Application);
 try
 with fmOtchet8 do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('update NaklR set Closed=1 where NaklNo=:NaklNo and Closed=0');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;
  if data.InsertHistoryDoc then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('insert into HistoryDoc '+
                    ' (TipDoc,DocNo,Spravka,UserNo,TipChange) '+
                    ' values '+
                    ' (2,:NaklNo,''Печать чека'',:UserNo,13)');
     quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
   end;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod.Open;
   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashodTara.Open;
   KolPak := 0;
   AllWeight := 0;
   AllVolume := 0;
   quRashod.First;
   while not quRashod.Eof do
    begin
      if quRashodKolPerPak.AsFloat <> 0 then
       begin
        KolPak := KolPak + quRashodKol.AsFloat / quRashodKolPerPak.AsFloat;
        AllVolume := AllVolume +  quRashodKol.AsFloat/ quRashodKolPerPak.AsFloat*quRashodVolume.AsFloat;
       end;
      AllWeight := AllWeight +  quRashodKol.AsFloat * quRashodWeight.AsFloat;
      quRashod.Next;
    end;
   quRashod.First;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReportCheck.LoadFromFile(PathFR3+'CheckSklad0.fr3');
   Screen.Cursor:=crDefault;
   frxReportCheck.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 with fmOtchet8 do
  begin
    quRashod.Close;
    quRashodTara.Close;
    quNaklR.Close;
  end;
 fmOtchet8.Free;
 end;
end;

procedure TfmOtchet8.frxReportCheckGetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName = 'KolPak' then
 begin
    ParValue:='';
    if quRashodKolPerPak.AsCurrency>0 then
    begin
     ParValue:=IntToStr(Trunc(Round(10000*quRashodKol.AsFloat/quRashodKolPerPak.AsFloat)/10000));
     if Frac(Round(10000*quRashodKol.AsFloat/quRashodKolPerPak.AsFloat)/10000)>0 then
      ParValue:=ParValue+'+('+FloatToStr(quRashodKol.AsCurrency-Trunc(quRashodKol.AsCurrency/quRashodKolPerPak.AsCurrency)*quRashodKolPerPak.AsCurrency)+')';
    end;
 end;
 if ParName = 'Stars' then
 begin
   ParValue:='';
   case quNaklRBuh.AsInteger of
    1:ParValue:='*';
    2:ParValue:='';
    3:ParValue:='**';
   end;
 end;
 if ParName = 'CurrentDateTime' then
     ParValue:=DateTimeToStr(data.GetDateTimeFromSQL);
 if ParName = 'TovarTara' then
    begin
     ParValue:=quRashodNameTovar.AsString;
     if quRashodNameTara.AsString <> '' then ParValue:=ParValue+ CHR(13)+' ('+quRashodNameTara.AsString+')';
    end;

 if ParName = 'AllKolPak' then  ParValue:=KolPak;

 if ParName = 'AllWeight' then  ParValue:=AllWeight;
 if ParName = 'AllVolume' then  ParValue:=AllVolume;

end;


procedure TfmOtchet8.frxReportPrihodTaraOnHodkiGetValue(
  const ParName: String; var ParValue: Variant);
begin
 if ParName = 'RepTitle' then  ParValue:=RepTitle;
end;

procedure TfmOtchet8.frxReportNaklPNotDemandGetValue(const ParName: String;
  var ParValue: Variant);
begin
   if ParName = 'RepTitle' then  ParValue:=RepTitle;
   if ParName = 'CountNakl' then  ParValue:= CountNakl;
end;


procedure LoadCarNew(ListNakl:TStringList);
var
 i:integer;
 NaklNoStr,NaklNomStr, Filter:string;
begin
 if ListNakl.Count=0 then Exit;
 Screen.Cursor:=crHourGlass;

 fmOtchet8:=TfmOtchet8.Create(Application);
 try
 with fmOtchet8 do
  begin
  NaklNoStr:='(';
  for i:=0 to ListNakl.Count-1 do
   NaklNoStr:=NaklNoStr+ListNakl[i]+',';
  Delete(NaklNoStr,Length(NaklNoStr),1);//Удаляю последнюю запятую
  NaklNoStr:=NaklNoStr+')';
  quRashodLoad.MacroByName('_Nakl').AsString:=NaklNoStr;

  Filter := FilterForLoad;
  if Filter <> '' then
   quRashodLoad.MacroByName('_PlaceDisl').AsString:='  ISNULL(dbo.GetPlaceDisl(Rashod.TovarNo),'''')  like '''+'%'+Filter+'%''';
  quRashodLoad.Open;

  KolPak := 0;
  AllWeight := 0;
  AllVolume := 0;
  quRashodLoad.First;
  while not quRashodLoad.Eof do
   begin
     if quRashodLoadKolPerPak.AsFloat <> 0 then
      begin
       KolPak := KolPak + quRashodLoadKol.AsFloat / quRashodLoadKolPerPak.AsFloat;
       AllVolume := AllVolume +  quRashodLoadKol.AsFloat/ quRashodLoadKolPerPak.AsFloat*quRashodLoadVolume.AsFloat;
      end;
     AllWeight := AllWeight +  quRashodLoadKol.AsFloat * quRashodLoadWeight.AsFloat;
     quRashodLoad.Next;
   end;
  quRashodLoad.First;

  quRashodTaraLoad.SQL.Clear;
  quRashodTaraLoad.SQL.Add(' select Sum(Kol) Kol,NameTara '+
                                ' from RashodTara,Tara '+
                                ' where (Tara.TaraNo=RashodTara.TaraNo) and '+
                                '(NaklNo In  '+
                                '(SELECT NaklNo FROM ((SELECT NaklNo FROM NaklR WHERE NaklNo in '+NaklNoStr+') UNION ALL '+
                                '(SELECT DocDNo NaklNo FROM DocToDoc WHERE ((DocMNo in '+NaklNoStr+') and (TipDocMNo=2) and (TipDocDNo=2)) GROUP BY DocDNo))  as FFF GROUP BY NaklNo)) '+
                                ' group by NameTara '+
                                ' order by NameTara ');
  quRashodTaraLoad.Open;

  quNaklRSummaLoad.MacroByName('_NaklNo').AsString:=NaklNoStr;
  quNaklRSummaLoad.Prepare;
  quNaklRSummaLoad.Open;
  CountNakl:=0;
  while not quNaklRSummaLoad.Eof do
   begin
    NaklNomStr:=NaklNomStr+' '+quNaklRSummaLoadNom.AsString;
    inc(CountNakl);
    quNaklRSummaLoad.Next;
   end;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReportLoad.LoadFromFile(PathFR3+'LoadNaklR0.fr3');
//   Screen.Cursor:=crDefault;
   frxReportLoad.ShowReport;
 end
 finally
 fmOtchet8.quRashodTaraLoad.Close;
 fmOtchet8.quRashodLoad.Close;
 fmOtchet8.quNaklRSummaLoad.Close;
 Screen.Cursor:=crDefault;
 fmOtchet8.Free;
 end;
end;

procedure TfmOtchet8.frxReportLoadGetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName = 'KolPak' then
 begin
    ParValue:='';
    if quRashodLoadKolPerPak.AsCurrency>0 then
    begin
     ParValue:=IntToStr(Trunc(Round(10000*quRashodLoadKol.AsFloat/quRashodLoadKolPerPak.AsFloat)/10000));
     if Frac(Round(10000*quRashodLoadKol.AsFloat/quRashodLoadKolPerPak.AsFloat)/10000)>0 then
      ParValue:=ParValue+'+('+FloatToStr(quRashodLoadKol.AsCurrency-Trunc(quRashodLoadKol.AsCurrency/quRashodLoadKolPerPak.AsCurrency)*quRashodLoadKolPerPak.AsCurrency)+')';
    end;
 end;

 if ParName = 'TovarTara' then
    begin
     ParValue:=quRashodLoadNameTovar.AsString;
     if quRashodLoadNameTara.AsString <> '' then ParValue:=ParValue+ CHR(13)+' ('+quRashodLoadNameTara.AsString+')';
    end;

 if ParName = 'CurrentDateTime' then
     ParValue:=DateTimeToStr(data.GetDateTimeFromSQL);

 if ParName = 'AllKolPak' then  ParValue:=KolPak;
 if ParName = 'AllWeight' then  ParValue:=AllWeight;
 if ParName = 'AllVolume' then  ParValue:=AllVolume;
 if ParName = 'CountNakl' then  ParValue:=CountNakl;

end;

end.
