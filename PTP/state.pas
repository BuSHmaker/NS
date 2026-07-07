unit State;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditState,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmState = class(TForm)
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
  TRetState=record
   StateNo:integer;
   StateName:string
end;
var
  fmState: TfmState;
  function EnterState(Select:boolean):TRetState;
implementation
uses  data_tp, iutils,editstate;

{$R *.DFM}
function EnterState(Select:boolean):TRetState;
begin
 Result.StateNo:=0;
 fmState:=TfmState.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmState.DBGridEh1.Col:=2;
 DataProject.quState.Open;
 DataProject.SaveLog(1,9);
 fmState.SelectMode := Select;
 if fmState.SelectMode then
   begin
     fmState.aEdit.ShortCut := VK_F4;
     fmState.aEdit.Enabled := False;
     fmState.aDel.Enabled := False;
     fmState.aAdd.Enabled := False;
   end;
 if fmState.ShowModal=mrOk then
  begin
   Result.StateNo:=DataProject.quStateStateNo.AsInteger;
   Result.StateName:=DataProject.quStateStateName.AsString;
  end;
 finally
 DataProject.quState.Close;
 DataProject.SaveLog(2,9);
 fmState.Free;
 end;
end;


procedure TfmState.DBGridEh1DblClick(Sender: TObject);
begin
if not SelectMode then EnterEditState else ModalResult := mrOk;
end;

procedure TfmState.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmState.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmState.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quState, DBGridEh1, ACol, 'StateNo', DataProject.quStateStateNo.AsInteger);
end;

procedure TfmState.aAddExecute(Sender: TObject);
begin
 DataProject.quState.Append;
 EnterEditState;
end;

procedure TfmState.aEditExecute(Sender: TObject);
begin
   EnterEditState;
//    SetSortingInDBGridEh(DataProject.quState, DBGridEh1, -1, 'StateNo', DataProject.quStateStateNo.AsInteger);
end;

procedure TfmState.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('область',DataProject.quState);
end;

procedure TfmState.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
