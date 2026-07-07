unit DayOfWeek;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditDayOfWeek,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmDayOfWeek = class(TForm)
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
  TRetDayOfWeek=record
   DayOfWeekNo:integer;
   DayOfWeekName:string
end;
var
  fmDayOfWeek: TfmDayOfWeek;
  function EnterDayOfWeek(Select:boolean):TRetDayOfWeek;
implementation
uses  data_tp, iutils,editDayOfWeek;

{$R *.DFM}
function EnterDayOfWeek(Select:boolean):TRetDayOfWeek;
begin
 Result.DayOfWeekNo:=0;
 fmDayOfWeek:=TfmDayOfWeek.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmDayOfWeek.DBGridEh1.Col:=2;
 DataProject.quDayOfWeek.Open;
 DataProject.SaveLog(1,2);
 fmDayOfWeek.SelectMode := Select;
 if fmDayOfWeek.SelectMode then
   begin
     fmDayOfWeek.aEdit.ShortCut := VK_F4;
     fmDayOfWeek.aEdit.Enabled := False;
     fmDayOfWeek.aDel.Enabled := False;
     fmDayOfWeek.aAdd.Enabled := False;
   end;
 if fmDayOfWeek.ShowModal=mrOk then
  begin
   Result.DayOfWeekNo:=DataProject.quDayOfWeekDayOfWeekNo.AsInteger;
   Result.DayOfWeekName:=DataProject.quDayOfWeekDayOfWeekName.AsString;
  end;
 finally
 DataProject.quDayOfWeek.Close;
 DataProject.SaveLog(2,2);
 fmDayOfWeek.Free;
 end;
end;


procedure TfmDayOfWeek.DBGridEh1DblClick(Sender: TObject);
begin
if not SelectMode then EnterEditDayOfWeek else ModalResult := mrOk;
end;

procedure TfmDayOfWeek.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmDayOfWeek.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmDayOfWeek.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quDayOfWeek, DBGridEh1, ACol, 'DayOfWeekNo', DataProject.quDayOfWeekDayOfWeekNo.AsInteger);
end;

procedure TfmDayOfWeek.aAddExecute(Sender: TObject);
begin
  DataProject.quDayOfWeek.Append;
 EnterEditDayOfWeek;
end;

procedure TfmDayOfWeek.aEditExecute(Sender: TObject);
begin
   EnterEditDayOfWeek;
//    SetSortingInDBGridEh(DataProject.quDayOfWeek, DBGridEh1, -1, 'DayOfWeekNo', DataProject.quDayOfWeekDayOfWeekNo.AsInteger);
end;

procedure TfmDayOfWeek.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('день недели',DataProject.quDayOfWeek);
end;

procedure TfmDayOfWeek.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
