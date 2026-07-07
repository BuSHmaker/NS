unit PlanScheduleOfVisitsDetail;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditPlanScheduleOfVisitsDetail,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl, DBCtrls, StdCtrls,DateUtils,
  frxClass, frxExportXLS, frxDBSet ;

type
  TfmPlanScheduleOfVisitsDetail = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aAdd: TAction;
    aEdit: TAction;
    aDel: TAction;
    aExit: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    CoolBar1: TCoolBar;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    Label1: TLabel;
    ToolButton5: TToolButton;
    aReculc: TAction;
    N6: TMenuItem;
    spMonthScheduleEmployee: TStoredProc;
    spMonthScheduleEmployeeTradePointNo: TSmallintField;
    spMonthScheduleEmployeeTradePointName: TStringField;
    spMonthScheduleEmployeed1: TStringField;
    spMonthScheduleEmployeed2: TStringField;
    spMonthScheduleEmployeed3: TStringField;
    spMonthScheduleEmployeed4: TStringField;
    spMonthScheduleEmployeed5: TStringField;
    spMonthScheduleEmployeed6: TStringField;
    spMonthScheduleEmployeed7: TStringField;
    spMonthScheduleEmployeed8: TStringField;
    spMonthScheduleEmployeed9: TStringField;
    spMonthScheduleEmployeed10: TStringField;
    spMonthScheduleEmployeed11: TStringField;
    spMonthScheduleEmployeed12: TStringField;
    spMonthScheduleEmployeed13: TStringField;
    spMonthScheduleEmployeed14: TStringField;
    spMonthScheduleEmployeed15: TStringField;
    spMonthScheduleEmployeed16: TStringField;
    spMonthScheduleEmployeed17: TStringField;
    spMonthScheduleEmployeed18: TStringField;
    spMonthScheduleEmployeed19: TStringField;
    spMonthScheduleEmployeed20: TStringField;
    spMonthScheduleEmployeed21: TStringField;
    spMonthScheduleEmployeed22: TStringField;
    spMonthScheduleEmployeed23: TStringField;
    spMonthScheduleEmployeed24: TStringField;
    spMonthScheduleEmployeed25: TStringField;
    spMonthScheduleEmployeed26: TStringField;
    spMonthScheduleEmployeed27: TStringField;
    spMonthScheduleEmployeed28: TStringField;
    spMonthScheduleEmployeed29: TStringField;
    spMonthScheduleEmployeed30: TStringField;
    spMonthScheduleEmployeed31: TStringField;
    dsMonthScheduleEmployee: TDataSource;
    UpdateSQL1: TUpdateSQL;
    frxDBDataset1: TfrxDBDataset;
    frxXLSExport1: TfrxXLSExport;
    acPrintlist: TAction;
    ToolButton6: TToolButton;
    PopupMenu2: TPopupMenu;
    acPrintlistWide: TAction;
    N7: TMenuItem;
    N8: TMenuItem;
    acDelTP: TAction;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    frxReport1: TfrxReport;
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure aAddExecute(Sender: TObject);
    procedure aEditExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
    procedure aReculcExecute(Sender: TObject);
    procedure spMonthScheduleEmployeed1Change(Sender: TField);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure acPrintlistExecute(Sender: TObject);
    procedure acPrintlistWideExecute(Sender: TObject);
    procedure acDelTPExecute(Sender: TObject);
  private
      SearchString:string;

    { Private declarations }
  public
   SelectMode : boolean;
   RepTitle : string;
   DaysInMonth: integer;
    { Public declarations }
  end;
type
  TRetPlanScheduleOfVisitsDetail=record
   PlanScheduleOfVisitsDetailNo:integer;
   PlanScheduleOfVisitsDetailName:string
end;
var
  fmPlanScheduleOfVisitsDetail: TfmPlanScheduleOfVisitsDetail;
  function EnterPlanScheduleOfVisitsDetail(Select:boolean):TRetPlanScheduleOfVisitsDetail;
implementation
uses  data_tp, iutils, EditPlanScheduleOfVisitsDetail, periodday;

