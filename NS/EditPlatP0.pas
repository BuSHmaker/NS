unit EditPlatP0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, DBCtrls, Db, ToolEdit;

type
  TfmEditPlatP = class(TForm)
    Panel2: TPanel;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deDatePlat: TDBEdit;
    deNamePost: TDBEdit;
    deSumma: TDBEdit;
    DBMemo1: TDBMemo;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    lcTipPlat: TDBLookupComboBox;
    Label5: TLabel;
    ceArticle: TComboEdit;
    Label6: TLabel;
    procedure deNamePostDblClick(Sender: TObject);
    procedure deNamePostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure deNamePostEnter(Sender: TObject);
    procedure bbOkClick(Sender: TObject);
    procedure ceArticleButtonClick(Sender: TObject);
  private
    ArticleID, ArticleIDBegin : integer;
    { Private declarations }
    procedure ChangePost;
    procedure ReadSet;
    procedure WriteSet;

  public
    procedure SetReadOnly(ReadOnly:boolean);
    { Public declarations }

  end;

var
  fmEditPlatP: TfmEditPlatP;
  procedure EditPlatP(Buh : integer);
implementation

uses PlatP0, Post0, Data, budget_articles;

{$R *.DFM}
procedure EditPlatP(Buh : integer);
begin
 fmEditPlatP:=TfmEditPlatP.Create(Application);
 try
 fmEditPlatP.SetReadOnly((GetInfoDay(dmDataModule.quPlatPKassaDatePlat.AsDateTime)<>0) or (dmDataModule.FinCentreNo=0));

 fmEditPlatP.ReadSet;
 fmEditPlatP.ArticleIDBegin := fmEditPlatP.ArticleID;
 if dmDataModule.quPlatPKassa.State <> dsInsert then
  begin
   fmEditPlatP.deSumma.ReadOnly:=True;
  end;


 if fmEditPlatP.ShowModal=mrOk then
  begin
   if fmEditPlatP.ArticleIDBegin <> fmEditPlatP.ArticleID then fmEditPlatP.WriteSet;
   if dmDataModule.quPlatPKassa.State in [dsEdit,dsInsert] then
     begin
      dmDataModule.quPlatPKassaBuh.AsInteger := Buh;
      dmDataModule.quPlatPKassa.Post;
     end;
  end
 else
  begin
   if dmDataModule.quPlatPKassa.State in [dsEdit,dsInsert] then
    dmDataModule.quPlatPKassa.Cancel;
  end
 finally
 fmEditPlatP.Free;
 end;
end;

procedure TfmEditPlatP.ChangePost;
var
 RetPost:TRetPost;
begin
 RetPost:=Post(True);
 if RetPost.PostNo>0 then
  begin
   if not(dmDataModule.quPlatPKassa.State in [dsEdit,dsInsert]) then
    dmDataModule.quPlatPKassa.Edit;
   dmDataModule.quPlatPKassaPostNo.AsInteger:=RetPost.PostNo;
   dmDataModule.quPlatPKassaNamePost.AsString:=RetPost.NamePost;
  end;
end;

procedure TfmEditPlatP.deNamePostDblClick(Sender: TObject);
begin
 if not deNamePost.ReadOnly then ChangePost;
end;

procedure TfmEditPlatP.deNamePostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then
  begin
   if not deNamePost.ReadOnly then ChangePost;
  end;
end;

procedure TfmEditPlatP.deNamePostEnter(Sender: TObject);
begin
 if dmDataModule.quPlatPKassaPostNo.AsInteger=0 then
  begin
   if not deNamePost.ReadOnly then ChangePost;
  end;
end;

procedure TfmEditPlatP.bbOkClick(Sender: TObject);
var
 i:integer;
begin
 i:=GetInfoDay(dmDataModule.quPlatPKassaDatePlat.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   exit;
  end;

 if dmDataModule.quPlatPKassaPostNo.AsInteger=0 then
  begin
   deNamePost.SetFocus;
   exit;
  end;

 if dmDataModule.quPlatPKassaTipNo.AsInteger=0 then
  begin
   lcTipPlat.SetFocus;
   exit;
  end;
 fmEditPlatP.Close;
 fmEditPlatP.ModalResult:=mrOk;
end;

procedure TfmEditPlatP.SetReadOnly(ReadOnly: boolean);
var ReadOnlyPlat : Boolean;
begin
  ReadOnlyPlat := ReadOnly;// or dmDataModule.GetUsersReadOnlyPlatKassa;
  deDatePlat.ReadOnly := ReadOnlyPlat;
  deNamePost.ReadOnly := ReadOnlyPlat;
  deSumma.ReadOnly    := ReadOnlyPlat;
  lcTipPlat.ReadOnly  := ReadOnlyPlat;
  DBMemo1.ReadOnly    := ReadOnlyPlat;
  ceArticle.ReadOnly  := ReadOnly;
end;

procedure TfmEditPlatP.ReadSet;
begin
 with dmDataModule do
  begin
    ArticleID := quPlatPKassaArticleID.AsInteger;
    ceArticle.Text := GetArticleName(ArticleID);
  end;
end;

procedure TfmEditPlatP.WriteSet;
begin
if not(dmDataModule.quPlatPKassa.State in [dsEdit,dsInsert]) then
    dmDataModule.quPlatPKassa.Edit;
   dmDataModule.quPlatPKassaArticleID.AsInteger := ArticleID;
end;

procedure TfmEditPlatP.ceArticleButtonClick(Sender: TObject);
begin
if not ceArticle.ReadOnly then
  begin
   ArticleID := Articles(ArticleID);
   ceArticle.Text := dmDataModule.GetArticleName(ArticleID);
  end;
end;

end.
