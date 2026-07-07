unit DayOfWeek_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditDayOfWeek,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmDayOfWeek = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aExit: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N5: TMenuItem;
    quDayOfWeek: TRxQuery;
    dsDayOfWeek: TDataSource;
    quDayOfWeekDayofWeekNo: TSmallintField;
    quDayOfWeekDayofWeekName: TStringField;
    quDayOfWeekDayofWeekID: TSmallintField;
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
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
uses  data0, iutils;

{$R *.DFM}
function EnterDayOfWeek(Select:boolean):TRetDayOfWeek;
begin
 Result.DayOfWeekNo:=0;
 fmDayOfWeek:=TfmDayOfWeek.Create(Application);
 try
 fmDayOfWeek.quDayOfWeek.Open;
 fmDayOfWeek.SelectMode := Select;
 if fmDayOfWeek.ShowModal=mrOk then
  begin
   Result.DayOfWeekNo:=fmDayOfWeek.quDayOfWeekDayOfWeekNo.AsInteger;
   Result.DayOfWeekName:=fmDayOfWeek.quDayOfWeekDayOfWeekName.AsString;
  end;
 finally
 fmDayOfWeek.quDayOfWeek.Close;
 fmDayOfWeek.Free;
 end;
end;


procedure TfmDayOfWeek.DBGridEh1DblClick(Sender: TObject);
begin
ModalResult := mrOk;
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
    SetSortingInDBGridEh(quDayOfWeek, DBGridEh1, ACol, 'DayOfWeekNo', quDayOfWeekDayOfWeekNo.AsInteger);
end;

procedure TfmDayOfWeek.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
