unit otchet1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, frxClass, frxDBSet, DBTables, RxQuery, StdCtrls, frxDMPExport,
  frxExportPDF, frxExportRTF, frxExportHTML, frxExportXLS, frxExportXML, frxXML;

type
  TfmOtchet1 = class(TForm)
    GroupBox1: TGroupBox;
    quDriversSalary: TRxQuery;
    frxDBDataset1: TfrxDBDataset;
    dsDriversSalary: TDataSource;
    quDriversSalarySalaryDriver: TBCDField;
    quDriversSalaryDateHodka: TDateTimeField;
    quDriversSalaryHodkaNo: TIntegerField;
    quDriversSalaryTipNo: TSmallintField;
    quDriversSalaryTipHodka: TStringField;
    quDriversSalaryDriverName: TStringField;
    quDriversSalaryDistanceKM: TBCDField;
    quDriversSalaryCostHodka: TBCDField;
    quDriversSalaryCarName: TStringField;
    GroupBox2: TGroupBox;
    quSalarySUM: TRxQuery;
    dsSalarySUM: TDataSource;
    frxDBDataset2: TfrxDBDataset;
    quSalarySUMSumSalary: TBCDField;
    quSalarySUMCountCityHodka: TIntegerField;
    quSalarySUMDriverName: TStringField;
    quSalarySUMSumDistance: TBCDField;
    quSalarySUMSumCostHodka: TBCDField;
    quDriversSalaryExpeditorName: TStringField;
    quDriversSalaryNom: TIntegerField;
    GroupBox3: TGroupBox;
    quCostHodkaSum: TRxQuery;
    dsCostHodkaSum: TDataSource;
    frxDBDataset3: TfrxDBDataset;
    quCostHodkaSumSumSalary: TBCDField;
    quCostHodkaSumCountCityHodka: TIntegerField;
    quCostHodkaSumCarName: TStringField;
    quCostHodkaSumSumDistance: TBCDField;
    quCostHodkaSumSumCostHodka: TBCDField;
    frxDotMatrixExport1: TfrxDotMatrixExport;
    quDriversSalarySumma: TBCDField;
    quCostHodkaSumOur: TBooleanField;
    quCostHodkaSumSumHodka: TBCDField;
    frxReport3: TfrxReport;
    GroupBox4: TGroupBox;
    spCalcCostHodkaForPoints: TStoredProc;
    spCalcCostHodkaForPointsPointName: TStringField;
    spCalcCostHodkaForPointsDateHodka: TDateTimeField;
    spCalcCostHodkaForPointsCarName: TStringField;
    spCalcCostHodkaForPointsNom: TIntegerField;
    spCalcCostHodkaForPointsExpeditorName: TStringField;
    spCalcCostHodkaForPointsDriverName: TStringField;
    spCalcCostHodkaForPointsHodkaNo: TIntegerField;
    spCalcCostHodkaForPointsPointNo: TSmallintField;
    spCalcCostHodkaForPointsCostForPoint: TBCDField;
    frxDBCalcCostHodkaForPoints: TfrxDBDataset;
    quDriversSalarySalaryExpeditor: TBCDField;
    spCalcCostHodkaForPointsPartForPoint: TBCDField;
    spCalcCostHodkaForPointsCostHodka: TBCDField;
    spCalcCostHodkaForPointsTipNo: TSmallintField;
    spCalcCostHodkaForPointsSumma: TBCDField;
    spCalcCostHodkaForPointsCityHodkaForPoint: TBCDField;
    spCalcCostHodkaForPointsKMForPoint: TBCDField;
    frxReportCalcCostHodkaForPoints: TfrxReport;
    GroupBox5: TGroupBox;
    spCalcCostHodkaForNaklPoints: TStoredProc;
    frxDBCalcCostHodkaForNaklPoints: TfrxDBDataset;
    quDriversSalaryCostExpedition: TBCDField;
    spCalcCostHodkaForNaklPointsPointNo: TSmallintField;
    spCalcCostHodkaForNaklPointsPointName: TStringField;
    spCalcCostHodkaForNaklPointsCarName: TStringField;
    spCalcCostHodkaForNaklPointsTipNo: TSmallintField;
    spCalcCostHodkaForNaklPointsPrice: TBCDField;
    spCalcCostHodkaForNaklPointsSumma: TBCDField;
    spCalcCostHodkaForNaklPointsNameTipHodka: TStringField;
    spCalcCostHodkaForNaklPointsCost: TBCDField;
    spCalcCostHodkaForNaklPointsCityHodkaForPoint: TBCDField;
    spCalcCostHodkaForNaklPointsKMForPoint: TBCDField;
    spCalcCostHodkaForNaklPointsKM: TBCDField;
    frxReportCalcCostHodkaForNaklPoints: TfrxReport;
    frxReport1: TfrxReport;
    GroupBox6: TGroupBox;
    spReportRoutePlanFact: TStoredProc;
    frxDBRoutePlanFact: TfrxDBDataset;
    GroupBox7: TGroupBox;
    spNotLinkPoint: TStoredProc;
    spNotLinkPointTradePointNo: TIntegerField;
    spNotLinkPointTradePointName: TStringField;
    spNotLinkPointPostName: TStringField;
    spNotLinkPointAddress: TStringField;
    frxDBNotLinkPoint: TfrxDBDataset;
    frxReportNotLinkPoint: TfrxReport;
    frxReportRoutePlanFact: TfrxReport;
    quSalarySUMCountPaymentDistanceHodka: TIntegerField;
    quSalarySUMCountPaymentTimeHodka: TIntegerField;
    frxReport2: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReportCalcCostHodkaForPointsGetValue(
      const VarName: String; var Value: Variant);
    procedure frxReportRoutePlanFactGetValue(const VarName: String;
      var Value: Variant);
    procedure frxReportNotLinkPointGetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    { Public declarations }
    RepTitle:string;
    KR, SumHodka, SumCostHodka : Double;
  end;

