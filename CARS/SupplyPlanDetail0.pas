unit SupplyPlanDetail0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, StdCtrls, DBCtrls, ComCtrls, ToolWin, ActnList,
  DBTables, DB, Menus;

type
  TfmSupplyPlanDetail = class(TForm)
    ActionList1: TActionList;
    aExit: TAction;
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton6: TToolButton;
    ToolButton4: TToolButton;
    CoolBar1: TCoolBar;
    DBText2: TDBText;
    DBText3: TDBText;
    Label1: TLabel;
    DBGridEh1: TDBGridEh;
    spSupplyPlanDetail: TStoredProc;
    dsSupplyPlanDetail: TDataSource;
    uSupplyPlanDetail: TUpdateSQL;
    spSupplyPlanDetailRouteID: TIntegerField;
    spSupplyPlanDetailRouteName: TStringField;
    spSupplyPlanDetaild1: TStringField;
    spSupplyPlanDetaild2: TStringField;
    spSupplyPlanDetaild3: TStringField;
    spSupplyPlanDetaild4: TStringField;
    spSupplyPlanDetaild5: TStringField;
    spSupplyPlanDetaild6: TStringField;
    spSupplyPlanDetaild7: TStringField;
    spSupplyPlanDetaild8: TStringField;
    spSupplyPlanDetaild9: TStringField;
    spSupplyPlanDetaild10: TStringField;
    spSupplyPlanDetaild11: TStringField;
    spSupplyPlanDetaild12: TStringField;
    spSupplyPlanDetaild13: TStringField;
    spSupplyPlanDetaild14: TStringField;
    spSupplyPlanDetaild15: TStringField;
    spSupplyPlanDetaild16: TStringField;
    spSupplyPlanDetaild17: TStringField;
    spSupplyPlanDetaild18: TStringField;
    spSupplyPlanDetaild19: TStringField;
    spSupplyPlanDetaild20: TStringField;
    spSupplyPlanDetaild21: TStringField;
    spSupplyPlanDetaild22: TStringField;
    spSupplyPlanDetaild23: TStringField;
    spSupplyPlanDetaild24: TStringField;
    spSupplyPlanDetaild25: TStringField;
    spSupplyPlanDetaild26: TStringField;
    spSupplyPlanDetaild27: TStringField;
    spSupplyPlanDetaild28: TStringField;
    spSupplyPlanDetaild29: TStringField;
    spSupplyPlanDetaild30: TStringField;
    spSupplyPlanDetaild31: TStringField;
    spFillSupplyPlanDetail: TStoredProc;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    StringField10: TStringField;
    StringField11: TStringField;
    StringField12: TStringField;
    StringField13: TStringField;
    StringField14: TStringField;
    StringField15: TStringField;
    StringField16: TStringField;
    StringField17: TStringField;
    StringField18: TStringField;
    StringField19: TStringField;
    StringField20: TStringField;
    StringField21: TStringField;
    StringField22: TStringField;
    StringField23: TStringField;
    StringField24: TStringField;
    StringField25: TStringField;
    StringField26: TStringField;
    StringField27: TStringField;
    StringField28: TStringField;
    StringField29: TStringField;
    StringField30: TStringField;
    StringField31: TStringField;
    StringField32: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    aAddRoute: TAction;
    aRefresh: TAction;
    N2: TMenuItem;
    aDel: TAction;
    quWork: TQuery;
    aFullRefreshRoute: TAction;
    N3: TMenuItem;
    aDelDay: TAction;
    N4: TMenuItem;
    alRefreshRoute: TAction;
    N5: TMenuItem;
    aReculc: TAction;
    aExcel: TAction;
    ToolButton3: TToolButton;
    aCalcWeight: TAction;
    spCalcWeight: TStoredProc;
    IntegerField2: TIntegerField;
    StringField33: TStringField;
    StringField34: TStringField;
    StringField35: TStringField;
    StringField36: TStringField;
    StringField37: TStringField;
    StringField38: TStringField;
    StringField39: TStringField;
    StringField40: TStringField;
    StringField41: TStringField;
    StringField42: TStringField;
    StringField43: TStringField;
    StringField44: TStringField;
    StringField45: TStringField;
    StringField46: TStringField;
    StringField47: TStringField;
    StringField48: TStringField;
    StringField49: TStringField;
    StringField50: TStringField;
    StringField51: TStringField;
    StringField52: TStringField;
    StringField53: TStringField;
    StringField54: TStringField;
    StringField55: TStringField;
    StringField56: TStringField;
    StringField57: TStringField;
    StringField58: TStringField;
    StringField59: TStringField;
    StringField60: TStringField;
    StringField61: TStringField;
    StringField62: TStringField;
    StringField63: TStringField;
    StringField64: TStringField;
    procedure aExitExecute(Sender: TObject);
    procedure DBGridEh1EditButtonClick(Sender: TObject);
    procedure aAddRouteExecute(Sender: TObject);
    procedure aRefreshExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure aFullRefreshRouteExecute(Sender: TObject);
    procedure aDelDayExecute(Sender: TObject);
    procedure aDelUpdate(Sender: TObject);
    procedure alRefreshRouteExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure aReculcExecute(Sender: TObject);
    procedure aExcelExecute(Sender: TObject);
    procedure aCalcWeightExecute(Sender: TObject);

  private
   PlanNo: integer;
    { Private declarations }
  public
   DaysInMonth: integer;
   EnablePeriod: boolean; 
    { Public declarations }
  end;

