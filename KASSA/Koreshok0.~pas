unit Koreshok0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, Db, DBTables, ComCtrls, ToolWin, RxQuery,
  Menus,sotrud, ActnList, StdCtrls, frxDBSet, frxClass, DBGridEh, GetKoreshokNo,DateUtils;
const
    TimeOutInMinutes     = 0;
    WhereStringPeriod    = ' (Koreshok.DateKoreshok>=:DateBegin) and (Koreshok.DateKoreshok<=:DateEnd) ';
    WhereStringGroup     = ' (Sotrud.GroupNo=:GroupNo) ';
    WhereStringPost      = ' Koreshok.PostNo in ';
    WhereStringSotrud    = ' Koreshok.SotrudNo = :SotrudNo and Koreshok.SotrudTip = :SotrudTip ';
    WhereStringCondition = ' Koreshok.Condition = :Condition ';
type
  TfmKoreshok = class(TForm)
    ToolBar1: TToolBar;
    PageControl1: TPageControl;
    tsKoreshok: TTabSheet;
    tsNakl: TTabSheet;
    dsKoreshok: TDataSource;
    RxDBGrid1: TRxDBGrid;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    acExit: TAction;
    acPrint: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    ToolButton2: TToolButton;
    quKoreshok: TRxQuery;
    quKoreshokKoreshokNo: TIntegerField;
    quKoreshokSotrudNo: TSmallintField;
    quKoreshokSotrudTip: TSmallintField;
    quKoreshokDatePolucheno: TDateTimeField;
    quKoreshokPostNo: TSmallintField;
    quKoreshokName: TStringField;
    quKoreshokTipS: TStringField;
    UpdateSQLKoreshok: TUpdateSQL;
    quKoreshokNakl: TRxQuery;
    quKoreshokNaklKoreshokNo: TIntegerField;
    quKoreshokNaklNaklNo: TIntegerField;
    quKoreshokNaklSummaZayavki: TBCDField;
    quKoreshokNaklSummaPolucheno: TBCDField;
    UpdateSQLKoreshokNakl: TUpdateSQL;
    quKoreshokSummaZayavki: TBCDField;
    quKoreshokSummaPolucheno: TBCDField;
    quKoreshokSotrudName: TStringField;
    dsKoreshokNakl: TDataSource;
    acDel: TAction;
    acIns: TAction;
    N4: TMenuItem;
    N5: TMenuItem;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    quKoreshokNaklDateNakl: TDateTimeField;
    quKoreshokNaklNom: TIntegerField;
    quKoreshokNaklSummaDolg: TBCDField;
    quKoreshokNaklSotrudName: TStringField;
    quKoreshokCondition: TSmallintField;
    quKoreshokCond: TStringField;
    acPeriod: TAction;
    N6: TMenuItem;
    ToolButton5: TToolButton;
    acSotrud: TAction;
    acPost: TAction;
    acCondition: TAction;
    N7: TMenuItem;
    N8: TMenuItem;
    acDelFilters: TAction;
    N9: TMenuItem;
    N10: TMenuItem;
    acPrintList: TAction;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    ToolButton6: TToolButton;
    frxDBKoreshok: TfrxDBDataset;
    acAutoPolucheno: TAction;
    acAutoPolucheno1: TMenuItem;
    quKoreshokNaklTipName: TStringField;
    DBGridEh1: TDBGridEh;
    quKoreshokForReports: TRxQuery;
    dsKoreshokForReports: TDataSource;
    quKoreshokForReportsSotrudNo: TSmallintField;
    quKoreshokForReportsSotrudTip: TSmallintField;
    quKoreshokForReportsAllSum: TBCDField;
    quKoreshokForReportsAllCount: TIntegerField;
    quKoreshokForReportsOpenCount: TIntegerField;
    quKoreshokForReportsCloseCount: TIntegerField;
    quKoreshokForReportsLostCount: TIntegerField;
    quKoreshokForReportsOpenSum: TBCDField;
    quKoreshokForReportsCloseSum: TBCDField;
    quKoreshokForReportsLostSum: TBCDField;
    quKoreshokForReportsTipS: TStringField;
    quKoreshokForReportsSotrudName: TStringField;
    quKoreshokForReportsGroupName: TStringField;
    frxDBKoreshokForReports: TfrxDBDataset;
    quKoreshokForExpeditos: TRxQuery;
    frxDBKoreshokForExpeditos: TfrxDBDataset;
    dsKoreshokForExpeditos: TDataSource;
    acPrintForExpeditors: TAction;
    ToolButton7: TToolButton;
    N14: TMenuItem;
    quKoreshokForExpeditosKoreshokNo: TIntegerField;
    quKoreshokForExpeditosDateKoreshok: TDateTimeField;
    quKoreshokForExpeditosSummaZayavki: TBCDField;
    quKoreshokForExpeditosName: TStringField;
    quKoreshokForExpeditosExpeditorName: TStringField;
    quKoreshokForExpeditosAddress: TStringField;
    quKoreshoks: TRxQuery;
    quKoreshoksZayavka: TBCDField;
    quKoreshoksSumma: TBCDField;
    quKoreshoksNom: TIntegerField;
    quKoreshoksDateNakl: TDateTimeField;
    quKoreshoksSummaDolg: TBCDField;
    quKoreshoksNameLong: TStringField;
    quKoreshoksSotrudName: TStringField;
    frxDBKoreshoks: TfrxDBDataset;
    dsKoreshoks: TDataSource;
    quKoreshoksKoreshokNo: TIntegerField;
    quKoreshokCreateUserNo: TSmallintField;
    quKoreshokPoluchenoUserNo: TSmallintField;
    acVedomostForExpedition: TAction;
    ToolButton8: TToolButton;
    N15: TMenuItem;
    quKoreshokDateKoreshok: TDateTimeField;
    quKoreshokForExpeditosCond1: TIntegerField;
    quKoreshokForExpeditosCond2: TIntegerField;
    quKoreshokForExpeditosCond3: TIntegerField;
    acOtchetPoKoreshkam: TAction;
    N16: TMenuItem;
    ToolButton9: TToolButton;
    quKoreshokForExpeditosCond: TStringField;
    quKoreshokForExpeditosSummaPolucheno: TBCDField;
    quKoreshoksBuh: TSmallintField;
    quKoreshokForReportsBlankCount: TIntegerField;
    quKoreshokCountPrint: TSmallintField;
    quKoreshokForReportsGroupNo: TSmallintField;
    quKoreshokForVedomost: TRxQuery;
    quKoreshokForVedomostKoreshokNo: TIntegerField;
    quKoreshokForVedomostDateKoreshok: TDateTimeField;
    quKoreshokForVedomostSotrudTip: TSmallintField;
    quKoreshokForVedomostSummaZayavkiInKoreshok: TBCDField;
    quKoreshokForVedomostDatePolucheno: TDateTimeField;
    quKoreshokForVedomostPostNo: TSmallintField;
    quKoreshokForVedomostName: TStringField;
    quKoreshokForVedomostCondition: TSmallintField;
    quKoreshokForVedomostDateNakl: TDateTimeField;
    quKoreshokForVedomostNom: TIntegerField;
    quKoreshokForVedomostSummaDolg: TBCDField;
    quKoreshokForVedomostBuh: TSmallintField;
    quKoreshokForVedomostSotrudName: TStringField;
    frxDBKoreshokForVedomost: TfrxDBDataset;
    dsKoreshokForVedomost: TDataSource;
    quKoreshokForVedomostTipName: TStringField;
    quKoreshokForVedomostAddress: TStringField;
    quKoreshoksDateKoreshok: TDateTimeField;
    quKoreshokForVedomostSummaZayavki: TBCDField;
    quSumOplatWOKoreshok: TQuery;
    quSumOplatWOKoreshokSUMMA: TBCDField;
    frxReport2: TfrxReport;
    frxReport3: TfrxReport;
    frxReport4: TfrxReport;
    frxReport1: TfrxReport;
    quKoreshokDateTimeLastUpdate: TDateTimeField;
    acHistory: TAction;
    quKoreshokDateInsert: TDateTimeField;
    quKoreshokCreateUserName: TStringField;
    quKoreshokUpdateUserName: TStringField;
    acHistory1: TMenuItem;
    quKoreshoksAddress: TStringField;
    frxReport5: TfrxReport;
    procedure acExitExecute(Sender: TObject);
    procedure quKoreshokBeforePost(DataSet: TDataSet);
    procedure quKoreshokNaklBeforePost(DataSet: TDataSet);
    procedure PageControl1Change(Sender: TObject);
    procedure acInsExecute(Sender: TObject);
    procedure GetArrayFromString(SelectPost:string);
    procedure AddKoreshok(RecSotrud:TRecAllSotrud;ListPlan : TList; DateKoreshok:TDate);
    procedure AddKoreshokForBlank(BlankKoreshok:TRBlankKoreshok;ListPlan : TList);
    procedure acDelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure acPeriodExecute(Sender: TObject);
    procedure ClearFilters;
    procedure SetClearFilters;
    procedure SetFilters;
    procedure acSotrudExecute(Sender: TObject);
    procedure acPostExecute(Sender: TObject);
    procedure acConditionExecute(Sender: TObject);
    procedure acDelFiltersExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure SelectNewKoreshoks;
    procedure quKoreshokNaklAfterPost(DataSet: TDataSet);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acPrintListExecute(Sender: TObject);
    procedure acAutoPoluchenoExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    function ExistsInListPlan(nPostNo,nTip,nBuh:integer):Boolean;
    procedure acPrintForExpeditorsExecute(Sender: TObject);
    procedure frxReport4GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport5GetValue(const ParName: String;
      var ParValue: Variant);
    procedure AddGenarateKoreshok(ListPlan : TList;SotrudNo:integer);
    procedure quKoreshokNewRecord(DataSet: TDataSet);
    procedure quKoreshokNaklNewRecord(DataSet: TDataSet);
    procedure acVedomostForExpeditionExecute(Sender: TObject);
    procedure acOtchetPoKoreshkamExecute(Sender: TObject);
    procedure AddCountPrint(SelectKoreshoks:string);
    function CheckPrint(KoreshokNo:Integer):boolean;
    procedure acHistoryExecute(Sender: TObject);
  private
    { Private declarations }
  public
     arPostNo : TList;
     arKoreshokNo : array of integer;
     LastKoreshokNo , CurrentCondition : integer;
     GroupName,SearchString , SearchString2, CurrentPosts : string;
     CurrentDateBegin, CurrentDateEnd : TDateTime;
     CurrentSotrud :TRecAllSotrud;
     OneDay : Boolean;
     Conditions: array[1..3] of string;
     RepTitle :string;
     AutoPrint : Boolean;
    { Public declarations }
  end;