var
  fmOtchet1: TfmOtchet1;
procedure DriversSalary;
procedure DriversSalarySum;
procedure ExpeditorsSalary;
procedure CostHodka;
procedure CostHodkaSUM;
procedure CalcCostHodkaForPoints;
procedure CalcCostHodkaForNaklPoints;
procedure RoutePlanFact(Mode: byte);
procedure NotLinkPoint;
implementation

uses GetDate0;

{$R *.DFM}
procedure CalcCostHodkaForNaklPoints;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 fmOtchet1:= TfmOtchet1.Create(Application);
 try
 with fmOtchet1 do
   begin
    spCalcCostHodkaForNaklPoints.close;
    spCalcCostHodkaForNaklPoints.ParamByName('@DateBegin').AsDate := Period[1];
    spCalcCostHodkaForNaklPoints.ParamByName('@DateEnd').AsDate := Period[2];
    spCalcCostHodkaForNaklPoints.ParamByName('@Order').AsString := 'Points.PointName, Cars.CarName';
    spCalcCostHodkaForNaklPoints.Open;
    ChDir(ExtractFilePath(ParamStr(0)));
    RepTitle:='Ведомость расчетов с заказчиками для накладных за период с '+ DateToStr(Period[1]) +' по '+ DateToStr(Period[2]) + ' г. ';
    if Period[2] = Period[1] then RepTitle:='Ведомость расчетов с заказчиками накладных за '+ DateToStr(Period[1]) + ' г. ';
    frxReportCalcCostHodkaForNaklPoints.LoadFromFile('CalcCostHodkaForPoints1.fr3');
    frxReportCalcCostHodkaForNaklPoints.ShowReport;
   end;
 finally
 fmOtchet1.spCalcCostHodkaForNaklPoints.close;
 fmOtchet1.Free;
 end;
end;

procedure CalcCostHodkaForPoints;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 fmOtchet1:= TfmOtchet1.Create(Application);
 try
 with fmOtchet1 do
   begin
    spCalcCostHodkaForPoints.close;
    spCalcCostHodkaForPoints.ParamByName('@DateBegin').AsDate := Period[1];
    spCalcCostHodkaForPoints.ParamByName('@DateEnd').AsDate := Period[2];
    spCalcCostHodkaForPoints.ParamByName('@Order').AsString := 'Points.PointName, Cars.CarName';
    spCalcCostHodkaForPoints.Open;
    ChDir(ExtractFilePath(ParamStr(0)));
    RepTitle:='Ведомость расчетов с заказчиками за период с '+ DateToStr(Period[1]) +' по '+ DateToStr(Period[2]) + ' г. ';
    if Period[2] = Period[1] then RepTitle:='Ведомость расчетов с заказчиками за '+ DateToStr(Period[1]) + ' г. ';
    frxReportCalcCostHodkaForPoints.LoadFromFile('CalcCostHodkaForPoints0.fr3');
    frxReportCalcCostHodkaForPoints.ShowReport;
   end;
 finally
 fmOtchet1.spCalcCostHodkaForPoints.close;
 fmOtchet1.Free;
 end;
end;

