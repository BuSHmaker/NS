unit post1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ActnList, Menus, ToolWin, ComCtrls, Db, DBTables, Grids, DBGrids,
  RXDBCtrl, sotrud, RxQuery;

type
  TfmPostWithDolg = class(TForm)
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    acExit: TAction;
    ToolButton1: TToolButton;
    RxDBGrid1: TRxDBGrid;
    dsPostWithDolg: TDataSource;
    acEnter: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    spPostWithDolg: TRxQuery;
    spPostWithDolgPostNo: TSmallintField;
    spPostWithDolgName: TStringField;
    spPostWithDolgSummaDolga: TBCDField;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acEnterExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RxDBGrid1DblClick(Sender: TObject);
  private
    SearchString : string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPostWithDolg: TfmPostWithDolg;
function PostWDolg(RecSotrud:TRecAllSotrud;MultiSelect:Boolean=True):string;
implementation

uses Data, IUtils;

{$R *.DFM}
function PostWDolg(RecSotrud:TRecAllSotrud;MultiSelect:Boolean=True):string;
var CheckStr : string;
begin

 fmPostWithDolg := TfmPostWithDolg.Create(Application);
 with fmPostWithDolg do
  begin
   try
     if 1 = RecSotrud.Tip then CheckStr := ' and  NaklR.SotrudNo = ' + IntToStr(RecSotrud.No)
                          else CheckStr := '';
    spPostWithDolg.SQL.Clear;
    spPostWithDolg.SQL.Add(
     ' SELECT Post.PostNo ,Post.Name,  SUM(NaklR.SummaDolg) SummaDolga '+
     ' FROM Post, NaklR '+
     ' WHERE NaklR.SummaDolg > 0 and '+
     '     Post.PostNo = NaklR.PostNo '+  CheckStr+
     ' GROUP BY Post.PostNo, Post.Name  '+
     ' ORDER BY %_OrderBy ');
    spPostWithDolg.Prepare;
    spPostWithDolg.MacroByName('_OrderBy').AsString := 'Post.Name';
    spPostWithDolg.Open;
    if RecSotrud.Tip = 1 then Caption := 'Список партнеров для менеджера '+RecSotrud.Name
                         else Caption := 'Список всех партнеров';
   RxDBGrid1.ClearSelection := not MultiSelect;
   if ShowModal = mrOk then
     begin
       Result := GetSelectInRxDBGridItems(RxDBGrid1, 'PostNo', True);
     end else Result := '';
    finally
      spPostWithDolg.Close;
      fmPostWithDolg.Free;
    end;
  end;
end;


procedure TfmPostWithDolg.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
begin
 SetSortingInRxDBGrid(spPostWithDolg,RxDBGrid1, ACol, 'PostNo', spPostWithDolgPostNo.AsInteger);
end;

procedure TfmPostWithDolg.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var Found:boolean;
begin
  SearchInRxDBGridKeyPress(RxDBGrid1,Key, SearchString,True);
end;

procedure TfmPostWithDolg.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 SelectRowInRxDBGridKeyDown(RxDBGrid1, Key, SearchString);
 case Key of
  VK_RETURN: acEnterExecute(Sender);
  VK_ESCAPE: acExitExecute(Sender);
 end;
end;

procedure TfmPostWithDolg.acEnterExecute(Sender: TObject);
begin
Close;
ModalResult := mrOk;
end;

procedure TfmPostWithDolg.acExitExecute(Sender: TObject);
begin
Close;
end;

procedure TfmPostWithDolg.FormShow(Sender: TObject);
begin
  RxDBGrid1.SetFocus;
  RxDBGrid1.Col := 2;
end;

procedure TfmPostWithDolg.RxDBGrid1DblClick(Sender: TObject);
begin
acEnterExecute(Sender);
end;

end.
