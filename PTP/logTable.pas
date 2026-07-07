unit LogTable;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditLog,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl, RXCtrls, StdCtrls, Mask,
  ToolEdit, RxLookup ;

type
  TfmLog = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aExit: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N5: TMenuItem;
    DateEditEnd: TDateEdit;
    RxLabel1: TRxLabel;
    RxLabel2: TRxLabel;
    DateEditStart: TDateEdit;
    ToolButton1: TToolButton;
    aFilter: TAction;
    N1: TMenuItem;
    lcUser: TRxDBLookupCombo;
    RxLabel3: TRxLabel;
    RxLabel4: TRxLabel;
    lcAction: TRxDBLookupCombo;
    RxLabel5: TRxLabel;
    lcObject: TRxDBLookupCombo;
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure aExitExecute(Sender: TObject);
    procedure aFilterExecute(Sender: TObject);
  private
      SearchString:string;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmLog: TfmLog;
  procedure EnterLog;
implementation
uses  data_tp,iutils;

{$R *.DFM}
procedure EnterLog;
begin

 fmLog:=TfmLog.Create(Application);
with fmLog do
  begin
    try
      DateEditStart.Date := date;
      DateEditEnd.Date := date;
      DataProject.quLogUser.close;
      DataProject.quLogUser.Open;
      DataProject.quLogObject.close;
      DataProject.quLogObject.Open;
      DataProject.quLogAction.close;
      DataProject.quLogAction.Open;
      lcUser.Show;// := DataProject.quLogUserUserName;
      aFilterExecute(Session);
      ShowModal;
    finally
      DataProject.quLogTable.Close;
      Free;
    end;
  end;
end;


procedure TfmLog.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmLog.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmLog.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quLogTable, DBGridEh1, ACol, 'LogTableNo', DataProject.quLogTableLogTableNo.AsInteger);
end;

procedure TfmLog.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmLog.aFilterExecute(Sender: TObject);
begin
   with DataProject do
   begin
     Screen.Cursor:=crHourGlass;
      quLogTable.Close;
      quLogTable.Prepare;
      if quLogUserUserNo.AsInteger <> 0 then quLogTable.MacroByName('_Where').AsString := '(l.UserNo = ' + quLogUserUserNo.AsString+')'
      else quLogTable.MacroByName('_Where').AsString := '0 = 0' ;
      if quLogActionlogActionNo.AsInteger <> 0 then quLogTable.MacroByName('_Where').AsString := quLogTable.MacroByName('_Where').AsString+' and (l.logActionNo = ' + quLogActionlogActionNo.AsString+')';
      if quLogObjectlogObjectNo.AsInteger <> 0 then quLogTable.MacroByName('_Where').AsString := quLogTable.MacroByName('_Where').AsString+' and (l.logObjectNo = ' + quLogObjectlogObjectNo.AsString+')';

      quLogTable.ParamByName('DataStart').AsDate := DateEditStart.Date;
      quLogTable.ParamByName('DataEnd').AsDate := DateEditEnd.Date;
      quLogTable.Open;
     Screen.Cursor:=crDefault;
   end;
end;

end.
