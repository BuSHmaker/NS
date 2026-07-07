unit TPPlan;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frxClass, frxDBSet, DB, DBTables, StdCtrls, ExtCtrls, ADODB;

type
  TfmTPPlan = class(TForm)
    GroupBox1: TGroupBox;
    spTPPlanCompany: TStoredProc;
    spTPPlanCompanyCompanyName: TStringField;
    spTPPlanCompanySummaPlan: TBCDField;
    spTPPlanCompanyKolPlan: TBCDField;
    spTPPlanCompanyKolPosPlan: TIntegerField;
    spTPPlanCompanyKolTradePointPlan: TIntegerField;
    spTPPlanCompanySummaRas: TBCDField;
    spTPPlanCompanyKolRas: TBCDField;
    spTPPlanCompanyKolPosRas: TIntegerField;
    spTPPlanCompanyKolTradePointRas: TIntegerField;
    spTPPlanCompanyPercentSumma: TBCDField;
    spTPPlanCompanyPercentPos: TBCDField;
    spTPPlanCompanyPercentTradePoint: TBCDField;
    dsTPPlanCompany: TDataSource;
    frxDBTPPlanCompany: TfrxDBDataset;
    GroupBox2: TGroupBox;
    spTPPlanCompanyEmployee: TStoredProc;
    StringField1: TStringField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    BCDField3: TBCDField;
    BCDField4: TBCDField;
    IntegerField3: TIntegerField;
    IntegerField4: TIntegerField;
    BCDField5: TBCDField;
    BCDField6: TBCDField;
    BCDField7: TBCDField;
    dsTPPlanCompanyEmployee: TDataSource;
    frxDBTPPlanCompanyEmployee: TfrxDBDataset;
    spTPPlanCompanyEmployeeEmployeeNo: TIntegerField;
    spTPPlanCompanyEmployeeFIO: TStringField;
    GroupBox3: TGroupBox;
    spTPPlanEmployeeShort: TStoredProc;
    BCDField8: TBCDField;
    BCDField9: TBCDField;
    IntegerField6: TIntegerField;
    BCDField10: TBCDField;
    BCDField11: TBCDField;
    IntegerField8: TIntegerField;
    BCDField12: TBCDField;
    BCDField14: TBCDField;
    IntegerField9: TIntegerField;
    StringField3: TStringField;
    dsTPPlanEmployeeShort: TDataSource;
    frxDBTPPlanEmployeeShort: TfrxDBDataset;
    spTPPlanEmployeeShortNameTovar: TStringField;
    GroupBox4: TGroupBox;
    spTPPlanEmployeeLong: TStoredProc;
    BCDField13: TBCDField;
    BCDField15: TBCDField;
    BCDField16: TBCDField;
    BCDField17: TBCDField;
    BCDField18: TBCDField;
    IntegerField10: TIntegerField;
    StringField2: TStringField;
    StringField4: TStringField;
    dsTPPlanEmployeeLong: TDataSource;
    frxDBTPPlanEmployeeLong: TfrxDBDataset;
    spTPPlanEmployeeLongTradePoint: TStringField;
    GroupBox5: TGroupBox;
    GroupBox6: TGroupBox;
    spTPPlanTradePoint: TStoredProc;
    dsTPPlanTradePoint: TDataSource;
    frxDBTPPlanTradePoint: TfrxDBDataset;
    spTPPlanTradePointNameTovar: TStringField;
    spTPPlanTradePointTradePoint: TStringField;
    spTPPlanTradePointSummaPlan: TBCDField;
    spTPPlanTradePointKolPlan: TBCDField;
    spTPPlanTradePointSummaRas: TBCDField;
    spTPPlanTradePointKolRas: TBCDField;
    spTPPlanTradePointPercentSumma: TBCDField;
    spTPPlanTradePointPercentKol: TBCDField;
    spTPPlanTradePointKolPosTovar: TIntegerField;
    frxDBTPPlanTovar: TfrxDBDataset;
    spTPPlanTovar: TStoredProc;
    dsTPPlanTovar: TDataSource;
    spTPPlanTovarNameTovar: TStringField;
    spTPPlanTovarTradePoint: TStringField;
    spTPPlanTovarSummaPlan: TBCDField;
    spTPPlanTovarKolPlan: TBCDField;
    spTPPlanTovarSummaRas: TBCDField;
    spTPPlanTovarKolRas: TBCDField;
    spTPPlanTovarPercentSumma: TBCDField;
    spTPPlanTovarPercentKol: TBCDField;
    spTPPlanTovarKolTradePoint: TIntegerField;
    spTPPlanEmployeeLongPercentKol: TBCDField;
    frxTPPlan: TfrxReport;
    procedure frxTPPlanGetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
      RepMonth, RepYear,
    RepTitle,NamePoints:string;
    { Public declarations }
  end;

