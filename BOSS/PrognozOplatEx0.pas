unit PrognozOplatEx0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, RxMemDS, Grids, DBGridEh, ComCtrls, ToolWin, ActnList,
  StdCtrls, Mask, ToolEdit, CheckLst, DBTables, Menus, frxClass, {frxDSet,}
  frxDBSet;

type
  TfmPrognozOplatEx = class(TForm)
    StatusBar1: TStatusBar;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    mdDolg: TRxMemoryData;
    dsDolg: TDataSource;
    ComboEdit1: TComboEdit;
    Label1: TLabel;
    ToolButton1: TToolButton;
    ToolBar2: TToolBar;
    ActionList1: TActionList;
    acRecount: TAction;
    spPrognozOplatEx: TStoredProc;
    ToolButton2: TToolButton;
    mdDolgOKPO: TStringField;
    mdDolgSummaDolg: TBCDField;
    mdDolgNamePost: TStringField;
    spPrognozOplatExPointNo: TSmallintField;
    spPrognozOplatExOKPO: TStringField;
    spPrognozOplatExNamePost: TStringField;
    spPrognozOplatExSummaDolg: TBCDField;
    spPrognozOplatExDayDelay: TSmallintField;
    spPrognozOplatExTovarKredit: TBCDField;
    mdDolgSummaKOplat: TBCDField;
    dsPrognozOplatEx: TDataSource;
    acInfo: TAction;
    spPrognozOplatExSummaKOplat: TBCDField;
    acActSverki: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    axExit: TAction;
    ToolButton3: TToolButton;
    spPrognozOplatExPointName: TStringField;
    acPrint: TAction;
    ToolButton4: TToolButton;
    N2: TMenuItem;
    mdDolgSummaOplat: TBCDField;
    frxDBDataset1: TfrxDBDataset;
    ProgressBar1: TProgressBar;
    acOnlyOplat: TAction;
    N3: TMenuItem;
    mdDolgTovarKreditIsNull: TBooleanField;
    acOnlyTovarKredit: TAction;
    N4: TMenuItem;
    N5: TMenuItem;
    spPrognozOplatExSummaOplat: TBCDField;
    acPrintDetail: TAction;
    mdPrintDetail: TRxMemoryData;
    mdPrintDetailPointName: TStringField;
    mdPrintDetailSummaDolg: TBCDField;
    mdPrintDetailSummaKOplat: TBCDField;
    mdPrintDetailSummaOplat: TBCDField;
    mdPrintDetailNamePost: TStringField;
    mdPrintDetailTovarKredit: TBCDField;
    mdPrintDetailDayDelay: TSmallintField;
    frxDBDataset2: TfrxDBDataset;
    dsPrintDetail: TDataSource;
    acPrintDetail1: TMenuItem;
    PopupMenu2: TPopupMenu;
    N6: TMenuItem;
    N7: TMenuItem;
    mdPrognozOplatEx: TRxMemoryData;
    mdPrognozOplatExPointNo: TSmallintField;
    mdPrognozOplatExOKPO: TStringField;
    mdPrognozOplatExNamePost: TStringField;
    mdPrognozOplatExSummaDolg: TBCDField;
    mdPrognozOplatExDayDelay: TSmallintField;
    mdPrognozOplatExTovarKredit: TBCDField;
    mdPrognozOplatExSummaKOplat: TBCDField;
    mdPrognozOplatExSummaOplat: TBCDField;
    mdPrognozOplatExPointName: TStringField;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    DBGridEh1: TDBGridEh;
    DBGridEh2: TDBGridEh;
    PopupMenu3: TPopupMenu;
    acOnlyTovarKreditDetail: TAction;
    N8: TMenuItem;
    clbPoints: TCheckListBox;
    spPrognozOplatExSummaOstTov: TBCDField;
    mdDolgSummaOstTov: TBCDField;
    mdPrognozOplatExSummaOstTov: TBCDField;
    mdPrintDetailSummaOstTov: TBCDField;
    spSummaDo: TStoredProc;
    spSummaDoSumma: TBCDField;
    frxReport1: TfrxReport;
    procedure acRecountExecute(Sender: TObject);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure clbPointsExit(Sender: TObject);
    procedure clbPointsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acInfoExecute(Sender: TObject);
    procedure acActSverkiExecute(Sender: TObject);
    procedure axExitExecute(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure acPrintExecute(Sender: TObject);
    procedure acOnlyOplatExecute(Sender: TObject);
    procedure mdDolgFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure acOnlyTovarKreditExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acPrintDetailExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure mdPrognozOplatExFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure PageControl1Change(Sender: TObject);
    procedure acOnlyTovarKreditDetailExecute(Sender: TObject);
    procedure DBGridEh2TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
  private
    { Private declarations }
    Points:string;
    DatePlat:TDate;
    SearchString:string;
    Filials:string;
  public
    { Public declarations }
  end;

var
  fmPrognozOplatEx: TfmPrognozOplatEx;
  procedure PrognozOplatEx;
implementation

uses InfoPrognozEx0, Otchets0, Data0,UActSverki0;

{$R *.DFM}

procedure PrognozOplatEx;
var
 i:integer;
begin
 fmPrognozOplatEx:=TfmPrognozOplatEx.Create(Application);
 try
 with fmPrognozOplatEx do
  begin
   DatePlat:=Date();
   dmDataModule.quPoints.Open;
   dmDataModule.quPoints.First;
   clbPoints.Items.Clear;
   while not dmDataModule.quPoints.Eof do
    begin
     i:=clbPoints.Items.AddObject(dmDataModule.quPointsPointName.AsString,TObject(dmDataModule.quPointsPointNo.AsInteger));
     clbPoints.Checked[i]:=True;
     dmDataModule.quPoints.Next;
    end;
   dmDataModule.quPoints.Close;
   ComboEdit1.Text:='';
   clbPointsExit(nil);
   fmPrognozOplatEx.ShowModal;
  end;
 finally
 fmPrognozOplatEx.Free;
 end;
end;

procedure TfmPrognozOplatEx.acRecountExecute(Sender: TObject);
var
 PrevOKPO:string;
 SummaKOplat:Currency;
 i:integer;
begin
 if clbPoints.Visible then
  clbPointsExit(nil);
 if mdDolg.Active then
  begin
   if Application.MessageBox('Пересчитать?',PChar(fmPrognozOplatEx.Caption),MB_YESNO)<>ID_YES then
    exit;
  end;
 fmPrognozOplatEx.Refresh; 

 Filials:=ComboEdit1.Text;

 spPrognozOplatEx.Close;
 spPrognozOplatEx.Filtered:=False;
 spPrognozOplatEx.ParamByName('@DateBegin').AsDate:=Date();
 spPrognozOplatEx.ParamByName('@DateEnd').AsDate:=Date();
 spPrognozOplatEx.ParamByName('@Points').AsString:=Points;
 spPrognozOplatEx.Open;
 mdDolg.DisableControls;
 mdDolg.Filtered:=False;
 mdDolg.Close;
 mdDolg.Open;

 mdPrognozOplatEx.DisableControls;
 mdPrognozOplatEx.Close;
 mdPrognozOplatEx.Open;

 PrevOKPO:='@#';
 ProgressBar1.Position:=0;
 ProgressBar1.Visible:=True;
 ProgressBar1.Max:=spPrognozOplatEx.RecordCount;
 i:=0;
 while not spPrognozOplatEx.Eof do
  begin
   ProgressBar1.Position:=i;
   if spPrognozOplatExOKPO.AsString<>PrevOKPO then
    begin
     mdDolg.Append;
     PrevOKPO:=spPrognozOplatExOKPO.AsString;
     mdDolgTovarKreditIsNull.AsBoolean:=True;
    end
   else
    begin
     mdDolg.Edit;
    end;

  { if spPrognozOplatExOKPO.AsString='13491057' then
    begin
     ShowMessage('*');
    end;}
   mdDolgOKPO.AsString:=spPrognozOplatExOKPO.AsString;
   mdDolgNamePost.AsString:=spPrognozOplatExNamePost.AsString;
   mdDolgSummaDolg.AsCurrency:=mdDolgSummaDolg.AsCurrency+spPrognozOplatExSummaDolg.AsCurrency;
   mdDolgSummaOstTov.AsCurrency:=mdDolgSummaOstTov.AsCurrency+spPrognozOplatExSummaOstTov.AsCurrency;
   spSummaDo.ParamByName('@OKPO').AsString:=spPrognozOplatExOKPO.AsString;
   spSummaDo.ParamByName('@PointNo').AsInteger:=spPrognozOplatExPointNo.AsInteger;
   spSummaDo.ParamByName('@DateToPlat').AsDate:=DatePlat-spPrognozOplatExDayDelay.AsInteger;
   spSummaDo.Open;
   if not spPrognozOplatExTovarKredit.IsNull then
     mdDolgTovarKreditIsNull.AsBoolean:=False;

   {Схема Ник Ника
    if (spPrognozOplatExDayDelay.AsInteger<>0) and
      (spPrognozOplatExTovarKredit.AsCurrency<>0)then
    begin
     if quSummaDoSumma.AsCurrency>spPrognozOplatExTovarKredit.AsCurrency then
      SummaKOplat:=spPrognozOplatExSummaDolg.AsCurrency-spPrognozOplatExTovarKredit.AsCurrency
     else
      SummaKOplat:=spPrognozOplatExSummaDolg.AsCurrency-quSummaDoSumma.AsCurrency;
    end
   else
    begin
     if spPrognozOplatExDayDelay.AsInteger<>0 then
      begin
       SummaKOplat:=spPrognozOplatExSummaDolg.AsCurrency-quSummaDoSumma.AsCurrency;
      end
     else
      begin
       SummaKOplat:=spPrognozOplatExSummaDolg.AsCurrency-spPrognozOplatExTovarKredit.AsCurrency;
      end;
    end;
   }
   //Схема Рудася
   SummaKOplat:=spPrognozOplatExSummaDolg.AsCurrency-spPrognozOplatExTovarKredit.AsCurrency-spSummaDoSumma.AsCurrency;

   //!!!!!!!!!!!!!!!!!!!!!! Хлеб-Соль
   if SummaKOplat<0 then
    SummaKOplat:=0;

   mdDolgSummaKOplat.AsCurrency:=mdDolgSummaKOplat.AsCurrency+SummaKOplat;
   spSummaDo.Close;

   mdDolg.Post;

   mdPrognozOplatEx.Append;
   mdPrognozOplatExSummaKOplat.AsCurrency:=SummaKOplat;
   mdPrognozOplatExPointNo.AsInteger:=spPrognozOplatExPointNo.AsInteger;
   mdPrognozOplatExOKPO.AsString:=spPrognozOplatExOKPO.AsString;
   mdPrognozOplatExNamePost.AsString:=spPrognozOplatExNamePost.AsString;
   mdPrognozOplatExSummaDolg.AsCurrency:=spPrognozOplatExSummaDolg.AsCurrency;
   mdPrognozOplatExDayDelay.AsInteger:=spPrognozOplatExDayDelay.AsInteger;
   mdPrognozOplatExTovarKredit.AsString:=spPrognozOplatExTovarKredit.AsString;
   mdPrognozOplatExSummaKOplat.AsCurrency:=SummaKOplat;
   mdPrognozOplatExSummaOplat.AsCurrency:=spPrognozOplatExSummaOplat.AsCurrency;
   mdPrognozOplatExPointName.AsString:=spPrognozOplatExPointName.AsString;
   mdPrognozOplatExSummaOstTov.AsCurrency:=spPrognozOplatExSummaOstTov.AsCurrency;
   mdPrognozOplatEx.Post;

   spPrognozOplatEx.Next;
   Inc(i);
  end;
 spPrognozOplatEx.Close;
 mdPrognozOplatEx.SortOnFields('NamePost;PointNo');
 mdDolg.SortOnFields('NamePost');
 mdDolg.First;
 mdDolg.Filtered:=True;
 acOnlyTovarKredit.Checked:=False;
 acOnlyTovarKredit.Execute;
 acOnlyTovarKreditDetail.Checked:=False;
 acOnlyTovarKreditDetail.Execute;
 mdDolg.EnableControls;
 mdPrognozOplatEx.EnableControls;
 ProgressBar1.Visible:=False;
 ProgressBar1.Position:=0;
end;

procedure TfmPrognozOplatEx.ComboEdit1ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbPoints.Width:=ComboEdit1.Width;
 clbPoints.Height:=225;
 P.x:=0;
 P.y:=ComboEdit1.Height;
 clbPoints.Left:=fmPrognozOplatEx.ScreenToClient(ComboEdit1.ClientToScreen(P)).x;
 clbPoints.Top:=fmPrognozOplatEx.ScreenToClient(ComboEdit1.ClientToScreen(P)).y;
 clbPoints.Ctl3D:=False;
 clbPoints.Show;
 clbPoints.SetFocus;
end;

procedure TfmPrognozOplatEx.clbPointsExit(Sender: TObject);
var
 i:integer;
begin
 clbPoints.Visible:=False;
 Points:='';
 ComboEdit1.Text:='';
 for i:=0 to clbPoints.Items.Count-1 do
  begin
   if clbPoints.Checked[i] then
    begin
     Points:=Points+IntToStr(Integer(clbPoints.Items.Objects[i]))+',';
     ComboEdit1.Text:=ComboEdit1.Text+clbPoints.Items[i]+',';
    end
  end;
 if Length(Points)>0 then
  begin
   Points:='('+Points;
   Points[Length(Points)]:=')';
  end;
end;

procedure TfmPrognozOplatEx.clbPointsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbPoints.Items.Count-1 do
                clbPoints.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbPoints.Items.Count-1 do
                clbPoints.Checked[i]:=True;
              end;
  VK_RETURN:fmPrognozOplatEx.SelectNext(clbPoints,True,True); //потеря фокуса
 end;
end;

procedure TfmPrognozOplatEx.acInfoExecute(Sender: TObject);
begin
 InfoPrognozEx;
end;

procedure TfmPrognozOplatEx.acActSverkiExecute(Sender: TObject);
begin
 ActSverkiNew(mdDolgOKPO.AsString,mdDolgNamePost.AsString);
end;

procedure TfmPrognozOplatEx.axExitExecute(Sender: TObject);
begin
 fmPrognozOplatEx.Close;
end;

procedure TfmPrognozOplatEx.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
  VK_RETURN:begin
             SearchString:='';
             acInfo.Execute;
            end;
 end;
end;

procedure TfmPrognozOplatEx.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if (Key in Data0.SearchSet) and
    (DBGridEh1.Columns[DBGridEh1.Col-1].ReadOnly) then
  begin
   SearchString:=SearchString+Key;
   if not mdDolg.Locate('NamePost',SearchString,[loCaseInsensitive, loPartialKey]) then
    SearchString:=Copy(SearchString,Length(SearchString)-1,1);
  end;
end;

procedure TfmPrognozOplatEx.acPrintExecute(Sender: TObject);
begin
 if PageControl1.ActivePage=TabSheet2 then
  PageControl1Change(nil);
 mdDolg.DisableControls;
 try
 frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'PrognozOplat0.fr3');
 frxReport1.ShowReport;
 finally
 mdDolg.EnableControls;
 end;