{$R *.DFM}
function EnterPlanScheduleOfVisitsDetail(Select:boolean):TRetPlanScheduleOfVisitsDetail;
var i, SunDay : Word;
begin
 Result.PlanScheduleOfVisitsDetailNo:=0;
 fmPlanScheduleOfVisitsDetail:=TfmPlanScheduleOfVisitsDetail.Create(Application);
 with fmPlanScheduleOfVisitsDetail,DataProject do
 begin
 try
   WindowState := wsMaximized;
 //fmCompany.bbOk.Default:=Select;
 //fmPlanScheduleOfVisitsDetail.DBGridEh1.Col:=2;
   quPlanScheduleOfVisitsDetail.Close;
   quPlanScheduleOfVisitsDetail.MacroByName('_Where').AsString := 'psvd.PlanScheduleOfVisitsNo = '+ DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsString;
   quPlanScheduleOfVisitsDetail.Open;
{   if quPlanScheduleOfVisitsDetail.IsEmpty then
      begin
        spFillMonthScheduleEmployee.Close;
        spFillMonthScheduleEmployee.ParamByName('@PlanScheduleOfVisitsNo').AsInteger:=quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger;
        spFillMonthScheduleEmployee.ExecProc;
        quPlanScheduleOfVisitsDetail.Close;
        quPlanScheduleOfVisitsDetail.Open;
      end;  }
// DataProject.SaveLog(1,15);
   spMonthScheduleEmployee.Close;
   spMonthScheduleEmployee.ParamByName('@PlanScheduleOfVisitsNo').AsInteger:=quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger;
   spMonthScheduleEmployee.Open;

 DaysInMonth := DaysInAMonth(DataProject.quPlanScheduleOfVisitsYearNo.AsInteger, DataProject.quPlanScheduleOfVisitsMonthNo.AsInteger);
 for i := DaysInMonth +1 to DBGridEh1.Columns.Count-1 do DBGridEh1.Columns[i].Visible := False;
 SunDay := DayOfTheMonth(EncodeDateMonthWeek(DataProject.quPlanScheduleOfVisitsYearNo.AsInteger, DataProject.quPlanScheduleOfVisitsMonthNo.AsInteger, 1,7));
 if SunDay > 7 then Sunday := Sunday - 7;
 while SunDay < DBGridEh1.Columns.Count do begin  DBGridEh1.Columns[SunDay].Color := clSkyBlue; SunDay:=Sunday+7; end;
 fmPlanScheduleOfVisitsDetail.SelectMode := Select;
 if fmPlanScheduleOfVisitsDetail.SelectMode then
  begin
   fmPlanScheduleOfVisitsDetail.aEdit.ShortCut := VK_F4;
   fmPlanScheduleOfVisitsDetail.aEdit.Enabled := False;
   fmPlanScheduleOfVisitsDetail.aAdd.Enabled := False;
   fmPlanScheduleOfVisitsDetail.aDel.Enabled := False;
  end;
 if fmPlanScheduleOfVisitsDetail.ShowModal=mrOk then
  begin
   //Result.PlanScheduleOfVisitsDetailNo:=DataProject.quPlanScheduleOfVisitsDetailPlanScheduleOfVisitsDetailNo.AsInteger;
  // Result.PlanScheduleOfVisitsDetailName:=DataProject.quPlanScheduleOfVisitsDetailPlanScheduleOfVisitsDetailName.AsString;
  end;
 finally
// DataProject.quPlanScheduleOfVisitsDetail.Close;
// DataProject.SaveLog(2,15);
 quPlanScheduleOfVisitsDetail.Close;
 spMonthScheduleEmployee.Close;
 fmPlanScheduleOfVisitsDetail.Free;
 end;
 end;
end;


procedure TfmPlanScheduleOfVisitsDetail.DBGridEh1DblClick(Sender: TObject);
var Bookmark : string;
begin
if DBGridEh1.SelectedIndex >0 then
begin
if not SelectMode then
  begin
   if not DataProject.quPlanScheduleOfVisitsDetail.Locate('PlanScheduleOfVisitsNo;TradePointNo;PlanDayNo',VarArrayOf([DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger,spMonthScheduleEmployeeTradePointNo.AsInteger,DBGridEh1.SelectedIndex]),[])
    then
       begin
         DataProject.quPlanScheduleOfVisitsDetail.Append;
         DataProject.quPlanScheduleOfVisitsDetailTradePointNo.AsInteger := spMonthScheduleEmployeeTradePointNo.AsInteger;
         DataProject.quPlanScheduleOfVisitsDetailTradePointName.AsString := spMonthScheduleEmployeeTradePointName.AsString;
         DataProject.quPlanScheduleOfVisitsDetailPlanDayNo.AsInteger := DBGridEh1.SelectedIndex;
       end;
       EnterEditPlanScheduleOfVisitsDetail;
       Bookmark := spMonthScheduleEmployee.Bookmark;
       spMonthScheduleEmployee.Close;
       spMonthScheduleEmployee.ParamByName('@PlanScheduleOfVisitsNo').AsInteger:=DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger;
       spMonthScheduleEmployee.Open;
       spMonthScheduleEmployee.Bookmark := Bookmark;
    //SetSortingInDBGridEh(DataProject.quPlanScheduleOfVisitsDetail, DBGridEh1, -1, 'PlanScheduleOfVisitsDetailNo', DataProject.quPlanScheduleOfVisitsDetailPlanScheduleOfVisitsDetailNo.AsInteger);
  end
  else ModalResult := mrOk;
  end
  else  Application.MessageBox('Вы не выбрали день месяца. Сделайте выбор и повторите операцию.','Внимание!',MB_OK);