var
  fmTPPlan: TfmTPPlan;
  procedure TPPlanCompany;
  procedure TPPlanCompanyEmployee;
  procedure TPPlanEmployeeShort;
  procedure TPPlanEmployeeLong;
  procedure TPPlanTovar;
  procedure TPPlanTradePoint;
implementation
  uses data0,GetMonth,SelectPoints0,SelectVidNakl0, GroupEmployee_boss,Employee_boss,Tovar0,TradePoint_boss,SelectItem0;
{$R *.dfm}
procedure TPPlanCompany;
var
 MonthDate : TMonthDate;
 Points,VidNakls:string;
begin


 MonthDate :=GetMonthYear;
 if MonthDate.MonthNo=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 VidNakls:=SelectVidNakl(2);
 if VidNakls='' then exit;


 Screen.Cursor:=crHourGlass;

  fmTPPlan := TfmTPPlan.Create(Application);
 try
  with fmTPPlan do
   begin
    RepMonth :=MonthDate.MonthName;
    RepYear:=IntToStr(MonthDate.YearNo);
    NamePoints :=  dmDataModule.GetNamePoints(Points);
    RepTitle := 'План-фактный анализ по брендам за '+ RepMonth + ' '+RepYear +' года ' +'('+NamePoints+')';
    spTPPlanCompany.ParamByName('@Points').AsString:=Points;
    spTPPlanCompany.ParamByName('@Vidnakl').AsString:=Vidnakls;
    spTPPlanCompany.ParamByName('@MonthNo').AsInteger:=MonthDate.MonthNo;
    spTPPlanCompany.ParamByName('@YearNo').AsInteger:=MonthDate.YearNo;
    spTPPlanCompany.Open;
    frxTPPlan.LoadFromFile(ExtractFilePath(Application.ExeName)+'ptplancompany.fr3');
    Screen.Cursor:=crDefault;
    if not spTPPlanCompany.IsEmpty then frxTPPlan.ShowReport
    else Application.MessageBox('По этому запросу нет данных','Внимание!',MB_OK);
   end;
 finally
 Screen.Cursor:=crDefault;
 fmTPPlan.spTPPlanCompany.Close;
 fmTPPlan.Free;
 end;
end;

procedure TPPlanCompanyEmployee;
var
 MonthDate : TMonthDate;
 Points,VidNakls, GroupsEmployee, Employees,StrFilterEmployees :string;
begin


 MonthDate :=GetMonthYear;
 if MonthDate.MonthNo=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 VidNakls:=SelectVidNakl(2);
 if VidNakls='' then exit;

 GroupsEmployee := SelectGroupsEmployee;
 if GroupsEmployee='' then exit;

 StrFilterEmployees := ' GroupEmployeeNo in '+ GroupsEmployee ;
 Employees :=SelectEmployees(StrFilterEmployees) ;
 if Employees='' then exit;

 Screen.Cursor:=crHourGlass;

  fmTPPlan := TfmTPPlan.Create(Application);
 try
  with fmTPPlan do
   begin
    RepMonth :=MonthDate.MonthName;
    RepYear:=IntToStr(MonthDate.YearNo);
    NamePoints :=  dmDataModule.GetNamePoints(Points);
    RepTitle := 'План-фактный анализ по брендам в разрезе сотрудников за '+ RepMonth + ' '+RepYear +' года ' +'('+NamePoints+')';
    spTPPlanCompanyEmployee.ParamByName('@Points').AsString:=Points;
    spTPPlanCompanyEmployee.ParamByName('@Vidnakl').AsString:=Vidnakls;
    spTPPlanCompanyEmployee.ParamByName('@GroupEmployees').AsString:=GroupsEmployee;
    spTPPlanCompanyEmployee.ParamByName('@Employees').AsString:=Employees;
    spTPPlanCompanyEmployee.ParamByName('@MonthNo').AsInteger:=MonthDate.MonthNo;
    spTPPlanCompanyEmployee.ParamByName('@YearNo').AsInteger:=MonthDate.YearNo;
    spTPPlanCompanyEmployee.Open;
    frxTPPlan.LoadFromFile(ExtractFilePath(Application.ExeName)+'ptplancompanyemployee.fr3');
    Screen.Cursor:=crDefault;
    if not spTPPlanCompanyEmployee.IsEmpty then frxTPPlan.ShowReport
    else Application.MessageBox('По этому запросу нет данных','Внимание!',MB_OK);
   end;
 finally
 Screen.Cursor:=crDefault;
 fmTPPlan.spTPPlanCompanyEmployee.Close;
 fmTPPlan.Free;
 end;
