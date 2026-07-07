unit TradePoint;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditTradePoint,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl, searchTP ;

type
  TfmTradePoint = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aAdd: TAction;
    aEdit: TAction;
    aExit: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N3: TMenuItem;
    N5: TMenuItem;
    N9: TMenuItem;
    StatusBar1: TStatusBar;
    aWithOutFilter: TAction;
    aFilterNotWork: TAction;
    aFilterWork: TAction;
    aFilter: TAction;
    ToolButton3: TToolButton;
    PopupMenu2: TPopupMenu;
    N2: TMenuItem;
    N4: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    N14: TMenuItem;
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure aAddExecute(Sender: TObject);
    procedure aEditExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
    procedure aWithOutFilterExecute(Sender: TObject);
    procedure aFilterNotWorkExecute(Sender: TObject);
    procedure aFilterWorkExecute(Sender: TObject);
    procedure aFilterExecute(Sender: TObject);

  private
      SearchString:string;
      FilterString:string;
      PreFilter : string;
      StatusBarString:string;
      procedure SetFilter;
    { Private declarations }
  public
      SelectMode : boolean;
      RetSearch: TRetSearch;
    { Public declarations }
  end;
type
  TRetTradePoint=record
   TradePointNo:integer;
   TradePointName:string
end;
var
  fmTradePoint: TfmTradePoint;
  function EnterTradePoint(Select:boolean;SearchStr:string = ''):TRetTradePoint;
implementation
uses  data_tp, iutils,EditTradePoint, PlanCategory, DayOfWeek;

{$R *.DFM}
function EnterTradePoint(Select:boolean; SearchStr :string = '' ):TRetTradePoint;
begin
 Result.TradePointNo:=0;
 fmTradePoint:=TfmTradePoint.Create(Application);
 with fmTradePoint do
 begin
   try
     if SearchStr = '' then PreFilter := '(0=0)' else PreFilter := SearchStr;

     aWithOutFilterExecute(Session);
     DataProject.SaveLog(1,10);
     WindowState := wsMaximized;
     SelectMode := Select;
     if SelectMode then
       begin
        aEdit.ShortCut:= 0;
        aEdit.Enabled := False;
        aAdd.Enabled := False;
       end;
     if ShowModal=mrOk then
       begin
        Result.TradePointNo:=DataProject.quTradePointTradePointNo.AsInteger;
        Result.TradePointName:=DataProject.quTradePointTradePointName.asString;
       end;
    finally
      DataProject.quTradePoint.Close;
      DataProject.SaveLog(2,10);
      Free;
    end;
 end;
end;


procedure TfmTradePoint.DBGridEh1DblClick(Sender: TObject);
begin
if not SelectMode then EnterEditTradePoint else ModalResult := mrOk;
end;

procedure TfmTradePoint.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmTradePoint.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTradePoint.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quTradePoint, DBGridEh1, ACol, 'TradePointNo', DataProject.quTradePointTradePointNo.AsInteger);
end;

procedure TfmTradePoint.aAddExecute(Sender: TObject);
begin
 DataProject.quTradePoint.Append;
 EnterEditTradePoint;
 SetSortingInDBGridEh(DataProject.quTradePoint, DBGridEh1, -1, 'TradePointNo', DataProject.quTradePointTradePointNo.AsInteger);
end;

procedure TfmTradePoint.aEditExecute(Sender: TObject);
begin
   EnterEditTradePoint;
   SetSortingInDBGridEh(DataProject.quTradePoint, DBGridEh1, -1, 'TradePointNo', DataProject.quTradePointTradePointNo.AsInteger);
end;

procedure TfmTradePoint.aExitExecute(Sender: TObject);
begin
 Close;
end;



procedure TfmTradePoint.SetFilter;
begin
     Screen.Cursor:=crHourGlass;
      if PreFilter <> '(0=0)' then StatusBar1.Panels[2].Text := 'Префильтр' else StatusBar1.Panels[2].Text :='';
      DataProject.quTradePoint.Close;
      DataProject.quTradePoint.MacroByName('_Where').AsString :=  PreFilter  + ' and '+FilterString;
      DataProject.quTradePoint.Open;
      StatusBar1.Panels[1].Text := StatusBarString;
      aWithOutFilter.Checked := False;
      aFilterNotWork.Checked := False;
      aFilterWork.Checked := False;
      aFilter.Checked := False;
     Screen.Cursor:=crDefault;
end;

procedure TfmTradePoint.aWithOutFilterExecute(Sender: TObject);
begin
  StatusBarString := 'Без фильтра';
  FilterString := '0=0';
  SetFilter;
  aWithOutFilter.Checked := True;
end;

procedure TfmTradePoint.aFilterNotWorkExecute(Sender: TObject);
begin
  StatusBarString := 'Не работающие';
  FilterString := 'tp.NotWork=1 ';
  SetFilter;
  aFilterNotWork.Checked := True;
end;

procedure TfmTradePoint.aFilterWorkExecute(Sender: TObject);
begin
  StatusBarString := 'Работающие';
  FilterString := 'tp.NotWork=0 ';
  SetFilter;
  aFilterWork.Checked := True;
end;

