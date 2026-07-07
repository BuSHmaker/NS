unit GroupDistribution;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditGroupDistribution,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmGroupDistribution = class(TForm)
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
  TRetGroupDistribution=record
   GroupDistributionNo:integer;
   GroupDistributionName:string
end;
var
  fmGroupDistribution: TfmGroupDistribution;
  function EnterGroupDistribution(Select:boolean):TRetGroupDistribution;
implementation
uses  data_tp, iutils,editGroupDistribution;

{$R *.DFM}
function EnterGroupDistribution(Select:boolean):TRetGroupDistribution;
begin
 Result.GroupDistributionNo:=0;
 fmGroupDistribution:=TfmGroupDistribution.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmGroupDistribution.DBGridEh1.Col:=2;
 DataProject.quGroupDistribution.Open;
 DataProject.SaveLog(1,15);
 fmGroupDistribution.SelectMode := Select;
 if fmGroupDistribution.SelectMode then
  begin
   fmGroupDistribution.aEdit.ShortCut := VK_F4;
   fmGroupDistribution.aEdit.Enabled := False;
   fmGroupDistribution.aAdd.Enabled := False;
   fmGroupDistribution.aDel.Enabled := False;
  end;
 if fmGroupDistribution.ShowModal=mrOk then
  begin
   Result.GroupDistributionNo:=DataProject.quGroupDistributionGroupDistributionNo.AsInteger;
   Result.GroupDistributionName:=DataProject.quGroupDistributionGroupDistributionName.AsString;
  end;
 finally
 DataProject.quGroupDistribution.Close;
 DataProject.SaveLog(2,15);
 fmGroupDistribution.Free;
 end;
end;


procedure TfmGroupDistribution.DBGridEh1DblClick(Sender: TObject);
begin
if not SelectMode then EnterEditGroupDistribution else ModalResult := mrOk;
end;

procedure TfmGroupDistribution.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;
end;

procedure TfmGroupDistribution.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmGroupDistribution.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quGroupDistribution, DBGridEh1, ACol, 'GroupDistributionNo', DataProject.quGroupDistributionGroupDistributionNo.AsInteger);
end;

procedure TfmGroupDistribution.aAddExecute(Sender: TObject);
begin
 DataProject.quGroupDistribution.Append;
 EnterEditGroupDistribution;
end;

procedure TfmGroupDistribution.aEditExecute(Sender: TObject);
begin
   EnterEditGroupDistribution;
//    SetSortingInDBGridEh(DataProject.quGroupDistribution, DBGridEh1, -1, 'GroupDistributionNo', DataProject.quGroupDistributionGroupDistributionNo.AsInteger);
end;

procedure TfmGroupDistribution.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('группу дистрибуции',DataProject.quGroupDistribution);
end;

procedure TfmGroupDistribution.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
