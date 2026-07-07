unit SelectPost0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, Db;

type
  TfmSelectPost = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

type TRetPost=record
 NamePost:string;
 OKPO:string;
end;


var
  fmSelectPost: TfmSelectPost;
  function SelectPost:TRetPost;
implementation

uses Data0;

{$R *.DFM}

function SelectPost:TRetPost;
begin
fmSelectPost:=TfmSelectPost.Create(Application);
 try
 dmDataModule.quPost.ParamByName('OKPO').AsString:='';
 dmDataModule.quPost.Open;
 fmSelectPost.RxDBGrid1.Col:=2;
 if fmSelectPost.ShowModal=mrOk then
 begin
   Result.NamePost:=dmDataModule.quPostNamePost.AsString;
   Result.OKPO:=dmDataModule.quPostOKPO.AsString;
  end;
 finally
 dmDataModule.quPost.Close;
 fmSelectPost.Free;
 end;
end;

procedure TfmSelectPost.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
 end; 
end;

procedure TfmSelectPost.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data0.SearchSet then
  begin
   SearchString:=SearchString+Key;
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDbGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   Found:=False;
   SearchString:='';
   end;
   if (Not Found) and (RxDBGrid1.Columns[RxDbGrid1.Col-1].Field.DataType=ftString) then
    SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end;
end;

end.
