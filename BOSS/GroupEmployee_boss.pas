unit GroupEmployee_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, 
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl, StdCtrls, Buttons, ExtCtrls ;

type
  TfmGroupEmployee_boss = class(TForm)
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aExit: TAction;
    PopupMenu1: TPopupMenu;
    N5: TMenuItem;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    quGroupEmployee: TRxQuery;
    quGroupEmployeeGroupEmployeeNo: TSmallintField;
    quGroupEmployeeGroupEmployeeName: TStringField;
    quGroupEmployeeFIO: TStringField;
    dsGroupEmployee: TDataSource;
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
var
  fmGroupEmployee_boss: TfmGroupEmployee_boss;
  function SelectGroupsEmployee: string;
implementation
uses  data0, iutils;

{$R *.DFM}
function SelectGroupsEmployee: string;
var i : integer;
begin
 Result:='';
 fmGroupEmployee_boss:=TfmGroupEmployee_boss.Create(Application);
 with fmGroupEmployee_boss do
 try
   quGroupEmployee.Open;
 if ShowModal=mrOk then
  begin
    if DBGridEh1.SelectedRows.Count > 0 then
      begin
       for i:=0 to DBGridEh1.SelectedRows.Count-1 do
         begin
          quGroupEmployee.Bookmark:=DBGridEh1.SelectedRows[i];
          Result := Result + quGroupEmployeeGroupEmployeeNo.AsString + ',';
         end;
         Result := '('+Result;
         Result[length(Result)] := ')';
      end
      else Result := '('+quGroupEmployeeGroupEmployeeNo.AsString+')';
  end;
 finally
 fmGroupEmployee_boss.quGroupEmployee.Close;
 fmGroupEmployee_boss.Free;
 end;
end;


procedure TfmGroupEmployee_boss.DBGridEh1DblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfmGroupEmployee_boss.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) then ModalResult := mrOk;
end;

procedure TfmGroupEmployee_boss.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmGroupEmployee_boss.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quGroupEmployee, DBGridEh1, ACol, 'GroupEmployeeNo', quGroupEmployeeGroupEmployeeNo.AsInteger);
end;

procedure TfmGroupEmployee_boss.aExitExecute(Sender: TObject);
begin
 ModalResult := mrCancel;
end;

end.
