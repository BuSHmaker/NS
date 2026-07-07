unit Otchet4;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frxClass, frxDBSet, DB, DBTables, frxExportXLS, DBSumLst,
  StdCtrls;

type
  TfmOtchet4 = class(TForm)
    spAddressPostWeekDay: TStoredProc;
    spAddressPostWeekDayPointName: TStringField;
    spAddressPostWeekDayName: TStringField;
    spAddressPostWeekDayAddress: TStringField;
    spAddressPostWeekDayWD1: TIntegerField;
    spAddressPostWeekDayWD2: TIntegerField;
    spAddressPostWeekDayWD3: TIntegerField;
    spAddressPostWeekDayWD4: TIntegerField;
    spAddressPostWeekDayWD5: TIntegerField;
    spAddressPostWeekDayWD6: TIntegerField;
    spAddressPostWeekDayWD7: TIntegerField;
    spAddressPostWeekDayWD: TSmallintField;
    spAddressPostWeekDayMaxWD: TIntegerField;
    spAddressPostWeekDayPointNo: TSmallintField;
    spAddressPostWeekDayPostNo: TIntegerField;
    spAddressPostWeekDayAddressNo: TSmallintField;
    spAddressPostWeekDayWeekDay: TStringField;
    spAddressPostWeekDayWDay: TStringField;
    spAddressPostWeekDayWeekDayNo: TSmallintField;
    spStatisticHodki: TStoredProc;
    spStatisticHodkiHodkaNo: TIntegerField;
    spStatisticHodkiKolPak: TBCDField;
    spStatisticHodkiWeight: TBCDField;
    spStatisticHodkiNom: TIntegerField;
    spStatisticHodkiDateHodka: TDateTimeField;
    spStatisticHodkiSumma: TBCDField;
    spStatisticHodkiSpravka: TStringField;
    spStatisticHodkiDistanceKM: TBCDField;
    spStatisticHodkiCostExpedition: TBCDField;
    spStatisticHodkiWorkHours: TSmallintField;
    spStatisticHodkiCostHodka: TBCDField;
    spStatisticHodkiSalaryDriver: TBCDField;
    spStatisticHodkiCarName: TStringField;
    spStatisticHodkiDriverName: TStringField;
    spStatisticHodkiExpeditorName: TStringField;
    frxDBDataset2: TfrxDBDataset;
    frxDBDataset1: TfrxDBDataset;
    spStatisticHodkiDWeight: TBCDField;
    spStatisticHodkiCountWeight: TIntegerField;
    spStatisticHodkiAVGWeight: TBCDField;
    spStatisticHodkiPercentWeight: TBCDField;
    spStatisticHodkiPercentKolPak: TBCDField;
    spStatisticHodkiTrays: TBCDField;
    spStatisticHodkiTonnage: TBCDField;
    spStatisticHodkiAVGPercentWeight: TBCDField;
    spStatisticHodkiAVGPercentKolPak: TBCDField;
    spStatisticHodkiAVGTray: TBCDField;
    spStatisticHodkiHodkaFuel: TBCDField;
    spAddressPostWeekDayRegionName: TStringField;
    spAddressPostWeekDayWeekDay2: TStringField;
    spAddressPostWeekDaySotrudName: TStringField;
    spStatisticOurCars: TStoredProc;
    frxDBDataset3: TfrxDBDataset;
    DBSumList1: TDBSumList;
    spStatisticOurCarsTipName: TStringField;
    spStatisticOurCarsDistanceKM: TBCDField;
    spStatisticOurCarsCostHodka: TBCDField;
    spStatisticOurCarsCostNotNullHodka: TBCDField;
    spStatisticOurCarsSumma: TBCDField;
    spStatisticOurCarsCarName: TStringField;
    spStatisticOurCarsPercentHodka: TBCDField;
    spStatisticOurCarsFuelHodka: TBCDField;
    spStatisticOurCarsOstatokFuel: TBCDField;
    spStatisticHodkiOstatokFuel: TBCDField;
    spStatisticHodkiCountPoint: TSmallintField;
    spStatisticOurCarsAddFuelHodka: TBCDField;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    spCostPerformanceCars: TStoredProc;
    frxDBDataset4: TfrxDBDataset;
    frxReport4: TfrxReport;
    spStatisticHodkiPercentCost: TBCDField;
    spStatisticHodkiUnProfitable: TBooleanField;
    frxReport1: TfrxReport;
    GroupBox5: TGroupBox;
    spActForPeriod: TStoredProc;
    spActForPeriodNaklNo: TIntegerField;
    spActForPeriodPointNo: TSmallintField;
    spActForPeriodName: TStringField;
    spActForPeriodNomNakl: TIntegerField;
    spActForPeriodAddress: TStringField;
    spActForPeriodKolPak: TBCDField;
    spActForPeriodWeight: TBCDField;
    spActForPeriodRegionName: TStringField;
    spActForPeriodDateNakl: TDateTimeField;
    spActForPeriodHodkaNo: TIntegerField;
    spActForPeriodSpravDostavka: TStringField;
    spActForPeriodSotrudName: TStringField;
    spActForPeriodWorkTime: TStringField;
    spActForPeriodTipAct: TStringField;
    spActForPeriodSpravka: TStringField;
    spActForPeriodCarName: TStringField;
    spActForPeriodExpeditorName: TStringField;
    spActForPeriodDriverName: TStringField;
    spActForPeriodNomHodka: TIntegerField;
    spActForPeriodDateHodka: TDateTimeField;
    frxDBDataset5: TfrxDBDataset;
    spActForPeriodSumma: TBCDField;
    frxReport5: TfrxReport;
    spStatisticOurCarsBeginOstatokFuel: TBCDField;
    frxReport3: TfrxReport;
    frxReport2: TfrxReport;
    GroupBox6: TGroupBox;
    quSverka: TQuery;
    frxDBDataset6: TfrxDBDataset;
    quSverkaDateHodka: TDateTimeField;
    quSverkaCarName: TStringField;
    quSverkaDriverName: TStringField;
    quSverkaPlanDistanceKM: TBCDField;
    quSverkaDistanceKM: TBCDField;
    quSverkaRaznica: TBCDField;
    frxReport6: TfrxReport;
    GroupBox7: TGroupBox;
    spReportNaklRinHodka: TStoredProc;
    GroupBox8: TGroupBox;
    spReportHodkaM: TStoredProc;
    GroupBox9: TGroupBox;
    spSalarySotrud: TStoredProc;
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure frxReport3GetValue(const VarName: String;
      var Value: Variant);
    procedure frxReport4GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    RepTitle : string;
    PercentWeight, PercentTrays : double;
    { Public declarations }
  end;

