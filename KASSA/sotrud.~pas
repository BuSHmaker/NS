unit sotrud;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ActnList, Menus, ToolWin, ComCtrls, Db, DBTables, Grids, DBGrids,
  RXDBCtrl, RxQuery, Variants;

type
  TRecAllSotrud = record
                   No : integer;
                   Name:string;
                   Tip : integer;
                   TipName : string;
                  end;
  TfmSotrud = class(TForm)
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    acExit: TAction;
    ToolButton1: TToolButton;
    RxDBGrid1: TRxDBGrid;
    dsAllSotrud: TDataSource;
    acEnter: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    spAllSotrud: TRxQuery;
    spAllSotrudSotrudNo: TIntegerField;
    spAllSotrudNameSotrud: TStringField;
    spAllSotrudTipNo: TIntegerField;
    spAllSotrudTip: TStringField;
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
  fmSotrud: TfmSotrud;
function AllSotrud(Managers:Boolean=True):TRecAllSotrud;
implementation

uses Data,  IUtils;

{$R *.DFM}
function AllSotrud(Managers:Boolean):TRecAllSotrud;
var GroupsString :string;
begin
 GroupsString:='';
 fmSotrud := TfmSotrud.Create(Application);
 with fmSotrud do
  begin
   try
    if Managers then
    begin
    if (data.GroupNo <> 0) or (Trim(data.UsersGroups) <> '') then
       begin
        spAllSotrud.Close;
        spAllSotrud.SQL.Clear;
        if (Trim(data.UsersGroups) <> '') then
          GroupsString:= '((GroupNo = :GroupNo) or (GroupNo in '+data.UsersGroups+')) '
        else
          GroupsString:= 'GroupNo = :GroupNo ' ;
        spAllSotrud.SQL.Add(
         ' SELECT SotrudNo,SotrudName NameSotrud,1 TipNo ,''менеджер'' Tip '+
         ' FROM Sotrud  WHERE NotWork<>1 and '+ GroupsString+
         ' order by %_order');
        spAllSotrud.Prepare;
        spAllSotrud.ParamByName('GroupNo').AsInteger := data.GroupNo;
       end;
     end
     else
     begin
        spAllSotrud.Close;
        spAllSotrud.SQL.Clear;
        spAllSotrud.SQL.Add(
         ' SELECT ExpeditorNo SotrudNo,ExpeditorName NameSotrud,2 TipNo ,''экспедитор'' Tip '+
         ' FROM Expeditors '+
         ' order by %_order');
        spAllSotrud.Prepare;
     end;
    spAllSotrud.MacroByName('_order').AsString := 'TipNo,NameSotrud';
    spAllSotrud.Open;
   if fmSotrud.ShowModal = mrOk then
     begin
      Result.Name:= spAllSotrudNameSotrud.AsString;
      Result.No := spAllSotrudSotrudNo.AsInteger;
      Result.Tip := spAllSotrudTipNo.AsInteger;
      Result.TipName := spAllSotrudTip.AsString;
     end
     else Result.No := -1;
    finally
      spAllSotrud.Close;
      fmSotrud.Free;
    end;
  end;
end;


procedure TfmSotrud.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var SotrudNo, TipNo : Integer;
begin
 Screen.Cursor:=crHourGlass;
 SotrudNo:=spAllSotrudSotrudNo.AsInteger;
 TipNo := spAllSotrudTipNo.AsInteger;
 spAllSotrud.Close;
 case ACol of
  0:spAllSotrud.MacroByName('_order').AsString:='NameSotrud';
  1:spAllSotrud.MacroByName('_order').AsString:='TipNo,NameSotrud';
 end;
 spAllSotrud.Open;
 spAllSotrud.Locate('SotrudNo;TipNo',VarArrayOf([SotrudNo,TipNo]),[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmSotrud.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInRxDBGridKeyPress(RxDBGrid1, Key, SearchString, True);
end;

procedure TfmSotrud.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN: acEnterExecute(Sender);
  VK_ESCAPE: acExitExecute(Sender);
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmSotrud.acEnterExecute(Sender: TObject);
begin
Close;
ModalResult := mrOk;
end;

procedure TfmSotrud.acExitExecute(Sender: TObject);
begin
Close;
end;

procedure TfmSotrud.FormShow(Sender: TObject);
begin
  RxDBGrid1.SetFocus;
  RxDBGrid1.Col := 1;
end;

procedure TfmSotrud.RxDBGrid1DblClick(Sender: TObject);
begin
  acEnterExecute(Sender);
end;

end.