var
  fmSupplyPlanDetail: TfmSupplyPlanDetail;
  procedure SupplyPlanDetail(SupplyPlanNo:integer);

implementation
uses Data0,SupplyPlan0,DateUtils,EditRoute0,uBasicRoutes,iUtils;
{$R *.dfm}

procedure SupplyPlanDetail(SupplyPlanNo:integer);
var i, SunDay : Word;
begin
 fmSupplyPlanDetail:=TfmSupplyPlanDetail.Create(Application);
 with fmSupplyPlanDetail do
  begin
   try
   PlanNo:= SupplyPlanNo;
   spSupplyPlanDetail.Close;
   spSupplyPlanDetail.ParamByName('@SupplyPlanNo').AsInteger:=PlanNo;
   spSupplyPlanDetail.Open;

   DaysInMonth := DaysInAMonth(fmSupplyPlan.quSupplyPlanYearNo.AsInteger, fmSupplyPlan.quSupplyPlanMonthNo.AsInteger);
   for i := DaysInMonth +1 to DBGridEh1.Columns.Count-1 do DBGridEh1.Columns[i].Visible := False;
   SunDay := DayOfTheMonth(EncodeDateMonthWeek(fmSupplyPlan.quSupplyPlanYearNo.AsInteger, fmSupplyPlan.quSupplyPlanMonthNo.AsInteger, 1,7));
   if SunDay > 7 then Sunday := Sunday - 7;
   while SunDay < DBGridEh1.Columns.Count do begin  DBGridEh1.Columns[SunDay].Color := clSkyBlue; SunDay:=Sunday+7; end;

   ShowModal;
   finally
   spSupplyPlanDetail.Close;
   fmSupplyPlanDetail.Free;
   end;
  end;
end;

procedure TfmSupplyPlanDetail.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmSupplyPlanDetail.DBGridEh1EditButtonClick(Sender: TObject);
var Rec: string;
begin
 Rec:=spSupplyPlanDetail.Bookmark;
 EditRoute(PlanNo, spSupplyPlanDetailRouteID.AsInteger,DBGridEh1.SelectedIndex);
 aRefresh.Execute;
 spSupplyPlanDetail.Bookmark:=Rec;
end;

procedure TfmSupplyPlanDetail.aAddRouteExecute(Sender: TObject);
var ListTradePoint : TList;
    Route : TRoute;
    i:integer;
begin
 try
 ListTradePoint:= BasicRouteAdd(PlanNo);
 for i:=0 to ListTradePoint.Count-1 do
  begin
   Route := ListTradePoint[i];
   spFillSupplyPlanDetail.Close;
   spFillSupplyPlanDetail.ParamByName('@SupplyPlanNo').AsInteger:=PlanNo;
   spFillSupplyPlanDetail.ParamByName('@RouteId').AsInteger:=Route.RouteId;
   spFillSupplyPlanDetail.ParamByName('@Mode').AsInteger:=2;
   spFillSupplyPlanDetail.ExecProc;

  end;
 finally
 aRefresh.Execute;
 end;
end;

procedure TfmSupplyPlanDetail.aRefreshExecute(Sender: TObject);
begin
   spSupplyPlanDetail.Close;
   spSupplyPlanDetail.ParamByName('@SupplyPlanNo').AsInteger:=PlanNo;
   spSupplyPlanDetail.Open;
end;