var
  fmOtchet4: TfmOtchet4;
procedure StatisticHodki(Tip:integer);
procedure AddressPostWeekDay( TipSort : integer);
procedure StatisticOurCars(TipSort:integer);
procedure Sverka;
procedure CostPerformanceCars;
procedure ActForPeriod;
procedure ReportNaklRinHodka;
procedure ReportRoute;
procedure ReportTTinHodka;
procedure ReportForSalary(Mode:integer);

implementation

uses GetDate0, data0, SelNakl0, IUtils;

{$R *.dfm}
procedure ActForPeriod;
var RetSelHodka :  TRetSelHodka;
    sWhere : string;
begin
   sWhere := ' 0=0 ';
   RetSelHodka := SelectForReport;
   if RetSelHodka.CarNo=-1  then Exit;

   if RetSelHodka.DateBegin <> 0 then
      sWhere := sWhere + ' AND (HodkaM.DateHodka >=  ''' + DateToSQLString(RetSelHodka.DateBegin)+
      ''') AND (HodkaM.DateHodka <= ''' + DateToSQLString(RetSelHodka.DateEnd)+''')';

   if RetSelHodka.CarNo <> 0 then
      sWhere := sWhere + ' AND (HodkaM.CarNo = '+ IntToStr( RetSelHodka.CarNo)+')';

   if RetSelHodka.DriverNo <> 0 then
      sWhere := sWhere + ' AND (HodkaM.DriverNo = '+ IntToStr( RetSelHodka.DriverNo)+')';

   if RetSelHodka.ExpeditorNo <> 0 then
      sWhere := sWhere + ' AND (HodkaM.ExpeditorNo = '+ IntToStr( RetSelHodka.ExpeditorNo)+')';

   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
   begin
     spActForPeriod.ParamByName('@Where').AsString :=sWhere;
     spActForPeriod.ParamByName('@Order').AsString := ' HodkaM.DateHodka ';
     spActForPeriod.Open;
     frxReport5.LoadFromFile('ActForPeriod0.fr3');
     RepTitle := 'Отчет об актах боя и недовоза ';
     frxReport5.ShowReport;
   end;    // with
   finally
     fmOtchet4.spActForPeriod.Close;
     fmOtchet4.Free;
   end;
end;
procedure AddressPostWeekDay(TipSort:integer);
var PeriodDate : TPeriodDate;
begin
   PeriodDate := ZapDate(4);
   if PeriodDate[1] = 0 then Exit;

   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
   begin
     spAddressPostWeekDay.ParamByName('@DateBegin').AsDate :=PeriodDate[1];
     spAddressPostWeekDay.ParamByName('@DateEnd').AsDate :=PeriodDate[2];
     case TipSort of    //
       0: spAddressPostWeekDay.ParamByName('@Order').AsString := '#AddressPost.PointNo, #Sotrud.SotrudName, #AddressPost.Name, #AddressPost.Address';
       1: spAddressPostWeekDay.ParamByName('@Order').AsString := '#Tmp3.WD, #AddressPost.PointNo, #Sotrud.SotrudName, #AddressPost.Name, #AddressPost.Address';
       2: spAddressPostWeekDay.ParamByName('@Order').AsString := '#AddressPost.WeekDayNo ,#AddressPost.PointNo, #Sotrud.SotrudName, #AddressPost.Name, #AddressPost.Address, #Tmp3.WD';
       3: spAddressPostWeekDay.ParamByName('@Order').AsString := '#Tmp3.WD, #AddressPost.PointNo, #Sotrud.SotrudName, #AddressPost.Name, #AddressPost.Address';
     end;    // case
     spAddressPostWeekDay.Open;
     case TipSort of    //
       0: begin
            frxReport1.LoadFromFile('AddressPostWeekDay0.fr3');
            RepTitle := 'Отчет о днях недели вывоза товара по агентам за период с '+DateToStr(PeriodDate[1])+' по '+DateToStr(PeriodDate[2]);
          end;
       1: begin
            frxReport1.LoadFromFile('AddressPostWeekDay1.fr3');
            RepTitle := 'Отчет о вывозе товара по фактическим дням недели за период с '+DateToStr(PeriodDate[1])+' по '+DateToStr(PeriodDate[2]);
          end;
       2: begin
            frxReport1.LoadFromFile('AddressPostWeekDay2.fr3');
            RepTitle := 'Отчет о вывозе товара по планируемым дням недели за период с '+DateToStr(PeriodDate[1])+' по '+DateToStr(PeriodDate[2]);
          end;
       3: begin
            frxReport1.LoadFromFile('AddressPostWeekDay3.fr3');
            RepTitle := 'Отчет о вывозе товара дням недели за период с '+DateToStr(PeriodDate[1])+' по '+DateToStr(PeriodDate[2]);
          end;
     end;    // case
     frxReport1.ShowReport;
   end;    // with
   finally
     fmOtchet4.spAddressPostWeekDay.Close;
     fmOtchet4.Free;
   end;
end;
procedure StatisticOurCars(TipSort:integer);
var PeriodDate : TPeriodDate;
begin
   PeriodDate := ZapDate(2);
   if PeriodDate[1] = 0 then Exit;

   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
   begin
     spStatisticOurCars.ParamByName('@DateBegin').AsDate :=PeriodDate[1];
     spStatisticOurCars.ParamByName('@DateEnd').AsDate   :=PeriodDate[2];
     case TipSort of    //
       0: ;//spStatisticOurCars.ParamByName('@Order').AsString := '';
     end;    // case
     spStatisticOurCars.Open;
     case TipSort of    //
       0: begin
            frxReport3.LoadFromFile('StatisticOurCars0.fr3');
            RepTitle := ' Отчет по собственным автомобилям компании ';
            if PeriodDate[1] = PeriodDate[2]
               then RepTitle := RepTitle+'за '+DateToStr(PeriodDate[1])
               else RepTitle := RepTitle+'c '+DateToStr(PeriodDate[1])+' по '+DateToStr(PeriodDate[2]);
          end;
     end;    // case
     frxReport3.ShowReport;
   end;    // with
   finally
     fmOtchet4.spStatisticOurCars.Close;
     fmOtchet4.Free;
   end;
end;
procedure Sverka;
var PeriodDate : TPeriodDate;
begin
   PeriodDate := ZapDate(4);
   if PeriodDate[1] = 0 then Exit;

   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
   begin
     quSverka.ParamByName('DateBegin').AsDate :=PeriodDate[1];
     quSverka.ParamByName('DateEnd').AsDate   :=PeriodDate[2];
     frxReport6.LoadFromFile('Sverka0.fr3');
     RepTitle := ' Сверка пробега ';
     if PeriodDate[1] = PeriodDate[2]
           then RepTitle := RepTitle+'за '+DateToStr(PeriodDate[1])
           else RepTitle := RepTitle+'c '+DateToStr(PeriodDate[1])+' по '+DateToStr(PeriodDate[2]);
     frxReport6.ShowReport;
   end;    // with
   finally
     fmOtchet4.quSverka.Close;
     fmOtchet4.Free;
   end;
end;


procedure CostPerformanceCars;
var PeriodDate : TPeriodDate;
begin
   PeriodDate := ZapDate(2);
   if PeriodDate[1] = 0 then Exit;

   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
    begin
     spCostPerformanceCars.ParamByName('@DateBegin').AsDate :=PeriodDate[1];
     spCostPerformanceCars.ParamByName('@DateEnd').AsDate   :=PeriodDate[2];
     spCostPerformanceCars.Open;
     frxReport4.LoadFromFile('CostPerformanceCars0.fr3');
     RepTitle := ' Расчет экономической эффективности автотранспорта ';
     if PeriodDate[1] = PeriodDate[2]
               then RepTitle := RepTitle+'за '+DateToStr(PeriodDate[1])
               else RepTitle := RepTitle+' за период c '+DateToStr(PeriodDate[1])+' по '+DateToStr(PeriodDate[2]);
     frxReport4.ShowReport;
   end;    // with
   finally
     fmOtchet4.spCostPerformanceCars.Close;
     fmOtchet4.Free;
   end;
end;

procedure TfmOtchet4.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName = 'RepTitle' then Value:= RepTitle;
 if VarName = 'PercentWeight' then Value:=PercentWeight;
 if VarName = 'PercentTrays' then Value:= PercentTrays;
end;

 //StatisticHodki
procedure StatisticHodki(Tip:integer);
var PeriodDate : TPeriodDate;
    AllWeight, AllTonnage, AllTrays, AllVolume : double;
    begin
   PeriodDate := ZapDate(4);
   if PeriodDate[1] = 0 then Exit;

   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
   begin
       spStatisticHodki.ParamByName('@DateBegin').AsDate :=PeriodDate[1];
       spStatisticHodki.ParamByName('@DateEnd').AsDate :=PeriodDate[2];
       case Tip of    //
        2 : spStatisticHodki.ParamByName('@Where').AsString :=' HodkaM.UnProfitable=1 ';
       end;
       spStatisticHodki.Open;
       spStatisticHodki.First;
       AllWeight  := 0;
       AllTonnage := 0;
       AllTrays   := 0;
       AllVolume  := 0;
       while not spStatisticHodki.Eof do
          begin
             AllWeight  := AllWeight  + spStatisticHodkiWeight.AsFloat;
             AllTonnage := AllTonnage + spStatisticHodkiTonnage.AsFloat;
             AllTrays   := AllTrays   + spStatisticHodkiAVGTray.AsFloat;
             AllVolume  := AllVolume  + spStatisticHodkiTrays.AsFloat;
             spStatisticHodki.Next;
          end;
       if AllTonnage <> 0 then PercentWeight := 100*AllWeight/AllTonnage else PercentWeight :=0;
       if AllVolume  <> 0 then PercentTrays  := 100*AllTrays/ AllVolume else PercentTrays:=0;
       spStatisticHodki.First;
       case Tip of    //
         0: frxReport2.LoadFromFile('StatisticHodki1.fr3');
         1: frxReport2.LoadFromFile('StatisticHodki2.fr3');
         2: frxReport2.LoadFromFile('StatisticHodki3.fr3');
       end;
       case Tip of    //
        0,1 : RepTitle := 'Отчет о ходках по автомобилям за ';
          2 : RepTitle := 'Отчет о нерентабельных ходках за ';
       end;
       if PeriodDate[1] <> PeriodDate[2]
           then RepTitle := RepTitle +' период с '+DateToStr(PeriodDate[1])+' по '+DateToStr(PeriodDate[2])
           else RepTitle := RepTitle + DateToStr(PeriodDate[1]);
     frxReport2.ShowReport;
   end;    // with
   finally
     fmOtchet4.spStatisticHodki.Close;
     fmOtchet4.Free;
   end;
end;

procedure TfmOtchet4.frxReport3GetValue(const VarName: String;
  var Value: Variant);
begin
   if VarName = 'RepTitle' then Value:= RepTitle;
   if VarName = 'Percent' then
    begin
     if DBSumList1.SumCollection[0].SumValue <> 0
         then Value:= 100*DBSumList1.SumCollection[1].SumValue /DBSumList1.SumCollection[0].SumValue
         else Value:=0; ;
   end;
end;

procedure TfmOtchet4.frxReport4GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName = 'RepTitle' then Value:= RepTitle;
end;

procedure ReportNaklRinHodka;
var RetSelHodka :  TRetSelHodka;
    sWhere : string;
begin
   sWhere := ' 0=0 ';
   RetSelHodka := SelectForReport;
   if RetSelHodka.CarNo=-1  then Exit;

   if RetSelHodka.DateBegin <> 0 then
      sWhere := sWhere + ' AND (HodkaM.DateHodka >=  ''' + DateToSQLString(RetSelHodka.DateBegin)+
      ''') AND (HodkaM.DateHodka <= ''' + DateToSQLString(RetSelHodka.DateEnd)+''')';

   if RetSelHodka.CarNo <> 0 then
      sWhere := sWhere + ' AND (HodkaM.CarNo = '+ IntToStr( RetSelHodka.CarNo)+')';

   if RetSelHodka.DriverNo <> 0 then
      sWhere := sWhere + ' AND (HodkaM.DriverNo = '+ IntToStr( RetSelHodka.DriverNo)+')';

   if RetSelHodka.ExpeditorNo <> 0 then
      sWhere := sWhere + ' AND (HodkaM.ExpeditorNo = '+ IntToStr( RetSelHodka.ExpeditorNo)+')';

   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
   begin
     spReportNaklRinHodka.ParamByName('@Where').AsString :=sWhere;
     spReportNaklRinHodka.ParamByName('@Mode').AsSmallInt := 1;
     spReportNaklRinHodka.Open;
     CreateAndShowExcel('Накладные в ходках', '1',spReportNaklRinHodka);
   end;    // with
   finally
     fmOtchet4.spReportNaklRinHodka.Close;
     fmOtchet4.Free;
   end;
end;

procedure ReportRoute;
var RetSelHodka :  TRetSelHodka;
    sWhere : string;
begin
   sWhere := ' 0=0 ';
   RetSelHodka := SelectForReportRoute;
   if RetSelHodka.RouteNo=-1  then Exit;

   if RetSelHodka.DateBegin <> 0 then
      sWhere := sWhere + ' AND (HodkaM.DateHodka >=  ''' + DateToSQLString(RetSelHodka.DateBegin)+
      ''') AND (HodkaM.DateHodka <= ''' + DateToSQLString(RetSelHodka.DateEnd)+''')';

   if RetSelHodka.RouteNo <> 0 then
      sWhere := sWhere + ' AND (HodkaM.RouteId = '+ IntToStr( RetSelHodka.RouteNo)+')';

   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
   begin
     spReportHodkaM.ParamByName('@Where').AsString :=sWhere;
     spReportHodkaM.Open;
  //   ShowMessage(IntToStr(spReportHodkaM.RecordCount));
     CreateAndShowExcel('Ходки за период', '1',spReportHodkaM);
   end;    // with
   finally
     fmOtchet4.spReportHodkaM.Close;
     fmOtchet4.Free;
   end;
end;

procedure ReportTTinHodka;
var RetSelHodka :  TRetSelHodka;
    sWhere : string;
begin
   sWhere := ' 0=0 ';
   RetSelHodka := SelectForReport;
   if RetSelHodka.CarNo=-1  then Exit;

   if RetSelHodka.DateBegin <> 0 then
      sWhere := sWhere + ' AND (HodkaM.DateHodka >=  ''' + DateToSQLString(RetSelHodka.DateBegin)+
      ''') AND (HodkaM.DateHodka <= ''' + DateToSQLString(RetSelHodka.DateEnd)+''')';

   if RetSelHodka.CarNo <> 0 then
      sWhere := sWhere + ' AND (HodkaM.CarNo = '+ IntToStr( RetSelHodka.CarNo)+')';

   if RetSelHodka.DriverNo <> 0 then
      sWhere := sWhere + ' AND (HodkaM.DriverNo = '+ IntToStr( RetSelHodka.DriverNo)+')';

   if RetSelHodka.ExpeditorNo <> 0 then
      sWhere := sWhere + ' AND (HodkaM.ExpeditorNo = '+ IntToStr( RetSelHodka.ExpeditorNo)+')';

   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
   begin
     spReportNaklRinHodka.ParamByName('@Where').AsString :=sWhere;
     spReportNaklRinHodka.ParamByName('@Mode').AsSmallInt := 2;
     spReportNaklRinHodka.Open;
     CreateAndShowExcel('Торговые точки в ходках', '1',spReportNaklRinHodka);
   end;    // with
   finally
     fmOtchet4.spReportNaklRinHodka.Close;
     fmOtchet4.Free;
   end;
end;

procedure ReportForSalary(Mode:integer);
var PeriodDate : TPeriodDate;
begin
   PeriodDate := ZapDate(4);
   if PeriodDate[1] = 0 then Exit;

   fmOtchet4:= TfmOtchet4.Create(Application);
   try
   with fmOtchet4 do
   begin
     spSalarySotrud.ParamByName('@DateBegin').AsDate :=PeriodDate[1];
     spSalarySotrud.ParamByName('@DateEnd').AsDate   :=PeriodDate[2];
     spSalarySotrud.ParamByName('@Mode').AsSmallInt := Mode;
     spSalarySotrud.Open;
     CreateAndShowExcel('Торговые точки в ходках', '1',spSalarySotrud);
   end;    // with
   finally
     fmOtchet4.spSalarySotrud.Close;
     fmOtchet4.Free;
   end;
end;


end.