var
  fmKoreshok: TfmKoreshok;
  ListPlan : TList;
procedure KoreshokNew;
procedure KoreshokAll;
procedure KoreshokPeriod;
procedure KoreshokPost;
procedure KoreshokSotrud;
procedure KoreshokNow;
procedure ReportKoreshok(No : Byte);
procedure GenerateNewKoreshok(Auto:Boolean=False);
procedure ReportForExpedition(No : Byte);
procedure NewBlankKoreshok;
procedure CloseBlankKoreshok;
procedure ReportKoreshokSotrud;
procedure GenerateNewKoreshokForWeek;

implementation

uses  post1, NaklForKoreshok, Data, Utils, GetDate0, condition,
  PrintKoreshok0, IUtils, GetCountKoreshok0, SelectItem0, SelectDate0,
  HistoryKoreshok0;

{$R *.DFM}


procedure ReportKoreshokSotrud;
var RecSotrud:TRecAllSotrud;
     Period:TPeriodDate;
begin
 RecSotrud := AllSotrud;
 if RecSotrud.No = -1 then Exit;

 Period:=ZapDate(1);
 if Period[1] = 0 then Exit;


 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
       CurrentSotrud := RecSotrud;
       CurrentCondition := 1;
       SetFilters;
       //quKoreshokNakl.Open;
       quKoreshokForVedomost.ParamByName('SotrudNo').AsInteger :=RecSotrud.No;
       quKoreshokForVedomost.ParamByName('DateEnd').AsDate :=Period[1];
       quKoreshokForVedomost.Prepare;
       quKoreshokForVedomost.Open;
       Caption := Caption + '('+DateToStr(Period[1])+')';
       frxReport1.LoadFromFile(PathFR3+'ListKoreshok1.fr3');
       frxReport1.ShowReport;
       //ShowModal;
     finally
       quKoreshok.Close;
       quKoreshokForVedomost.Close;
       Free;
     end;
   end;
end;

procedure CloseBlankKoreshok;
var Koreshok : TRBlankKoreshok;
    SelectPost : string;
begin
 Koreshok :=  GetKoreshok;
 if Koreshok.KoreshokNo = -1 then Exit;

 SelectPost := PostWDolg(Koreshok.Sotrud,False);
 if SelectPost = '' then Exit;

 ListPlan := NaklWDolg(SelectPost,Koreshok.Sotrud);
 if ListPlan.Count = 0 then Exit;

 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
        GetArrayFromString(SelectPost);
        quKoreshok.Open;
        quKoreshokNakl.Open;
        AddKoreshokForBlank(Koreshok,ListPlan);
        quKoreshokNakl.Close;
        quKoreshok.Close;
     finally
       fmKoreshok.Free;
     end;
   end;
end;
procedure NewBlankKoreshok;
var
    RecSotrud:TRecAllSotrud;
    CountKoreshok, i : integer;
begin
 RecSotrud := AllSotrud;
 if RecSotrud.No = -1 then Exit;

 CountKoreshok := GetCountKoreshkov;
 if CountKoreshok = 0 then Exit;
 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
 try
  quKoreshok.Open;
  for i := 1 to CountKoreshok do
   begin
      quKoreshok.Append;
      quKoreshokDateKoreshok.AsDateTime := Data.GetDateTimeFromSQL;
      quKoreshokSotrudNo.AsInteger := RecSotrud.No;
      quKoreshokSotrudTip.AsInteger := RecSotrud.Tip;
      quKoreshokCondition.AsInteger := 1;
      quKoreshokCountPrint.AsInteger := 1;
      quKoreshokCreateUserNo.AsInteger := data.UserNo;
      quKoreshok.Post;
      PrintBlankKoreshok(quKoreshokKoreshokNo.AsInteger,False);
   end;
   quKoreshok.Close;
 finally
   fmKoreshok.Free;
 end;
end;
procedure GenerateNewKoreshok(Auto:Boolean);
var
 Period:TPeriodDate;
 lGener : Boolean;
begin
 Period:=ZapDate(1);
 if Period[1] = 0 then Exit;
 lGener := True;
 ListPlan := NaklWDolgForGenerate(Period[1],Auto);
 if Auto then
  begin
   if ListPlan.Count = 0 then
     Application.MessageBox('Корешков для печати нет.','Авто генерация корешков',MB_OK)
      else
      lGener := (Application.MessageBox(PChar('Новых корешков: '+IntToStr(ListPlan.Count)+'. Генерировать корешки?'),
      'Авто генерация корешков',MB_YESNO)=IDYES);
  end;
 if ListPlan.Count = 0 then Exit;
 if Not lGener then Exit;
 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
       AutoPrint := Auto;
       quKoreshok.Open;
        quKoreshokNakl.Open;
        AddGenarateKoreshok(ListPlan,0);
        quKoreshokNakl.Close;
        quKoreshokNakl.Open;
        quKoreshok.Close;
       if Period[1] = Period[2] then
        begin
         Period[2]:= Period[2]+1;
         OneDay := True;
        end else OneDay := False;
       CurrentDateBegin := Period[1];
       CurrentDateEnd := Period[2];
       SetFilters;
       quKoreshok.Open;
       if Auto then
                 begin
                  if Application.MessageBox(PChar('Печатать корешки?'),'Авто генерация корешков',MB_YESNO)=IDYES then begin
                    SelectNewKoreshoks;
                    acPrint.Execute;
                  end
                   else ShowModal;
                 end
               else ShowModal;
     finally
       quKoreshok.Close;
       quKoreshokNakl.Close;
       Free;
       ListPlan.Free;
     end;
   end;
