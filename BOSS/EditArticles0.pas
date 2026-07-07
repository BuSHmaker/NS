unit EditArticles0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ToolEdit, CurrEdit, RXDBCtrl, Mask, DBCtrls, DB,
  RxDBComb;

type
  TfmEditArticles = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    deArticleName: TDBEdit;
    Label2: TLabel;
    deNom: TRxDBCalcEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    lcbProfit: TDBLookupComboBox;
    deProfitNom: TRxDBCalcEdit;
    RxDBCalcEdit1: TRxDBCalcEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    cbParent: TRxDBComboBox;
    DBCheckBox1: TDBCheckBox;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditArticles: TfmEditArticles;
Function Article(OpenFormMode : integer):Boolean;

implementation

uses budget_articles;

{$R *.dfm}

Function Article(OpenFormMode : integer):Boolean;
begin
 Case OpenFormMode of
     1 : fmArticles.quArticles.Insert;
     2 : fmArticles.quArticles.Edit;
 end;
fmEditArticles := TfmEditArticles.Create(Application);
try
 if fmEditArticles.ShowModal = mrOk then
    begin
      if fmArticles.quArticles.State in [dsInsert, dsEdit]
       then fmArticles.quArticles.Post;
     Result := True;
    end
    else
     begin
      if fmArticles.quArticles.State in [dsInsert, dsEdit]
       then fmArticles.quArticles.Cancel;
      Result := False; 
     end;
finally
 fmEditArticles.Free;
end;
end;

procedure TfmEditArticles.FormCreate(Sender: TObject);
begin
 fmArticles.quFirstLevelArticles.Open;
 cbParent.Items.Clear;
 cbParent.Values.Clear;
 With fmArticles do
  while not quFirstLevelArticles .Eof do
   begin
     cbParent.Items.Add(quFirstLevelArticlesArticleName.AsString);
     cbParent.Values.Add(quFirstLevelArticlesROW_ID.AsString);
     quFirstLevelArticles.Next;
   end;
 fmArticles.quFirstLevelArticles.Close;  
end;

end.
