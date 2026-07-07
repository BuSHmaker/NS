unit Region;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditRegion,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmRegion = class(TForm)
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
  TRetRegion=record
   RegionNo:integer;
   RegionName:string
end;
var
  fmRegion: TfmRegion;
  function EnterRegion(Select:boolean):TRetRegion;
implementation
uses  data_tp, iutils,editRegion;

{$R *.DFM}
function EnterRegion(Select:boolean):TRetRegion;
begin
 Result.RegionNo:=0;
 fmRegion:=TfmRegion.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmRegion.DBGridEh1.Col:=2;
 DataProject.quRegion.Open;
 DataProject.SaveLog(1,8);
 fmRegion.SelectMode := Select;
 if fmRegion.SelectMode then
   begin
     fmRegion.aEdit.ShortCut := VK_F4;
     fmRegion.aEdit.Enabled := False;
     fmRegion.aDel.Enabled := False;
     fmRegion.aAdd.Enabled := False;
   end;
 if fmRegion.ShowModal=mrOk then
  begin
   Result.RegionNo:=DataProject.quRegionRegionNo.AsInteger;
   Result.RegionName:=DataProject.quRegionRegionName.AsString;
  end;
 finally
 DataProject.quRegion.Close;
 DataProject.SaveLog(2,8);
 fmRegion.Free;
 end;
end;


procedure TfmRegion.DBGridEh1DblClick(Sender: TObject);
begin
if not SelectMode then EnterEditRegion else ModalResult := mrOk;
end;

procedure TfmRegion.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmRegion.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmRegion.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SetSortingInDBGridEh(DataProject.quRegion, DBGridEh1, ACol, 'RegionNo', DataProject.quRegionRegionNo.AsInteger);
end;

procedure TfmRegion.aAddExecute(Sender: TObject);
begin
 DataProject.quRegion.Append;
 EnterEditRegion;
 SetSortingInDBGridEh(DataProject.quRegion, DBGridEh1, -1, 'RegionNo', DataProject.quRegionRegionNo.AsInteger);
end;

procedure TfmRegion.aEditExecute(Sender: TObject);
begin
   EnterEditRegion;
   SetSortingInDBGridEh(DataProject.quRegion, DBGridEh1, -1, 'RegionNo', DataProject.quRegionRegionNo.AsInteger);
end;

procedure TfmRegion.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('נאימם',DataProject.quRegion);
end;

procedure TfmRegion.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