procedure TfmSupplyPlanDetail.aDelExecute(Sender: TObject);
begin
 try
 if Application.MessageBox('Удалить текущий маршрут. Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
  begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('DELETE SupplyPlanDetail WHERE RouteId=:RouteId and SupplyPlanNo=:SupplyPlanNo');
   quWork.ParamByName('RouteId').AsInteger:= spSupplyPlanDetailRouteID.AsInteger;
   quWork.ParamByName('SupplyPlanNo').AsInteger:= PlanNo;
   quWork.ExecSQL;
   aRefresh.Execute;
  end;
 finally
 end;
end;

procedure TfmSupplyPlanDetail.aFullRefreshRouteExecute(Sender: TObject);
var  Rec:string;
begin
 try
 if Application.MessageBox('Обновить текущий маршрут. Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
  begin
   Rec:=spSupplyPlanDetail.Bookmark;
   spFillSupplyPlanDetail.Close;
   spFillSupplyPlanDetail.ParamByName('@SupplyPlanNo').AsInteger:=PlanNo;
   spFillSupplyPlanDetail.ParamByName('@RouteId').AsInteger:= spSupplyPlanDetailRouteID.AsInteger ;
   spFillSupplyPlanDetail.ParamByName('@Mode').AsInteger:=2;
   spFillSupplyPlanDetail.ExecProc;
   aRefresh.Execute;
   spSupplyPlanDetail.Bookmark:=Rec;
  end;
 finally
 end;
end;

procedure TfmSupplyPlanDetail.aDelDayExecute(Sender: TObject);
var  Rec:string;
begin
 try
 if DBGridEh1.SelectedIndex <>0 then
  if Application.MessageBox('Удалить текущий день. Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
   begin
    Rec:=spSupplyPlanDetail.Bookmark;
    quWork.Close;
    quWork.SQL.Clear;
    quWork.SQL.Add('DELETE SupplyPlanDetail WHERE RouteId=:RouteId and SupplyPlanNo=:SupplyPlanNo and PlanDayNo=:DayNo');
    quWork.ParamByName('RouteId').AsInteger:= spSupplyPlanDetailRouteID.AsInteger;
    quWork.ParamByName('SupplyPlanNo').AsInteger:= PlanNo;
    quWork.ParamByName('DayNo').AsInteger:= DBGridEh1.SelectedIndex;
    quWork.ExecSQL;
    aRefresh.Execute;
    spSupplyPlanDetail.Bookmark:=Rec;
   end;
 finally
 end;

end;

procedure TfmSupplyPlanDetail.aDelUpdate(Sender: TObject);
begin
 aDel.Enabled:= (spSupplyPlanDetail.RecordCount > 0) and EnablePeriod and Data0.EnableChangeRoute;
 aDelDay.Enabled:= (spSupplyPlanDetail.RecordCount > 0) and EnablePeriod and Data0.EnableChangeRoute;
 aAddRoute.Enabled:= EnablePeriod and Data0.EnableChangeRoute;
 aFullRefreshRoute.Enabled:=EnablePeriod and Data0.EnableChangeRoute;
 alRefreshRoute.Enabled:= EnablePeriod and Data0.EnableChangeRoute;
 aReculc.Enabled:=EnablePeriod and Data0.EnableChangeRoute;
end;


procedure TfmSupplyPlanDetail.alRefreshRouteExecute(Sender: TObject);
var Rec:string;
begin
 try
 if Application.MessageBox('Добавить новые данные в текущий маршрут ? ','Удаление',MB_YESNO)=ID_YES then
  begin
   Rec:=spSupplyPlanDetail.Bookmark;
   spFillSupplyPlanDetail.Close;
   spFillSupplyPlanDetail.ParamByName('@SupplyPlanNo').AsInteger:=PlanNo;
   spFillSupplyPlanDetail.ParamByName('@RouteId').AsInteger:= spSupplyPlanDetailRouteID.AsInteger ;
   spFillSupplyPlanDetail.ParamByName('@Mode').AsInteger:=3;
   spFillSupplyPlanDetail.ExecProc;
   aRefresh.Execute;
   spSupplyPlanDetail.Bookmark:=Rec;
  end;
 finally
 end;

end;

procedure TfmSupplyPlanDetail.FormCreate(Sender: TObject);
var vYear,vMonth,vDay:word;
begin
 DecodeDate(Date(),vYear,vMonth,vDay);
 EnablePeriod:= (fmSupplyPlan.quSupplyPlanDatePlan.asDateTime >= EncodeDate(vYear,vMonth,1))   ;
 //if EnablePeriod then ShowMessage('true') else ShowMessage('false');
end;

procedure TfmSupplyPlanDetail.aReculcExecute(Sender: TObject);
begin
if Application.MessageBox(PChar('Ранее введенные ранее маршруты будут удалены, Вы действительно хотите перезаполнить расписание?'),'Перезаполнение',MB_YESNO)=IDYES then
 begin
   try
   spFillSupplyPlanDetail.Close;
   spFillSupplyPlanDetail.ParamByName('@SupplyPlanNo').AsInteger:=PlanNo;
   spFillSupplyPlanDetail.ParamByName('@Mode').AsInteger:=1;
   spFillSupplyPlanDetail.ExecProc;

   spCalcWeight.Close;
   spCalcWeight.ParamByName('@SupplyPlanNo').AsInteger:=PlanNo;
   spCalcWeight.ExecProc;

   aRefresh.Execute;
   finally
   end;

 end;
end;

procedure TfmSupplyPlanDetail.aExcelExecute(Sender: TObject);
begin
 dmDataModule.SaveDialogForExcel.FileName := 'Маршруты на '+fmSupplyPlan.quSupplyPlanTPMonthName.AsString+' '+fmSupplyPlan.quSupplyPlanYearNo.AsString+'.xls';
 if dmDataModule.SaveDialogForExcel.Execute then
   CreateAndShowExcel(dmDataModule.SaveDialogForExcel.FileName,'Маршруты',spSupplyPlanDetail);
end;

procedure TfmSupplyPlanDetail.aCalcWeightExecute(Sender: TObject);
begin
 try
 if Application.MessageBox(PChar('Пересчитать плановый вес по всем точкам расписания?'),'Перезаполнение',MB_YESNO)=IDYES then
  begin
   spCalcWeight.ParamByName('@SupplyPlanNo').AsInteger:=PlanNo;
   spCalcWeight.ExecProc;
   aRefresh.Execute;
  end;
 finally
 spCalcWeight.Close;
 end;

end;

end.
