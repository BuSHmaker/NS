unit ScheduleOfVisitsDetail;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditScheduleOfVisitsDetail,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl, DBCtrls, StdCtrls,
  frxClass, frxDBSet ;

type
  TfmScheduleOfVisitsDetail = class(TForm)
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
    Label1: TLabel;
    Label2: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    ToolButton5: TToolButton;
    aPrint: TAction;
    frxDBDataset1: TfrxDBDataset;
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
    procedure aPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
      SearchString:string;

    { Private declarations }
  public
   SelectMode : boolean;
    { Public declarations }
  end;
type
  TRetScheduleOfVisitsDetail=record
   ScheduleOfVisitsDetailNo:integer;
   ScheduleOfVisitsDetailName:string
end;
var
  fmScheduleOfVisitsDetail: TfmScheduleOfVisitsDetail;
  function EnterScheduleOfVisitsDetail(Select:boolean):TRetScheduleOfVisitsDetail;
implementation
uses  data_tp, iutils,Editscheduleofvisitsdetail;

{$R *.DFM}
function EnterScheduleOfVisitsDetail(Select:boolean):TRetScheduleOfVisitsDetail;
begin
 Result.ScheduleOfVisitsDetailNo:=0;
 fmScheduleOfVisitsDetail:=TfmScheduleOfVisitsDetail.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmScheduleOfVisitsDetail.DBGridEh1.Col:=2;
// fmScheduleOfVisitsDetail.WindowState := wsMaximized;
 DataProject.quScheduleOfVisitsDetail.Close;
 DataProject.quScheduleOfVisitsDetail.MacroByName('_Where').AsString := 'svd.ScheduleOfVisitsNo = '+ DataProject.quScheduleOfVisitsScheduleOfVisitsNo.AsString;
 DataProject.quScheduleOfVisitsDetail.Open;
// DataProject.SaveLog(1,15);
 fmScheduleOfVisitsDetail.SelectMode := Select;
 if fmScheduleOfVisitsDetail.SelectMode then
  begin
   fmScheduleOfVisitsDetail.aEdit.ShortCut := VK_F4;
   fmScheduleOfVisitsDetail.aEdit.Enabled := False;
   fmScheduleOfVisitsDetail.aAdd.Enabled := False;
   fmScheduleOfVisitsDetail.aDel.Enabled := False;
  end;
 if fmScheduleOfVisitsDetail.ShowModal=mrOk then
  begin
   //Result.ScheduleOfVisitsDetailNo:=DataProject.quScheduleOfVisitsDetailScheduleOfVisitsDetailNo.AsInteger;
  // Result.ScheduleOfVisitsDetailName:=DataProject.quScheduleOfVisitsDetailScheduleOfVisitsDetailName.AsString;
  end;
 finally
 DataProject.quScheduleOfVisitsDetail.Close;
// DataProject.SaveLog(2,15);
 fmScheduleOfVisitsDetail.Free;
 end;
end;


procedure TfmScheduleOfVisitsDetail.DBGridEh1DblClick(Sender: TObject);
begin
if not SelectMode then
  begin
    EnterEditscheduleofvisitsdetail;
    SetSortingInDBGridEh(DataProject.quScheduleOfVisitsDetail, DBGridEh1, -1, 'ScheduleOfVisitsDetailNo', DataProject.quScheduleOfVisitsDetailScheduleOfVisitsDetailNo.AsInteger);
  end
  else ModalResult := mrOk;
end;

procedure TfmScheduleOfVisitsDetail.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmScheduleOfVisitsDetail.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmScheduleOfVisitsDetail.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quScheduleOfVisitsDetail, DBGridEh1, ACol, 'ScheduleOfVisitsDetailNo', DataProject.quScheduleOfVisitsDetailScheduleOfVisitsDetailNo.AsInteger);
end;

procedure TfmScheduleOfVisitsDetail.aAddExecute(Sender: TObject);
begin
 DataProject.quScheduleOfVisitsDetail.Append;
 EnterEditscheduleofvisitsdetail;
 SetSortingInDBGridEh(DataProject.quScheduleOfVisitsDetail, DBGridEh1, -1, 'ScheduleOfVisitsDetailNo', DataProject.quScheduleOfVisitsDetailScheduleOfVisitsDetailNo.AsInteger);
end;

procedure TfmScheduleOfVisitsDetail.aEditExecute(Sender: TObject);
begin
  EnterEditscheduleofvisitsdetail;
    SetSortingInDBGridEh(DataProject.quScheduleOfVisitsDetail, DBGridEh1, -1, 'ScheduleOfVisitsDetailNo', DataProject.quScheduleOfVisitsDetailScheduleOfVisitsDetailNo.AsInteger);
end;

procedure TfmScheduleOfVisitsDetail.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('торговую точку из расписания',DataProject.quScheduleOfVisitsDetail);
end;

procedure TfmScheduleOfVisitsDetail.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmScheduleOfVisitsDetail.aPrintExecute(Sender: TObject);
begin
 frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'ScheduleOfVisitsDetail0.fr3')  ;
 frxReport1.ShowReport;
end;

procedure TfmScheduleOfVisitsDetail.frxReport1GetValue(
  const VarName: String; var Value: Variant);
begin
 if Varname = 'ReportTitle' then Value:= DataProject.quScheduleOfVisitsDetailFIO.AsString+'  '+ DataProject.quScheduleOfVisitsDayofWeekName.AsString
end;

end.
