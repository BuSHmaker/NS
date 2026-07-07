unit EditOtherDoc0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Buttons, DB;

type
  TfmEditOtherDoc = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deDateDoc: TDBEdit;
    deSumma: TDBEdit;
    deNamePost: TDBEdit;
    lcTipName: TDBLookupComboBox;
    lcTipOtherDoc: TDBLookupComboBox;
    deSpravka: TDBEdit;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    lcNameBuh: TDBLookupComboBox;
    procedure deNamePostEnter(Sender: TObject);
    procedure deNamePostDblClick(Sender: TObject);
    procedure deNamePostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
   procedure ChangePost;
  public
    { Public declarations }
  end;

var
  fmEditOtherDoc: TfmEditOtherDoc;
  procedure EditOtherDoc;
implementation

uses OtherDocs0, post;

{$R *.DFM}

procedure EditOtherDoc;
begin
 fmEditOtherDoc:=TfmEditOtherDoc.Create(Application);
 try
 if fmEditOtherDoc.ShowModal=mrOk then
  begin
   if fmOtherDoc.quOtherDoc.State in [dsEdit,dsInsert] then
    fmOtherDoc.quOtherDoc.Post;
  end
 else
  begin
   if fmOtherDoc.quOtherDoc.State in [dsEdit,dsInsert] then
    fmOtherDoc.quOtherDoc.Cancel;
  end
 finally
 fmEditOtherDoc.Free;
 end;
end;


procedure TfmEditOtherDoc.ChangePost;
var
 RetPost:TRetPost;
begin
 RetPost:=EditPost(True,False);
 if RetPost.PostNo>0 then
  begin
   if not (fmOtherDoc.quOtherDoc.State in [dsEdit,dsInsert]) then
    fmOtherDoc.quOtherDoc.Edit;
   fmOtherDoc.quOtherDocPostNo.AsInteger:=RetPost.PostNo;
   fmOtherDoc.quOtherDocName.AsString:=RetPost.NamePost;
  end;
end;

procedure TfmEditOtherDoc.deNamePostEnter(Sender: TObject);
begin
 if fmOtherDoc.quOtherDocPostNo.AsInteger=0 then
  ChangePost;
end;

procedure TfmEditOtherDoc.deNamePostDblClick(Sender: TObject);
begin
 ChangePost;
end;

procedure TfmEditOtherDoc.deNamePostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then
  ChangePost;
end;

end.
