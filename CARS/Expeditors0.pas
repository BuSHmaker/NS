unit Expeditors0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, ExtCtrls, Grids, DBGrids, RXDBCtrl,
  RxQuery;

type
  TfmExpeditors = class(TForm)
    quExpeditors: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    dsExpeditors: TDataSource;
    UpdateExpeditors: TUpdateSQL;
    quExpeditorsExpeditorNo: TSmallintField;
    quExpeditorsExpeditorName: TStringField;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quWork: TQuery;
    quExpeditorsPhone: TStringField;
    quExpeditorsDescription: TStringField;
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quExpeditorsBeforePost(DataSet: TDataSet);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure quExpeditorsBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;
  TRetExpeditor=record
    ExpeditorNo:integer;
    ExpeditorName:string;
  end;
var
  fmExpeditors: TfmExpeditors;
  function Expeditors(Select:boolean):TRetExpeditor;
implementation

uses Data0, EditExpeditor0;

{$R *.DFM}

function Expeditors(Select:boolean):TRetExpeditor;
begin
 Result.ExpeditorNo:=0;

 fmExpeditors:=TfmExpeditors.Create(Application);
 try
 with fmExpeditors do
  begin
   RxDBGrid1.Col:=2;
   bbOk.Default:=Select;
   quExpeditors.Open;
  end;
 if fmExpeditors.ShowModal=mrOk then
  begin
   Result.ExpeditorNo:=fmExpeditors.quExpeditorsExpeditorNo.AsInteger;
   Result.ExpeditorName:=fmExpeditors.quExpeditorsExpeditorName.AsString;
  end;
 finally
 fmExpeditors.quExpeditors.Close;
 fmExpeditors.Free;
 end;
end;
procedure TfmExpeditors.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in Data0.SearchSet then
  begin
   SearchString:=SearchString+Key;
   if not quExpeditors.Locate('ExpeditorName',SearchString,[loCaseInsensitive, loPartialKey]) then
    begin
     SearchString:=Copy(SearchString,1,Length(SearchString)-1);
    end;
  end;
end;

procedure TfmExpeditors.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
  VK_DELETE:begin
             Key:=0;
             if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
              fmExpeditors.quExpeditors.Delete;
            end;
  VK_RETURN:begin
             Key:=0;
             EditExpeditor;
            end;
  VK_INSERT:begin
             Key:=0;
             quExpeditors.Append;
             EditExpeditor;
            end;
 end;
end;

procedure TfmExpeditors.quExpeditorsBeforePost(DataSet: TDataSet);
begin
 if quExpeditors.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(ExpeditorNo) ExpeditorNo from Expeditors');
   quWork.Open;
   quExpeditorsExpeditorNo.AsInteger:=quWork.FieldByName('ExpeditorNo').AsInteger+1;
   quWork.Close;
   UpdateExpeditors.Apply(ukInsert);
  end
 else
  UpdateExpeditors.Apply(ukModify);
end;

procedure TfmExpeditors.RxDBGrid1DblClick(Sender: TObject);
begin
 EditExpeditor;
end;

procedure TfmExpeditors.quExpeditorsBeforeDelete(DataSet: TDataSet);
begin
 UpdateExpeditors.Apply(ukDelete);
end;

end.
