unit TipCalc0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, DBTables, DB, Grids, DBGrids, ActnList, ComCtrls,
  ToolWin;

type
  TfmTipCalc = class(TForm)
    Panel1: TPanel;
    dsTipCalc: TDataSource;
    quTipCalc: TQuery;
    ControlBar1: TControlBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    DBGrid1: TDBGrid;
    UpdateSQLTipCalc: TUpdateSQL;
    quTipCalcTipCalcNo: TIntegerField;
    quTipCalcTipCalc: TStringField;
    quTipCalcKcountry: TBCDField;
    procedure acExitExecute(Sender: TObject);
    procedure quTipCalcBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTipCalc: TfmTipCalc;

 procedure TipCalc;
implementation

uses Data0;

{$R *.dfm}

procedure TipCalc;
begin
  fmTipCalc:= TfmTipCalc.Create(Application);
  try
   fmTipCalc.quTipCalc.Open;
   fmTipCalc.ShowModal;
  finally
   fmTipCalc.quTipCalc.Close;
   fmTipCalc.Free;
  end;

end;

procedure TfmTipCalc.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmTipCalc.quTipCalcBeforePost(DataSet: TDataSet);
begin
 if quTipCalc.State=dsInsert then
   UpdateSQLTipCalc.Apply(ukInsert)
 else
   UpdateSQLTipCalc.Apply(ukModify);
end;

end.