procedure TfmTradePoint.aFilterExecute(Sender: TObject);
var
list : TStrings;
i : integer;
str : string;
begin
  str := '';
  StatusBarString := 'По вхождению';
  FilterString := '0=0 ';
  list := TStringList.Create;
  list.Add('Все поля');
  StatusBarString := 'Без фильра';
  FilterString := '0=0';
  for i:= 0 to DBGridEh1.Columns.Count-3 do  list.Add(DBGridEh1.Columns[i].Title.Caption);
  EditSearch(RetSearch, List, SelectMode);
  if (RetSearch.Index <> -1)  then
  begin
   if RetSearch.Text <> '' then
   begin
   if RetSearch.Index = 0 then
   begin
     for i:=0 to DBGridEh1.Columns.Count-3 do
       str := str + DBGridEh1.Columns[i].FieldName + ' like ''%'+ RetSearch.Text+'%'' OR ';
     FilterString := '('+Copy(str, 1 , Length(Str)-3)+')';
     StatusBarString := StatusBarString + '; Все поля; подстрока поиска :"'+ RetSearch.Text+'"';
   end
   else
     begin
       FilterString := '('+DBGridEh1.Columns[RetSearch.Index-1].FieldName + ' like ''%'+ RetSearch.Text+'%'')';
       StatusBarString := StatusBarString + ';поле "'+ RetSearch.FieldName+'" ; подстрока поиска :"'+ RetSearch.Text+'"';
     end;
   end;
   if  RetSearch.RetPopulatedPoint.PopulatedPointNo > 0 then
    begin
     FilterString := FilterString + ' and (tp.PopulatedPointNo = '+ IntToStr(RetSearch.RetPopulatedPoint.PopulatedPointNo)+ ') ';
     StatusBarString := StatusBarString + ';населенный пункт:'+RetSearch.RetPopulatedPoint.PopulatedPointName;
    end;
   if  RetSearch.RetRegion.RegionNo > 0 then
    begin
     FilterString := FilterString + ' and (pp.RegionNo = '+ IntToStr(RetSearch.RetRegion.RegionNo)+ ') ';
     StatusBarString := StatusBarString + ';район:'+RetSearch.RetRegion.RegionName;
    end;
   if  RetSearch.RetState.StateNo > 0 then
    begin
     FilterString := FilterString + ' and (r.StateNo = '+ IntToStr(RetSearch.RetState.StateNo)+ ') ';
     StatusBarString := StatusBarString + ';область:'+RetSearch.RetState.StateName;
    end;
   if  RetSearch.RetTypePopulatedPoint.TypePopulatedPointNo > 0 then
    begin
     FilterString := FilterString + ' and (pp.TypePopulatedPointNo = '+ IntToStr(RetSearch.RetTypePopulatedPoint.TypePopulatedPointNo)+ ') ';
     StatusBarString := StatusBarString + ';тип населенного пункта:'+RetSearch.RetTypePopulatedPoint.TypePopulatedPointName;
    end;
   if  RetSearch.RetTradeRegion.TradeRegionNo > 0 then
    begin
     FilterString := FilterString + ' and (tp.TradeRegionNo = '+ IntToStr(RetSearch.RetTradeRegion.TradeRegionNo)+ ') ';
     StatusBarString := StatusBarString + ';торговый регион:'+RetSearch.RetTradeRegion.TradeRegionName;
    end;
   if  RetSearch.RetPlanCategory.PlanCategoryNo > 0 then
    begin
     FilterString := FilterString + ' and exists(select top 1 1 from TradePointPlanCategory ttt where ttt.TradePointNo = tp.TradePointNo and ttt.PlanCategoryNo = '+ IntToStr(RetSearch.RetPlanCategory.PlanCategoryNo)+ ') ';
     StatusBarString := StatusBarString + ';категория планирования:'+RetSearch.RetPlanCategory.PlanCategoryName;
    end;
   if  RetSearch.RetTypeTradePoint.TypeTradePointNo > 0 then
    begin
     FilterString := FilterString + ' and (tp.TypeTradePointNo = '+ IntToStr(RetSearch.RetTypeTradePoint.TypeTradePointNo)+ ') ';
     StatusBarString := StatusBarString + ';тип торговой точки:'+RetSearch.RetTypeTradePoint.TypeTradePointName;
    end;
   if  RetSearch.RetEmployee.EmployeeNo > 0 then
    begin
     FilterString := FilterString + ' and exists(select top 1 1 from EmployeeTradePoint etp where etp.TradePointNo = tp.TradePointNo and etp.EmployeeNo = '+ IntToStr(RetSearch.RetEmployee.EmployeeNo)+ ') ';
     StatusBarString := StatusBarString + ';сотрудник:'+RetSearch.RetEmployee.EmployeeName;
    end;
   if  RetSearch.RetDayOfWeek.DayOfWeekNo > 0 then
    begin
     FilterString := FilterString + ' and exists(select top 1 1 from TimetableOfDelivery ttd where ttd.TradePointNo = tp.TradePointNo and ttd.DayofWeekNo = '+ IntToStr(RetSearch.RetDayOfWeek.DayOfWeekNo)+ ') ';
     StatusBarString := StatusBarString + ';день поставки:'+RetSearch.RetDayOfWeek.DayOfWeekName;
    end;
   if  RetSearch.WorkFlag > 0 then
    begin
      if  RetSearch.WorkFlag = 1  then
       begin
         FilterString := FilterString + ' and (tp.NotWork=0) ';
         StatusBarString := StatusBarString + ';Работающие';
       end;
      if  RetSearch.WorkFlag = 2  then
       begin
         FilterString := FilterString + ' and (tp.NotWork=1) ';
         StatusBarString := StatusBarString + ';Не работающие';
       end;
    end;
   SetFilter;
   aFilter.Checked := True;
  end;

end;

end.
