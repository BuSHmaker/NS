unit FinCentre0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ActnList, Grids, DBGrids, RXDBCtrl, ToolWin, Menus;

type
  TfmFinCentre = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    RxDBGrid1: TRxDBGrid;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    acAdd: TAction;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    procedure acExitExecute(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure RxDBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmFinCentre: TfmFinCentre;
  procedure FinCentre;
implementation

uses data, EditFinCentre0;

{$R *.dfm}
procedure FinCentre;
begin
 fmFinCentre:=TfmFinCentre.Create(Application);
 try
 dmDataModule.quFinCentre.Open;
 fmFinCentre.ShowModal;
 finally
 dmDataModule.quFinCentre.Close;
 fmFinCentre.Free;
 end;
end;

procedure TfmFinCentre.acExitExecute(Sender: TObject);
begin
 fmFinCentre.Close;
end;

procedure TfmFinCentre.acAddExecute(Sender: TObject);
begin
 dmDataModule.quFinCentre.Append;
 EditFinCentre;
end;

procedure TfmFinCentre.acDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
  dmDataModule.quFinCentre.Delete;
end;

procedure TfmFinCentre.RxDBGrid1DblClick(Sender: TObject);
begin
 EditFinCentre;
end;

end.
