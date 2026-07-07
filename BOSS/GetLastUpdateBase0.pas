unit GetLastUpdateBase0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ActnList, Db, Grids, DBGrids, RXDBCtrl, ComCtrls, ToolWin, DBTables;

type
  TfmGetLastUpdateBase = class(TForm)
    spGetLastUpdateBase: TStoredProc;
    dsGetLastUpdateBase: TDataSource;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    RxDBGrid1: TRxDBGrid;
    spGetLastUpdateBasePointName: TStringField;
    spGetLastUpdateBaseLastDate: TDateTimeField;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    acRefresh: TAction;
    ToolButton2: TToolButton;
    procedure acExitExecute(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetLastUpdateBase: TfmGetLastUpdateBase;
  procedure GetLastUpdateBase;

implementation

uses Data0;

{$R *.DFM}
procedure GetLastUpdateBase;
begin
 fmGetLastUpdateBase:=TfmGetLastUpdateBase.Create(Application);
 try
 fmGetLastUpdateBase.spGetLastUpdateBase.Open;
 fmGetLastUpdateBase.ShowModal;
 finally
 fmGetLastUpdateBase.spGetLastUpdateBase.Close;
 fmGetLastUpdateBase.Free;
 end;
end;

procedure TfmGetLastUpdateBase.acExitExecute(Sender: TObject);
begin
 fmGetLastUpdateBase.Close;
end;

procedure TfmGetLastUpdateBase.acRefreshExecute(Sender: TObject);
begin
 spGetLastUpdateBase.Close;
 spGetLastUpdateBase.Open;
end;

end.