procedure DriversSalarySum;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 fmOtchet1:= TfmOtchet1.Create(Application);
 try
 with fmOtchet1 do
   begin
    quSalarySUM.close;
    quSalarySUM.ParamByName('DateBegin').AsDate := Period[1];
    quSalarySUM.ParamByName('DateEnd').AsDate := Period[2];
    quSalarySUM.Open;
    ChDir(ExtractFilePath(ParamStr(0)));
    RepTitle:='Ведомость заработной платы водителей за период с '+ DateToStr(Period[1]) +' по '+ DateToStr(Period[2]) + ' г. ';
    frxReport2.LoadFromFile('SalaryDriver2.fr3');
    frxReport2.ShowReport;
   end;
 finally
 fmOtchet1.quSalarySUM.close;
 fmOtchet1.Free;
 end;
end;
procedure DriversSalary;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 fmOtchet1:= TfmOtchet1.Create(Application);
 try
 with fmOtchet1 do
   begin
    quDriversSalary.close;
    quDriversSalary.MacroByName('_order').asString :=
    'Cars.Our DESC, Drivers.DriverName, HodkaM.DateHodka, HodkaM.HodkaNo';
    quDriversSalary.ParamByName('DateBegin').AsDate := Period[1];
    quDriversSalary.ParamByName('DateEnd').AsDate := Period[2];
    quDriversSalary.Open;
    ChDir(ExtractFilePath(ParamStr(0)));
    if Period[1] = Period[2] then
        begin
          RepTitle:='Заработная плата водителей за '+ DateToStr(Period[1]) + ' г. ';
          frxReport1.LoadFromFile('SalaryDriver0.fr3');
        end
        else
        begin
          RepTitle:= 'Заработная плата водителей за период с '+ DateToStr(Period[1]) +' по '+ DateToStr(Period[2]) + ' г. ';
          frxReport1.LoadFromFile('SalaryDriver1.fr3');
        end;
    frxReport1.ShowReport;
   end;
 finally
 fmOtchet1.quDriversSalary.close;
 fmOtchet1.Free;
 end;
end;
procedure ExpeditorsSalary;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 fmOtchet1:= TfmOtchet1.Create(Application);
 try
 with fmOtchet1 do
   begin
    quDriversSalary.close;
    quDriversSalary.MacroByName('_order').asString :=
    ' Expeditors.ExpeditorName, HodkaM.DateHodka, HodkaM.HodkaNo ';
    quDriversSalary.ParamByName('DateBegin').AsDate := Period[1];
    quDriversSalary.ParamByName('DateEnd').AsDate := Period[2];
    quDriversSalary.Open;
    ChDir(ExtractFilePath(ParamStr(0)));
    if Period[1] = Period[2] then
        begin
          RepTitle:='Заработная плата экспедиторов за '+ DateToStr(Period[1]) + ' г. ';
          frxReport1.LoadFromFile('SalaryExpeditor0.fr3');
        end
        else
        begin
          RepTitle:= 'Заработная плата экспедиторов за период с '+ DateToStr(Period[1]) +' по '+ DateToStr(Period[2]) + ' г. ';
          frxReport1.LoadFromFile('SalaryExpeditor1.fr3');
        end;
    frxReport1.ShowReport;
   end;
 finally
 fmOtchet1.quDriversSalary.close;
 fmOtchet1.Free;
 end;
end;

procedure TfmOtchet1.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
  if ParName = 'RepTitle' then ParValue := RepTitle;
  if ParName = 'KR' then ParValue := KR;
  if ParName = 'SumHodka' then ParValue := SumHodka;
  if ParName = 'SumCostHodka' then ParValue := SumCostHodka;
end;
procedure CostHodka;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 fmOtchet1:= TfmOtchet1.Create(Application);
 try
 with fmOtchet1 do
   begin
    quDriversSalary.close;
    quDriversSalary.MacroByName('_order').asString :=
    'Cars.Our DESC, Cars.CarName, HodkaM.DateHodka, HodkaM.HodkaNo, Expeditors.ExpeditorName';
    quDriversSalary.ParamByName('DateBegin').AsDate := Period[1];
    quDriversSalary.ParamByName('DateEnd').AsDate := Period[2];
    quDriversSalary.Open;
    ChDir(ExtractFilePath(ParamStr(0)));
    RepTitle:='Стоимость перезозки грузов по автомобилям за ';
    frxReport1.LoadFromFile('CostHodka0.fr3');
    if Period[1] = Period[2] then
       RepTitle:=RepTitle + DateToStr(Period[1]) + ' г. '
    else
       RepTitle:= RepTitle + ' за период с '+ DateToStr(Period[1]) +' по '+ DateToStr(Period[2]) + ' г. ';
    frxReport1.ShowReport;
   end;
 finally
 fmOtchet1.quDriversSalary.close;
 fmOtchet1.Free;
 end;