end;

procedure TfmPrognozOplatEx.acOnlyOplatExecute(Sender: TObject);
begin
 acOnlyOplat.Checked:=not acOnlyOplat.Checked;
 mdDolg.First;
end;

procedure TfmPrognozOplatEx.acOnlyTovarKreditExecute(Sender: TObject);
begin
 acOnlyTovarKredit.Checked:=not acOnlyTovarKredit.Checked;
 mdDolg.First;
end;

procedure TfmPrognozOplatEx.mdDolgFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=(mdDolgSummaDolg.AsCurrency>0);

 if acOnlyOplat.Checked then
  Accept:=Accept and (mdDolgSummaOplat.AsCurrency<>0);

 if acOnlyTovarKredit.Checked then
  Accept:=Accept and (not mdDolgTovarKreditIsNull.AsBoolean);

end;


procedure TfmPrognozOplatEx.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='FirmName' then
  begin
   dmDataModule.quGetPost.ParamByName('OKPO').AsString:=dmDataModule.FirmOKPO;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='RepTitle' then
  begin
   ParValue:='Прогноз оплат на '+DateToStr(DatePlat);
  end;

 if ParName='Filials' then
  ParValue:=Filials;
end;

procedure TfmPrognozOplatEx.acPrintDetailExecute(Sender: TObject);
begin
 mdPrintDetail.Close;
 mdPrintDetail.Open;
 mdPrognozOplatEx.DisableControls;
 mdPrognozOplatEx.Filtered:=False;
 mdPrognozOplatEx.First;

 while not mdPrognozOplatEx.Eof do
  begin
   if mdPrognozOplatExSummaOplat.AsCurrency<>0 then
    begin
     mdPrintDetail.Append;
     mdPrintDetailDayDelay.AsInteger:=mdPrognozOplatExDayDelay.AsInteger;
     mdPrintDetailNamePost.AsString:=mdPrognozOplatExNamePost.AsString;
     mdPrintDetailPointName.AsString:=mdPrognozOplatExPointName.AsString;
     mdPrintDetailSummaDolg.AsCurrency:=mdPrognozOplatExSummaDolg.AsCurrency;
     mdPrintDetailSummaKOplat.AsCurrency:=mdPrognozOplatExSummaKOplat.AsCurrency;
     mdPrintDetailSummaOplat.AsCurrency:=mdPrognozOplatExSummaOplat.AsCurrency;
     mdPrintDetailTovarKredit.AsCurrency:=mdPrognozOplatExTovarKredit.AsCurrency;
     mdPrintDetailSummaOstTov.AsCurrency:=mdPrognozOplatExSummaOstTov.AsCurrency;
     mdPrintDetail.Post;
    end;
   mdPrognozOplatEx.Next;
  end;
 mdPrintDetail.SortOnFields('PointName;NamePost');
 frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+ 'PrognozOplatDetail0.fr3');
 frxReport1.ShowReport;
 mdPrognozOplatEx.Filtered:=True;
 mdPrognozOplatEx.EnableControls;
