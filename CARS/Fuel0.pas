unit Fuel0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, DBTables, DB, Grids, DBGrids, ActnList, ComCtrls,
  ToolWin;

type
  TfmFuel = class(TForm)
    Panel1: TPanel;
    dsFuel: TDataSource;
    quFuel: TQuery;
    ControlBar1: TControlBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    DBGrid1: TDBGrid;
    quFuelTipFuelNo: TSmallintField;
    quFuelTipFuel: TStringField;
    quFuelKoef: TBCDField;
    UpdateSQLFuel: TUpdateSQL;
    quFuelPrice: TBCDField;
    procedure acExitExecute(Sender: TObject);
    procedure quFuelBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmFuel: TfmFuel;

 procedure TipFuel;
implementation

uses Data0;

{$R *.dfm}

procedure TipFuel;
begin
  fmFuel:= TfmFuel.Create(Application);
  try
   fmFuel.quFuel.Open;
   fmFuel.ShowModal;
   if fmFuel.quFuel.State in [dsInsert, dsEdit] then fmFuel.quFuel.Post;
  finally
   fmFuel.Free;
  end;
end;

procedure TfmFuel.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmFuel.quFuelBeforePost(DataSet: TDataSet);
begin
 if quFuel.State=dsInsert then UpdateSQLFuel.Apply(ukInsert)
                          else UpdateSQLFuel.Apply(ukModify);
end;

end.
