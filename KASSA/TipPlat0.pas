unit TipPlat0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, DB, DBTables;

type
  TfmTipPlat = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quTipPlat: TQuery;
    dsTipPlat: TDataSource;
    UpdateSQL1: TUpdateSQL;
    quWork: TQuery;
    quTipPlatTipNo: TSmallintField;
    quTipPlatTipName: TStringField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quTipPlatBeforeDelete(DataSet: TDataSet);
    procedure quTipPlatBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTipPlat: TfmTipPlat;
  function TipPlat:integer;
implementation


{$R *.DFM}
function TipPlat:integer;
begin
 Result:=0;
 fmTipPlat:=TfmTipPlat.Create(Application);
 try
 fmTipPlat.quTipPlat.Open;
 fmTipPlat.RxDBGrid1.Col:=2;
 if fmTipPlat.ShowModal=mrOk then
  begin
   if fmTipPlat.quTipPlat.State in [dsInsert,dsEdit] then
    fmTipPlat.quTipPlat.Post;
   Result:=fmTipPlat.quTipPlatTipNo.AsInteger;
  end
 else
  begin
   if fmTipPlat.quTipPlat.State in [dsInsert,dsEdit] then
    fmTipPlat.quTipPlat.Cancel;
  end;
 finally
 fmTipPlat.quTipPlat.Close;;
 fmTipPlat.Free;
 end;
end;

procedure TfmTipPlat.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:if not (quTipPlat.State in [dsInsert,dsEdit]) then
             begin
              Key:=0;
              if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES then
               quTipPlat.Delete;
             end;
 end;
end;

procedure TfmTipPlat.quTipPlatBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
end;

procedure TfmTipPlat.quTipPlatBeforePost(DataSet: TDataSet);
begin
 if quTipPlat.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(TipNo) TipNo from TipPlatKassa');
   quWork.Open;
   quTipPlatTipNo.AsInteger:=quWork.FieldByName('TipNo').AsInteger+1;
   quWork.Close;
   UpdateSQL1.Apply(ukInsert);
  end
 else
  UpdateSQL1.Apply(ukModify);
end;

end.
