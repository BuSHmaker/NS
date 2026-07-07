unit SupplyPlan0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, ComCtrls, StdCtrls, ExtCtrls, ToolWin, Menus,
  ActnList, DB, DBTables, RxQuery;

type
  TfmSupplyPlan = class(TForm)
    ActionList1: TActionList;
    aAdd: TAction;
    aEdit: TAction;
    aDel: TAction;
    aExit: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    DBGridEh1: TDBGridEh;
    quSupplyPlan: TRxQuery;
    dsSupplyPlan: TDataSource;
    uSupplyPlan: TUpdateSQL;
    quSupplyPlanSupplyPlanNo: TIntegerField;
    quSupplyPlanMonthNo: TSmallintField;
    quSupplyPlanYearNo: TSmallintField;
    quSupplyPlanDatePlan: TDateTimeField;
    quSupplyPlanTPMonthName: TStringField;
    quMonth: TQuery;
    quMonthTPMonthNo: TSmallintField;
    quMonthTPMonthName: TStringField;
    quSupplyPlanMonthLC: TStringField;
    procedure FilterDataSet;
    procedure DateTimePicker1Change(Sender: TObject);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure aAddExecute(Sender: TObject);
    procedure quSupplyPlanBeforeDelete(DataSet: TDataSet);
    procedure quSupplyPlanBeforePost(DataSet: TDataSet);
    procedure quSupplyPlanNewRecord(DataSet: TDataSet);
    procedure aExitExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure aEditExecute(Sender: TObject);
  private
      SearchString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSupplyPlan: TfmSupplyPlan;
  procedure SupplyPlan;

implementation
uses Data0,DateUtils,iUtils,EnterSupplyPlan0, SupplyPlanDetail0;

{$R *.dfm}

procedure SupplyPlan;
begin
 fmSupplyPlan:=TfmSupplyPlan.Create(Application);
 try
  with fmSupplyPlan do
   begin
    aAdd.Enabled:= data0.EnableChangeRoute;
    aDel.Enabled:= data0.EnableChangeRoute;
    aEdit.Enabled:= data0.EnableChangeRoute;

    dateTimePicker1.Date:= IncMonth(IncDay(Date,-DayOf( Date)+1),-1) ;
    dateTimePicker2.Date:= IncMonth(IncDay(Date,-DayOf( Date)+1), 1) ;
    quMonth.Open;
    FilterDataSet;
    ShowModal;
   end;
 finally
 fmSupplyPlan.quSupplyPlan.Close;
 fmSupplyPlan.quMonth.Close;
 fmSupplyPlan.Free;
 end;
end;

procedure TfmSupplyPlan.FilterDataSet;
begin
 try
 quSupplyPlan.Close;
 quSupplyPlan.MacroByName('_where').AsString:=  '  ( dateadd(dd, 0, dateadd(mm, MonthNo-1, dateadd(yy,YearNo-1900, CONVERT(smalldatetime,0)))) >= :DateBegin )   AND ( dateadd(dd, 0, dateadd(mm, MonthNo-1, dateadd(yy,YearNo-1900, CONVERT(smalldatetime,0)))) <= :DateEnd)';
 quSupplyPlan.Prepare;
 quSupplyPlan.ParamByName('DateBegin').AsDate:= DateTimePicker1.Date;
 quSupplyPlan.ParamByName('DateEnd').AsDate:= DateTimePicker2.Date;
 quSupplyPlan.Open;
 finally
 end;

end;
procedure TfmSupplyPlan.DateTimePicker1Change(Sender: TObject);
begin
  FilterDataSet;
end;

procedure TfmSupplyPlan.DBGridEh1DblClick(Sender: TObject);
begin
 SupplyPlanDetail(quSupplyPlanSupplyPlanNo.AsInteger);
end;

procedure TfmSupplyPlan.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN)  then
   SupplyPlanDetail(quSupplyPlanSupplyPlanNo.AsInteger);
end;


procedure TfmSupplyPlan.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmSupplyPlan.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quSupplyPlan, DBGridEh1, ACol, 'SupplyPlanNo', quSupplyPlanSupplyPlanNo.AsInteger);
end;

procedure TfmSupplyPlan.aAddExecute(Sender: TObject);
begin
 quSupplyPlan.Append;
 EnterSupplyPlan;
 SetSortingInDBGridEh(quSupplyPlan, DBGridEh1, -1, 'SupplyPlanNo', quSupplyPlanSupplyPlanNo.AsInteger);
end;

procedure TfmSupplyPlan.quSupplyPlanBeforeDelete(DataSet: TDataSet);
begin
  uSupplyPlan.Apply(ukDelete);
end;

procedure TfmSupplyPlan.quSupplyPlanBeforePost(DataSet: TDataSet);
begin
 if quSupplyPlan.State=dsInsert then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select Max(SupplyPlanNo) SupplyPlanNo from SupplyPlan ');
   dmDataModule.quWork.Open;
   quSupplyPlanSupplyPlanNo.AsInteger:=dmDataModule.quWork.FieldByName('SupplyPlanNo').AsInteger+1;
   dmDataModule.quWork.Close;
   uSupplyPlan.Apply(ukInsert);
  end
 else
  begin
   uSupplyPlan.Apply(ukModify);
  end;

end;

procedure TfmSupplyPlan.quSupplyPlanNewRecord(DataSet: TDataSet);
begin
 quSupplyPlanYearNo.AsInteger := CurrentYear();
end;

procedure TfmSupplyPlan.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmSupplyPlan.aDelExecute(Sender: TObject);
begin
  if DBGridEh1.Focused then
   DeleteWithMessage('мес€ц из расписани€',quSupplyPlan);
end;

procedure TfmSupplyPlan.aEditExecute(Sender: TObject);
begin
 EnterSupplyPlan;
 SetSortingInDBGridEh(quSupplyPlan, DBGridEh1, -1, 'SupplyPlanNo', quSupplyPlanSupplyPlanNo.AsInteger);
end;

end.
