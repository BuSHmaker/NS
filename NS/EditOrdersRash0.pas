unit EditOrdersRash0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, DBCtrls, Mask, DB, ToolEdit;

type
  TfmEditOrdersRash = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deNom: TDBEdit;
    deNamePost: TDBEdit;
    deDatePlat: TDBEdit;
    deSumma: TDBEdit;
    deSpravka: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Label6: TLabel;
    bbPrint: TBitBtn;
    lcNameBuh: TDBLookupComboBox;
    lcTipName: TDBLookupComboBox;
    Label7: TLabel;
    ceArticle: TComboEdit;
    Label9: TLabel;
    procedure deNamePostEnter(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure deNamePostDblClick(Sender: TObject);
    procedure ceArticleButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditOrdersRash: TfmEditOrdersRash;
  procedure EditOrdersRash;
implementation

uses OrdersRash0, data, post, qrROrder, budget_articles;

{$R *.DFM}
procedure EditOrdersRash;
begin
 fmEditOrdersRash:=TfmEditOrdersRash.Create(Application);
 try
 with fmEditOrdersRash do
 begin
// if Data.CodeAccess > 1 then
 ceArticle.Text := dmDataModule.GetArticleName(fmOrdersRash.quPlatRArticleID.AsInteger);
 if (GetInfoDay(fmOrdersRash.quPlatRDatePlat.AsDateTime)<> 0) or (dmDataModule.FinCentreNo=0) then
  begin
   deNom.ReadOnly := True;
   deDatePlat.ReadOnly := True;
   deNamePost.ReadOnly := True;
   lcNameBuh.ReadOnly := True;
   deSumma.ReadOnly := True;
   deSpravka.ReadOnly := True;
   bbOk.Enabled:=False;
  end;
  if fmOrdersRash.quPlatR.State <> dsInsert then
   begin
    fmEditOrdersRash.lcNameBuh.ReadOnly:=True;
    fmEditOrdersRash.deSumma.ReadOnly:=True;
   end;

 end;
 if fmEditOrdersRash.ShowModal=mrOk then
  begin
   if fmOrdersRash.quPlatR.State in [dsInsert,dsEdit] then
    fmOrdersRash.quPlatR.Post;
  end
 else
  if fmOrdersRash.quPlatR.State in [dsInsert,dsEdit] then
    fmOrdersrash.quPlatR.Cancel;
 finally
 fmEditOrdersRash.Free;
 end;
end;
procedure TfmEditOrdersRash.deNamePostEnter(Sender: TObject);
var
 RetPost:TRetPost;
begin
 if fmOrdersRash.quPlatRPostNo.AsInteger=0 then
  begin
   RetPost:=EditPost(True,True);
   if RetPost.PostNo>0 then
    begin
     fmOrdersRash.quPlatR.Edit;
     fmOrdersRash.quPlatRPostNo.AsInteger:=RetPost.PostNo;
     fmOrdersRash.quPlatRName.AsString:=RetPost.NamePost;
     fmOrdersRash.quPlatR.Post;
    end;
  end;
end;

procedure TfmEditOrdersRash.bbPrintClick(Sender: TObject);
begin
 if fmOrdersRash.quPlatR.State in [dsInsert,dsEdit] then
  fmOrdersRash.quPlatR.Post;
 PrintRashOrder(fmOrdersRash.quPlatRPlatNo.AsInteger);
end;

procedure TfmEditOrdersRash.deNamePostDblClick(Sender: TObject);
var
 RetPost:TRetPost;
begin
   if not deDatePlat.ReadOnly then
    begin
     RetPost:=EditPost(True,True);
     if RetPost.PostNo>0 then
      begin
       fmOrdersRash.quPlatR.Edit;
       fmOrdersRash.quPlatRPostNo.AsInteger:=RetPost.PostNo;
       fmOrdersRash.quPlatRName.AsString:=RetPost.NamePost;
       fmOrdersRash.quPlatR.Post;
      end;
    end;
end;

procedure TfmEditOrdersRash.ceArticleButtonClick(Sender: TObject);
begin
 fmOrdersRash.quPlatR.Edit;
 fmOrdersRash.quPlatRArticleID.AsInteger:= Articles(fmOrdersRash.quPlatRArticleID.AsInteger);
 ceArticle.Text := dmDataModule.GetArticleName(fmOrdersRash.quPlatRArticleID.AsInteger);
end;

end.
