unit SelRetPost0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, Grids, DBGridEh, DBTables, RxQuery;

type
  TSelRetPost=record
   PostNo   : integer;
   NamePost : string;
   Buh : integer;
end;
TfmSelectPostRet = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    quRetPost: TRxQuery;
    DBGridEh1: TDBGridEh;
    dsRetPost: TDataSource;
    quRetPostName: TStringField;
    quRetPostPostNo: TSmallintField;
    quBuh: TRxQuery;
    quBuhTipName: TStringField;
    quRetPostSummaR: TFloatField;
    quRetPostSummaP: TFloatField;
    Panel3: TPanel;
    Label1: TLabel;
    cbBuh: TComboBox;
    procedure FormShow(Sender: TObject);
    procedure cbBuhChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectPostRet: TfmSelectPostRet;
  function SelectPostForReturn : TSelRetPost;
implementation

uses data, SelTip;
{$R *.DFM}

function SelectPostForReturn : TSelRetPost;
begin
 Result.PostNo := 0;
 fmSelectPostRet:=TfmSelectPostRet.Create(Application);
 try
 with fmSelectPostRet do
  begin
  if fmSelectPostRet.ShowModal = mrOk then
    begin
     Result.PostNo   := quRetPostPostNo.AsInteger;
     Result.NamePost := quRetPostName.AsString;
     Result.Buh      := cbBuh.ItemIndex + 1;
    end;
  end;
 finally
 fmSelectPostRet.quRetPost.Close;
 fmSelectPostRet.Free;
 end;
end;
procedure TfmSelectPostRet.FormShow(Sender: TObject);
begin
 cbBuh.Items.Clear;
 quBuh.Open;
 While  not quBuh.Eof do
     begin
      cbBuh.Items.Add(quBuhTipName.AsString);
      quBuh.Next;
     end;
 quBuh.Close;
 cbBuh.ItemIndex := 1;
 cbBuhChange(Sender);
end;

procedure TfmSelectPostRet.cbBuhChange(Sender: TObject);
begin
 quRetPost.Close;
 quRetPost.ParamByName('Buhs').AsInteger := cbBuh.ItemIndex+1;
 quRetPost.Open;
end;

end.
