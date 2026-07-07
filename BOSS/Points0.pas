unit Points0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, DB, ActnList, Grids, DBGridEh, ToolWin, Menus;

type
  TfmPoints = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    acExit: TAction;
    acDelete: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    StatusBar1: TStatusBar;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acDeleteExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPoints: TfmPoints;
procedure Points;
implementation

uses Data0;

{$R *.dfm}
procedure Points;
begin
fmPoints := TfmPoints.Create(Application);
try
  dmDataModule.quPoints.Close;
  dmDataModule.quPoints.MacroByName('_where').AsString := '0=0';
  dmDataModule.quPoints.Open;
  fmPoints.ShowModal;
  if dmDataModule.quPoints.State in [dsInsert, dsEdit] then dmDataModule.quPoints.Post;
finally
  dmDataModule.quPoints.Close;
  fmPoints.Free;
end;

end;
procedure TfmPoints.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_DELETE) and (Shift = [ssCtrl])	then Key:=0;
end;

procedure TfmPoints.acDeleteExecute(Sender: TObject);
begin
  if Application.MessageBox('Вы уверены ?','Удаление филиала',MB_YESNO)=ID_YES then
     dmDataModule.quPoints.Delete;
end;

procedure TfmPoints.acExitExecute(Sender: TObject);
begin
  Close;
end;

end.