end;
procedure GenerateNewKoreshokForWeek;
var
 lPrint, Auto : Boolean;
 RecSotrud : TRecAllSotrud;
 EndDayNextWeek,EndDayCurrentWeek, DateEndWeek : TDate;
begin
 RecSotrud := AllSotrud;
 if RecSotrud.No = -1 then Exit;
 EndDayNextWeek    := Date()+14 - DayOfTheWeek(Date()+7);
 EndDayCurrentWeek := Date()+7 - DayOfTheWeek(Date());
 case SelectItem('Выберите период',['Следующая неделя ', 'Текущая неделя']) of
   0 : DateEndWeek := EndDayNextWeek;
   1 : DateEndWeek := EndDayCurrentWeek
   else Exit;
 end;
 lPrint := True;
 Auto := True;
 ListPlan := NaklWDolgForGenerateWeek(DateEndWeek,RecSotrud.No,Auto);
 if Auto then
  begin
   if ListPlan.Count = 0 then
     Application.MessageBox('Корешков для печати нет.','Авто генерация корешков',MB_OK)
      else
      lPrint := (Application.MessageBox(PChar('Новых корешков: '+IntToStr(ListPlan.Count)+'. Генерировать и печатать?'),
      'Авто генерация корешков',MB_YESNO)=IDYES);
  end;
 if ListPlan.Count = 0 then Exit;
 if Not lPrint then Exit;
 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
        AutoPrint := Auto;
        quKoreshok.Open;
        quKoreshokNakl.Open;
        AddGenarateKoreshok(ListPlan,RecSotrud.No);
        quKoreshokNakl.Close;
        quKoreshokNakl.Open;
        quKoreshok.Close;
        OneDay := True;
        CurrentDateBegin := DateEndWeek;
        CurrentDateEnd   := DateEndWeek+1;
        CurrentSotrud := RecSotrud;
        SetFilters;
        quKoreshok.Open;
        if Auto then
                 begin
                   SelectNewKoreshoks;
                   acPrint.Execute;
                 end
               else ShowModal;
     finally
       quKoreshok.Close;
       quKoreshokNakl.Close;
       Free;
       ListPlan.Free;
     end;
   end;
end;

procedure ReportForExpedition(No : Byte);
var
 Period:TPeriodDate;
 RecAllSotrud : TRecAllSotrud;
begin
 Period:=ZapDate(2);
 if Period[1] = 0 then Exit;
 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
       quKoreshokForExpeditos.Close;
       quKoreshokForExpeditos.ParamByName('DateBegin').AsDate := Period[1];
       quKoreshokForExpeditos.ParamByName('DateEnd').AsDate := Period[2];
       case No of
          1: begin
             quKoreshokForExpeditos.MacroByName('_OrderBy').AsString := ' Koreshok.KoreshokNo ';
             quKoreshokForExpeditos.Open;
              RepTitle := 'Отчет экспедиции по корешкам за ';
             if Period[1]=Period[2] then
               RepTitle := RepTitle + DateToStr(Period[1]) + ' г.'
               else RepTitle := RepTitle + ' период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]) + ' г.';
             frxReport4.LoadFromFile(PathFR3+'Vedomost1.fr3');
             frxReport4.ShowReport;
             end;
          2: begin
              case SelectItem('Сортировка',['по номеру', 'по экспедитору','по партнеру','по адресу','по дате']) of
                 0 : quKoreshokForExpeditos.MacroByName('_OrderBy').AsString := ' Koreshok.KoreshokNo ';
                 1 : quKoreshokForExpeditos.MacroByName('_OrderBy').AsString := ' Expeditors.ExpeditorName ';
                 2 : quKoreshokForExpeditos.MacroByName('_OrderBy').AsString := ' Post.Name,AddressPost.Address ';
                 3 : quKoreshokForExpeditos.MacroByName('_OrderBy').AsString := ' AddressPost.Address, Post.Name';
                 4 : quKoreshokForExpeditos.MacroByName('_OrderBy').AsString := ' Koreshok.DateKoreshok ';
              end;
              quKoreshokForExpeditos.Open;
              RepTitle := 'Ведомость для экспедиции по корешкам за ';
              if Period[1]=Period[2] then
                 RepTitle := RepTitle + DateToStr(Period[1]) + ' г.'
                 else RepTitle := RepTitle + ' период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]) + ' г.';
              frxReport4.LoadFromFile(PathFR3+'Vedomost0.fr3');
              frxReport4.ShowReport;
             end;
          3: begin
               quKoreshokForExpeditos.Open;
               RepTitle := 'Список корешков для экспедиции за ';
               if Period[1]=Period[2] then
                 RepTitle := RepTitle + DateToStr(Period[1]) + ' г.'
                 else RepTitle := RepTitle + ' период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]) + ' г.';
               frxReport4.LoadFromFile(PathFR3+'ListKoreshok2.fr3');
               frxReport4.ShowReport;
             end;
          4: begin
              RecAllSotrud := AllSotrud(False);
              if RecAllSotrud.No = -1 then Exit;

              quKoreshokForExpeditos.MacroByName('_where').AsString :=
               quKoreshokForExpeditos.MacroByName('_where').AsString +
                 ' and Expeditors.ExpeditorNo = :ExpeditorNo ';
              quKoreshokForExpeditos.Prepare;
              quKoreshokForExpeditos.ParamByName('ExpeditorNo').AsInteger := RecAllSotrud.No;
              quKoreshokForExpeditos.Open;
              RepTitle := 'Ведомость для экспедитора ' + RecAllSotrud.Name + ' по корешкам за ';
              if Period[1]=Period[2] then
                 RepTitle := RepTitle + DateToStr(Period[1]) + ' г.'
                 else RepTitle := RepTitle + ' период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]) + ' г.';
              frxReport4.LoadFromFile(PathFR3+'Vedomost0.fr3');
              frxReport4.ShowReport;
             end;
       end;
     finally
       quKoreshokForExpeditos.Close;
       Free;
     end;
   end;
end;

procedure ReportKoreshok(No : Byte);
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1] = 0 then Exit;
 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
       if Period[1] = Period[2] then
        begin
         Period[2]:= Period[2]+1;
         OneDay := True;
        end else OneDay := False;
       CurrentDateBegin := Period[1];
       CurrentDateEnd := Period[2];
       //quKoreshokForReports.MacroByName('_where').AsString :=WhereStringPeriod;
       case No of
          1: quKoreshokForReports.MacroByName('_orderby').AsString :='GroupName,SotrudName';
          2: quKoreshokForReports.MacroByName('_orderby').AsString :='Tips,GroupName';
       end;
       quKoreshokForReports.Prepare;
       quKoreshokForReports.ParamByName('DateBegin').AsDate:=CurrentDateBegin;
       quKoreshokForReports.ParamByName('DateEnd').AsDate:=CurrentDateEnd;
       quKoreshokForReports.Open;
       if data.GroupNo <> 0 then
         begin
           quKoreshokForReports.Filter := ' GroupNo = '+ IntToStr(data.GroupNo);
           quKoreshokForReports.Filtered := True;
         end;
       case No of
          1: begin
               frxReport2.LoadFromFile(PathFR3+'StatisticKoreshok0.fr3');
               frxReport2.ShowReport;
             end;
          2: begin
               quSumOplatWOKoreshok.ParamByName('DateBegin').AsDate:=CurrentDateBegin;
               quSumOplatWOKoreshok.ParamByName('DateEnd').AsDate:=CurrentDateEnd;
               quSumOplatWOKoreshok.Open;
               GroupName := quKoreshokForReportsGroupName.AsString;
               frxReport3.LoadFromFile(PathFR3+'StatisticKoreshok1.fr3');
               frxReport3.ShowReport;
             end;
       end;
     finally
       quKoreshokForReports.Close;
       quSumOplatWOKoreshok.Close;
       Free;
     end;
   end;
