unit EditAnalyzSale0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, ComCtrls, Buttons, Db;

type
  TfmEditAnalyzSale = class(TForm)
    PageControl1: TPageControl;
    tsTip: TTabSheet;
    RadioGroup1: TRadioGroup;
    tsCompany: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    tsTovar: TTabSheet;
    RxDBGrid2: TRxDBGrid;
    Panel1: TPanel;
    bbNext: TButton;
    bbPrev: TButton;
    bbOk: TBitBtn;
    procedure tsCompanyShow(Sender: TObject);
    procedure bbNextClick(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure tsTovarShow(Sender: TObject);
    procedure bbOkClick(Sender: TObject);
    procedure bbPrevClick(Sender: TObject);
    procedure tsTipShow(Sender: TObject);
    procedure tsTipHide(Sender: TObject);
    procedure RxDBGrid2TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditAnalyzSale: TfmEditAnalyzSale;
  procedure AnalyzSaleEditCriteria;
implementation

uses data, AnalyzSale0;

{$R *.dfm}
procedure AnalyzSaleEditCriteria;
var
 i:integer;
begin
 fmEditAnalyzSale:=TfmEditAnalyzSale.Create(Application);
 try
 with fmEditAnalyzSale do
  begin
   for i:=0 to PageControl1.PageCount-1 do
    begin
     PageControl1.Pages[i].TabVisible:=false;
    end;
   RadioGroup1.ItemIndex:=0;
   PageControl1.ActivePage:=tsTip;
   fmEditAnalyzSale.ShowModal;
  end;
 finally
 fmEditAnalyzSale.Free;
 end;
end;

procedure TfmEditAnalyzSale.tsCompanyShow(Sender: TObject);
begin
 dmDataModule.quCompany.Open;
 bbOk.Enabled:=True;
end;

procedure TfmEditAnalyzSale.bbNextClick(Sender: TObject);
begin
 if PageControl1.ActivePage=tsTip then
  begin
   if RadioGroup1.ItemIndex=0 then
    PageControl1.ActivePage:=tsCompany
   else
    if RadioGroup1.ItemIndex=1 then
     PageControl1.ActivePage:=tsTovar;
  end
end;

procedure TfmEditAnalyzSale.RadioGroup1Click(Sender: TObject);
begin
 if RadioGroup1.ItemIndex=2 then
  begin
   bbOk.Enabled:=True;
   bbNext.Enabled:=False;
  end
 else
  begin
   bbOk.Enabled:=False;
   bbNext.Enabled:=True;
  end
end;

procedure TfmEditAnalyzSale.tsTovarShow(Sender: TObject);
begin
 bbNext.Enabled:=False;
 bbOk.Enabled:=True;
 dmDataModule.quTovar.Open;
end;

procedure TfmEditAnalyzSale.bbOkClick(Sender: TObject);
var
 i:integer;
begin
 fmEditAnalyzSale.Close;
 fmEditAnalyzSale.ModalResult:=mrOk;
 fmAnalyzSale.mdCriteriaTip.AsInteger:=RadioGroup1.ItemIndex;
 fmAnalyzSale.mdCriteriaNameCriteria.AsString:=RadioGroup1.Items[RadioGroup1.ItemIndex];
 fmAnalyzSale.mdCriteria.Post;

 while fmAnalyzSale.mdCriteriaDetail.Locate('CrNo',fmAnalyzSale.mdCriteriaCrNo.AsInteger,[]) do
  begin
   fmAnalyzSale.mdCriteriaDetail.Delete;
  end;

 if RadioGroup1.ItemIndex=0 then
  begin
   fmAnalyzSale.mdCriteria.Edit;
   fmAnalyzSale.mdCriteriaNameCriteria.AsString:=fmAnalyzSale.mdCriteriaNameCriteria.AsString+'(';
   fmAnalyzSale.mdCriteria.Post;
   for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
    begin
     RxDBGrid1.DataSource.DataSet.Bookmark:=RxDBGrid1.SelectedRows[i];
     fmAnalyzSale.mdCriteriaDetail.Append;
     fmAnalyzSale.mdCriteriaDetailCrNo.AsInteger:=fmAnalyzSale.mdCriteriaCrNo.AsInteger;
     fmAnalyzSale.mdCriteriaDetailItemNo.AsInteger:=dmDataModule.quCompanyCompanyNo.AsInteger;
     fmAnalyzSale.mdCriteriaDetailItemName.AsString:=dmDataModule.quCompanyCompanyName.AsString;
     fmAnalyzSale.mdCriteriaDetail.Post;

     fmAnalyzSale.mdCriteria.Edit;
     fmAnalyzSale.mdCriteriaNameCriteria.AsString:=fmAnalyzSale.mdCriteriaNameCriteria.AsString+dmDataModule.quCompanyCompanyName.AsString+',';
     fmAnalyzSale.mdCriteria.Post;
    end;
   fmAnalyzSale.mdCriteria.Edit;
   fmAnalyzSale.mdCriteriaNameCriteria.AsString:=fmAnalyzSale.mdCriteriaNameCriteria.AsString+')';
   fmAnalyzSale.mdCriteria.Post;
  end;
 if RadioGroup1.ItemIndex=1 then
  begin
   fmAnalyzSale.mdCriteria.Edit;
   fmAnalyzSale.mdCriteriaNameCriteria.AsString:=fmAnalyzSale.mdCriteriaNameCriteria.AsString+'(';
   fmAnalyzSale.mdCriteria.Post;
   for i:=0 to RxDBGrid2.SelectedRows.Count-1 do
    begin
     RxDBGrid2.DataSource.DataSet.Bookmark:=RxDBGrid2.SelectedRows[i];
     fmAnalyzSale.mdCriteriaDetail.Append;
     fmAnalyzSale.mdCriteriaDetailCrNo.AsInteger:=fmAnalyzSale.mdCriteriaCrNo.AsInteger;
     fmAnalyzSale.mdCriteriaDetailItemNo.AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
     fmAnalyzSale.mdCriteriaDetailItemName.AsString:=dmDataModule.quTovarNameTovar.AsString;
     fmAnalyzSale.mdCriteriaDetail.Post;
     fmAnalyzSale.mdCriteria.Edit;
     fmAnalyzSale.mdCriteriaNameCriteria.AsString:=fmAnalyzSale.mdCriteriaNameCriteria.AsString+dmDataModule.quTovarNameTovar.AsString;
     fmAnalyzSale.mdCriteria.Post;
    end;
   fmAnalyzSale.mdCriteria.Edit;
   fmAnalyzSale.mdCriteriaNameCriteria.AsString:=fmAnalyzSale.mdCriteriaNameCriteria.AsString+')';
   fmAnalyzSale.mdCriteria.Post;
  end;
end;

procedure TfmEditAnalyzSale.bbPrevClick(Sender: TObject);
begin
 if PageControl1.ActivePage<>tsTip then
  PageControl1.ActivePage:=tsTip;
end;

procedure TfmEditAnalyzSale.tsTipShow(Sender: TObject);
begin
 bbPrev.Enabled:=False;
end;

procedure TfmEditAnalyzSale.tsTipHide(Sender: TObject);
begin
 bbPrev.Enabled:=True;
 bbNext.Enabled:=False;
end;

procedure TfmEditAnalyzSale.RxDBGrid2TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 dmDataModule.quTovar.Close;
 case ACol of
  0:dmDataModule.quTovar.MacroByName('_order').AsString:='TovarNo';
  1:dmDataModule.quTovar.MacroByName('_order').AsString:='NameTovar,CompanyName';
  2:dmDataModule.quTovar.MacroByName('_order').AsString:='CompanyName,NameTovar';
 end;
 dmDataModule.quTovar.Open;
end;

end.
