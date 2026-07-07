unit JobTitle;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ComCtrls, ToolWin, Grids, DBGridEh, Menus, ActnList, //EditJobTitle,
   DB,    DBTables, RxQuery, DBGrids, RXDBCtrl ;

type
  TfmJobTitle = class(TForm)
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
    { Public declarations }
  end;
type
  TRetJobTitle=record
   JobTitleNo:integer;
   JobTitleName:string
end;
var
  fmJobTitle: TfmJobTitle;
  function EnterJobTitle(Select:boolean):TRetJobTitle;
implementation
uses  data_tp,iutils,editJobTitle;

{$R *.DFM}
function EnterJobTitle(Select:boolean):TRetJobTitle;
begin
 Result.JobTitleNo:=0;
 fmJobTitle:=TfmJobTitle.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmJobTitle.DBGridEh1.Col:=2;
 DataProject.quJobTitle.Open;
 DataProject.SaveLog(1,5);
  if Select then
   begin
     fmJobTitle.aEdit.ShortCut := VK_F4;
     fmJobTitle.aEdit.Enabled := False;
     fmJobTitle.aDel.Enabled := False;
     fmJobTitle.aAdd.Enabled := False;
   end;
 if fmJobTitle.ShowModal=mrOk then
  begin
   Result.JobTitleNo:=DataProject.quJobTitleJobTitleNo.AsInteger;
   Result.JobTitleName:=DataProject.quJobTitleJobTitleName.AsString;
  end;
 finally
 DataProject.quJobTitle.Close;
 DataProject.SaveLog(2,5);
 fmJobTitle.Free;
 end;
end;


procedure TfmJobTitle.DBGridEh1DblClick(Sender: TObject);
begin
EnterEditJobTitle;
end;

procedure TfmJobTitle.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmJobTitle.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);

begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmJobTitle.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quJobTitle, DBGridEh1, ACol, 'JobTitleNo', DataProject.quJobTitleJobTitleNo.AsInteger);
end;

procedure TfmJobTitle.aAddExecute(Sender: TObject);
begin
  DataProject.quJobTitle.Append;
 EnterEditJobTitle;
end;

procedure TfmJobTitle.aEditExecute(Sender: TObject);
begin
   EnterEditJobTitle;
//    SetSortingInDBGridEh(DataProject.quJobTitle, DBGridEh1, -1, 'JobTitleNo', DataProject.quJobTitleJobTitleNo.AsInteger);
end;

procedure TfmJobTitle.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('должность',DataProject.quJobTitle);
end;

procedure TfmJobTitle.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