end;


procedure KoreshokNew;
var RecSotrud:TRecAllSotrud;
    SelectPost : string;
    DateKoreshok : TDate;
begin
 RecSotrud := AllSotrud;
 if RecSotrud.No = -1 then Exit;

 SelectPost := PostWDolg(RecSotrud);
 if SelectPost = '' then Exit;

 ListPlan := NaklWDolg(SelectPost,RecSotrud);
 if ListPlan.Count = 0 then Exit;

 DateKoreshok := SelectDate;
 if DateKoreshok = 0 then Exit;

 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
       CurrentDateBegin := DateKoreshok;
       CurrentDateEnd := DateKoreshok;
       SetFilters;

       GetArrayFromString(SelectPost);
       quKoreshok.Open;
        quKoreshokNakl.Open;
        AddKoreshok(RecSotrud,ListPlan,DateKoreshok);
        quKoreshokNakl.Close;
        quKoreshokNakl.Open;
        quKoreshok.Close;
       quKoreshok.Open;
       ShowModal;
     finally
       quKoreshok.Close;
       quKoreshokNakl.Close;
       Free;
       ListPlan.Free;
     end;
   end;
end;
procedure KoreshokNow;
begin
 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
       CurrentDateBegin := Data.GetDateFromSQL;
       CurrentDateEnd := CurrentDateBegin+1;
       OneDay := True;
       SetFilters;
//       quKoreshokNakl.Open;
       ShowModal;
     finally
       quKoreshok.Close;
       quKoreshokNakl.Close;
       Free;
     end;
   end;
end;

procedure KoreshokPeriod;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1] = 0 then Exit;
 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
       if Period[1] = Period[2] then
        begin
         Period[2]:= Period[2];
         OneDay := True;
        end else OneDay := False;
       CurrentDateBegin := Period[1];
       CurrentDateEnd := Period[2];
       SetFilters;
//       quKoreshokNakl.Open;
       ShowModal;
     finally
       quKoreshok.Close;
       quKoreshokNakl.Close;
       Free;
     end;
   end;
end;
procedure KoreshokPost;
var RecSotrud:TRecAllSotrud;
    SelectPost : string;
begin
 RecSotrud.No := -1;
 RecSotrud.Tip := 2;
 SelectPost :=   PostWDolg(RecSotrud);
 if  SelectPost = '' then Exit;
 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
       CurrentPosts := SelectPost;
       SetFilters;
//       quKoreshokNakl.Open;
       ShowModal;
     finally
       quKoreshok.Close;
       quKoreshokNakl.Close;
       Free;
     end;
   end;
end;
procedure KoreshokSotrud;
var RecSotrud:TRecAllSotrud;
begin
 RecSotrud := AllSotrud;
 if RecSotrud.No = -1 then Exit;

 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
       CurrentSotrud := RecSotrud;
       SetFilters;
//       quKoreshokNakl.Open;
       ShowModal;
     finally
       quKoreshok.Close;
       quKoreshokNakl.Close;
       Free;
     end;
   end;
end;

procedure KoreshokAll;
begin
 fmKoreshok := TfmKoreshok.Create(Application);
 with fmKoreshok do
   begin
     try
       quKoreshok.Open;
       quKoreshokNakl.Open;
       ShowModal;
     finally
       quKoreshok.Close;
       quKoreshokNakl.Close;
       Free;
     end;
   end;
end;

procedure TfmKoreshok.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmKoreshok.quKoreshokBeforePost(DataSet: TDataSet);
begin
 if quKoreshok.State=dsInsert then
  begin
   quKoreshokKoreshokNo.AsInteger:=AutoIncrement(dmDataModule.quWork, 'KoreshokNo', 'Koreshok');
   quKoreshokCreateUserNo.AsInteger := Data.UserNo;
   quKoreshokCountPrint.AsInteger := 0;
   UpdateSQLKoreshok.Apply(ukInsert);
  end
 else
  begin
   quKoreshokDateTimeLastUpdate.AsDateTime := GetDateTimeFromSQL;
   quKoreshokPoluchenoUserNo.AsInteger := Data.UserNo;
   UpdateSQLKoreshok.Apply(ukModify);
  end;
end;

procedure TfmKoreshok.quKoreshokNaklBeforePost(DataSet: TDataSet);
begin
 if quKoreshokNakl.State=dsInsert then UpdateSQLKoreshokNakl.Apply(ukInsert)
                                  else UpdateSQLKoreshokNakl.Apply(ukModify);
end;

procedure TfmKoreshok.PageControl1Change(Sender: TObject);
begin
 if PageControl1.ActivePage=tsNakl then
  begin
  Screen.Cursor:=crHourGlass;
   if quKoreshok.RecordCount > 0 then
    quKoreshokNakl.Filter := 'KoreshokNo = '+ quKoreshokKoreshokNo.AsString ;
   quKoreshokNakl.Filtered := True;
  Screen.Cursor:=crDefault;
  acAutoPolucheno.Visible := True;
  end
 else
  begin
     quKoreshokNakl.Filtered := False;
     acAutoPolucheno.Visible := False;
  end
end;

procedure TfmKoreshok.acInsExecute(Sender: TObject);
var RecSotrud:TRecAllSotrud;
    SelectPost : string;
    DateKoreshok : TDate;
begin
 DateKoreshok := SelectDate;
  if DateKoreshok <> 0 then
   begin
   RecSotrud := AllSotrud;
   if RecSotrud.No <> -1 then
    begin
       SelectPost := PostWDolg(RecSotrud);
       if SelectPost <> '' then
        begin
           ListPlan :=NaklWDolg(SelectPost,RecSotrud);
           if ListPlan.Count <> 0 then
            begin
              GetArrayFromString(SelectPost);
              AddKoreshok(RecSotrud,ListPlan,DateKoreshok);
              quKoreshok.Close;
              quKoreshok.Open;
              quKoreshokNakl.Close;
              quKoreshokNakl.Open;
              SelectNewKoreshoks;
              ListPlan.Free;
            end;
       end;
    end;
  end;
end;

procedure TfmKoreshok.GetArrayFromString(SelectPost:string);
begin
  arPostNo := GetListFromString(SelectPost);
end;

procedure TfmKoreshok.AddKoreshok(RecSotrud:TRecAllSotrud;ListPlan : TList; DateKoreshok:TDate);
var i, n, l,k,m : integer;
    PlanOplata, PlanOplataForCompare : TPlanOplata;
    SumOplat : Real;
    PPostNo : ^Integer;