end;
procedure CostHodkaSUM;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 fmOtchet1:= TfmOtchet1.Create(Application);
 try
 with fmOtchet1 do
   begin
    quCostHodkaSUM.close;
    quCostHodkaSUM.ParamByName('DateBegin').AsDate := Period[1];
    quCostHodkaSUM.ParamByName('DateEnd').AsDate := Period[2];
    quCostHodkaSUM.Open;
    KR := 0;
    SumHodka:= 0;
    SumCostHodka:= 0;
    While not quCostHodkaSUM.Eof do
      begin
        SumHodka:= SumHodka + quCostHodkaSumSumHodka.AsFloat;
        SumCostHodka:= SumCostHodka + quCostHodkaSumSumCostHodka.AsFloat;
        quCostHodkaSUM.Next;
      end;
    if  SumCostHodka <> 0 then KR :=  100*SumCostHodka/SumHodka;
    quCostHodkaSUM.First;
    ChDir(ExtractFilePath(ParamStr(0)));
    if Period[1] = Period[2] then
        begin
          RepTitle:='Ведомость перезозки грузов по автомобилям за '+ DateToStr(Period[1]) + ' г. ';
          frxReport3.LoadFromFile('CostHodka1.fr3');
        end
        else
        begin
          RepTitle:= 'Ведомость перезозки грузов по автомобилям за период с '+ DateToStr(Period[1]) +' по '+ DateToStr(Period[2]) + ' г. ';
          frxReport3.LoadFromFile('CostHodka1.fr3');
        end;
    frxReport3.ShowReport;
   end;
 finally
 fmOtchet1.quCostHodkaSUM.close;
 fmOtchet1.Free;
 end;
end;

procedure TfmOtchet1.frxReportCalcCostHodkaForPointsGetValue(
  const VarName: String; var Value: Variant);
begin
  if VarName = 'RepTitle' then Value := RepTitle;
end;

procedure RoutePlanFact(Mode: byte);
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 fmOtchet1:= TfmOtchet1.Create(Application);
 try
 with fmOtchet1 do
   begin
    spReportRoutePlanFact.Close;
    spReportRoutePlanFact.ParamByName('@DateBegin').AsDateTime:= Period[1];
    spReportRoutePlanFact.ParamByName('@DateEnd').AsDateTime:= Period[2];
    spReportRoutePlanFact.ParamByName('@Mode').AsInteger := Mode;
    spReportRoutePlanFact.Open;
    ChDir(ExtractFilePath(ParamStr(0)));
    RepTitle:= 'Отчет по маршрутам план/факт с '+ DateToStr(Period[1]) +' по '+ DateToStr(Period[2]) + ' г. ';
    case Mode of
     1: frxReportRoutePlanFact.LoadFromFile('ReportRoutePlanFact0.fr3');
     2: frxReportRoutePlanFact.LoadFromFile('ReportRoutePlanFactDetail0.fr3') ;
     3: frxReportRoutePlanFact.LoadFromFile('ReportRoutePlanFact1.fr3') ;
     4: frxReportRoutePlanFact.LoadFromFile('ReportRoutePlanFactDetail1.fr3') ;
    end;

   { if Mode =1 then
     frxReportRoutePlanFact.LoadFromFile('ReportRoutePlanFact0.fr3')
    else
     frxReportRoutePlanFact.LoadFromFile('ReportRoutePlanFactDetail0.fr3') ; }

    frxReportRoutePlanFact.ShowReport;
   end;
 finally
  fmOtchet1.spReportRoutePlanFact.Close;
  fmOtchet1.Free;
 end;
end;


procedure TfmOtchet1.frxReportRoutePlanFactGetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName = 'RepTitle' then Value := RepTitle;
end;

procedure NotLinkPoint;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 fmOtchet1:= TfmOtchet1.Create(Application);
 try
 with fmOtchet1 do
   begin
    spNotLinkPoint.Close;
    spNotLinkPoint.ParamByName('@DateBegin').AsDateTime:= Period[1];
    spNotLinkPoint.ParamByName('@DateEnd').AsDateTime:= Period[2];
    spNotLinkPoint.Open;
    ChDir(ExtractFilePath(ParamStr(0)));
    RepTitle:= 'Непривязанные к базовым маршрутам точки за период ходок с '+ DateToStr(Period[1]) +' по '+ DateToStr(Period[2]) + ' г. ';
    frxReportNotLinkPoint.LoadFromFile('NotLinkPoint0.fr3') ;
    frxReportNotLinkPoint.ShowReport;
   end;
 finally
  fmOtchet1.spNotLinkPoint.Close;
  fmOtchet1.Free;
 end;
end;


procedure TfmOtchet1.frxReportNotLinkPointGetValue(const VarName: String;
  var Value: Variant);
begin
  if VarName = 'RepTitle' then Value := RepTitle;
end;

end.
