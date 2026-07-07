unit EditOrdersPrih0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, DBCtrls, Mask, DB, ToolEdit;

type
  TfmEditOrdersPrih = class(TForm)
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
    lcBuhName: TDBLookupComboBox;
    lcTipName: TDBLookupComboBox;
    Label7: TLabel;
    Label9: TLabel;
    ceArticle: TComboEdit;
    procedure deNamePostEnter(Sender: TObject);
    procedure deNamePostDblClick(Sender: TObject);
    procedure deNamePostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbPrintClick(Sender: TObject);
    procedure ceArticleButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditOrdersPrih: TfmEditOrdersPrih;
  procedure EditOrdersPrih;
implementation

uses OrdersPrih0, post, data, qrPOrder, budget_articles;

{$R *.DFM}
procedure EditOrdersPrih;
begin
 fmEditOrdersPrih:=TfmEditOrdersPrih.Create(Application);
 try
 with fmEditOrdersPrih do
  begin
   if (GetInfoDay(fmOrdersPrih.quPlatPDatePlat.AsDateTime)<> 0) or (dmDataModule.FinCentreNo=0) then
    begin
     deNom.ReadOnly := True;
     deDatePlat.ReadOnly := True;
     deNamePost.ReadOnly := True;
     deSumma.ReadOnly := True;
     lcBuhName.ReadOnly := True;
     deSpravka.ReadOnly := True;
     bbOk.Enabled:=False;
    end;
   if fmOrdersPrih.quPlatP.State <> dsInsert then
    begin
     lcBuhName.ReadOnly:=True;
     deSumma.ReadOnly:=True;
    end;
   ceArticle.Text := dmDataModule.GetArticleName(fmOrdersPrih.quPlatPArticleID.AsInteger);

   if fmEditOrdersPrih.ShowModal=mrOk then
    begin
     if fmOrdersPrih.quPlatP.State in [dsInsert,dsEdit] then
      fmOrdersPrih.quPlatP.Post;
    end
   else
    if fmOrdersPrih.quPlatP.State in [dsInsert,dsEdit] then
      fmOrdersPrih.quPlatP.Cancel;
  end;
 finally
 fmEditOrdersPrih.Free;
 end;
end;
procedure TfmEditOrdersPrih.deNamePostEnter(Sender: TObject);
var
 RetPost:TRetPost;
begin
 if not deNamePost.ReadOnly then
 if fmOrdersPrih.quPlatPPostNo.AsInteger=0 then
  begin
   RetPost:=EditPost(True,True);
   if RetPost.PostNo>0 then
    begin
     fmOrdersPrih.quPlatP.Edit;
     fmOrdersPrih.quPlatPPostNo.AsInteger:=RetPost.PostNo;
     fmOrdersPrih.quPlatPName.AsString:=RetPost.NamePost;
     fmOrdersPrih.quPlatP.Post;
    end;
  end;
end;

procedure TfmEditOrdersPrih.deNamePostDblClick(Sender: TObject);
var
 RetPost:TRetPost;
begin
 if not deNamePost.ReadOnly then
 begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo>0 then
  begin
   fmOrdersPrih.quPlatP.Edit;
   fmOrdersPrih.quPlatPPostNo.AsInteger:=RetPost.PostNo;
   fmOrdersPrih.quPlatPName.AsString:=RetPost.NamePost;
   fmOrdersPrih.quPlatP.Post;
  end;
  end;
end;

procedure TfmEditOrdersPrih.deNamePostKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if Key =VK_RETURN then
  deNamePostDblClick(Sender);
end;

procedure TfmEditOrdersPrih.bbPrintClick(Sender: TObject);
begin
 if fmOrdersPrih.quPlatP.State in [dsInsert,dsEdit] then
  fmOrdersPrih.quPlatP.Post;
 PrintPrihOrder(fmOrdersPrih.quPlatPPlatNo.AsInteger);
end;

procedure TfmEditOrdersPrih.ceArticleButtonClick(Sender: TObject);
begin
 fmOrdersPrih.quPlatP.Edit;
 fmOrdersPrih.quPlatPArticleID.AsInteger:= Articles(fmOrdersPrih.quPlatPArticleID.AsInteger);
 ceArticle.Text := dmDataModule.GetArticleName(fmOrdersPrih.quPlatPArticleID.AsInteger);
end;

end.