begin
if ListPlan.Count > 0 then
begin
  SetLength(arKoreshokNo,0);
  m:=0;
  for n :=0 to ListPlan.Count-1 do
     begin
      PlanOplata := ListPlan[n];
      if not PlanOplata.Saved then
        begin
          quKoreshok.Append;
           quKoreshokDateKoreshok.AsDateTime := DateKoreshok;//dmDataModule.GetDateTimeFromServer;
           quKoreshokSotrudNo.AsInteger := RecSotrud.No;
           quKoreshokSotrudTip.AsInteger := PlanOplata.Tip;
           quKoreshokPostNo.AsInteger := PlanOplata.PostNo;
           quKoreshokCondition.AsInteger := 1;
          quKoreshok.Post;

          quKoreshokNakl.Append;
             quKoreshokNaklKoreshokNo.AsInteger := quKoreshokKoreshokNo.AsInteger;
             quKoreshokNaklNaklNo.AsInteger := PlanOplata.NaklNo;
             quKoreshokNaklSummaZayavki.AsFloat := PlanOplata.Oplata;
          quKoreshokNakl.Post;
          PlanOplata.Saved := True;
          ListPlan[n] := PlanOplata;
         for i := n + 1 to ListPlan.Count-1 do
           begin
              PlanOplataForCompare := ListPlan[i];
              if not PlanOplataForCompare.Saved then
                if (PlanOplataForCompare.PostNo = PlanOplata.PostNo) AND
                   (PlanOplataForCompare.AddressNo = PlanOplata.AddressNo) AND
                   (PlanOplataForCompare.Buh = PlanOplata.Buh) AND
                   (PlanOplataForCompare.Tip = PlanOplata.Tip) then
                   begin
                    quKoreshokNakl.Append;
                       quKoreshokNaklKoreshokNo.AsInteger := quKoreshokKoreshokNo.AsInteger;
                       quKoreshokNaklNaklNo.AsInteger := PlanOplataForCompare.NaklNo;
                       quKoreshokNaklSummaZayavki.AsFloat := PlanOplataForCompare.Oplata;
                    quKoreshokNakl.Post;
                    PlanOplataForCompare.Saved := True;
                    ListPlan[i] := PlanOplataForCompare;
                   end;
           end;
         SetLength(arKoreshokNo,m+1);
         LastKoreshokNo := quKoreshokKoreshokNo.AsInteger;
         arKoreshokNo[m] := LastKoreshokNo;
         m:=m+1;
        end;
     end;
end;


{
SetLength(arKoreshokNo,0);
m:=0;
for i := 0 to arPostNo.Count-1 do
  begin
     PPostNo := arPostNo[i];
     for k := 1 to 3 do
     for l := 1 to 2 do
     if ExistsInListPlan(PPostNo^, l, k) then
      begin
            quKoreshok.Append;
            quKoreshokDateKoreshok.AsDateTime := DateKoreshok;//dmDataModule.GetDateTimeFromServer;
            quKoreshokSotrudNo.AsInteger := RecSotrud.No;
            quKoreshokSotrudTip.AsInteger := l;

            quKoreshokPostNo.AsInteger := PPostNo^;
            quKoreshokCondition.AsInteger := 1;
            quKoreshok.Post;
            SumOplat := 0;
            for n :=0 to ListPlan.Count-1 do
              begin
                PlanOplata := ListPlan[n];
                if  (PPostNo^ = PlanOplata.PostNo) and (k = PlanOplata.Buh) and (l = PlanOplata.Tip) then
                   begin
                    quKoreshokNakl.Append;
                      quKoreshokNaklKoreshokNo.AsInteger := quKoreshokKoreshokNo.AsInteger;
                      quKoreshokNaklNaklNo.AsInteger := PlanOplata.NaklNo;
                      SumOplat := SumOplat + PlanOplata.Oplata;
                      quKoreshokNaklSummaZayavki.AsFloat := PlanOplata.Oplata;
                    quKoreshokNakl.Post;
                   end;
              end;
            quKoreshok.Edit;
              quKoreshokSummaZayavki.AsFloat := SumOplat;
            quKoreshok.Post;
            SetLength(arKoreshokNo,m+1);
            LastKoreshokNo := quKoreshokKoreshokNo.AsInteger;
            arKoreshokNo[m] := LastKoreshokNo;
            m:=m+1;
      end;
  end;                      }
end;

procedure TfmKoreshok.AddKoreshokForBlank(BlankKoreshok:TRBlankKoreshok;ListPlan : TList);
var n : integer;
    PlanOplata : TPlanOplata;
    SumOplat : Double;
    PPostNo : ^Integer;
begin
 PPostNo := arPostNo[0];
 if ExistsInListPlan(PPostNo^,BlankKoreshok.Sotrud.Tip,-1)  then
  begin
    SumOplat := 0;
    dmDataModule.quWork.close;
    dmDataModule.quWork.SQL.Clear;
    dmDataModule.quWork.SQL.Add(
      'Insert into KoreshokNakl(KoreshokNo,NaklNo,SummaZayavki,SummaPolucheno) '+
      '            VALUES(:KoreshokNo, :NaklNo, :Summa, :Summa) ');
    dmDataModule.quWork.Prepare;
    for n :=0 to ListPlan.Count-1 do
      begin
        PlanOplata := ListPlan[n];
        dmDataModule.quWork.ParamByName('KoreshokNo').AsInteger :=BlankKoreshok.KoreshokNo;
        dmDataModule.quWork.ParamByName('NaklNo').AsInteger := PlanOplata.NaklNo;
        dmDataModule.quWork.ParamByName('Summa').AsFloat := PlanOplata.Oplata;
        dmDataModule.quWork.ExecSQL;
        SumOplat := SumOplat + PlanOplata.Oplata;
      end;
      dmDataModule.quWork.close;
      dmDataModule.quWork.SQL.Clear;
      dmDataModule.quWork.SQL.Add(
      'Update Koreshok '+
      'set PostNo = :PostNo, '+
      '    DatePolucheno = GetDate(), '+
      '    CountPrint = 1, '+
      '    Condition = 2, '+
      '    SummaZayavki = :Summa, '+
      '    SummaPolucheno = :Summa, '+
      '    PoluchenoUserNo = :PoluchenoUserNo '+
      '    where KoreshokNo = :KoreshokNo ');
      dmDataModule.quWork.Prepare;
      dmDataModule.quWork.ParamByName('PostNo').AsInteger :=PPostNo^;
      dmDataModule.quWork.ParamByName('PoluchenoUserNo').AsInteger := data.UserNo;
      dmDataModule.quWork.ParamByName('Summa').AsFloat := SumOplat;
      dmDataModule.quWork.ParamByName('KoreshokNo').AsInteger := BlankKoreshok.KoreshokNo;
      dmDataModule.quWork.ExecSQL;
      dmDataModule.quWork.close;
      dmDataModule.quWork.SQL.Clear;
  end;
end;

procedure TfmKoreshok.acDelExecute(Sender: TObject);
var KoreshokNo : integer;
begin
{ if CompareDateInMinutes(dmDataModule.GetDateTimeFromServer,
      quKoreshokDateKoreshok.AsDateTime) < TimeOutInMinutes then
   begin
     if Application.MessageBox('Отметить корешок, вы уверены ?','Корешок не оплачен',MB_YESNO)=IDYES then
        begin
          dmDataModuleNS.quWork.SQL.Clear;
          dmDataModuleNS.quWork.SQL.Add('delete from KoreshokNakl where KoreshokNo = :KoreshokNo');
          dmDataModuleNS.quWork.Prepare;
          dmDataModuleNS.quWork.ParamByName('KoreshokNo').asInteger := quKoreshokKoreshokNo.AsInteger;
          dmDataModuleNS.quWork.ExecSQL;
          dmDataModuleNS.quWork.Close;
          UpdateSQLKoreshok.Apply(ukDelete);

          quKoreshok.Close;
          quKoreshok.Open;
          quKoreshokNakl.Close;
          quKoreshokNakl.Open;
        end;
   end
   else }
   begin
   if quKoreshokCondition.AsInteger = 1 then
       begin
         if Application.MessageBox('Пометить корешок, вы уверены ?','Корешок не оплачен',MB_YESNO)=IDYES then
           begin
             KoreshokNo := quKoreshokKoreshokNo.AsInteger;
             quKoreshok.Edit;
              quKoreshokCondition.AsInteger := 3;
              quKoreshokDatePolucheno.AsDateTime := Now();
             quKoreshok.Post;
             quKoreshok.Close;
             quKoreshok.Open;
             quKoreshok.Locate('KoreshokNo',KoreshokNo,[]);
           end;
         end else Application.MessageBox('Удаление невозможно!','Корешок закрыт',MB_OK);
   end;
