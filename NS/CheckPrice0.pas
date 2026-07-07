unit CheckPrice0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, IniFiles, CheckLst;

type
  TfmCheckPrice = class(TForm)
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    RadioGroup1: TRadioGroup;
    cbWithOst: TCheckBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    cbPoVid: TCheckBox;
    cbSelCompany: TCheckBox;
    cbForManager: TCheckBox;
    cbHeader: TComboBox;
    Label1: TLabel;
    cbOnlyWithOst: TCheckBox;
    cbPriceForPost: TCheckBox;
    cbBarCode: TCheckBox;
    CheckListBox1: TCheckListBox;
    Label2: TLabel;
    NotBuy: TCheckBox;
    cbOldPoz: TCheckBox;
    procedure cbPoVidClick(Sender: TObject);
    procedure cbSelCompanyClick(Sender: TObject);
    procedure cbPriceForPostClick(Sender: TObject);
    procedure CheckListBox1ClickCheck(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    WhereStrVid:string;
    WhereStrCompany:string;
    PostNo:integer;
  end;

var
  fmCheckPrice: TfmCheckPrice;

implementation

uses data, SelectVidTov0, SelectCompany0, post;

{$R *.DFM}

procedure TfmCheckPrice.cbPoVidClick(Sender: TObject);
begin
 if cbPoVid.Checked then
  begin
   WhereStrVid:=SelectVidTov;
   if WhereStrVid='' then
    cbPoVid.Checked:=False;
  end
 else
  WhereStrVid:='';
end;

procedure TfmCheckPrice.cbSelCompanyClick(Sender: TObject);
begin
 if cbSelCompany.Checked then
  begin
   WhereStrCompany:=SelectCompany;
   if WhereStrCompany='' then cbSelCompany.Checked:=False;
  end
 else
  WhereStrCompany:='';
end;

procedure TfmCheckPrice.cbPriceForPostClick(Sender: TObject);
var
 RetPost:TRetPost;
begin
 if cbPriceForPost.Checked then
  begin
   RetPost:=EditPost(True,False);
   if RetPost.PostNo>0 then
    begin
     fmCheckPrice.PostNo:=RetPost.PostNo;
    end
   else
    begin
     cbPriceForPost.Checked:=False;
     fmCheckPrice.PostNo:=0;
    end;
  end;
end;

procedure TfmCheckPrice.CheckListBox1ClickCheck(Sender: TObject);
var
 i,c:integer;
begin
 c:=0;
 for i:=0 to CheckListBox1.Items.Count-1 do
  begin
   if CheckListBox1.Checked[i] then  Inc(c);
  end;
 if c>4 then
  begin
   ShowMessage('ћожно выбрать только четыре колонки!');
   for i:=0 to CheckListBox1.Items.Count-1 do
    begin
     if CheckListBox1.Selected[i] then
      CheckListBox1.Checked[i]:=False;
    end;
  end;

end;

procedure TfmCheckPrice.FormCreate(Sender: TObject);
//var
// i:integer;
begin
 dmDataModule.quColnPrice.Open;
 dmDataModule.quColnPrice.First;

 while not dmDataModule.quColnPrice.Eof do
  begin
   if dmDataModule.quColnPriceColnPriceNo.AsInteger<>-1 then
    begin
     CheckListBox1.Items.AddObject(dmDataModule.quColnPriceColnPriceName.AsString,TObject(dmDataModule.quColnPriceColnPriceNo.AsInteger));
    end;
   //CheckListBox1.Checked[i]:=True;
   dmDataModule.quColnPrice.Next;
  end;

 cbHeader.ItemIndex:=1;
 if Data.CodeAccess>2 then
  cbWithOst.Enabled:=False;

end;

end.
