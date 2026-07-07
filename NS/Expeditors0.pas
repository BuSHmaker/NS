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
    quExpeditorsExpeditorNo: TSmallintField;
    quExpeditorsExpeditorName: TStringField;
    bbCancel: TBitBtn;
    quExpeditorsPhone: TStringField;
    quExpeditorsDescription: TStringField;
    dsExpeditors: TDataSource;
    bbOk: TBitBtn;
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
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

uses data;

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
 if Key in Data.SearchSet then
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

  end;
end;

end.