end;

procedure TfmKoreshok.FormShow(Sender: TObject);
begin
  PageControl1.ActivePage := tsKoreshok;
  RxDBGrid1.SetFocus;
  RxDBGrid1.Col := 3;
  SelectNewKoreshoks;
end;

procedure TfmKoreshok.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 SetSortingInRxDBGrid(quKoreshok, RxDBGrid1, ACol,'KoreshokNo', quKoreshokKoreshokNo.AsInteger);
end;

procedure TfmKoreshok.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 SelectRowInRxDBGridKeyDown(RxDBGrid1,Key,SearchString);
 case Key of
  VK_ESCAPE: acExitExecute(Sender);
 end;
end;

procedure TfmKoreshok.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInRxDBGridKeyPress(RxDBGrid1,Key, SearchString,False);
end;

procedure TfmKoreshok.acPeriodExecute(Sender: TObject);
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1] <> 0 then
 begin
     if Period[1] = Period[2] then
      begin
        Period[2]:= Period[2]+1;
        OneDay := True;
      end else OneDay := False;
     CurrentDateBegin := Period[1];
     CurrentDateEnd := Period[2];
     SetFilters;
 end;
end;
procedure TfmKoreshok.ClearFilters;
var GroupsString :string;
begin
 if (data.GroupNo <> 0) or (Trim(data.UsersGroups) <> '') then
    begin
      if (Trim(data.UsersGroups) <> '') then
          GroupsString:= '('+WhereStringGroup+ 'or (Sotrud.GroupNo in '+data.UsersGroups+')) '
      else
          GroupsString:= WhereStringGroup;
//      ShowMessage(GroupsString);
      quKoreshok.MacroByName('_where').AsString :=GroupsString;
      quKoreshok.Prepare;
      quKoreshok.ParamByName('GroupNo').AsInteger :=data.GroupNo;
      Caption := 'Корешки по группе № ' + IntToStr(data.GroupNo);
    end;
 OneDay := False;
 CurrentDateBegin := 0;
 CurrentDateEnd :=0;
 CurrentPosts := '';
 CurrentSotrud.No := -1;
 CurrentCondition := 0;
end;

procedure TfmKoreshok.SetFilters;
var WhereAllString : String;
    KoreshokNo : integer;
begin
WhereAllString := '';
 if (data.GroupNo <> 0) or (Trim(data.UsersGroups) <> '') then
  begin
      if (Trim(data.UsersGroups) <> '') then
          WhereAllString:= '('+WhereStringGroup+ 'or (Sotrud.GroupNo in '+data.UsersGroups+')) '
      else
          WhereAllString:= WhereStringGroup;
  end;

if CurrentDateBegin <> 0 then
   if WhereAllString <> '' then  WhereAllString := WhereAllString +
                                   ' and '+ WhereStringPeriod
                            else  WhereAllString := WhereStringPeriod;
if CurrentPosts <> '' then
   begin
     if WhereAllString <> '' then WhereAllString := WhereAllString +
                               ' and '+ WhereStringPost + CurrentPosts
                             else WhereAllString := WhereStringPost +
                                CurrentPosts;
   end;
if  CurrentSotrud.No <> -1 then
   begin
     if WhereAllString <> '' then WhereAllString := WhereAllString +
                               ' and '+ WhereStringSotrud
                             else WhereAllString := WhereStringSotrud;
   end;
if CurrentCondition <> 0 then
   begin
     if WhereAllString <> '' then WhereAllString := WhereAllString +
                               ' and '+ WhereStringCondition
                             else WhereAllString := WhereStringCondition;
   end;
Screen.Cursor:=crHourGlass;
KoreshokNo := quKoreshokKoreshokNo.AsInteger;
if  WhereAllString = '' then WhereAllString := '0=0';
quKoreshok.Close;
quKoreshok.MacroByName('_where').asString := WhereAllString;
quKoreshok.Prepare;

quKoreshokNakl.Close;
quKoreshokNakl.MacroByName('_where').asString := WhereAllString;
quKoreshokNakl.Prepare;

Caption := 'Корешки';
if  WhereAllString <> '' then
 begin
    if (data.GroupNo <> 0) or (Trim(data.UsersGroups) <> '') then
      begin
        quKoreshok.ParamByName('GroupNo').AsInteger :=data.GroupNo;
        quKoreshokNakl.ParamByName('GroupNo').AsInteger :=data.GroupNo;
        Caption := Caption + ' по группе № ' + IntToStr(data.GroupNo);
      end;
    if CurrentDateBegin <> 0 then
       begin
         quKoreshok.ParamByName('DateBegin').AsDate:=CurrentDateBegin;
         quKoreshok.ParamByName('DateEnd').AsDate:=CurrentDateEnd;
         quKoreshokNakl.ParamByName('DateBegin').AsDate:=CurrentDateBegin;
         quKoreshokNakl.ParamByName('DateEnd').AsDate:=CurrentDateEnd;
         if OneDay then Caption := Caption + ' за '+ DateToStr(CurrentDateBegin)
                   else Caption := Caption + ' c ' + DateToStr(CurrentDateBegin)+' по '+DateToStr(CurrentDateEnd);
       end;
    if  CurrentSotrud.No <> -1 then
       begin
         quKoreshok.ParamByName('SotrudNo').AsInteger:=CurrentSotrud.No;
         quKoreshok.ParamByName('SotrudTip').AsInteger:=CurrentSotrud.Tip;
         quKoreshokNakl.ParamByName('SotrudNo').AsInteger:=CurrentSotrud.No;
         quKoreshokNakl.ParamByName('SotrudTip').AsInteger:=CurrentSotrud.Tip;
         Caption := Caption + ' сотрудник: ' + CurrentSotrud.Name;
       end;
    if CurrentCondition <> 0 then
       begin
           Caption := Caption + ' ('+Conditions[CurrentCondition]+') ';
           quKoreshok.ParamByName('Condition').AsInteger:=CurrentCondition;
           quKoreshokNakl.ParamByName('Condition').AsInteger:=CurrentCondition;
       end;
 end;
quKoreshok.Open;
quKoreshokNakl.Open;
quKoreshok.Locate('KoreshokNo',KoreshokNo,[]);
Screen.Cursor:=crDefault;
end;

procedure TfmKoreshok.SetClearFilters;
begin
 ClearFilters;
 SetFilters;
end;

procedure TfmKoreshok.acSotrudExecute(Sender: TObject);
begin
 CurrentSotrud := AllSotrud;
 SetFilters;
end;

procedure TfmKoreshok.acPostExecute(Sender: TObject);
begin
// CurrentSotrud := AllSotrud;
 CurrentSotrud.No := -1;
 CurrentSotrud.Tip := 2;
 CurrentPosts := PostWDolg(CurrentSotrud);
 SetFilters;
end;

procedure TfmKoreshok.acConditionExecute(Sender: TObject);
begin
  CurrentCondition := SelectCondition;
  SetFilters;
end;

procedure TfmKoreshok.acDelFiltersExecute(Sender: TObject);
begin
  SetClearFilters;
end;

procedure TfmKoreshok.acPrintExecute(Sender: TObject);
var rec, SelectKoreshoks : string;
    i : integer;