end;

procedure TPPlanEmployeeShort;
var
 MonthDate : TMonthDate;
 Points,VidNakls, GroupsEmployee, Employees,StrFilterEmployees :string;
begin


 MonthDate :=GetMonthYear;
 if MonthDate.MonthNo=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 VidNakls:=SelectVidNakl(2);
 if VidNakls='' then exit;

 GroupsEmployee := SelectGroupsEmployee;
 if GroupsEmployee='' then exit;

 StrFilterEmployees := ' GroupEmployeeNo in '+ GroupsEmployee ;
 Employees :=SelectEmployees(StrFilterEmployees) ;
 if Employees='' then exit;

 Screen.Cursor:=crHourGlass;
fmTPPlan := TfmTPPlan.Create(Application);
 try
  with fmTPPlan do
   begin
    RepMonth :=MonthDate.MonthName;
    RepYear:=IntToStr(MonthDate.YearNo);
    NamePoints :=  dmDataModule.GetNamePoints(Points);
    RepTitle := 'План-фактный анализ по сотрудникам свернуто за '+ RepMonth + ' '+RepYear +' года ' +'('+NamePoints+')';
    spTPPlanEmployeeShort.ParamByName('@Points').AsString:=Points;
    spTPPlanEmployeeShort.ParamByName('@Vidnakl').AsString:=Vidnakls;
    spTPPlanEmployeeShort.ParamByName('@GroupEmployees').AsString:=GroupsEmployee;
    spTPPlanEmployeeShort.ParamByName('@Employees').AsString:=Employees;
    spTPPlanEmployeeShort.ParamByName('@MonthNo').AsInteger:=MonthDate.MonthNo;
    spTPPlanEmployeeShort.ParamByName('@YearNo').AsInteger:=MonthDate.YearNo;
    spTPPlanEmployeeShort.Open;
    frxTPPlan.LoadFromFile(ExtractFilePath(Application.ExeName)+'ptplanemployeeshort.fr3');
    Screen.Cursor:=crDefault;
    if not spTPPlanEmployeeShort.IsEmpty then frxTPPlan.ShowReport
    else Application.MessageBox('По этому запросу нет данных','Внимание!',MB_OK);
   end;
 finally
 Screen.Cursor:=crDefault;
 fmTPPlan.spTPPlanEmployeeShort.Close;
 fmTPPlan.Free;
 end;

end;

procedure TPPlanEmployeeLong;
var
 MonthDate : TMonthDate;
 Points,VidNakls, GroupsEmployee, Employees,StrFilterEmployees :string;
 i: integer;
begin


 MonthDate :=GetMonthYear;
 if MonthDate.MonthNo=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 VidNakls:=SelectVidNakl(2);
 if VidNakls='' then exit;

 GroupsEmployee := SelectGroupsEmployee;
 if GroupsEmployee='' then exit;

 StrFilterEmployees := ' GroupEmployeeNo in '+ GroupsEmployee ;
 Employees :=SelectEmployees(StrFilterEmployees) ;
 if Employees='' then exit;

 i:=SelectItem('Группировка',['По товару','По торговой точке']);
 if i=-1 then exit;

 Screen.Cursor:=crHourGlass;

  fmTPPlan := TfmTPPlan.Create(Application);
 try
  with fmTPPlan do
   begin
    RepMonth :=MonthDate.MonthName;
    RepYear:=IntToStr(MonthDate.YearNo);
    NamePoints :=  dmDataModule.GetNamePoints(Points);
    RepTitle := 'План-фактный анализ по сотрудникам развернуто за '+ RepMonth + ' '+RepYear +' года ' +'('+NamePoints+')';
    spTPPlanEmployeeLong.ParamByName('@Points').AsString:=Points;
    spTPPlanEmployeeLong.ParamByName('@Vidnakl').AsString:=Vidnakls;
    spTPPlanEmployeeLong.ParamByName('@GroupEmployees').AsString:=GroupsEmployee;
    spTPPlanEmployeeLong.ParamByName('@Employees').AsString:=Employees;
    spTPPlanEmployeeLong.ParamByName('@MonthNo').AsInteger:=MonthDate.MonthNo;
    spTPPlanEmployeeLong.ParamByName('@YearNo').AsInteger:=MonthDate.YearNo;
    spTPPlanEmployeeLong.ParamByName('@Group').AsInteger:=i;
    spTPPlanEmployeeLong.Open;
    case i of
     0:    frxTPPlan.LoadFromFile(ExtractFilePath(Application.ExeName)+'ptplanemployeelong.fr3');
     1:    frxTPPlan.LoadFromFile(ExtractFilePath(Application.ExeName)+'ptplanemployeelong_2.fr3');
    end;

    Screen.Cursor:=crDefault;
    if not spTPPlanEmployeeLong.IsEmpty then frxTPPlan.ShowReport
    else Application.MessageBox('По этому запросу нет данных','Внимание!',MB_OK);
   end;
 finally
 Screen.Cursor:=crDefault;
 fmTPPlan.spTPPlanEmployeeLong.Close;
 fmTPPlan.Free;
 end;
