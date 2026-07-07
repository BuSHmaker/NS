unit DelayGroup0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ActnList, ToolWin, Grids, DBGrids, RXDBCtrl;

type
  TfmDelayGroup = class(TForm)
    RxDBGrid1: TRxDBGrid;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    acIns: TAction;
    ToolButton2: TToolButton;
    acDel: TAction;
    ToolButton3: TToolButton;
    procedure acExitExecute(Sender: TObject);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acInsExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDelayGroup: TfmDelayGroup;
  procedure DelayGroup;
implementation

uses data, EditDelayGroup0;

{$R *.dfm}
procedure DelayGroup;
begin
 fmDelayGroup:=TfmDelayGroup.Create(Application);
 try
 dmDataModule.quDelayGroup.Open;
 fmDelayGroup.ShowModal;
 finally
 fmDelayGroup.Free;
 end;
end;
procedure TfmDelayGroup.acExitExecute(Sender: TObject);
begin
 fmDelayGroup.Close;
end;

procedure TfmDelayGroup.RxDBGrid1DblClick(Sender: TObject);
begin
 EditDelayGroup;
end;

procedure TfmDelayGroup.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then
  begin
   EditDelayGroup;
  end;
end;

procedure TfmDelayGroup.acInsExecute(Sender: TObject);
begin
 dmDataModule.quDelayGroup.Append;
 EditDelayGroup;
end;

procedure TfmDelayGroup.acDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES then
  dmDataModule.quDelayGroup.Delete;
end;

end.