begin
  SelectKoreshoks := '()';
  case data.PrinterTip of
    0: begin  // Матричный
        if RxDBGrid1.SelectedRows.Count = 0 then
         begin
          if CheckPrint(quKoreshokKoreshokNo.AsInteger) then
          PrintKoreshok(quKoreshokKoreshokNo.AsInteger ,True);
          // AddCountPrint('('+quKoreshokKoreshokNo.AsString+')');
         end
        else
          with quKoreshok do
          begin
           Rec:=Bookmark;
           DisableControls;
             for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
                begin
                  Bookmark:=RxDBGrid1.SelectedRows[i];
                  if CheckPrint(quKoreshokKoreshokNo.AsInteger) then
                    begin
                     PrintKoreshok(quKoreshokKoreshokNo.AsInteger ,False);
                     //AddCountPrint('('+quKoreshokKoreshokNo.AsString+')');
                    end;
                end;
             Bookmark:=Rec;
           EnableControls;
          end;
       end;
    1: begin // Лазерный
        if not AutoPrint then
         begin
          if RxDBGrid1.SelectedRows.Count = 0 then
             begin
               if CheckPrint(quKoreshokKoreshokNo.AsInteger) then
                SelectKoreshoks := '('+quKoreshokKoreshokNo.AsString+')';
             end
          else
          begin
           with quKoreshok do
            begin
               Rec:=Bookmark;
               DisableControls;
               SelectKoreshoks := '(';
               for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
                  begin
                    Bookmark:=RxDBGrid1.SelectedRows[i];
                    if CheckPrint(quKoreshokKoreshokNo.AsInteger) then
                      begin
                        if SelectKoreshoks <> '(' then SelectKoreshoks := SelectKoreshoks+',';
                        SelectKoreshoks := SelectKoreshoks +
                        quKoreshokKoreshokNo.AsString;
                      end;
                  end;
               Bookmark:=Rec;
               SelectKoreshoks := SelectKoreshoks +')';
               EnableControls;
            end;
          end;
         end
         else
         begin
         SelectKoreshoks := '(';
         for i := 0 to Length(arKoreshokNo)-1 do
           begin
              if CheckPrint(arKoreshokNo[i]) then
                begin
                  if SelectKoreshoks <> '(' then SelectKoreshoks := SelectKoreshoks+',';
                  SelectKoreshoks := SelectKoreshoks +IntToStr(arKoreshokNo[i]);
                end;
           end;
           SelectKoreshoks := SelectKoreshoks +')';
         end;
            if SelectKoreshoks <> '()' then
              begin
                quKoreshoks.Close;
                quKoreshoks.MacroByName('_where').asString :=
                'Koreshok.KoreshokNo IN '+SelectKoreshoks;
                quKoreshoks.Prepare;
                quKoreshoks.Open;
                 frxReport5.LoadFromFile(PathFR3+'Koreshoks0.fr3');
                 frxReport5.PrepareReport;
                 if not quKoreshoks.IsEmpty then
                  begin
                   if AutoPrint then frxReport5.Print
                   //PrintPreparedReport(1,100,1,True)
                                else frxReport5.ShowPreparedReport;
                  end;
                AddCountPrint(SelectKoreshoks);
                quKoreshoks.Close;
              end;
       end;
  end;
end;

procedure TfmKoreshok.SelectNewKoreshoks;
var i : integer;
begin
   for i := 0 to Length(arKoreshokNo)-1 do
     begin
       quKoreshok.Locate('KoreshokNo',arKoreshokNo[i],[]);
       RxDBGrid1.SelectedRows.CurrentRowSelected := True;
     end;
end;

procedure TfmKoreshok.quKoreshokNaklAfterPost(DataSet: TDataSet);
var Summa : Double;
begin
   with dmDataModule do
    begin
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('select SummaPolucheno from Koreshok where KoreshokNo=:KoreshokNo');
      quWork.Prepare;
      quWork.ParamByName('KoreshokNo').AsInteger := quKoreshokNaklKoreshokNo.AsInteger;
      quWork.Open;
      Summa := quWork.FieldByName('SummaPolucheno').AsFloat;
      quWork.Close;
    end;
   quKoreshok.Edit;
   quKoreshokSummaPolucheno.AsFloat := Summa;
   if quKoreshokSummaPolucheno.AsFloat = 0
          then
            begin
              quKoreshokCondition.AsInteger := 1;
              quKoreshokCond.AsString := 'открыт';
              quKoreshokDatePolucheno.Clear;
              quKoreshokPoluchenoUserNo.AsInteger :=0;
            end
          else
           begin
             quKoreshokCondition.AsInteger := 2;
             quKoreshokDatePolucheno.AsDateTime := Data.GetDateTimeFromSQL;
             quKoreshokPoluchenoUserNo.AsInteger := Data.UserNo;
             quKoreshokCond.AsString := 'закрыт';
           end;
  quKoreshok.Post;
end;

procedure TfmKoreshok.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
if ParName = 'RepTitle' then ParValue := Caption;
end;

procedure TfmKoreshok.acPrintListExecute(Sender: TObject);
begin
 quKoreshok.DisableConstraints;
 frxReport1.LoadFromFile(PathFR3+'ListKoreshok.fr3');
 frxReport1.ShowReport;
 quKoreshok.EnableConstraints;
end;

procedure TfmKoreshok.acAutoPoluchenoExecute(Sender: TObject);
var Rec : string;
    i : integer;
begin
if PageControl1.ActivePage = tsNakl then
begin
 with quKoreshokNakl do
  begin
   Rec:=Bookmark;
   DisableControls;
   if DBGridEh1.SelectedRows.Count=0 then
    begin
       Edit;
         quKoreshokNaklSummaPolucheno.AsFloat := quKoreshokNaklSummaZayavki.AsFloat;
       Post;
    end
    else
     begin
       First;
       for i:=0 to DBGridEh1.SelectedRows.Count-1 do
          begin
            Bookmark:=DBGridEh1.SelectedRows[i];
            Edit;
              quKoreshokNaklSummaPolucheno.AsFloat := quKoreshokNaklSummaZayavki.AsFloat;
            Post;
          end;
     end;
   Bookmark:=Rec;
   EnableControls;
   end;
 end;
end;

procedure TfmKoreshok.FormCreate(Sender: TObject);
begin
  ClearFilters;
  Conditions[1] := 'открытые';
  Conditions[2] := 'закрытые';
  Conditions[3] := 'утерянные';
  if Data.CodeAccess > 2 then
   acPrint.Enabled := False;
end;

procedure TfmKoreshok.FormDestroy(Sender: TObject);
begin
//FreeListItems(arPostNo);
arPostNo.Free;
end;

procedure TfmKoreshok.DBGridEh1DblClick(Sender: TObject);
begin
  acAutoPoluchenoExecute(Sender);
end;

procedure TfmKoreshok.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SetSortingInDBGridEh(quKoreshokNakl, DBGridEh1, ACol,'NaklNo', quKoreshokNaklNaklNo.AsInteger);
end;

procedure TfmKoreshok.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1,Key,SearchString2);
 case Key of
   VK_ESCAPE: acExitExecute(Sender);
   VK_TAB: if (Shift = [ssCtrl]) then PageControl1.ActivePage := tsKoreshok;
 end;

end;

procedure TfmKoreshok.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
   SearchInDBGridEhKeyPress(DBGridEh1,Key, SearchString2,False);
end;

procedure TfmKoreshok.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
 var DateString : string;
begin
 if OneDay then DateString := ' за '+ DatetoStr(CurrentDateBegin)
           else DateString := ' за период с '+ DatetoStr(CurrentDateBegin)+
                              ' по '+ DatetoStr(CurrentDateEnd);
 if ParName = 'RepTitle' then ParValue := 'Статистика по сотрудниркам о состоянии выданных корешков на оплату'+
     DateString;
end;

procedure TfmKoreshok.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
 var DateString : string;
begin
 if OneDay then DateString := ' за '+ DatetoStr(CurrentDateBegin)
           else DateString := ' за период с '+ DatetoStr(CurrentDateBegin)+
                              ' по '+ DatetoStr(CurrentDateEnd);
 if ParName = 'RepTitle' then ParValue := 'Общая статистика по группам сотрудников о состоянии выданных корешков на оплату'+
     DateString;
 if ParName = 'GroupName' then
   begin
     ParValue := GroupName;
     GroupName := quKoreshokForReportsGroupName.AsString;
   end;
 if ParName = 'OplatWOKoreshok' then
   begin
    ParValue := quSumOplatWOKoreshokSUMMA.AsCurrency;
   end;