end;

procedure TfmPrognozOplatEx.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acPrint.Enabled:=mdDolg.Active;
 acPrintDetail.Enabled:=mdDolg.Active;
 acInfo.Enabled:=mdDolg.Active and (not mdDolg.IsEmpty);
end;

procedure TfmPrognozOplatEx.mdPrognozOplatExFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 if PageControl1.ActivePage=TabSheet1 then
  Accept:=mdDolgOKPO.AsString=mdPrognozOplatExOKPO.AsString
 else
  if acOnlyTovarKreditDetail.Checked then
    Accept:=Accept and (not mdPrognozOplatExTovarKredit.IsNull);
end;

procedure TfmPrognozOplatEx.PageControl1Change(Sender: TObject);
begin
 if not mdDolg.Active then exit;

 mdPrognozOplatEx.Filtered:=False;
 if PageControl1.ActivePage=TabSheet1 then
  begin
   mdDolg.DisableControls;
   mdDolg.Filtered:=False;
   mdDolg.First;
   while not mdDolg.Eof do
    begin
     if mdDolgSummaOplat.AsCurrency<>0 then
      begin
       mdDolg.Edit;
       mdDolgSummaOplat.AsCurrency:=0;
       mdDolg.Post;
      end;
     mdDolg.Next;
    end;
   mdPrognozOplatEx.DisableControls;
   mdPrognozOplatEx.First;
   while not mdPrognozOplatEx.Eof do
    begin
     if mdPrognozOplatExSummaOplat.AsCurrency<>0 then
      begin
       if mdDolg.Locate('OKPO',mdPrognozOplatExOKPO.AsString,[]) then
        begin
         mdDolg.Edit;
         mdDolgSummaOplat.AsCurrency:=mdDolgSummaOplat.AsCurrency+mdPrognozOplatExSummaOplat.AsCurrency;
         mdDolg.Post;
        end;
      end;
     mdPrognozOplatEx.Next;
    end;
  end;
 mdDolg.Filtered:=True;
 mdDolg.First;
 mdDolg.EnableControls;
 mdPrognozOplatEx.EnableControls;
 mdPrognozOplatEx.Filtered:=True;
 mdPrognozOplatEx.First;
end;

procedure TfmPrognozOplatEx.acOnlyTovarKreditDetailExecute(
  Sender: TObject);
begin
 acOnlyTovarKreditDetail.Checked:=not acOnlyTovarKreditDetail.Checked;
 mdPrognozOplatEx.First;
end;

procedure TfmPrognozOplatEx.DBGridEh2TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
var
 OKPO:string;
begin
 OKPO:=mdPrognozOplatExOKPO.AsString;
 case ACol of
  0:mdPrognozOplatEx.SortOnFields('NamePost');
  1:mdPrognozOplatEx.SortOnFields('PointName;NamePost');
 end;
 mdPrognozOplatEx.Locate('OKPO',OKPO,[]);
end;

end.
