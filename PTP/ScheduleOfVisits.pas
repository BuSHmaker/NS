unit ScheduleOfVisits;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditScheduleOfVisits,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl, frxClass, frxDBSet ;

type
  TfmScheduleOfVisits = class(TForm)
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
  private
      SearchString:string;

    { Private declarations }
  public
    SelectMode : boolean;
    { Public declarations }
  end;
type
  TRetScheduleOfVisits=record
   ScheduleOfVisitsNo:integer;
   ScheduleOfVisitsName:string;
   ScheduleOfVisitsWeekDay:string
end;
var
  fmScheduleOfVisits: TfmScheduleOfVisits;
  function EnterScheduleOfVisits(Select:boolean):TRetScheduleOfVisits;
implementation
uses  data_tp, iutils,editScheduleOfVisits,ScheduleOfVisitsDetail;

{$R *.DFM}
function EnterScheduleOfVisits(Select:boolean):TRetScheduleOfVisits;
begin
 Result.ScheduleOfVisitsNo:=0;
 fmScheduleOfVisits:=TfmScheduleOfVisits.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmScheduleOfVisits.DBGridEh1.Col:=2;
  DataProject.quScheduleOfVisits.Open;
 // DataProject.SaveLog(1,4);
  fmScheduleOfVisits.SelectMode := Select;
  if fmScheduleOfVisits.SelectMode  then
   begin
     fmScheduleOfVisits.aEdit.ShortCut := VK_F4;
     fmScheduleOfVisits.aEdit.Enabled := False;
     fmScheduleOfVisits.aAdd.Enabled := False;
     fmScheduleOfVisits.aDel.Enabled := False;
   end;
 if fmScheduleOfVisits.ShowModal=mrOk then
  begin
   Result.ScheduleOfVisitsNo:=DataProject.quScheduleOfVisitsScheduleOfVisitsNo.AsInteger;
   Result.ScheduleOfVisitsName:=DataProject.quScheduleOfVisitsFIO.AsString;
   Result.ScheduleOfVisitsWeekDay:=DataProject.quScheduleOfVisitsDayofWeekName.AsString;
  end;
 finally
 DataProject.quScheduleOfVisits.Close;
 //DataProject.SaveLog(2,4);
 fmScheduleOfVisits.Free;
 end;
end;


procedure TfmScheduleOfVisits.DBGridEh1DblClick(Sender: TObject);
begin
EnterScheduleOfVisitsDetail(False);
//if not SelectMode then EnterEditScheduleOfVisits else ModalResult := mrOk;
end;

procedure TfmScheduleOfVisits.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN)// and SelectMode then ModalResult := mrOk;
  then   EnterScheduleOfVisitsDetail(False);
end;

procedure TfmScheduleOfVisits.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmScheduleOfVisits.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quScheduleOfVisits, DBGridEh1, ACol, 'ScheduleOfVisitsNo', DataProject.quScheduleOfVisitsScheduleOfVisitsNo.AsInteger);
end;

procedure TfmScheduleOfVisits.aAddExecute(Sender: TObject);
begin
 DataProject.quScheduleOfVisits.Append;
 EnterEditScheduleOfVisits;
 SetSortingInDBGridEh(DataProject.quScheduleOfVisits, DBGridEh1, -1, 'ScheduleOfVisitsNo', DataProject.quScheduleOfVisitsScheduleOfVisitsNo.AsInteger);
end;

procedure TfmScheduleOfVisits.aEditExecute(Sender: TObject);
begin
   EnterEditScheduleOfVisits;
   SetSortingInDBGridEh(DataProject.quScheduleOfVisits, DBGridEh1, -1, 'ScheduleOfVisitsNo', DataProject.quScheduleOfVisitsScheduleOfVisitsNo.AsInteger);
end;

procedure TfmScheduleOfVisits.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('день из расписания',DataProject.quScheduleOfVisits);
end;

procedure TfmScheduleOfVisits.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
