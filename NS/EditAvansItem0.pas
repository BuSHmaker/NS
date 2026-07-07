unit EditAvansItem0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Db, Dialogs, StdCtrls, Mask, DBCtrls, ToolEdit, RxDBComb, CurrEdit, RXDBCtrl,
  Buttons;

type
  TfmEditAvansItem = class(TForm)
    deDetailNo: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    RxDBCalcEdit1: TRxDBCalcEdit;
    Label3: TLabel;
    RxDBComboBox1: TRxDBComboBox;
    Label6: TLabel;
    ceArticle: TComboEdit;
    Label4: TLabel;
    DBEdit1: TDBEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure ceArticleButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
     ArticleID : integer;
    { Public declarations }
     procedure ReadSet;
     procedure WriteSet;
  end;

var
  fmEditAvansItem: TfmEditAvansItem;
procedure  EditAvansItem;
implementation

uses avans0, budget_articles, data;

{$R *.dfm}
procedure  EditAvansItem;
begin
  fmEditAvansItem:= TfmEditAvansItem.Create(Application);
  try
   fmEditAvansItem.ReadSet;
   if fmEditAvansItem.ShowModal=mrOK then
     begin
       fmEditAvansItem.WriteSet;
       if fmAvans.quAvansD.State in [dsEdit,dsInsert] then fmAvans.quAvansD.Post;
     end
    else if fmAvans.quAvansD.State in [dsEdit,dsInsert] then fmAvans.quAvansD.Cancel;
  finally
   fmEditAvansItem.Free;
  end;
end;
procedure TfmEditAvansItem.ceArticleButtonClick(Sender: TObject);
begin
  ArticleID := Articles(ArticleID);
  ceArticle.Text := dmDataModule.GetArticleName(ArticleID);
end;
procedure TfmEditAvansItem.ReadSet;
begin
  ArticleID := fmAvans.quAvansDArticleID.AsInteger;
  ceArticle.Text := dmDataModule.GetArticleName(ArticleID);
end;

procedure TfmEditAvansItem.WriteSet;
begin
if not(fmAvans.quAvansD.State in [dsEdit,dsInsert]) then fmAvans.quAvansD.Edit;
   fmAvans.quAvansDArticleID.AsInteger := ArticleID;
end;


end.