end;

procedure TPPlanTovar;
var
 MonthDate : TMonthDate;
 Points,VidNakls, Tovars:string;
 n:integer;
begin


 MonthDate :=GetMonthYear;
 if MonthDate.MonthNo=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 VidNakls:=SelectVidNakl(2);
 if VidNakls='' then exit;

 Tovars := SelectTovar('');
 if Tovars='' then exit;
 n:= Length(Tovars);
 if n > 255 then
  begin
    Application.MessageBox('Выберите меньше товаров','Внимание!',MB_OK);
    exit;
  end;
 Screen.Cursor:=crHourGlass;

  fmTPPlan := TfmTPPlan.Create(Application);
 try
  with fmTPPlan do
   begin
    RepMonth :=MonthDate.MonthName;
    RepYear:=IntToStr(MonthDate.YearNo);
    NamePoints :=  dmDataModule.GetNamePoints(Points);
    RepTitle := 'План-фактный анализ по товарам за '+ RepMonth + ' '+RepYear +' года ' +'('+NamePoints+')';
    spTPPlanTovar.ParamByName('@Points').AsString:=Points;
    spTPPlanTovar.ParamByName('@Vidnakl').AsString:=Vidnakls;
    spTPPlanTovar.ParamByName('@Tovars').AsString:=Tovars;
    spTPPlanTovar.ParamByName('@MonthNo').AsInteger:=MonthDate.MonthNo;
    spTPPlanTovar.ParamByName('@YearNo').AsInteger:=MonthDate.YearNo;
    spTPPlanTovar.Open;
    frxTPPlan.LoadFromFile(ExtractFilePath(Application.ExeName)+'ptplantovar.fr3');
    Screen.Cursor:=crDefault;
    if not spTPPlanTovar.IsEmpty then frxTPPlan.ShowReport
    else Application.MessageBox('По этому запросу нет данных','Внимание!',MB_OK);
   end;
 finally
 Screen.Cursor:=crDefault;
 fmTPPlan.spTPPlanTovar.Close;
 fmTPPlan.Free;
 end;
end;

procedure TPPlanTradePoint;
var
 MonthDate : TMonthDate;
 Points,VidNakls, TradePoints:string;
begin


 MonthDate :=GetMonthYear;
 if MonthDate.MonthNo=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 VidNakls:=SelectVidNakl(2);
 if VidNakls='' then exit;

 TradePoints := EnterTradePoint('');
 if TradePoints='' then exit;

 if Length(TradePoints)> 255 then
  begin
    Application.MessageBox('Выберите меньше торговых точек','Внимание!',MB_OK);
    exit;
  end;
 Screen.Cursor:=crHourGlass;

  fmTPPlan := TfmTPPlan.Create(Application);
 try
  with fmTPPlan do
   begin
    RepMonth :=MonthDate.MonthName;
    RepYear:=IntToStr(MonthDate.YearNo);
    NamePoints :=  dmDataModule.GetNamePoints(Points);
    RepTitle := 'План-фактный анализ по торговым точкам за '+ RepMonth + ' '+RepYear +' года ' +'('+NamePoints+')';
    spTPPlanTradePoint.ParamByName('@Points').AsString:=Points;
    spTPPlanTradePoint.ParamByName('@Vidnakl').AsString:=Vidnakls;
    spTPPlanTradePoint.ParamByName('@TradePoints').AsString:=TradePoints;
    spTPPlanTradePoint.ParamByName('@MonthNo').AsInteger:=MonthDate.MonthNo;
    spTPPlanTradePoint.ParamByName('@YearNo').AsInteger:=MonthDate.YearNo;
    spTPPlanTradePoint.Open;
    frxTPPlan.LoadFromFile(ExtractFilePath(Application.ExeName)+'ptplantradepoint.fr3');
    Screen.Cursor:=crDefault;
    if not spTPPlanTradePoint.IsEmpty then frxTPPlan.ShowReport
    else Application.MessageBox('По этому запросу нет данных','Внимание!',MB_OK);
   end;
 finally
 Screen.Cursor:=crDefault;
 fmTPPlan.spTPPlanTradePoint.Close;
 fmTPPlan.Free;
 end;
end;
procedure TfmTPPlan.frxTPPlanGetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='RepTitle' then
  Value:=RepTitle;
end;

end.