end;

procedure TfmPlanScheduleOfVisitsDetail.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 // SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
 // if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmPlanScheduleOfVisitsDetail.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
//  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmPlanScheduleOfVisitsDetail.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
//    SetSortingInDBGridEh(DataProject.quPlanScheduleOfVisitsDetail, DBGridEh1, ACol, 'PlanScheduleOfVisitsDetailNo', DataProject.quPlanScheduleOfVisitsDetailPlanScheduleOfVisitsDetailNo.AsInteger);
end;

procedure TfmPlanScheduleOfVisitsDetail.aAddExecute(Sender: TObject);
var Bookmark : string;
begin
if DBGridEh1.SelectedIndex >0 then
begin
 DataProject.quPlanScheduleOfVisitsDetail.Append;
 DataProject.quPlanScheduleOfVisitsDetailPlanDayNo.AsInteger := DBGridEh1.SelectedIndex;
 EnterEditPlanScheduleOfVisitsDetail;
 SetSortingInDBGridEh(DataProject.quPlanScheduleOfVisitsDetail, DBGridEh1, -1, 'PlanScheduleOfVisitsDetailNo', DataProject.quPlanScheduleOfVisitsDetailPlanScheduleOfVisitsDetailNo.AsInteger);
       Bookmark := spMonthScheduleEmployee.Bookmark;
       spMonthScheduleEmployee.Close;
       spMonthScheduleEmployee.ParamByName('@PlanScheduleOfVisitsNo').AsInteger:=DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger;
       spMonthScheduleEmployee.Open;
       spMonthScheduleEmployee.Bookmark := Bookmark;
 end
  else  Application.MessageBox('Вы не выбрали день месяца. Сделайте выбор и повторите операцию.','Внимание!',MB_OK);
end;

procedure TfmPlanScheduleOfVisitsDetail.aEditExecute(Sender: TObject);
begin
  //EnterEditPlanScheduleOfVisitsDetail;
    //SetSortingInDBGridEh(DataProject.quPlanScheduleOfVisitsDetail, DBGridEh1, -1, 'PlanScheduleOfVisitsDetailNo', DataProject.quPlanScheduleOfVisitsDetailPlanScheduleOfVisitsDetailNo.AsInteger);
end;

procedure TfmPlanScheduleOfVisitsDetail.aDelExecute(Sender: TObject);
var   Bookmark : string;Records : integer;
begin
if DBGridEh1.SelectedIndex >0 then
begin
   if DataProject.quPlanScheduleOfVisitsDetail.Locate('PlanScheduleOfVisitsNo;TradePointNo;PlanDayNo',VarArrayOf([DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger,spMonthScheduleEmployeeTradePointNo.AsInteger,DBGridEh1.SelectedIndex]),[])
    then
     begin
       DeleteWithMessage('это посещение из расписания из расписания',DataProject.quPlanScheduleOfVisitsDetail);
       Bookmark := spMonthScheduleEmployee.Bookmark;
       Records := spMonthScheduleEmployee.RecordCount;
       spMonthScheduleEmployee.Close;
       spMonthScheduleEmployee.ParamByName('@PlanScheduleOfVisitsNo').AsInteger:=DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger;
       spMonthScheduleEmployee.Open;
       if Records = spMonthScheduleEmployee.RecordCount then
       spMonthScheduleEmployee.Bookmark := Bookmark;
     end;
 end
  else  Application.MessageBox('Вы не выбрали день месяца. Сделайте выбор и повторите операцию.','Внимание!',MB_OK);
end;

