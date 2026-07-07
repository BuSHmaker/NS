unit EditRoute0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, ActnList, StdCtrls, DBCtrls, ComCtrls, ToolWin,
  DB, DBTables, RxQuery;

type
  TfmEditRoute = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    CoolBar1: TCoolBar;
    DBText3: TDBText;
    ActionList1: TActionList;
    aAdd: TAction;
    aExit: TAction;
    aDel: TAction;
    DBGridEh1: TDBGridEh;
    quEditRoute: TRxQuery;
    Label1: TLabel;
    dsEditRoute: TDataSource;
    uEditRoute: TUpdateSQL;
    quEditRouteTradePointNo: TSmallintField;
    quEditRouteTradePointName: TStringField;
    quEditRoutePlanTime: TDateTimeField;
    quEditRoutePlanWeight: TBCDField;
    quEditRouteAddress: TStringField;
    quEditRouteOrderNo: TBCDField;
    quEditRouteSupplyPlanDetailNo: TIntegerField;
    quEditRoutePlanDayNo: TSmallintField;
    quEditRouteRouteID: TIntegerField;
    quEditRouteSupplyPlanNo: TIntegerField;
    quWork: TQuery;
    aExcel: TAction;
    ToolButton2: TToolButton;
    procedure aExitExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure quEditRouteBeforeDelete(DataSet: TDataSet);
    procedure quEditRouteBeforePost(DataSet: TDataSet);
    procedure aDelExecute(Sender: TObject);
    procedure aDelUpdate(Sender: TObject);
    procedure aAddExecute(Sender: TObject);
    procedure aExcelExecute(Sender: TObject);
  private
   lRouteId,lPlanNo,lDayNo: integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditRoute: TfmEditRoute;
  procedure EditRoute(PlanNo:integer;RouteID: integer; DayNo: smallint);

implementation
uses SupplyPlanDetail0,iUtils,SelectTradePoint0,data0;
{$R *.dfm}
procedure EditRoute(PlanNo:integer; RouteID: integer; DayNo: smallint);
begin
  fmEditRoute:= TfmEditRoute.Create(Application);
  with fmEditRoute do
   begin
    try
    lRouteId:=RouteId; lPlanNo:=PlanNo; lDayNo:=DayNo;
    label1.Caption:= 'Дата: '+IntToStr(DayNo);
    quEditRoute.ParamByName('PlanNo').AsInteger:=PlanNo;
    quEditRoute.ParamByName('RouteId').AsInteger:=RouteId;
    quEditRoute.ParamByName('DayNo').AsInteger:=DayNo;
    quEditRoute.MacroByName('_OrderBy').AsString:= ' PlanTime,TradePointname ';
    quEditRoute.Open  ;
    ShowModal;
    finally
    quEditRoute.Close;
    fmEditRoute.Free;
    end;
   end
end;

procedure TfmEditRoute.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmEditRoute.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quEditRoute, DBGridEh1, ACol, 'TradePointNo', quEditRouteTradePointNo.AsInteger);
end;

procedure TfmEditRoute.quEditRouteBeforeDelete(DataSet: TDataSet);
begin
 uEditRoute.Apply(ukDelete);
end;

procedure TfmEditRoute.quEditRouteBeforePost(DataSet: TDataSet);
begin
 if quEditRoute.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(SupplyPlanDetailNo) SupplyPlanDetailNo from SupplyPlanDetail');
   quWork.Open;
   quEditRouteSupplyPlanDetailNo.AsInteger:=quWork.FieldByName('SupplyPlanDetailNo').AsInteger+1;
   quWork.Close;
   uEditRoute.Apply(ukInsert);
  end
 else
  uEditRoute.Apply(ukModify);

end;

procedure TfmEditRoute.aDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
  quEditRoute.Delete;

end;

procedure TfmEditRoute.aDelUpdate(Sender: TObject);
begin
 aDel.Enabled:= fmSupplyPlanDetail.EnablePeriod and (quEditRoute.RecordCount > 0) and Data0.EnableChangeRoute;
 aAdd.Enabled:= fmSupplyPlanDetail.EnablePeriod   and Data0.EnableChangeRoute;
end;

procedure TfmEditRoute.aAddExecute(Sender: TObject);
var ListTradePoint : TList;
    TradePoint : TTradePoint;
    i:integer;
begin
 try
 ListTradePoint:=SupplyPlanAddTP(lRouteId,lPlanNo,lDayNo);
 for i:=0 to ListTradePoint.Count-1 do
  begin
   quEditRoute.Append;
   TradePoint := ListTradePoint[i];
   quEditRouteTradePointNo.AsInteger := TradePoint.TradePointNo;
   quEditRouteSupplyPlanNo.AsInteger:= lPlanNo;
   quEditRouteRouteID.AsInteger := lRouteId;
   quEditRoutePlanDayNo.AsInteger:=lDayNo;
   quEditRoutePlanTime.AsDateTime:=0;
   quEditRoutePlanWeight.AsCurrency:=0;
   quEditRoute.Post;
  end;
 quEditRoute.Close;
 quEditRoute.ParamByName('PlanNo').AsInteger:=lPlanNo;
 quEditRoute.ParamByName('RouteId').AsInteger:=lRouteId;
 quEditRoute.ParamByName('DayNo').AsInteger:=lDayNo;
 quEditRoute.Open;
 finally
 end;

end;

procedure TfmEditRoute.aExcelExecute(Sender: TObject);
begin
 dmDataModule.SaveDialogForExcel.FileName := 'Маршрут '''+fmSupplyPlanDetail.spSupplyPlanDetailRouteName.AsString+''' на дату '+IntToStr(lDayNo)+'.xls';
 if dmDataModule.SaveDialogForExcel.Execute then
   CreateAndShowExcel(dmDataModule.SaveDialogForExcel.FileName,'Маршрут',quEditRoute);
end;

end.