end;

function TfmKoreshok.ExistsInListPlan(nPostNo, nTip, nBuh: integer): Boolean;
var n : integer;
    PlanOplata : TPlanOplata;
begin
Result := False;
for n :=0 to ListPlan.Count-1 do
  begin
    PlanOplata := ListPlan[n];
    if (PlanOplata.PostNo = nPostNo) and
       (PlanOplata.Tip = nTip) and
       ((PlanOplata.Buh = nBuh) or (nBuh = -1))  then Result := True;
  end;
end;

procedure TfmKoreshok.acPrintForExpeditorsExecute(Sender: TObject);
var
   Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1] = 0 then Exit;
 quKoreshokForExpeditos.Close;
 quKoreshokForExpeditos.ParamByName('DateBegin').AsDate := Period[1];
 quKoreshokForExpeditos.ParamByName('DateEnd').AsDate := Period[2];
 quKoreshokForExpeditos.Open;
 RepTitle := 'Список корешков для экспедиции за ';
 if Period[1]=Period[2] then
   RepTitle := RepTitle + DateToStr(Period[1]) + ' г.'
   else RepTitle := RepTitle + ' период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]) + ' г.';
 frxReport4.LoadFromFile(PathFR3+'ListKoreshok2.fr3');
 frxReport4.ShowReport;
quKoreshokForExpeditos.Close;
end;

procedure TfmKoreshok.frxReport4GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName = 'RepTitle' then ParValue := RepTitle;
end;

procedure TfmKoreshok.frxReport5GetValue(const ParName: String;
  var ParValue: Variant);
begin
   if ParName = 'SotrudName'
    then ParValue := quKoreshoksSotrudName.asString;
   if ParName = 'NameLong'
    then ParValue := quKoreshoksNameLong.asString;
   if ParName = 'Address'
    then ParValue := quKoreshoksAddress.asString;
   if ParName = 'Metka'
     then
      begin
        case quKoreshoksBuh.AsInteger of
          1: ParValue := 'о';
          2: ParValue := 'БН';
          3: ParValue := 'К';
        end;
      end;
   if ParName = 'KoreshokNo'
    then ParValue := quKoreshoksKoreshokNo.AsInteger;
   if ParName = 'DateKoreshok'
    then ParValue := quKoreshoksDateKoreshok.AsDateTime;

end;
procedure TfmKoreshok.AddGenarateKoreshok(ListPlan : TList;SotrudNo:integer);
var n : integer;
    PlanOplata : TPlanOplata;
begin
SetLength(arKoreshokNo,0);
 for n :=0 to ListPlan.Count-1 do
  begin
    PlanOplata := ListPlan[n];
    quKoreshok.Append;
        quKoreshokDateKoreshok.AsDateTime := PlanOplata.DateNakl; //dmDataModule.GetDateTimeFromServer;
        quKoreshokSotrudNo.AsInteger := SotrudNo; // Для экспедиции
        quKoreshokSotrudTip.AsInteger := PlanOplata.Tip;
        quKoreshokPostNo.AsInteger := PlanOplata.PostNo;
        quKoreshokSummaZayavki.AsFloat := PlanOplata.Oplata;
        quKoreshokCondition.AsInteger := 1;
    quKoreshok.Post;
    quKoreshokNakl.Append;
        quKoreshokNaklKoreshokNo.AsInteger := quKoreshokKoreshokNo.AsInteger;
        quKoreshokNaklNaklNo.AsInteger := PlanOplata.NaklNo;
        quKoreshokNaklSummaZayavki.AsFloat := PlanOplata.Oplata;
    quKoreshokNakl.Post;
    SetLength(arKoreshokNo,n+1);
    LastKoreshokNo := quKoreshokKoreshokNo.AsInteger;
    arKoreshokNo[n] := LastKoreshokNo;
  end;
end;

procedure TfmKoreshok.quKoreshokNewRecord(DataSet: TDataSet);
begin
  quKoreshokSummaPolucheno.AsFloat  := 0;
  quKoreshokCreateUserNo.AsInteger := Data.UserNo;
  quKoreshokDateInsert.AsDateTime := GetDateTimeFromSQL;
end;


procedure TfmKoreshok.quKoreshokNaklNewRecord(DataSet: TDataSet);
begin
  quKoreshokNaklSummaPolucheno.AsFloat  := 0;
end;

procedure TfmKoreshok.acVedomostForExpeditionExecute(Sender: TObject);
var
   Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1] = 0 then Exit;
 quKoreshokForExpeditos.Close;
 quKoreshokForExpeditos.ParamByName('DateBegin').AsDate := Period[1];
 quKoreshokForExpeditos.ParamByName('DateEnd').AsDate := Period[2];
 quKoreshokForExpeditos.MacroByName('_OrderBy').AsString := ' Koreshok.KoreshokNo ';
 quKoreshokForExpeditos.Open;
  RepTitle := 'Ведомость для экспедиции по корешкам за ';
 if Period[1]=Period[2] then
   RepTitle := RepTitle + DateToStr(Period[1]) + ' г.'
   else RepTitle := RepTitle + ' период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]) + ' г.';
 frxReport4.LoadFromFile(PathFR3+'Vedomost0.fr3');
 frxReport4.ShowReport;
 quKoreshokForExpeditos.Close;
end;

procedure TfmKoreshok.acOtchetPoKoreshkamExecute(Sender: TObject);
var
   Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1] = 0 then Exit;
 quKoreshokForExpeditos.Close;
 quKoreshokForExpeditos.ParamByName('DateBegin').AsDate := Period[1];
 quKoreshokForExpeditos.ParamByName('DateEnd').AsDate := Period[2];
 quKoreshokForExpeditos.MacroByName('_OrderBy').AsString := ' Koreshok.KoreshokNo ';
 quKoreshokForExpeditos.Open;
  RepTitle := 'Отчет экспедиции по корешкам за ';
 if Period[1]=Period[2] then
   RepTitle := RepTitle + DateToStr(Period[1]) + ' г.'
   else RepTitle := RepTitle + ' период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]) + ' г.';
 frxReport4.LoadFromFile(PathFR3+'Vedomost1.fr3');
 frxReport4.ShowReport;
 quKoreshokForExpeditos.Close;
end;

procedure TfmKoreshok.AddCountPrint(SelectKoreshoks: string);
begin
  with dmDataModule do
    begin
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add(' update Koreshok set CountPrint = CountPrint + 1 '+
                     ' Where KoreshokNo in '+SelectKoreshoks);
      quWork.Prepare;
      quWork.ExecSQL;
      quWork.Close;
    end;
end;

function TfmKoreshok.CheckPrint(KoreshokNo: Integer): boolean;
begin
  with dmDataModule do
    begin
{      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add(' select KoreshokNo, DateKoreshok, CountPrint from Koreshok '+
                     ' Where KoreshokNo = :KoreshokNo ');
      quWork.Prepare;
      quWork.ParamByName('KoreshokNo').AsInteger := KoreshokNo;
      quWork.Open;
      if quWork.FieldByName('CountPrint').AsInteger > 0 then
          begin
            Application.MessageBox(PChar('Корешкок № '+
            quWork.FieldByName('KoreshokNo').AsString+ ' от '+
            quWork.FieldByName('DateKoreshok').AsString+
            ' уже печатался. Повторная печать не возможна!'),
            'Печать корешков',MB_OK);
            Result:=False;
          end
          else}
      Result := True;
//      quWork.Close;
    end;
end;

procedure TfmKoreshok.acHistoryExecute(Sender: TObject);
begin
  HistoryKoreshok;
end;

end.
