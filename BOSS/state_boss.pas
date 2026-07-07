unit State_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditState,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmState = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aExit: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N5: TMenuItem;
    quState: TRxQuery;
    quStateStateNo: TSmallintField;
    quStateStateName: TStringField;
    dsState: TDataSource;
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
  TRetState=record
   StateNo:integer;
   StateName:string
end;
var
  fmState: TfmState;
  function EnterState(Select:boolean):TRetState;
implementation
uses  data0, iutils;

{$R *.DFM}
function EnterState(Select:boolean):TRetState;
begin
 Result.StateNo:=0;
 fmState:=TfmState.Create(Application);
 try
 fmState.quState.Open;
 fmState.SelectMode := Select;
 if fmState.ShowModal=mrOk then
  begin
   Result.StateNo:=fmState.quStateStateNo.AsInteger;
   Result.StateName:=fmState.quStateStateName.AsString;
  end;
 finally
 fmState.quState.Close;
 fmState.Free;
 end;
end;


procedure TfmState.DBGridEh1DblClick(Sender: TObject);
begin
ModalResult := mrOk;
end;

procedure TfmState.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) then ModalResult := mrOk;
end;

procedure TfmState.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmState.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quState, DBGridEh1, ACol, 'StateNo', quStateStateNo.AsInteger);
end;

procedure TfmState.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