procedure TfmPlanScheduleOfVisitsDetail.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmPlanScheduleOfVisitsDetail.aReculcExecute(Sender: TObject);
begin
if Application.MessageBox(PChar('Ранее введенные данные будут утеряны, Вы действительно перезаполнить расписание?'),'Перезаполнение',MB_YESNO)=IDYES then
 with fmPlanScheduleOfVisitsDetail,DataProject do
 begin
   spFillMonthScheduleEmployee.Close;
   spFillMonthScheduleEmployee.ParamByName('@PlanScheduleOfVisitsNo').AsInteger:=quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger;
   spFillMonthScheduleEmployee.ExecProc;

   spMonthScheduleEmployee.Close;
   spMonthScheduleEmployee.ParamByName('@PlanScheduleOfVisitsNo').AsInteger:=quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger;
   spMonthScheduleEmployee.Open;
   DataProject.quPlanScheduleOfVisitsDetail.Close;
   DataProject.quPlanScheduleOfVisitsDetail.MacroByName('_Where').AsString := 'psvd.PlanScheduleOfVisitsNo = '+ DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsString;
   DataProject.quPlanScheduleOfVisitsDetail.Open;

 end;
end;

procedure TfmPlanScheduleOfVisitsDetail.spMonthScheduleEmployeed1Change(
  Sender: TField);
  var s:string;
  Value: TDateTime;
begin
 if DBGridEh1.SelectedField.Value <> DBGridEh1.SelectedField.OldValue then
  begin
   if not DataProject.quPlanScheduleOfVisitsDetail.Locate('PlanScheduleOfVisitsNo;TradePointNo;PlanDayNo',VarArrayOf([DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger,spMonthScheduleEmployeeTradePointNo.AsInteger,DBGridEh1.SelectedIndex]),[])
    then
       begin
         DataProject.quPlanScheduleOfVisitsDetail.Append;
         DataProject.quPlanScheduleOfVisitsDetailTradePointNo.AsInteger := spMonthScheduleEmployeeTradePointNo.AsInteger;
         DataProject.quPlanScheduleOfVisitsDetailTradePointName.AsString := spMonthScheduleEmployeeTradePointName.AsString;
         DataProject.quPlanScheduleOfVisitsDetailPlanDayNo.AsInteger := DBGridEh1.SelectedIndex;
       end
       else DataProject.quPlanScheduleOfVisitsDetail.Edit;
     s:= DBGridEh1.SelectedField.AsString;
     if s<> '' then
     begin
       if TryStrToTime(s,Value)
       then
        begin
          DataProject.quPlanScheduleOfVisitsDetailPlanTimeSchedule.AsString := s;
          DataProject.quPlanScheduleOfVisitsDetail.Post
        end
        else
        begin
          Application.MessageBox('Дата введена не правильно.','Внимание!',MB_OK);
          DBGridEh1.SelectedField.FocusControl;
          DBGridEh1.SelectedField.Value := DBGridEh1.SelectedField.OldValue;
          DataProject.quPlanScheduleOfVisitsDetail.Cancel;
        end;
     end
     else
     if DataProject.quPlanScheduleOfVisitsDetail.State = dsInsert
      then DataProject.quPlanScheduleOfVisitsDetail.Cancel
      else aDelExecute(Sender);
  end;
end;

procedure TfmPlanScheduleOfVisitsDetail.frxReport1GetValue(
  const VarName: String; var Value: Variant);
begin
 if VarName='RepTitle' then
  begin
   Value:=RepTitle;
  end;
 if VarName='CountDaysinMonth' then
  begin
   Value:=InTToStr(DaysInMonth);
  end;
 if VarName='d29' then
  begin if DaysInMonth > 28 then Value := '29' else Value:=''; end;
 if VarName='d30' then
  begin if DaysInMonth > 29 then Value := '30' else Value:=''; end;
 if VarName='d31' then
  begin if DaysInMonth > 30 then Value := '31' else Value:=''; end;


end;

procedure TfmPlanScheduleOfVisitsDetail.acPrintlistExecute(
  Sender: TObject);
  var RetPeriodDay: TRetPeriodDay;
