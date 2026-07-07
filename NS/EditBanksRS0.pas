unit EditBanksRS0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, Grids, DBGrids, RXDBCtrl, ActnList, Db;

type
  TfmEditBanksRS = class(TForm)
    RxDBGrid1: TRxDBGrid;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acOk: TAction;
    acCancel: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    procedure acOkExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditBanksRS: TfmEditBanksRS;
  procedure EditBanksRS;
implementation

uses EditBank0, data, Banks0;

{$R *.dfm}
procedure EditBanksRS;
begin
 fmEditBanksRS:=TfmEditBanksRS.Create(Application);
 try
 if fmEditBanksRS.ShowModal=mrOk then
  begin
   if fmEditBank.quBanksRS.State in [dsInsert,dsEdit] then
    begin
     if fmBanks.quBanks.State=dsInsert then
      fmBanks.quBanks.Post;
     fmEditBank.quBanksRS.Post;
     fmEditBank.quBanksRS.ApplyUpdates;
    end;
  end;
 finally
 fmEditBanksRS.Free;
 end;
end;

procedure TfmEditBanksRS.acOkExecute(Sender: TObject);
begin
 fmEditBanksRS.Close;
 fmEditBanksRS.ModalResult:=mrOk;
end;

procedure TfmEditBanksRS.acCancelExecute(Sender: TObject);
begin
 fmEditBanksRS.Close;
 fmEditBanksRS.ModalResult:=mrCancel;
end;

end.
