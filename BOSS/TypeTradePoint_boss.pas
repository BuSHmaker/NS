unit TypeTradePoint_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditTypeTradePoint,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmTypeTradePoint = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aExit: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N5: TMenuItem;
    quTypeTradePoint: TRxQuery;
    quTypeTradePointTypeTradePointNo: TSmallintField;
    quTypeTradePointTypeTradePointName: TStringField;
    dsTypeTradePoint: TDataSource;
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
  TRetTypeTradePoint=record
   TypeTradePointNo:integer;
   TypeTradePointName:string
end;
var
  fmTypeTradePoint: TfmTypeTradePoint;
  function EnterTypeTradePoint(Select:boolean):TRetTypeTradePoint;
implementation
uses  data0,iutils;

{$R *.DFM}
function EnterTypeTradePoint(Select:boolean):TRetTypeTradePoint;
begin
 Result.TypeTradePointNo:=0;
 fmTypeTradePoint:=TfmTypeTradePoint.Create(Application);
 try
 fmTypeTradePoint.quTypeTradePoint.Open;
 fmTypeTradePoint.SelectMode := Select;
 if fmTypeTradePoint.ShowModal=mrOk then
  begin
   Result.TypeTradePointNo:=fmTypeTradePoint.quTypeTradePointTypeTradePointNo.AsInteger;
   Result.TypeTradePointName:=fmTypeTradePoint.quTypeTradePointTypeTradePointName.AsString;
  end;
 finally
 fmTypeTradePoint.quTypeTradePoint.Close;
 fmTypeTradePoint.Free;
 end;
end;


procedure TfmTypeTradePoint.DBGridEh1DblClick(Sender: TObject);
begin
   ModalResult := mrOk;
end;

procedure TfmTypeTradePoint.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) then ModalResult := mrOk;
end;

procedure TfmTypeTradePoint.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTypeTradePoint.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quTypeTradePoint, DBGridEh1, ACol, 'TypeTradePointNo', quTypeTradePointTypeTradePointNo.AsInteger);
end;

procedure TfmTypeTradePoint.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