begin
  with DataProject do
  begin
    RetPeriodDay.FirstDay := 1;
    RetPeriodDay.LastDay := DaysInMonth;
    RetPeriodDay.Caption := 'Период '+ quPlanScheduleOfVisitsDetailTPMonthName.AsString+ ' '+ quPlanScheduleOfVisitsDetailYearNo.AsString + ' года';
    EnterPeriodDay(RetPeriodDay);
    if  RetPeriodDay.FirstDay <> -1
    then
    begin
      Screen.Cursor:=crHourGlass;
      frxXLSExport1.FileName:= 'Расписание посещений торгового представителя ' + quPlanScheduleOfVisitsDetailFIO.AsString+' за период с '+IntToStr(RetPeriodDay.FirstDay)+' по '+ IntToStr(RetPeriodDay.LastDay)+' '+quPlanScheduleOfVisitsDetailTPMonthName.AsString+ ' '+ quPlanScheduleOfVisitsDetailYearNo.AsString + ' года';
      frxDBDataset1.DataSource := DataProject.dsPlanScheduleOfVisitsDetail;
      quPlanScheduleOfVisitsDetail.Close;
      quPlanScheduleOfVisitsDetail.MacroByName('_Where').AsString := 'psvd.PlanScheduleOfVisitsNo = '+ quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsString + ' and psvd.PlanDayNo between '+IntToStr(RetPeriodDay.FirstDay)+' and '+ IntToStr(RetPeriodDay.LastDay);
      quPlanScheduleOfVisitsDetail.Open;

      RepTitle := 'Расписание посещений торгового представителя ' + quPlanScheduleOfVisitsDetailFIO.AsString+' за период с '+IntToStr(RetPeriodDay.FirstDay)+' по '+ IntToStr(RetPeriodDay.LastDay)+' '+quPlanScheduleOfVisitsDetailTPMonthName.AsString+ ' '+ quPlanScheduleOfVisitsDetailYearNo.AsString + ' года';
      ChDir(ExtractFilePath(ParamStr(0)));
      frxReport1.LoadFromFile('planshedule.fr3');
      Screen.Cursor:=crDefault;
      frxReport1.PrepareReport;
      frxReport1.Export(frxXLSExport1);


      quPlanScheduleOfVisitsDetail.Close;
      quPlanScheduleOfVisitsDetail.MacroByName('_Where').AsString := 'psvd.PlanScheduleOfVisitsNo = '+ DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsString;
      quPlanScheduleOfVisitsDetail.Open;

     end;
  end;

end;


procedure TfmPlanScheduleOfVisitsDetail.acPrintlistWideExecute(
  Sender: TObject);
begin
   with DataProject do
  begin
      Screen.Cursor:=crHourGlass;
      frxDBDataset1.DataSource := dsMonthScheduleEmployee;

      frxXLSExport1.FileName:= 'Расписание посещений торгового представителя ' + quPlanScheduleOfVisitsDetailFIO.AsString+' за '+quPlanScheduleOfVisitsDetailTPMonthName.AsString+ ' '+ quPlanScheduleOfVisitsDetailYearNo.AsString + ' года';

      quPlanScheduleOfVisitsDetail.Close;
      quPlanScheduleOfVisitsDetail.MacroByName('_Where').AsString := 'psvd.PlanScheduleOfVisitsNo = '+ quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsString ;
      quPlanScheduleOfVisitsDetail.Open;

      RepTitle := 'Расписание посещений торгового представителя ' + quPlanScheduleOfVisitsDetailFIO.AsString+' за '+quPlanScheduleOfVisitsDetailTPMonthName.AsString+ ' '+ quPlanScheduleOfVisitsDetailYearNo.AsString + ' года';
      ChDir(ExtractFilePath(ParamStr(0)));
      frxReport1.LoadFromFile('planshedulewide.fr3');
      Screen.Cursor:=crDefault;
      frxReport1.PrepareReport;
      frxReport1.Export(frxXLSExport1);
     end;
end;

procedure TfmPlanScheduleOfVisitsDetail.acDelTPExecute(Sender: TObject);
begin
if Application.MessageBox(PChar('Вы действительно хотети удалить торговую точку из расписания?'),'Удаление',MB_YESNO)=IDYES then
     begin
      with DataProject do
        begin
          quWork.SQL.Clear;
          quWork.SQL.Add('delete PlanScheduleOfVisitsDetail where PlanScheduleOfVisitsNo = '+ quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsString +' and TradePointNo =  '+spMonthScheduleEmployeeTradePointNo.AsString);
          quWork.ExecSQL;
        end;
       spMonthScheduleEmployee.Close;
       spMonthScheduleEmployee.ParamByName('@PlanScheduleOfVisitsNo').AsInteger:=DataProject.quPlanScheduleOfVisitsPlanScheduleOfVisitsNo.AsInteger;
       spMonthScheduleEmployee.Open;
     end;

end;

end.
