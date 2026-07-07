unit ScheduleDemandDetail0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, Grids, DBGridEh, StdCtrls, DBCtrls, ComCtrls, ToolWin,
  DBTables, DB, Menus,DateUtils, frxClass, frxExportXLS, frxDBSet;

type
  TfmScheduleDemandDetail = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton4: TToolButton;
    CoolBar1: TCoolBar;
    DBText2: TDBText;
    DBText3: TDBText;
    Label1: TLabel;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aAdd: TAction;
    aEdit: TAction;
    aExit: TAction;
    aDel: TAction;
    aReculc: TAction;
    acPrintlist: TAction;
    acPrintlistWide: TAction;
    acDelTP: TAction;
    spMonthScheduleDemand: TStoredProc;
    dsMonthScheduleDemand: TDataSource;
    UpdateSQL1: TUpdateSQL;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    spMonthScheduleDemandOKPO: TStringField;
    spMonthScheduleDemandName: TStringField;
    spMonthScheduleDemandd1: TBooleanField;
    spMonthScheduleDemandd2: TBooleanField;
    spMonthScheduleDemandd3: TBooleanField;
    spMonthScheduleDemandd4: TBooleanField;
    spMonthScheduleDemandd5: TBooleanField;
    spMonthScheduleDemandd6: TBooleanField;
    spMonthScheduleDemandd7: TBooleanField;
    spMonthScheduleDemandd8: TBooleanField;
    spMonthScheduleDemandd9: TBooleanField;
    spMonthScheduleDemandd10: TBooleanField;
    spMonthScheduleDemandd11: TBooleanField;
    spMonthScheduleDemandd12: TBooleanField;
    spMonthScheduleDemandd13: TBooleanField;
    spMonthScheduleDemandd14: TBooleanField;
    spMonthScheduleDemandd15: TBooleanField;
    spMonthScheduleDemandd16: TBooleanField;
    spMonthScheduleDemandd17: TBooleanField;
    spMonthScheduleDemandd18: TBooleanField;
    spMonthScheduleDemandd19: TBooleanField;
    spMonthScheduleDemandd20: TBooleanField;
    spMonthScheduleDemandd21: TBooleanField;
    spMonthScheduleDemandd22: TBooleanField;
    spMonthScheduleDemandd23: TBooleanField;
    spMonthScheduleDemandd24: TBooleanField;
    spMonthScheduleDemandd25: TBooleanField;
    spMonthScheduleDemandd26: TBooleanField;
    spMonthScheduleDemandd27: TBooleanField;
    spMonthScheduleDemandd28: TBooleanField;
    spMonthScheduleDemandd29: TBooleanField;
    spMonthScheduleDemandd30: TBooleanField;
    spMonthScheduleDemandd31: TBooleanField;
    quUpdate: TQuery;
    N2: TMenuItem;
    frxDBDataset1: TfrxDBDataset;
    frxXLSExport1: TfrxXLSExport;
    frxReport1: TfrxReport;
    procedure aExitExecute(Sender: TObject);
    procedure spMonthScheduleDemandd1Change(Sender: TField);
    procedure aAddExecute(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    { Public declarations }
   DaysInMonth: integer;
   RepTitle : string;

  end;

var
  fmScheduleDemandDetail: TfmScheduleDemandDetail;
  procedure ScheduleDemandDetail;

implementation
uses ScheduleDemand0,data0,SelectPostForSchedule0;

{$R *.dfm}
procedure ScheduleDemandDetail;
var i, SunDay : Word;
begin
 fmScheduleDemandDetail:=TfmScheduleDemandDetail.Create(Application);
 with fmScheduleDemandDetail do
  begin
  try
   spMonthScheduleDemand.Close;
   spMonthScheduleDemand.ParamByName('@ScheduleDemandNo').AsInteger:= fmScheduleDemand.quScDemandScheduleDemandNo.AsInteger;
   spMonthScheduleDemand.Open;

   DaysInMonth := DaysInAMonth(fmScheduleDemand.quScDemandYearNo.AsInteger,fmScheduleDemand.quScDemandMonthNo.AsInteger);
   for i := DaysInMonth +1 to DBGridEh1.Columns.Count-1 do DBGridEh1.Columns[i].Visible := False;
   SunDay := DayOfTheMonth(EncodeDateMonthWeek(fmScheduleDemand.quScDemandYearNo.AsInteger,fmScheduleDemand.quScDemandMonthNo.AsInteger, 1,7));
   if SunDay > 7 then Sunday := Sunday - 7;
   while SunDay < DBGridEh1.Columns.Count do begin  DBGridEh1.Columns[SunDay].Color := clSkyBlue; SunDay:=Sunday+7; end;

   ShowModal;

  finally
   spMonthScheduleDemand.Close;
   fmScheduleDemandDetail.Free;
  end;
  end;
end;

procedure TfmScheduleDemandDetail.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmScheduleDemandDetail.spMonthScheduleDemandd1Change(
  Sender: TField);
var DayNo: smallint;
begin
 try
 if spMonthScheduleDemand.State = dsEdit then
  begin
   if Sender.DataType = ftBoolean then
    begin
     quUpdate.SQL.Clear;
     DayNo:=StrToInt(Copy(sender.FieldName,2,2));
     if spMonthScheduleDemand.Fields[sender.Index].AsBoolean then
      quUpdate.SQL.Add('INSERT INTO ScheduleDemandDetail(ScheduleDemandNo,OKPO,DayNo) VALUES(:ScheduleDemandNo,:OKPO,:DayNo) ')
     else
      quUpdate.SQL.Add('DELETE ScheduleDemandDetail WHERE ScheduleDemandNo=:ScheduleDemandNo and OKPO=:OKPO and DayNo=:DayNo ') ;
     quUpdate.ParamByName('ScheduleDemandNo').AsInteger:= fmScheduleDemand.quScDemandScheduleDemandNo.AsInteger;
     quUpdate.ParamByName('OKPO').AsString:=spMonthScheduleDemandOKPO.AsString;
     quUpdate.ParamByName('DayNo').AsInteger:=DayNo;
     quUpdate.ExecSQL;
    end;
  end
 finally
 quUpdate.Close;
 end;
end;

procedure TfmScheduleDemandDetail.aAddExecute(Sender: TObject);
var ListPost: TList;
    RPost:TRPost;
    i,j:integer;

begin
 spMonthScheduleDemand.Close;
 spMonthScheduleDemand.Open;
 ListPost:=SelectPostForSchedule(fmScheduleDemand.quScDemandScheduleDemandNo.AsInteger);
 if ListPost.Count>0 then
  begin
   for i := 0 to ListPost.Count-1 do
     begin
       RPost := ListPost[i];
       spMonthScheduleDemand.Append;
       spMonthScheduleDemandName.AsString       := RPost.Name;
       spMonthScheduleDemandOKPO.AsString       := RPost.OKPO;
       for j := 0 to spMonthScheduleDemand.FieldCount-1 do
        if spMonthScheduleDemand.Fields[j].DataType = ftBoolean then
          spMonthScheduleDemand.Fields[j].AsBoolean := false;
       spMonthScheduleDemand.Post;
     end;
  end;

 
end;

procedure TfmScheduleDemandDetail.ToolButton2Click(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 frxDBDataset1.DataSource := dsMonthScheduleDemand;
 frxXLSExport1.FileName:= 'Расписание заказов поставщикам за '+DBText3.Field.AsString+ ' '+ DBText2.Field.AsString + ' года';

 RepTitle := 'Расписание заказов поставщикам за '+DBText3.Field.AsString+ ' '+ DBText2.Field.AsString + ' года';
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile('MonthScheduleDemand.fr3');
 Screen.Cursor:=crDefault;
 frxReport1.PrepareReport;
 frxReport1.Export(frxXLSExport1);

end;

procedure TfmScheduleDemandDetail.frxReport1GetValue(const VarName: String;
  var Value: Variant);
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

end.
