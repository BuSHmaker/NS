unit TradeRegion_boss;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditTradeRegion,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmTradeRegion = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aExit: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N5: TMenuItem;
    quTradeRegion: TRxQuery;
    quTradeRegionTradeRegionNo: TSmallintField;
    quTradeRegionTradeRegionName: TStringField;
    dsTradeRegion: TDataSource;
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
  TRetTradeRegion=record
   TradeRegionNo:integer;
   TradeRegionName:string
end;
var
  fmTradeRegion: TfmTradeRegion;
  function EnterTradeRegion(Select:boolean):TRetTradeRegion;
implementation
uses  data0,iutils;

{$R *.DFM}
function EnterTradeRegion(Select:boolean):TRetTradeRegion;
begin
 Result.TradeRegionNo:=0;
 fmTradeRegion:=TfmTradeRegion.Create(Application);
 try
 fmTradeRegion.quTradeRegion.Open;
 fmTradeRegion.SelectMode := Select;

 if fmTradeRegion.ShowModal=mrOk then
  begin
   Result.TradeRegionNo:=fmTradeRegion.quTradeRegionTradeRegionNo.AsInteger;
   Result.TradeRegionName:=fmTradeRegion.quTradeRegionTradeRegionName.AsString;
  end;
 finally
 fmTradeRegion.quTradeRegion.Close;
 fmTradeRegion.Free;
 end;
end;


procedure TfmTradeRegion.DBGridEh1DblClick(Sender: TObject);
begin
ModalResult := mrOk;
end;

procedure TfmTradeRegion.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) then ModalResult := mrOk;
end;

procedure TfmTradeRegion.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTradeRegion.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quTradeRegion, DBGridEh1, ACol, 'TradeRegionNo', quTradeRegionTradeRegionNo.AsInteger);
end;

procedure TfmTradeRegion.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
