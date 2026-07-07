unit EditPlatR0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, DBCtrls, Db, frxClass, frxDBSet,
  ToolEdit;

type
  TfmEditPlatR = class(TForm)
    Panel2: TPanel;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deDatePlat: TDBEdit;
    deNamePost: TDBEdit;
    deSumma: TDBEdit;
    DBMemo1: TDBMemo;
    lcTipName: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    bbPrint: TBitBtn;
    deNom: TDBEdit;
    Label6: TLabel;
    frxDBPlatRKassa: TfrxDBDataset;
    frxReport1: TfrxReport;
    ceArticle: TComboEdit;
    Label7: TLabel;
    procedure deNamePostDblClick(Sender: TObject);
    procedure deNamePostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure deNamePostEnter(Sender: TObject);
    procedure bbOkClick(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure ceArticleButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure ChangePost;
  public
    ArticleID, ArticleIDBegin : integer;
    procedure ReadSet;
    procedure WriteSet;
    procedure SetReadOnly(ReadOnly:boolean);
    { Public declarations }
  end;

var
  fmEditPlatR: TfmEditPlatR;
  procedure EditPlatR(Buh : integer);
implementation

uses PlatR0, Post0, Data,  Utils, budget_articles;

{$R *.DFM}
procedure EditPlatR(Buh : integer);
begin
 fmEditPlatR:=TfmEditPlatR.Create(Application);
 try
  fmEditPlatR.SetReadOnly((GetInfoDay(dmDataModule.quPlatRKassaDatePlat.AsDateTime)<>0) or (dmDataModule.FinCentreNo=0));
  fmEditPlatR.ReadSet;
  fmEditPlatR.ArticleIDBegin := fmEditPlatR.ArticleID;
 if dmDataModule.quPlatRKassa.State <> dsInsert then
  begin
   fmEditPlatR.deSumma.ReadOnly:=True;
  end;
 if fmEditPlatR.ShowModal=mrOk then
  begin
   if fmEditPlatR.ArticleIDBegin <> fmEditPlatR.ArticleID then fmEditPlatR.WriteSet;
   if dmDataModule.quPlatRKassa.State in [dsEdit,dsInsert] then
     begin
      dmDataModule.quPlatRKassaBuh.AsInteger := Buh;
      dmDataModule.quPlatRKassa.Post;
     end;
  end
 else
  begin
   if dmDataModule.quPlatRKassa.State in [dsEdit,dsInsert] then
    dmDataModule.quPlatRKassa.Cancel;
  end
 finally
 fmEditPlatR.Free;
 end;
end;

procedure TfmEditPlatR.ChangePost;
var
 RetPost:TRetPost;
begin
 RetPost:=Post(True);
 if RetPost.PostNo>0 then
  begin
   if not (dmDataModule.quPlatRKassa.State in [dsInsert,dsEdit]) then
    dmDataModule.quPlatRKassa.Edit;
   dmDataModule.quPlatRKassaPostNo.AsInteger:=RetPost.PostNo;
   dmDataModule.quPlatRKassaNamePost.AsString:=RetPost.NamePost;
  end;
end;

procedure TfmEditPlatR.deNamePostDblClick(Sender: TObject);
begin
 if not deNamePost.ReadOnly then ChangePost;
end;

procedure TfmEditPlatR.deNamePostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then
  begin
    if not deNamePost.ReadOnly then ChangePost;
  end;
end;

procedure TfmEditPlatR.deNamePostEnter(Sender: TObject);
begin
 if dmDataModule.quPlatRKassaPostNo.AsInteger=0 then
  begin
    if not deNamePost.ReadOnly then ChangePost;
  end;
end;

procedure TfmEditPlatR.bbOkClick(Sender: TObject);
var
 i:integer;
begin
 i:=GetInfoDay(dmDataModule.quPlatRKassaDatePlat.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   exit;
  end;

 if dmDataModule.quPlatRKassaPostNo.AsInteger=0 then
  begin
   deNamePost.SetFocus;
   exit;
  end;

 if dmDataModule.quPlatRKassaTipNo.AsInteger=0 then
  begin
   lcTipName.SetFocus;
   exit;
  end;

 fmEditPlatR.Close;
 fmEditPlatR.ModalResult:=mrOk;
end;

procedure TfmEditPlatR.SetReadOnly(ReadOnly: boolean);
var ReadOnlyPlat : Boolean;
begin
  ReadOnlyPlat := ReadOnly;// or dmDataModule.GetUsersReadOnlyPlatKassa;
  deDatePlat.ReadOnly := ReadOnlyPlat;
  deNamePost.ReadOnly := ReadOnlyPlat;
  deSumma.ReadOnly    := ReadOnlyPlat;
  lcTipName.ReadOnly  := ReadOnlyPlat;
  DBMemo1.ReadOnly    := ReadOnlyPlat;
  ceArticle.ReadOnly  := ReadOnly;
end;

procedure TfmEditPlatR.bbPrintClick(Sender: TObject);
begin
 frxReport1.LoadFromFile(PathFR3+'PlatOrderR.fr3');
 frxReport1.ShowReport;
end;

procedure TfmEditPlatR.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='FirmName' then
  begin
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='OKPO' then
  begin
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('OKPO').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='SummaStr' then
  begin
   ParValue:=format('%s грн %.2d коп.',[IntToString(trunc(dmDataModule.quPlatRKassaSumma.AsCurrency)),
                                   Round(Frac(dmDataModule.quPlatRKassaSumma.AsFloat)*100)]);
  end;
end;

procedure TfmEditPlatR.ReadSet;
begin
 with dmDataModule do
  begin
    ArticleID := quPlatRKassaArticleID.AsInteger;
    ceArticle.Text := GetArticleName(ArticleID);
  end;
end;

procedure TfmEditPlatR.WriteSet;
begin
if not(dmDataModule.quPlatRKassa.State in [dsEdit,dsInsert]) then
    dmDataModule.quPlatRKassa.Edit;
   dmDataModule.quPlatRKassaArticleID.AsInteger := ArticleID;
end;

procedure TfmEditPlatR.ceArticleButtonClick(Sender: TObject);
begin
 if not ceArticle.ReadOnly then
  begin
   ArticleID := Articles(ArticleID);
   ceArticle.Text := dmDataModule.GetArticleName(ArticleID);
  end;
end;

end.
