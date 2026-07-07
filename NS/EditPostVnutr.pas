unit EditPostVnutr;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, ExtCtrls, StdCtrls, Buttons;

type
  TfmPostVnutr = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    dsPostVnutr: TDataSource;
    quPostVnutr: TQuery;
    bbOk: TBitBtn;
    BitBtn2: TBitBtn;
    quPostVnutrName: TStringField;
    quPostVnutrPostNo: TSmallintField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type
  TRetPostVn=record
   PostNo  :integer;
   NamePost:string;
end;

var
  fmPostVnutr: TfmPostVnutr;
  function EditPostVn:TRetPostVn;
implementation

{$R *.DFM}
function EditPostVn:TRetPostVn;
begin
 Result.PostNo:=0;
 fmPostVnutr:=TfmPostVnutr.Create(Application);
 try
 fmPostVnutr.quPostVnutr.Open;
 if fmPostVnutr.ShowModal=mrOk then
  begin
   Result.PostNo:=fmPostVnutr.quPostVnutrPostNo.AsInteger;
   Result.NamePost:=fmPostVnutr.quPostVnutrName.AsString;
  end;
 finally
 fmPostVnutr.quPostVnutr.Close;
 fmPostVnutr.Free;
 end;
end;

procedure TfmPostVnutr.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 Action:=caFree;
end;

end.
