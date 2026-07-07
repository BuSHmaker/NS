unit EditPlanSale0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGridEh, RXSpin, Mask, ToolEdit, ExtCtrls, Db,
  RxMemDS, CurrEdit, DBTables, RxQuery, ImgList, ActnList;

type
  TfmEditPlanSale = class(TForm)
    Panel1: TPanel;
    TorgPred: TComboEdit;
    MBox: TComboBox;
    YEdit: TRxSpinEdit;
    Label1: TLabel;
    Label2: TLabel;
    PostEdit: TComboEdit;
    Label3: TLabel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Panel3: TPanel;
    AddrEdit: TEdit;
    Label4: TLabel;
    mdTovar: TRxMemoryData;
    DataSource1: TDataSource;
    mdTovarTovarNo: TIntegerField;
    mdTovarCompanyName: TStringField;
    mdTovarTovarName: TStringField;
    mdTovarKol: TCurrencyField;
    mdTovarPrice0: TCurrencyField;
    DBGridEh2: TDBGridEh;
    RxQuery1: TRxQuery;
    DataSource2: TDataSource;
    RxQuery1CompanyNo: TSmallintField;
    RxQuery1CompanyName: TStringField;
    RxQuery2: TRxQuery;
    DataSource3: TDataSource;
    KolEd: TCurrencyEdit;
    SpeedButton1: TSpeedButton;
    Panel4: TPanel;
    Panel5: TPanel;
    SpeedButton5: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    AcSelect: TAction;
    AcUnSelect: TAction;
    AcDelete: TAction;
    AcSelectAll: TAction;
    AcUnSelectAll: TAction;
    AcInvers: TAction;
    AcCopy: TAction;
    AcPast: TAction;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    SpeedButton11: TSpeedButton;
    SpeedButton12: TSpeedButton;
    SpeedButton13: TSpeedButton;
    ImageList1: TImageList;
    mdTovarSel: TBooleanField;
    sstr: TLabel;
    Query1: TQuery;
    Image1: TImage;
    Timer1: TTimer;
    mdTovarSum: TCurrencyField;
    RxQuery2TovarNo: TSmallintField;
    RxQuery2NameTovar: TStringField;
    RxQuery2Price: TBCDField;
    spGetPriceOutForPost: TStoredProc;
    spGetPriceOutForPostColnPrice: TSmallintField;
    spKPK_GetPriceOutForPost: TStoredProc;
    spKPK_GetPriceOutForPostPriceOut: TBCDField;
    spKPK_GetPriceOutForPostSurPrice: TBCDField;
    spKPK_GetPriceOutForPostTip: TSmallintField;
    spKPK_GetPriceOutForPostColnPrice: TSmallintField;
    procedure TorgPredButtonClick(Sender: TObject);
    procedure PostEditButtonClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure KolEdExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGridEh2DblClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure AcSelectExecute(Sender: TObject);
    procedure AcUnSelectExecute(Sender: TObject);
    procedure AcSelectAllExecute(Sender: TObject);
    procedure AcUnSelectAllExecute(Sender: TObject);
    procedure AcInversExecute(Sender: TObject);
    procedure AcDeleteExecute(Sender: TObject);
    procedure DBGridEh1GetCellParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; State: TGridDrawState);
    procedure AcCopyExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure AcPastExecute(Sender: TObject);
    procedure TorgPredKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PostEditKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure KolEdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh2KeyPress(Sender: TObject; var Key: Char);
    procedure Timer1Timer(Sender: TObject);
    procedure MBoxChange(Sender: TObject);
    procedure YEditChange(Sender: TObject);
    procedure DBGridEh2TitleClick(Column: TColumnEh);
    procedure mdTovarCalcFields(DataSet: TDataSet);
    procedure DBGridEh2Enter(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPlanSale: TfmEditPlanSale;
  PriceName:string;
implementation

uses PlanSale0, data, Sotrud, PostForRashod0, TovarPrih;

{$R *.DFM}

Procedure Proverka;
Begin
 if fmEditPlanSale.Tag=2 then
 Begin
  fmEditPlanSale.Query1.SQL.Text:='select * from planSale where';
  fmEditPlanSale.Query1.SQL.Add('month(PlanSale.DatePlan) = '+inttostr(fmEditPlanSale.MBox.ItemIndex+1)+' and');
  fmEditPlanSale.Query1.SQL.Add('Year(PlanSale.DatePlan) = '+fmEditPlanSale.YEdit.Text+' and');
  fmEditPlanSale.Query1.SQL.Add('PlanSale.SotrudNo = '+IntToStr(fmEditPlanSale.TorgPred.Tag)+' and');
  fmEditPlanSale.Query1.SQL.Add('PlanSale.PostNo = '+IntToStr(fmEditPlanSale.PostEdit.Tag)+' and');
  fmEditPlanSale.Query1.SQL.Add('PlanSale.AddressNo = '+IntToStr(fmEditPlanSale.AddrEdit.Tag));
  fmEditPlanSale.Query1.Open;
  if not(fmEditPlanSale.query1.IsEmpty) then
   fmEditPlanSale.Timer1.Enabled:=true
  else
  Begin
   fmEditPlanSale.Timer1.Enabled:=false;
   fmEditPlanSale.Image1.Visible:=false;
  end;
 end;
end;

procedure TfmEditPlanSale.TorgPredButtonClick(Sender: TObject);
var RetSotrud:TRetSotrud;
begin
 RetSotrud:=sotrud.EditSotrud(true);
 if RetSotrud.SotrudNo>0 then
 Begin
  TorgPred.Tag:=RetSotrud.SotrudNo;
  TorgPred.Text:=RetSotrud.SotrudName;
 end;
 Perform(WM_NEXTDLGCTL, 0, 0);
 Proverka;
end;

procedure TfmEditPlanSale.PostEditButtonClick(Sender: TObject);
var RetPost:TRetPostForRashod;
begin
 RetPost:=PostForRashod(0);
 if RetPost.PostNo<>0 then
 Begin
  if PostEdit.Tag = RetPost.PostNo then
  Begin
   PostEdit.Tag:=RetPost.PostNo;
   PostEdit.Text:=RetPost.NamePost;
   AddrEdit.Tag:=RetPost.AddressNo;
   AddrEdit.Text:=RetPost.Address;
  end
  else
  Begin
   if MessageDlg('При смене клиента будут заменены все цены в заявке.'+#13+'Продолжить с заменой цен?',mtWarning,[mbYes,mbNo],1) = 6 then
   Begin
    DBGridEh2.DataSource:=DataSource2;
    PostEdit.Tag:=RetPost.PostNo;
    PostEdit.Text:=RetPost.NamePost;
    AddrEdit.Tag:=RetPost.AddressNo;
    AddrEdit.Text:=RetPost.Address;
    mdTovar.First;
    while not(mdTovar.Eof) do
    begin
     spKPK_GetPriceOutForPost.Close;
     spKPK_GetPriceOutForPost.ParamByName('@PostNo').AsInteger:=PostEdit.Tag;
     spKPK_GetPriceOutForPost.ParamByName('@TovarNo').AsInteger:=mdTovarTovarNo.AsInteger;
     spKPK_GetPriceOutForPost.Open;
     mdTovar.Edit;
     mdTovarPrice0.AsCurrency:=spKPK_GetPriceOutForPostPriceOut.AsCurrency;
     mdTovar.Post;
     mdTovar.Next;
    end;    // while
   end;
  end;
 end;
 Perform(WM_NEXTDLGCTL, 0, 0);
 Proverka;
end;

procedure TfmEditPlanSale.FormKeyPress(Sender: TObject; var Key: Char);
begin
 case key of
      #13:if not(fmEditPlanSale.ActiveControl is TBitBtn) and
             not(fmEditPlanSale.ActiveControl is TDBGridEh) and
             not(fmEditPlanSale.ActiveControl is TCurrencyEdit)
            then Perform(WM_NEXTDLGCTL, 0, 0);
 end;
end;

procedure TfmEditPlanSale.DBGridEh1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case key of
  VK_INSERT: Begin
              DBGridEh2.SetFocus;
             end;
  VK_SPACE: Begin
             if shift=[] then
              AcSelectExecute(nil)
              else if shift=[ssCtrl] then AcUnSelectExecute(nil);
             mdTovar.Next;
            end;
 end;
end;

procedure TfmEditPlanSale.KolEdExit(Sender: TObject);
begin
KolEd.Visible:=false;
end;

procedure TfmEditPlanSale.FormShow(Sender: TObject);
begin
 if fmEditPlanSale.tag=1 then
 Begin
  DBGridEh1.SetFocus;
  mdTovar.Locate('TovarNo',fmPlanSale.RxQuery1TovarNo.AsInteger,[]);
 end;
 RxQuery1.Close;
 RxQuery2.Close;
 RxQuery1.Open;
 RxQuery2.Open;
 Proverka;
end;

procedure TfmEditPlanSale.DBGridEh2DblClick(Sender: TObject);
begin
if DBGridEh2.DataSource = DataSource2 then
Begin
 spGetPriceOutForPost.ParamByName('@PostNo').AsInteger:=PostEdit.Tag;
 spGetPriceOutForPost.ParamByName('@CompanyNo').AsInteger:=RxQuery1CompanyNo.AsInteger;
 spGetPriceOutForPost.Open;
 PriceName:='Price'+spGetPriceOutForPost.fieldByName('ColnPrice').asstring;
 RxQuery2.Close;
 RxQuery2.MacroByName('_Price').AsString:=PriceName;
 RxQuery2.Open;
 DBGridEh2.DataSource:=DataSource3;
end;
end;

procedure TfmEditPlanSale.SpeedButton1Click(Sender: TObject);
begin
 DBGridEh2.DataSource:=DataSource2;
end;

procedure TfmEditPlanSale.AcSelectExecute(Sender: TObject);
begin
if not(mdTovar.IsEmpty) then
Begin
 mdTovar.edit;
 mdTovarSel.AsBoolean:=true;
 mdTovar.Post;
end;
end;

procedure TfmEditPlanSale.AcUnSelectExecute(Sender: TObject);
begin
if not(mdTovar.IsEmpty) then
Begin
 mdTovar.edit;
 mdTovarSel.AsBoolean:=False;
 mdTovar.Post;
end;
end;

procedure TfmEditPlanSale.AcSelectAllExecute(Sender: TObject);
var b:TBookmarkStr;
begin
 b:=mdTovar.Bookmark;
 mdTovar.First;
 While not (mdTovar.eof) do
 Begin
  mdTovar.Edit;
  mdTovarSel.AsBoolean:=true;
  mdTovar.Post;
  mdTovar.Next;
 end;
 mdTovar.Bookmark:=b;
end;

procedure TfmEditPlanSale.AcUnSelectAllExecute(Sender: TObject);
var b:TBookmarkStr;
begin
 b:=mdTovar.Bookmark;
 mdTovar.First;
 While not (mdTovar.eof) do
 Begin
  mdTovar.Edit;
  mdTovarSel.AsBoolean:=false;
  mdTovar.Post;
  mdTovar.Next;
 end;
 mdTovar.Bookmark:=b;
end;

procedure TfmEditPlanSale.AcInversExecute(Sender: TObject);
var
 b:TBookmarkStr;
begin
 b:=mdTovar.Bookmark;
 mdTovar.First;
 While not (mdTovar.eof) do
 Begin
  mdTovar.Edit;
  mdTovarSel.AsBoolean:=not(mdTovarSel.AsBoolean);
  mdTovar.Post;
  mdTovar.Next;
 end;
 mdTovar.Bookmark;
end;

procedure TfmEditPlanSale.AcDeleteExecute(Sender: TObject);
begin
 mdTovar.First;
 While not (mdTovar.eof) do
 Begin
  if mdTovarSel.AsBoolean then
     mdTovar.Delete;
  mdTovar.Next;
 end;
end;

procedure TfmEditPlanSale.DBGridEh1GetCellParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  State: TGridDrawState);
begin
 if mdTovarSel.AsBoolean then
  AFont.Color:=clRed;
end;

procedure TfmEditPlanSale.AcCopyExecute(Sender: TObject);
var b:TBookmarkStr;
begin
 Buf:='';
 b:=mdTovar.Bookmark;
 mdTovar.First;
 While not (mdTovar.eof) do
 Begin
  if mdTovarSel.AsBoolean then
  Buf:=Buf+mdTovarTovarNo.AsString+'·'+mdTovarKol.AsString+'·';
  mdTovar.Next;
 end;
 mdTovar.Bookmark:=b;
end;

procedure TfmEditPlanSale.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 AcPast.Enabled:=length(Buf)<>0;
 AcSelect.Enabled:=not(mdTovar.IsEmpty);
 AcSelectAll.Enabled:=not(mdTovar.IsEmpty);
 AcUnSelect.Enabled:=not(mdTovar.IsEmpty);
 AcUnSelectAll.Enabled:=not(mdTovar.IsEmpty);
 AcCopy.Enabled:=not(mdTovar.IsEmpty);
 AcDelete.Enabled:=not(mdTovar.IsEmpty);
 AcInvers.Enabled:=not(mdTovar.IsEmpty);
end;

procedure TfmEditPlanSale.AcPastExecute(Sender: TObject);
var sNo,sKol,s:string;
begin
 s:=buf;
 while length(buf)<>0 do
 Begin
  sNo:=copy(buf,1,pos('·',buf)-1);
  system.delete(buf,1,pos('·',buf));
  sKol:=copy(buf,1,pos('·',buf)-1);
  system.delete(buf,1,pos('·',buf));
  Query1.SQL.Text:='select Tovar.NameTovar, Tovar.Price0, Company.CompanyName from Tovar,Company';
  Query1.SQL.Add('Where Tovar.CompanyNo=Company.CompanyNo and Tovar.TovarNo='+sNo);
  Query1.Open;
  if mdTovar.Locate('TovarNo',sNo,[]) then
  Begin
   mdTovar.Edit;
   mdTovarKol.AsCurrency:=mdTovarKol.AsCurrency+StrToCurr(sKol);
   mdTovarSel.AsBoolean:=true;
   mdTovar.post;
  end
  else
  Begin
   mdTovar.Append;
   mdTovarTovarNo.AsInteger:=strtoInt(sNo);
   mdTovarKol.AsCurrency:=StrToCurr(sKol);
   mdTovarTovarName.AsString:=Query1.fieldByName('NameTovar').AsString;
   mdTovarCompanyName.AsString:=Query1.fieldByName('CompanyName').AsString;
   mdTovarPrice0.AsCurrency:=Query1.fieldByName('Price0').AsCurrency;
   mdTovarSel.AsBoolean:=true;
   mdTovar.post;
  end;
 end;
 Buf:=s;
end;

procedure TfmEditPlanSale.TorgPredKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
case key of
VK_INSERT:TorgPredButtonClick(nil);
end;
end;

procedure TfmEditPlanSale.PostEditKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
case key of
VK_INSERT:PostEditButtonClick(nil);
end;

end;

procedure TfmEditPlanSale.DBGridEh2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var TmpLeft:integer;
begin
 case key of
      VK_RETURN:Begin
                 if DBGridEh2.DataSource=DataSource3 then
                 Begin
                  TmpLeft:=DBGridEh2.Left+DBGridEh2.IndicatorOffset+11+1;
                  TmpLeft:=TmpLeft+DBGridEh2.Columns[0].Width+DBGridEh2.Columns[1].Width-DBGridEh2.Columns[2].Width;
                  KolEd.Width:=DBGridEh2.Columns[2].Width+2;
                  KolEd.Left:=TmpLeft;
                  KolEd.Top:=DBGridEh2.Top+DBGridEh2.Row*(DBGridEh2.RowHeight+1)-3;
                  KolEd.Visible:=True;
                  KolEd.SetFocus;
                  KolEd.SelectAll;
                 end
                 else
                 Begin
                  spGetPriceOutForPost.ParamByName('@PostNo').AsInteger:=PostEdit.Tag;
                  spGetPriceOutForPost.ParamByName('@CompanyNo').AsInteger:=RxQuery1CompanyNo.AsInteger;
                  spGetPriceOutForPost.Open;
                  PriceName:='Price'+spGetPriceOutForPost.fieldByName('ColnPrice').asstring;
                  RxQuery2.Close;
                  RxQuery2.MacroByName('_Price').AsString:=PriceName;
                  RxQuery2.Open;
                  DBGridEh2.DataSource:=DataSource3;
                  DBGridEh2.Col:=2;
                 end;
                 sstr.Caption:='';
                end;
      VK_ESCAPE:Begin
                 DBGridEh2.DataSource:=DataSource2;
                 sstr.Caption:='';
                 DBGridEh2.Col:=2;
                end;
      VK_UP,VK_DOWN: sstr.Caption:='';

 end;

end;

procedure TfmEditPlanSale.KolEdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case key of
      VK_RETURN:Begin
                 if not((KolEd.Text='') or (KolEd.Value=0)) then
                 Begin
                  if mdTovar.Locate('TovarNo',RxQuery2TovarNo.AsInteger,[]) then
                  Begin
                   mdTovar.Edit;
                   mdTovarKol.AsCurrency:=mdTovarKol.AsCurrency+StrToCurr(KolEd.Text);
                   mdTovar.Post;
                  end
                  else
                  Begin
                   mdTovar.Append;
                   mdTovarKol.AsCurrency:=StrToCurr(KolEd.Text);
                   mdTovarCompanyName.AsString:=RxQuery1CompanyName.AsString;
                   mdTovarTovarNo.AsInteger:=RxQuery2TovarNo.AsInteger;
                   mdTovarTovarName.AsString:=RxQuery2NameTovar.AsString;
                   mdTovarPrice0.AsCurrency:=RxQuery2Price.AsCurrency;
                   mdTovarSel.AsBoolean:=False;
                   mdTovar.Post;
                  end;
                 end;
                 KolEd.Visible:=false;
                 DBGridEh2.SetFocus;
                end;
     VK_ESCAPE: Begin
                 KolEd.Visible:=false;
                 DBGridEh2.SetFocus;
                end; 
 end;

end;

procedure TfmEditPlanSale.DBGridEh2KeyPress(Sender: TObject;
  var Key: Char);
begin
 if key=#8 then
 Begin
  sstr.Caption:=copy(sstr.Caption,1,length(sstr.Caption)-1);
  key:=#0;
 end;
 sstr.caption:=sstr.caption+key;
 if not(DBGridEh2.DataSource.DataSet.Locate(DBGridEh2.Columns[1].FieldName,sStr.Caption,[loCaseInsensitive, loPartialKey]))
 then
 sstr.Caption:=copy(sstr.Caption,1,length(sstr.Caption)-1);
end;

procedure TfmEditPlanSale.Timer1Timer(Sender: TObject);
begin
Image1.Visible:=not(Image1.Visible);
end;

procedure TfmEditPlanSale.MBoxChange(Sender: TObject);
begin
Proverka;
end;

procedure TfmEditPlanSale.YEditChange(Sender: TObject);
begin
Proverka;
end;

procedure TfmEditPlanSale.DBGridEh2TitleClick(Column: TColumnEh);
var ord: string;
begin
 ord:=(DBGridEh2.DataSource.DataSet as TRxQuery).Fields[Column.Index].Name;
 ord:=copy(Ord,9,length(Ord));
 (DBGridEh2.DataSource.DataSet as TRxQuery).Close;
 (DBGridEh2.DataSource.DataSet as TRxQuery).MacroByName('_Order').AsString:=Ord;
 (DBGridEh2.DataSource.DataSet as TRxQuery).Open;
end;

procedure TfmEditPlanSale.mdTovarCalcFields(DataSet: TDataSet);
begin
 mdTovarSum.AsCurrency:=mdTovarKol.AsCurrency*mdTovarPrice0.AsCurrency;
end;

procedure TfmEditPlanSale.DBGridEh2Enter(Sender: TObject);
begin
 DBGridEh2.Col:=2; 
end;

procedure TfmEditPlanSale.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
 ((Sender as TDBGridEh).DataSource.DataSet as TRxMemoryData).SortOnFields(Column.FieldName);
end;

end.
