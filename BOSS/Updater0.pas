unit Updater0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, ExtCtrls, Buttons, DB, DBTables, Grids,
  DBGrids, RXDBCtrl;

type
  TfmUpdater = class(TForm)
    GroupBox3: TGroupBox;
    BitBtn2: TBitBtn;
    Panel1: TPanel;
    Panel2: TPanel;
    Label2: TLabel;
    btExec: TButton;
    RxDBGrid1: TRxDBGrid;
    quPoint: TQuery;
    spUpdateTablesFilial: TStoredProc;
    quPointPointNo: TSmallintField;
    quPointPointName: TStringField;
    quPointDataBaseName: TStringField;
    quPointServerName: TStringField;
    cbDestination: TComboBox;
    dsResult: TDataSource;
    spUpdateTablesFilialError: TIntegerField;
    spUpdateTablesFilialTableName: TStringField;
    spUpdateTablesFilialKolDel: TIntegerField;
    spUpdateTablesFilialKolIns: TIntegerField;
    spUpdateTablesFilialKolUpd: TIntegerField;
    quExec: TQuery;
    procedure btExecClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmUpdater: TfmUpdater;
  procedure  UpdateTables;

implementation

{$R *.dfm}
procedure UpdateTables;
begin
 fmUpdater:=TfmUpdater.Create(Application);
 try
  with fmUpdater do begin
   quPoint.Close;
   quPoint.Open;
   quPoint.First;
   while not quPoint.Eof do begin
    cbDestination.Items.Add(quPointPointName.AsString);
    quPoint.Next;
   end;
   if (cbDestination.Items.Count > 0)then cbDestination.ItemIndex:=0;

   ShowModal;
  end;
 finally
  fmUpdater.quPoint.Close;
  fmUpdater.spUpdateTablesFilial.Close;
  fmUpdater.quExec.Close;
 end;
end;


procedure TfmUpdater.btExecClick(Sender: TObject);
 var TmpStr:string;
begin
 if (cbDestination.Items.Count =0) then begin
  ShowMessage('Не задан филиал для обновления');
  exit;
 end;
 quPoint.First;
 while not quPoint.Eof do begin
  if (quPointPointName.AsString = cbDestination.Text) then
   TmpStr:='['+quPointServerName.AsString+'].['+quPointDataBaseName.AsString+'].dbo.TablesUpdate';
   quPoint.Next;
 end;
// ShowMessage(TmpStr);
{ spUpdateTablesFilial.Close;
 spUpdateTablesFilial.ParamByName('@FullProcedureName').AsString:=TmpStr;
 Screen.Cursor:=crHourGlass;
 spUpdateTablesFilial.Open;
 Screen.Cursor:=crDefault;
 }
 quExec.Close;
 quExec.ParamByName('FullProcedureName').AsString:=TmpStr;
 Screen.Cursor:=crHourGlass;
 quExec.Open;
 Screen.Cursor:=crDefault;

end;

end.
