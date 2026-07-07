unit TradeRegion;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditTradeRegion,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmTradeRegion = class(TForm)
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
  TRetTradeRegion=record
   TradeRegionNo:integer;
   TradeRegionName:string
end;
var
  fmTradeRegion: TfmTradeRegion;
  function EnterTradeRegion(Select:boolean):TRetTradeRegion;
implementation
uses  data_tp,iutils,editTradeRegion;

{$R *.DFM}
function EnterTradeRegion(Select:boolean):TRetTradeRegion;
begin
 Result.TradeRegionNo:=0;
 fmTradeRegion:=TfmTradeRegion.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmTradeRegion.DBGridEh1.Col:=2;
 DataProject.quTradeRegion.Open;
 DataProject.SaveLog(1,11);
 fmTradeRegion.SelectMode := Select;
 if fmTradeRegion.SelectMode then
   begin
     fmTradeRegion.aEdit.ShortCut := VK_F4;
     fmTradeRegion.aEdit.Enabled  := False;
     fmTradeRegion.aDel.Enabled   := False;
     fmTradeRegion.aAdd.Enabled   := False;
   end;
 if fmTradeRegion.ShowModal=mrOk then
  begin
   Result.TradeRegionNo:=DataProject.quTradeRegionTradeRegionNo.AsInteger;
   Result.TradeRegionName:=DataProject.quTradeRegionTradeRegionName.AsString;
  end;
 finally
 DataProject.quTradeRegion.Close;
 DataProject.SaveLog(2,11);
 fmTradeRegion.Free;
 end;
end;


procedure TfmTradeRegion.DBGridEh1DblClick(Sender: TObject);
begin
 if not SelectMode then EnterEditTradeRegion else ModalResult := mrOk;
end;

procedure TfmTradeRegion.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmTradeRegion.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTradeRegion.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quTradeRegion, DBGridEh1, ACol, 'TradeRegionNo', DataProject.quTradeRegionTradeRegionNo.AsInteger);
end;

procedure TfmTradeRegion.aAddExecute(Sender: TObject);
begin
  DataProject.quTradeRegion.Append;
 EnterEditTradeRegion;
end;

procedure TfmTradeRegion.aEditExecute(Sender: TObject);
begin
   EnterEditTradeRegion;
//    SetSortingInDBGridEh(DataProject.quTradeRegion, DBGridEh1, -1, 'TradeRegionNo', DataProject.quTradeRegionTradeRegionNo.AsInteger);
end;

procedure TfmTradeRegion.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('торговый регион',DataProject.quTradeRegion);
end;

procedure TfmTradeRegion.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
