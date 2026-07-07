unit PrognozOplatPeriod0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ToolEdit, ComCtrls, ActnList, ToolWin, Grids, DBGrids,
  RXDBCtrl, Db, RxMemDS, DBTables, DBGridEh, Menus, CheckLst, frxClass,
  frxDBSet, frxDesgn, DBSumLst, frxExportXLS, Variants, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCustomData,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxStyles, cxButtons, cxContainer,
  cxEdit, cxCheckBox, cxGraphics, cxFilter, cxData, cxDBData,
  cxLookAndFeelPainters, cxDataStorage;

type
  TfmPrognozOplatPeriod = class(TForm)
    mdPrognoz: TRxMemoryData;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    StatusBar1: TStatusBar;
    acCount: TAction;
    ToolButton1: TToolButton;
    deDateBegin: TDateEdit;
    deDateEnd: TDateEdit;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    dsPrognoz: TDataSource;
    spPrognozOplatEx: TStoredProc;
    spPrognozOplatExPointNo: TSmallintField;
    spPrognozOplatExOKPO: TStringField;
    spPrognozOplatExNamePost: TStringField;
    spPrognozOplatExSummaDolg: TBCDField;
    spPrognozOplatExDayDelay: TSmallintField;
    spPrognozOplatExTovarKredit: TBCDField;
    spPrognozOplatExSummaKOplat: TBCDField;
    spPrognozOplatExSummaOplat: TBCDField;
    spPrognozOplatExSummaOstTov: TBCDField;
    acExit: TAction;
    ToolButton4: TToolButton;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    RxDBGrid1: TDBGridEh;
    mdPrognozGroup: TRxMemoryData;
    dsPrognozGroup: TDataSource;
    RxDBGrid2: TDBGridEh;
    acOnlyTovarKredit: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    ComboEdit1: TComboEdit;
    ToolButton5: TToolButton;
    clbPoints: TCheckListBox;
    spPrognozOplatExPointName: TStringField;
    acOnlyTovarKreditDetail: TAction;
    PopupMenu2: TPopupMenu;
    N2: TMenuItem;
    acPrintGroup: TAction;
    frxDBDataset1: TfrxDBDataset;
    frxUserDataset1: TfrxUserDataset;
    ToolButton6: TToolButton;
    mdPrognozGroupSum: TCurrencyField;
    ProgressBar1: TProgressBar;
    acInfo: TAction;
    frxDBDataset2: TfrxDBDataset;
    frxXLSExport1: TfrxXLSExport;
    PopupMenu3: TPopupMenu;
    acPrintDetails: TAction;
    acPrintExport: TAction;
    acPrintGroup1: TMenuItem;
    acPrintDetails1: TMenuItem;
    acPrintExport1: TMenuItem;
    ToolButton7: TToolButton;
    acExportToExcel: TAction;
    DSPostupOplat: TDataSource;
    spPrognozPlatP: TStoredProc;
    TabSheet3: TTabSheet;
    DBGrid1: TDBGrid;
    mdPrognozPlat: TRxMemoryData;
    ToolButton8: TToolButton;
    acExporttoExcelExt: TAction;
    TabSheet4: TTabSheet;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGridPopupMenu1: TcxGridPopupMenu;
    PopupMenu4: TPopupMenu;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    cxButton1: TcxButton;
    spSummaDo: TStoredProc;
    spSummaDoSumma: TBCDField;
    spNaklPOnDay: TStoredProc;
    spNaklPOnDayDateToPlat: TDateTimeField;
    spNaklPOnDaySumma: TBCDField;
    mdPrognozGroupByPoint: TRxMemoryData;
    TabSheet5: TTabSheet;
    DataSource1: TDataSource;
    acExportExcelGroupByPoint: TAction;
    ToolButton9: TToolButton;
    DBGrid2: TDBGrid;
    acPrintPlanPlat: TAction;
    N6: TMenuItem;
    frxReport1: TfrxReport;
    acPrintPlanPlatDetail: TAction;
    N7: TMenuItem;
    N8: TMenuItem;
    procedure acCountExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acOnlyTovarKreditExecute(Sender: TObject);
    procedure mdPrognozGroupFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure RxDBGrid2GetBtnParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; var SortMarker: TSortMarkerEh;
      IsDown: Boolean);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure clbPointsExit(Sender: TObject);
    procedure clbPointsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1GetBtnParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; var SortMarker: TSortMarkerEh;
      IsDown: Boolean);
    procedure mdPrognozFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure acOnlyTovarKreditDetailExecute(Sender: TObject);
    procedure acPrintGroupExecute(Sender: TObject);
    procedure frxUserDataset1CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxUserDataset1First(Sender: TObject);
    procedure frxUserDataset1Next(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acInfoExecute(Sender: TObject);
    procedure acPrintDetailsExecute(Sender: TObject);
    procedure acPrintExportExecute(Sender: TObject);
    procedure ToolButton7Click(Sender: TObject);
    procedure acExporttoExcelExtExecute(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acExportExcelGroupByPointExecute(Sender: TObject);
    procedure acPrintPlanPlatExecute(Sender: TObject);
    procedure acPrintPlanPlatDetailExecute(Sender: TObject);
  private
    { Private declarations }
    Points:string;
    pColn:integer;
    sum,SummItogo,summaKOplat,SummaDolg,
    pointKred,pointDolg,PointKOplat,DPI,
    qq1,qq2,pRes:Currency;
    DayPointItogo, dayresult: array of Currency;

  public
    { Public declarations }
  end;

var
  fmPrognozOplatPeriod: TfmPrognozOplatPeriod;
  AA:string;
  procedure PrognozOplatPeriod;
const FColumn:Smallint=9;

implementation

uses Data0, InfoUnit, DBGridExportToExcel, PrognozOplatPeriodPrint0;

{$R *.DFM}
procedure PrognozOplatPeriod;
var
 Year,Month,Day:word;
 i:integer;
begin
 fmPrognozOplatPeriod:=TfmPrognozOplatPeriod.Create(Application);
 try
 with fmPrognozOplatPeriod do
  begin
   TabSheet5.TabVisible:=False;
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


   deDateBegin.Date:=Date()+1;
   DecodeDate(Date(),Year,Month,Day);
   if Month=12 then
    deDateEnd.Date:=EncodeDate(Year+1,1,1)-1
   else
    deDateEnd.Date:=EncodeDate(Year,Month+1,1)-1;
   fmPrognozOplatPeriod.ShowModal;
  end;
 finally
 fmPrognozOplatPeriod.Free;
 end;
end;


procedure TfmPrognozOplatPeriod.acCountExecute(Sender: TObject);
var
  I:Integer;
  d : TDateTime;
  j,k:integer;
 lFieldName:string;
 Summa:currency;
 CurrDate:TDate;
begin
 if deDateBegin.Date > deDateEnd.Date then
 Begin
  ShowMessage('Неверно указан временной интервал!');
  exit;
 end;

 if clbPoints.Visible then
  clbPointsExit(nil);

 mdPrognozGroup.DisableControls;
 mdPrognoz.DisableControls;
 mdPrognozPlat.DisableControls;

 mdPrognoz.Close;
 mdPrognozGroup.Close;
 mdPrognozPlat.Close;

 mdPrognoz.FieldDefs.Clear;
 mdPrognozGroup.FieldDefs.Clear;
 mdPrognozPlat.FieldDefs.Clear;
// Application.ProcessMessages;
 j:=0;
 mdPrognoz.FieldDefs.Add('PointNo',ftSmallint);
 mdPrognozPlat.FieldDefs.Add('PointNo',ftSmallint);
 Inc(j);
 mdPrognoz.FieldDefs.Add('PointName',ftString,20);
 mdPrognozPlat.FieldDefs.Add('PointName',ftString,20);
 mdPrognozPlat.FieldDefs.Add('VidPlat',ftString,10);
 Inc(j);
 mdPrognoz.FieldDefs.Add('NamePost',ftString,50);
 Inc(j);
 mdPrognoz.FieldDefs.Add('OKPO',ftString,10);
 Inc(j);
 mdPrognoz.FieldDefs.Add('SummaDolg',ftBCD,2);
 Inc(j);
 mdPrognoz.FieldDefs.Add('SummaKOplat',ftBCD,2);
 Inc(j);
 mdPrognoz.FieldDefs.Add('DayDelay',ftSmallInt);
 Inc(j);
 mdPrognoz.FieldDefs.Add('TovarKredit',ftBCD,2);
 Inc(j);
 mdPrognoz.FieldDefs.Add('OstTovarKredit',ftBCD,2);
 Inc(j);

 k:=j-3;
 for i:=Trunc(deDateBegin.Date) to Trunc(deDateEnd.Date) do
  begin
   lFieldName:='S'+IntToStr(i);
   mdPrognoz.FieldDefs.Add(lFieldName,ftBCD,2);
   mdPrognoz.FieldDefs[j].Precision:=8;
   mdPrognoz.FieldDefs[j].DisplayName:=DateToStr(i);
   mdPrognozGroup.FieldDefs.Add(lFieldName,ftBCD,10);
   mdPrognozPlat.FieldDefs.Add(lFieldName,ftBCD);
   mdPrognozPlat.FieldDefs[j-k].Precision:=8;
   mdPrognozPlat.FieldDefs[j-k].DisplayName:=DateToStr(i);
   Inc(j);
  end;

 mdPrognozGroup.CopyStructure(mdPrognoz);
 mdPrognoz.Open;

 mdPrognozPlat.open;
 mdPrognoz.Filtered:=False;
 mdPrognozGroup.Filtered:=False;
 spPrognozOplatEx.ParamByName('@Points').AsString:=Points;
 spPrognozOplatEx.ParamByName('@DateBegin').AsDate:=Date();
 spPrognozOplatEx.ParamByName('@DateEnd').AsDate:=Date();
 spPrognozOplatEx.Open;
 ProgressBar1.Max:=spPrognozOplatEx.RecordCount;
 ProgressBar1.Position:=0;
 try
 while not spPrognozOplatEx.Eof do
  begin
   mdPrognoz.Append;
   mdPrognoz.FieldByName('NamePost').AsString:=spPrognozOplatExNamePost.AsString;
   mdPrognoz.FieldByName('SummaDolg').AsCurrency:=spPrognozOplatExSummaDolg.AsCurrency;
   mdPrognoz.FieldByName('OKPO').AsString:=spPrognozOplatExOKPO.AsString;
   mdPrognoz.FieldByName('DayDelay').AsInteger:=spPrognozOplatExDayDelay.AsInteger;
   mdPrognoz.FieldByName('PointNo').AsInteger:=spPrognozOplatExPointNo.AsInteger;
   mdPrognoz.FieldByName('PointName').AsString:=spPrognozOplatExPointName.AsString;
   if not spPrognozOplatExTovarKredit.IsNull then
    mdPrognoz.FieldByName('TovarKredit').AsCurrency:=spPrognozOplatExTovarKredit.AsCurrency;
   //mdPrognoz.FieldByName('OstTovarKredit').AsCurrency:=spPrognozOplatExTovarKredit.AsCurrency;

   spSummaDo.ParamByName('@PointNo').AsInteger:=spPrognozOplatExPointNo.AsInteger;
   spSummaDo.ParamByName('@OKPO').AsString:=spPrognozOplatExOKPO.AsString;
   spSummaDo.ParamByName('@DateToPlat').AsDate:=Date()-spPrognozOplatExDayDelay.AsInteger;
   spSummaDo.Open;
   mdPrognoz.FieldByName('SummaKOplat').AsCurrency:=spPrognozOplatExSummaDolg.AsCurrency-spPrognozOplatExTovarKredit.AsCurrency-spSummaDoSumma.AsCurrency;
   if mdPrognoz.FieldByName('SummaKOplat').AsCurrency<0 then
    begin
     if mdPrognoz.FieldByName('TovarKredit').AsCurrency<(-mdPrognoz.FieldByName('SummaKOplat').AsCurrency) then
      begin
       mdPrognoz.FieldByName('OstTovarKredit').AsCurrency:=mdPrognoz.FieldByName('TovarKredit').AsCurrency;
      end
     else
      begin
       mdPrognoz.FieldByName('OstTovarKredit').AsCurrency:=-mdPrognoz.FieldByName('SummaKOplat').AsCurrency;
      end;
     mdPrognoz.FieldByName('SummaKOplat').AsCurrency:=0;
    end;
   spSummaDo.Close;

   spNaklPOnDay.Close;
   spNaklPOnDay.ParamByName('@PointNo').AsInteger:=mdPrognoz.FieldByName('PointNo').AsInteger;
   spNaklPOnDay.ParamByName('@OKPO').AsString:=mdPrognoz.FieldByName('OKPO').AsString;
   spNaklPOnDay.ParamByName('@DayDelay').AsInteger:=mdPrognoz.FieldByName('DayDelay').AsInteger;
   spNaklPOnDay.ParamByName('@DateBegin').AsDate:=deDateBegin.Date;
   spNaklPOnDay.Open;

   {if '33206076'=mdPrognoz.FieldByName('OKPO').AsString then
    begin
     ShowMessage(IntToStr(spNaklPOnDay.RecordCount));
    end;}
   for i:=k to mdPrognoz.FieldCount-1 do
    begin
     if Pos('.',mdPrognoz.Fields[i].FieldName)>0 then
      begin
       TFloatField(mdPrognoz.Fields[i]).DisplayFormat:='#,##0.00';
       CurrDate:=StrToDate(mdPrognoz.Fields[i].FieldName);
       spNaklPOnDay.First;
       Summa:=0;
       while not spNaklPOnDay.Eof do
        begin
         if spNaklPOnDayDateToPlat.AsDateTime=CurrDate then
          begin
           Summa:=spNaklPOnDaySumma.AsCurrency;
           break;
          end;
         spNaklPOnDay.Next;
        end;
       {if quNaklOnDay.Locate('DateToPlat',CurrDate,[]) then
        Summa:=quNaklOnDaySumma.AsCurrency
       else
        Summa:=0;}
       if mdPrognoz.FieldByName('OstTovarKredit').AsCurrency>Summa then
        begin
         mdPrognoz.FieldByName('OstTovarKredit').AsCurrency:=mdPrognoz.FieldByName('OstTovarKredit').AsCurrency-Summa;
         Summa:=0;
        end
       else
        begin
         Summa:=Summa-mdPrognoz.FieldByName('OstTovarKredit').AsCurrency;
         mdPrognoz.FieldByName('OstTovarKredit').AsCurrency:=0;
        end;
       mdPrognoz.Fields[i].AsCurrency:=Summa;
      end;
    end;
   mdPrognoz.Post;
   spNaklPOnDay.Close;
   ProgressBar1.Position:=ProgressBar1.Position+1;
   Application.ProcessMessages;
   spPrognozOplatEx.Next;
  end;

 //Сворачивание
 mdPrognozGroup.Open;
 ProgressBar1.Position:=0;
 ProgressBar1.Max:=mdPrognoz.RecordCount;
 mdPrognoz.First;
 while not mdPrognoz.Eof do
  begin
   if mdPrognoz.FieldByName('OKPO').AsString=mdPrognozGroup.FieldByName('OKPO').AsString then
    mdPrognozGroup.Edit
   else
    mdPrognozGroup.Append;
   for i:=0 to mdPrognoz.FieldCount-1 do
    begin
     if (Pos('.',mdPrognoz.Fields[i].FieldName)>0)  or
        (mdPrognoz.Fields[i].FieldName='SummaKOplat') or
        (mdPrognoz.Fields[i].FieldName='SummaDolg')
      then
      begin
       TFloatField(mdPrognozGroup.Fields[i]).DisplayFormat:='#,##0.00';
       mdPrognozGroup.Fields[i].AsCurrency:=mdPrognozGroup.Fields[i].AsCurrency+mdPrognoz.Fields[i].AsCurrency;
      end
     else
      if mdPrognoz.Fields[i].FieldName='TovarKredit' then
       begin
        if not mdPrognoz.Fields[i].IsNull then
         mdPrognozGroup.Fields[i].Value:=mdPrognoz.Fields[i].Value;
       end
      else
       begin
        mdPrognozGroup.Fields[i].Value:=mdPrognoz.Fields[i].Value;
       end;
    end;
   mdPrognozGroup.Post;

   ProgressBar1.Position:=ProgressBar1.Position+1;
   Application.ProcessMessages;
   mdPrognoz.Next;
  end;

  spPrognozPlatP.Close;
  spPrognozPlatP.ParamByName('@Points').AsString:=Points;
  spPrognozPlatP.ParamByName('@DateBegin').AsDateTime:=deDateBegin.Date;
  spPrognozPlatP.ParamByName('@DateEnd').AsDateTime:=deDateEnd.Date;
  spPrognozPlatP.Open;

  spPrognozOplatEx.First;
  while not(spPrognozOplatEx.Eof)
  do
  begin
   if not(mdPrognozPlat.Locate('PointNo',spPrognozOplatExPointNo.AsInteger,[])) then
   Begin
    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=spPrognozOplatExPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=spPrognozOplatExPointName.AsString;
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По кассе';
    for I := 3 to mdPrognozPlat.FieldCount - 1
    do    // Iterate
    begin
     spPrognozPlatP.Filter:='(PointNo='+spPrognozOplatExPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spPrognozPlatP.fieldByName('summa1').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end;    // for
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=spPrognozOplatExPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=spPrognozOplatExPointName.AsString;
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По БАНКУ';
    for I := 3 to mdPrognozPlat.FieldCount - 1
    do    // Iterate
    begin
     spPrognozPlatP.Filter:='(PointNo='+spPrognozOplatExPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spPrognozPlatP.fieldByName('summa2').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end;    // for
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=spPrognozOplatExPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=spPrognozOplatExPointName.AsString;
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По КАССЕ';
    for I := 3 to mdPrognozPlat.FieldCount - 1
    do    // Iterate
    begin
     spPrognozPlatP.Filter:='(PointNo='+spPrognozOplatExPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spPrognozPlatP.fieldByName('summa3').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end;    // for
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=spPrognozOplatExPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=spPrognozOplatExPointName.AsString;
    mdPrognozPlat.FieldByName('VidPlat').AsString:='Всего:';
    for I := 3 to mdPrognozPlat.FieldCount - 1
    do    // Iterate
    begin
     spPrognozPlatP.Filter:='(PointNo='+spPrognozOplatExPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spPrognozPlatP.fieldByName('summa1').AsCurrency+spPrognozPlatP.fieldByName('summa2').AsCurrency+spPrognozPlatP.fieldByName('summa3').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end;    // for
    mdPrognozPlat.Post;

   end;
    spPrognozOplatEx.next;
  end;    // while
  finally
  mdPrognozGroup.EnableControls;
  mdPrognoz.EnableControls;
  ProgressBar1.Position:=0;
 end;
 //
 mdPrognoz.SortOnFields('NamePost;PointNo');
 mdPrognozGroup.SortOnFields('NamePost');
 spPrognozOplatEx.Close;

 //нстройка вида
 RxDBGrid2.FrozenCols:=1;
 RxDBGrid1.FrozenCols:=5;
 mdPrognozGroup.FieldByName('PointNo').Visible:=False;
 mdPrognozGroup.FieldByName('PointName').Visible:=False;
 mdPrognozGroup.FieldByName('DayDelay').Visible:=False;
 mdPrognozGroup.FieldByName('TovarKredit').Visible:=False;
 mdPrognozGroup.FieldByName('OstTovarKredit').Visible:=False;
 mdPrognozGroup.FieldByName('SummaDolg').DisplayLabel:='Сумма долга';
 mdPrognozGroup.FieldByName('SummaKOplat').DisplayLabel:='Сумма к оплате';
 mdPrognozGroup.FieldByName('NamePost').DisplayLabel:='Партнер';
 mdPrognozGroup.FieldByName('OKPO').DisplayLabel:='ОКПО';
 TFloatField(mdPrognozGroup.FieldByName('SummaDolg')).DisplayFormat:='#,##0.00';
 TFloatField(mdPrognozGroup.FieldByName('SummaKOplat')).DisplayFormat:='#,##0.00';

 mdPrognoz.FieldByName('PointNo').Visible:=False;
 mdPrognoz.FieldByName('PointName').DisplayLabel:='Филиал';
 mdPrognoz.FieldByName('DayDelay').DisplayLabel:='Отсрочка';
 mdPrognoz.FieldByName('TovarKredit').DisplayLabel:='Тов. кредит';
 mdPrognoz.FieldByName('OstTovarKredit').Visible:=False;
 mdPrognoz.FieldByName('SummaDolg').DisplayLabel:='Сумма долга';
 mdPrognoz.FieldByName('SummaKOplat').DisplayLabel:='Сумма к оплате';
 mdPrognoz.FieldByName('NamePost').DisplayLabel:='Партнер';
 mdPrognoz.FieldByName('NamePost').DisplayWidth:=35;
 mdPrognoz.FieldByName('OKPO').DisplayLabel:='ОКПО';

 ProgressBar1.Position:=0;
 mdPrognoz.DisableControls;
 Application.ProcessMessages;
 cxGrid1DBTableView1.ClearItems;
 cxGrid1DBTableView1.CreateColumn;
 cxGrid1DBTableView1.Columns[0].DataBinding.FieldName:='PointName';
 cxGrid1DBTableView1.CreateColumn;
 cxGrid1DBTableView1.Columns[1].DataBinding.FieldName:='NamePost';
 cxGrid1DBTableView1.CreateColumn;
 cxGrid1DBTableView1.Columns[2].DataBinding.FieldName:='OKPO';
 cxGrid1DBTableView1.CreateColumn;
 cxGrid1DBTableView1.Columns[3].DataBinding.FieldName:='DayDelay';
 cxGrid1DBTableView1.CreateColumn;
 cxGrid1DBTableView1.Columns[4].DataBinding.FieldName:='TovarKredit';
 cxGrid1DBTableView1.CreateColumn;
 cxGrid1DBTableView1.Columns[5].DataBinding.FieldName:='SummaDolg';
 cxGrid1DBTableView1.CreateColumn;
 cxGrid1DBTableView1.Columns[6].DataBinding.FieldName:='SummaKOplat';

 with cxGrid1DBTableView1.DataController.Summary do
 begin
  BeginUpdate;
  try
   with FooterSummaryItems.Add as TcxGridDBTableSummaryItem do
   begin
    Column := cxGrid1DBTableView1.Columns[4];
    Kind := skSum;
    //Format := '0.00;-0.00';
   end;
   with FooterSummaryItems.Add as TcxGridDBTableSummaryItem do
   begin
    Column := cxGrid1DBTableView1.Columns[5];
    Kind := skSum;
    //Format := '0.00;-0.00';
   end;
   with FooterSummaryItems.Add as TcxGridDBTableSummaryItem do
   begin
    Column := cxGrid1DBTableView1.Columns[6];
    Kind := skSum;
    //Format := '0.00;-0.00';
   end;
  finally
   EndUpdate;
  end;
  cxGrid1DBTableView1.DataController.ClearDetails;
 end;

 j:=7;
 for i:=9 to mdPrognoz.FieldCount-1 do
 begin
  cxGrid1DBTableView1.CreateColumn;
  cxGrid1DBTableView1.Columns[j].DataBinding.FieldName:=mdPrognoz.Fields[i].FieldName;
  cxGrid1DBTableView1.Columns[j].Caption:=mdPrognoz.Fields[i].FieldName;
  with cxGrid1DBTableView1.DataController.Summary do
  begin
   BeginUpdate;
   try
    with FooterSummaryItems.Add as TcxGridDBTableSummaryItem do
    begin
     Column := cxGrid1DBTableView1.Columns[j];
     Kind := skSum;
     Format := '0.00;-0.00';
    end;
   finally
    EndUpdate;
   end;
   cxGrid1DBTableView1.DataController.ClearDetails;
  end;
  j:=j+1;
 end;

 with cxGrid1DBTableView1.DataController.Summary do
 begin
  BeginUpdate;
  try
   SummaryGroups.Clear;
   //The second summary group
   with SummaryGroups.Add do
   begin
    //Add proposed grouping column(s)
    TcxGridTableSummaryGroupItemLink(Links.Add).Column := cxGrid1DBTableView1.Columns[0];
    //Add summary items
    with SummaryItems.Add as TcxGridDBTableSummaryItem do
    begin
     Column := cxGrid1DBTableView1.Columns[4];
     Kind := skSum;
     Position := spFooter;
    end;
    with SummaryItems.Add as TcxGridDBTableSummaryItem do
    begin
     Column := cxGrid1DBTableView1.Columns[5];
     Kind := skSum;
     Position := spFooter;
    end;
    with SummaryItems.Add as TcxGridDBTableSummaryItem do
    begin
     Column := cxGrid1DBTableView1.Columns[6];
     Kind := skSum;
     Position := spFooter;
    end;
    for j :=9  to mdPrognoz.FieldCount - 1
    do    // Iterate
    begin
     with SummaryItems.Add as TcxGridDBTableSummaryItem do
     begin
      Column := cxGrid1DBTableView1.Columns[j-2];
      Kind := skSum;
      Position := spFooter;
     end;
    end;    // for
   end;
  finally
   EndUpdate;
  end;
 end;
 mdPrognoz.EnableControls;
 cxGrid1DBTableView1.Columns[0].GroupIndex:=0;
 cxGrid1DBTableView1.Columns[0].Visible:=false;
 cxGrid1DBTableView1.ViewData.Collapse(true);
 acOnlyTovarKredit.Checked:=True;
 acOnlyTovarKreditDetail.Checked:=True;
 mdPrognoz.Filtered:=True;
 mdPrognozGroup.Filtered:=True;


end;

procedure TfmPrognozOplatPeriod.acExitExecute(Sender: TObject);
begin
 fmPrognozOplatPeriod.Close;
end;

procedure TfmPrognozOplatPeriod.acOnlyTovarKreditExecute(Sender: TObject);
begin
 acOnlyTovarKredit.Checked:=not acOnlyTovarKredit.Checked;
 mdPrognozGroup.First;
end;

procedure TfmPrognozOplatPeriod.mdPrognozGroupFilterRecord(
  DataSet: TDataSet; var Accept: Boolean);
begin
 Accept:=True;
 if acOnlyTovarKredit.Checked then
  Accept:=Accept and (not mdPrognozGroup.FieldByName('TovarKredit').IsNull);
end;

procedure TfmPrognozOplatPeriod.mdPrognozFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 if PageControl1.Tag=1 then
  Accept:=mdPrognoz.fieldByName('OKPO').AsString=mdPrognozGroup.FieldByName('OKPO').AsString
 else
 Begin
  Accept:=true;
  if acOnlyTovarKreditDetail.Checked then
   Accept:=Accept and (not mdPrognoz.FieldByName('TovarKredit').IsNull);
 end;
end;

procedure TfmPrognozOplatPeriod.acOnlyTovarKreditDetailExecute(Sender: TObject);
begin
 acOnlyTovarKreditDetail.Checked:=not acOnlyTovarKreditDetail.Checked;
 mdPrognoz.First;
end;


procedure TfmPrognozOplatPeriod.RxDBGrid2GetBtnParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  var SortMarker: TSortMarkerEh; IsDown: Boolean);
begin
 if Pos('.',Column.Field.FieldName)>0 then
  begin
   if DayOfWeek(StrToDate(Column.Field.FieldName))=1 then
    AFont.Color:=clRed;
   if DayOfWeek(StrToDate(Column.Field.FieldName))=7 then
    AFont.Color:=clRed;
  end
end;

procedure TfmPrognozOplatPeriod.ComboEdit1ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbPoints.Width:=ComboEdit1.Width;
 clbPoints.Height:=225;
 P.x:=0;
 P.y:=ComboEdit1.Height;
 clbPoints.Left:=fmPrognozOplatPeriod.ScreenToClient(ComboEdit1.ClientToScreen(P)).x;
 clbPoints.Top:=fmPrognozOplatPeriod.ScreenToClient(ComboEdit1.ClientToScreen(P)).y;
 clbPoints.Ctl3D:=False;
 clbPoints.Show;
 clbPoints.SetFocus;
end;

procedure TfmPrognozOplatPeriod.clbPointsExit(Sender: TObject);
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

procedure TfmPrognozOplatPeriod.clbPointsKeyDown(Sender: TObject;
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
  VK_RETURN:fmPrognozOplatPeriod.SelectNext(clbPoints,True,True); //потеря фокуса
 end;
end;

procedure TfmPrognozOplatPeriod.RxDBGrid1GetBtnParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  var SortMarker: TSortMarkerEh; IsDown: Boolean);
begin
 if Pos('.',Column.Field.FieldName)>0 then
  begin
   if DayOfWeek(StrToDate(Column.Field.FieldName))=1 then
    AFont.Color:=clRed;
  end

end;


procedure TfmPrognozOplatPeriod.acPrintGroupExecute(Sender: TObject);
begin
 SummaDolg:=0;
 summaKOplat:=0;
 mdPrognozGroup.First;
 mdPrognozGroup.DisableControls;
 SetLength(DayPointItogo,mdPrognoz.FieldCount-FColumn);
 SetLength(dayresult,mdPrognoz.FieldCount-FColumn);
 While Not(mdPrognozGroup.eof) do
 Begin
  summaKOplat:=summaKOplat+mdPrognozGroup.fieldByName('SummaKOplat').AsCurrency;
  SummaDolg:=SummaDolg+mdPrognozGroup.fieldByName('SummaDolg').AsCurrency;
  mdPrognozGroup.next;
 end;
 mdPrognozGroup.First;
 try
  SummItogo:=0;
  frxDBDataset1.DataSource:=dsPrognozGroup;
  frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'PrognozOplatPeriod0.fr3');
  frxReport1.ShowReport;
 finally
  mdPrognoz.SortOnFields('NamePost;PointNo');
  mdPrognozGroup.EnableControls;
  mdPrognoz.EnableControls;
 end;
end;

procedure TfmPrognozOplatPeriod.frxUserDataset1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(pColn=mdPrognozGroup.FieldCount);
end;

procedure TfmPrognozOplatPeriod.frxUserDataset1First(Sender: TObject);
begin
 pColn:=Fcolumn;
end;

procedure TfmPrognozOplatPeriod.frxUserDataset1Next(Sender: TObject);
begin
 Inc(pColn);
end;

procedure TfmPrognozOplatPeriod.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
Var i:integer;
    d:TDateTime;
begin
 if ParName='Cell' then
  begin
   if mdPrognozGroup.Fields[pColn].AsInteger=0 then
      ParValue:='' else
      ParValue:=currtostrf(mdPrognozGroup.Fields[pColn].AsCurrency,ffFixed,2);
  end;

 if ParName='dateCell' then
    ParValue:=mdPrognozGroup.Fields[pColn].FieldName;

 if ParName='Week' then
 Begin
 Case DayOfWeek(StrToDate(mdPrognozGroup.Fields[pColn].FieldName)) of
      1: ParValue:='Воскресенье';
      2: ParValue:='Понедельник';
      3: ParValue:='Вторник';
      4: ParValue:='Среда';
      5: ParValue:='Четверг';
      6: ParValue:='Пятница';
      7: ParValue:='Суббота';
 end;
 end;

 if ParName='Title' then
  begin
   ParValue:='Прогноз платежей на период с '+deDateBegin.Text+' по '+ deDateEnd.Text;
  end;

 if ParName='Title2' then
  begin
   ParValue:='по '+ComboEdit1.Text;
  end;

 if ParName='Summ' then
 Begin
  sum:=0;
  mdPrognozGroup.First;
  while not(mdPrognozGroup.EOF) do
  Begin
   sum:=sum+mdPrognozGroup.Fields[pColn].AsCurrency;
   mdPrognozGroup.Next;
  end;
  if sum=0 then ParValue:='' else
   ParValue:=currtostrf(sum,ffFixed,2);
 end;

 if ParName='Itogo' then
 Begin
  sum:=0;
  for i:=FColumn to mdPrognozGroup.FieldCount-1 do
   sum:=sum+mdPrognozGroup.Fields[i].Value;
  if sum=0 then ParValue:='' else
  ParValue:=currtostrf(sum,ffFixed,2);
  SummItogo:=SummItogo+sum;
 end;

 if ParName='SummItogo' then
  ParValue:=SummItogo;

 if ParName='ItogoSummaDolg' then
 Begin
  if SummaDolg=0 then ParValue:='' else
   ParValue:=currtostrf(SummaDolg,ffFixed,2);
 end;

 if ParName='ItogoSummaKOplat' then
 Begin
  if summaKOplat=0 then ParValue:='' else
   ParValue:=currtostrf(summaKOplat,ffFixed,2);
 end;
//Extention
 if ParName='CellExt' then
  begin
   if mdPrognoz.Fields[pColn].AsInteger=0 then
      ParValue:='' else
      ParValue:=currtostrf(mdPrognoz.Fields[pColn].AsCurrency,ffFixed,2);
      DayPointItogo[pColn-FColumn]:=DayPointItogo[pColn-FColumn]+mdPrognoz.Fields[pColn].AsCurrency;
  end;

 if ParName='dateCellExt' then
    ParValue:=mdPrognoz.Fields[pColn].FieldName;

 if ParName='WeekExt' then
 Begin
 Case DayOfWeek(StrToDate(mdPrognoz.Fields[pColn].FieldName)) of
      1: ParValue:='Воскресенье';
      2: ParValue:='Понедельник';
      3: ParValue:='Вторник';
      4: ParValue:='Среда';
      5: ParValue:='Четверг';
      6: ParValue:='Пятница';
      7: ParValue:='Суббота';
 end;
 end;

 if ParName='TitleExt' then
  begin
   ParValue:='Прогноз платежей детализированный на период с '+deDateBegin.Text+' по '+ deDateEnd.Text;
  end;

 if ParName='Title2' then
  begin
   ParValue:='по '+ComboEdit1.Text;
  end;

 if ParName='SummExt' then
 Begin
  sum:=0;
  mdPrognoz.First;
  while not(mdPrognoz.EOF) do
  Begin
   sum:=sum+mdPrognoz.Fields[pColn].AsCurrency;
   mdPrognoz.Next;
  end;
  if sum=0 then ParValue:='' else
   ParValue:=currtostrf(sum,ffFixed,2);
  qq2:=sum;
 end;

 if ParName='ItogoExt' then
 Begin
  pointKred:=POintKred+mdPrognoz.fieldByName('TovarKredit').Asfloat;
  pointDolg:=POintDolg+mdPrognoz.fieldByName('SummaDolg').Asfloat;
  pointKOplat:=POintKOplat+mdPrognoz.fieldByName('SummaKOplat').Asfloat;
  sum:=0;
  for i:=FColumn to mdPrognoz.FieldCount-1 do
   sum:=sum+mdPrognoz.Fields[i].Value;
  if sum=0 then ParValue:='' else
  ParValue:=currtostrf(sum,ffFixed,2);
  SummItogo:=SummItogo+sum;
 end;

 if ParName='SummItogoExt' then
  ParValue:=SummItogo;

 if ParName='ItogoSummaDolgExt' then
 Begin
  if SummaDolg=0 then ParValue:='' else
   ParValue:=currtostrf(SummaDolg,ffFixed,2);
 end;

 if ParName='ItogoSummaKOplatExt' then
 Begin
  if summaKOplat=0 then ParValue:='' else
   ParValue:=currtostrf(summaKOplat,ffFixed,2);
 end;

 if ParName='PointKred' then
 Begin
  if pointKred=0 then ParValue:='' else
   ParValue:=currtostrf(pointKred,ffFixed,2);
   pointKred:=0;
 end;

 if ParName='PointDolg' then
 Begin
  if pointDolg=0 then ParValue:='' else
   ParValue:=currtostrf(pointDolg,ffFixed,2);
   pointDolg:=0;
 end;

 if ParName='PointKOplat' then
 Begin
  if pointKOplat=0 then ParValue:='' else
   ParValue:=currtostrf(pointKOplat,ffFixed,2);
   pointKOplat:=0;
 end;

 if ParName='DayPointItogo' then
 Begin
  ParValue:=DayPointItogo[pColn-FColumn];
  DPI:=DPI+DayPointItogo[pColn-FColumn];
  qq2:=DayPointItogo[pColn-FColumn];
  DayPointItogo[pColn-FColumn]:=0;
 end;

 if ParName='DPI' then
 Begin
  ParValue:=DPI;
  DPI:=0;
 end;

 if ParName='DayPostOpl1' then
 Begin
  d:=StrToDateTime(mdPrognoz.Fields[pColn].FieldName);
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='DatePlat>='''+DateTimeToStr(d)+''' and DatePlat<'''+DateTimeToStr(d+1)+'''';
  spPrognozPlatP.Filtered:=true;
  if spPrognozPlatP.Locate('PointNo',mdPrognoz.FieldByName('PointNo').Value,[])
  then
  begin
   ParValue:=spPrognozPlatP.fieldByName('Summa1').AsCurrency;
  end
  else
   ParValue:=0.00;
 end;

 if ParName='DayPostOpl2' then
 Begin
  d:=StrToDateTime(mdPrognoz.Fields[pColn].FieldName);
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='DatePlat>='''+DateTimeToStr(d)+''' and DatePlat<'''+DateTimeToStr(d+1)+'''';
  spPrognozPlatP.Filtered:=true;
  if spPrognozPlatP.Locate('PointNo',mdPrognoz.FieldByName('PointNo').Value,[])
  then
  begin
   ParValue:=spPrognozPlatP.fieldByName('Summa2').AsCurrency;
  end
  else
   ParValue:=0.00;
 end;

 if ParName='DayPostOpl3' then
 Begin
  d:=StrToDateTime(mdPrognoz.Fields[pColn].FieldName);
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='DatePlat>='''+DateTimeToStr(d)+''' and DatePlat<'''+DateTimeToStr(d+1)+'''';
  spPrognozPlatP.Filtered:=true;
  if spPrognozPlatP.Locate('PointNo',mdPrognoz.FieldByName('PointNo').Value,[])
  then
  begin
   ParValue:=spPrognozPlatP.fieldByName('Summa3').AsCurrency;
  end
  else
   ParValue:=0.00;
 end;

 if ParName='DayPostOpl' then
 Begin
  d:=StrToDateTime(mdPrognoz.Fields[pColn].FieldName);
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='DatePlat>='''+DateTimeToStr(d)+''' and DatePlat<'''+DateTimeToStr(d+1)+'''';
  spPrognozPlatP.Filtered:=true;
  if spPrognozPlatP.Locate('PointNo',mdPrognoz.FieldByName('PointNo').Value,[])
  then
  begin
   ParValue:=spPrognozPlatP.fieldByName('Summa1').AsCurrency+spPrognozPlatP.fieldByName('Summa2').AsCurrency+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
  end
  else
   ParValue:=0.00;
  qq1:=Currency(ParValue);
 end;

 if ParName='DayResult' then
 Begin
  ParValue:=qq1-qq2;
  dayresult[pColn-Fcolumn]:=qq1-qq2;
  pRes:=pRes+dayresult[pColn-Fcolumn];
 end;

 if ParName='iPointPostOpl1' then
 Begin
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='PointNo='+mdPrognoz.FieldByName('PointNo').AsString;
  spPrognozPlatP.Filtered:=true;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
  ParValue:=sum;
 end;

  if ParName='iPointPostOpl2' then
 Begin
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='PointNo='+mdPrognoz.FieldByName('PointNo').AsString;
  spPrognozPlatP.Filtered:=true;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa2').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
  ParValue:=sum;
 end;

 if ParName='iPointPostOpl3' then
 Begin
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='PointNo='+mdPrognoz.FieldByName('PointNo').AsString;
  spPrognozPlatP.Filtered:=true;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
  ParValue:=sum;
 end;

 if ParName='iPointPostOpl' then
 Begin
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='PointNo='+mdPrognoz.FieldByName('PointNo').AsString;
  spPrognozPlatP.Filtered:=true;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency+spPrognozPlatP.fieldByName('Summa2').AsCurrency+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
  ParValue:=sum;
 end;

 if ParName='iPointResult'
 then
 Begin
  ParValue:=PRes;
  Pres:=0;
 end;

 if ParName='ItogoDayPostOpl1' then
 Begin
  d:=StrToDateTime(mdPrognoz.Fields[pColn].FieldName);
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='DatePlat>='''+DateTimeToStr(d)+''' and DatePlat<'''+DateTimeToStr(d+1)+'''';
  spPrognozPlatP.Filtered:=true;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
   ParValue:=sum;
 end;

 if ParName='ItogoDayPostOpl2' then
 Begin
  d:=StrToDateTime(mdPrognoz.Fields[pColn].FieldName);
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='DatePlat>='''+DateTimeToStr(d)+''' and DatePlat<'''+DateTimeToStr(d+1)+'''';
  spPrognozPlatP.Filtered:=true;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa2').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
   ParValue:=sum;
 end;

  if ParName='ItogoDayPostOpl3' then
 Begin
  d:=StrToDateTime(mdPrognoz.Fields[pColn].FieldName);
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='DatePlat>='''+DateTimeToStr(d)+''' and DatePlat<'''+DateTimeToStr(d+1)+'''';
  spPrognozPlatP.Filtered:=true;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
   ParValue:=sum;
 end;

 if ParName='ItogoDayPostOpl' then
 Begin
  d:=StrToDateTime(mdPrognoz.Fields[pColn].FieldName);
  spPrognozPlatP.Filtered:=false;
  spPrognozPlatP.Filter:='DatePlat>='''+DateTimeToStr(d)+''' and DatePlat<'''+DateTimeToStr(d+1)+'''';
  spPrognozPlatP.Filtered:=true;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency+spPrognozPlatP.fieldByName('Summa2').AsCurrency+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
   ParValue:=sum;
   qq1:=sum;
 end;

 if parName='ItogoPostOpl1'
 then
 Begin
  spPrognozPlatP.Filtered:=false;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
   ParValue:=sum;
 end;

 if parName='ItogoPostOpl2'
 then
 Begin
  spPrognozPlatP.Filtered:=false;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa2').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
   ParValue:=sum;
 end;

 if parName='ItogoPostOpl3'
 then
 Begin
  spPrognozPlatP.Filtered:=false;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
   ParValue:=sum;
 end;

 if ParName='ItogoDayResult' then
 Begin
  ParValue:=qq1-qq2;
  dayresult[pColn-Fcolumn]:=Currency(ParValue);
 end;

 if parName='ItogoPostOpl'
 then
 Begin
  spPrognozPlatP.Filtered:=false;
  sum:=0;
  spPrognozPlatP.First;
  while not spPrognozPlatP.Eof
  do
  begin
   sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency+spPrognozPlatP.fieldByName('Summa2').AsCurrency+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
   spPrognozPlatP.Next;
  end;    // while
   ParValue:=sum;
  qq1:=ParValue;
 end;

 if parName='ItogoResult'
 then
   ParValue:=qq1-SummItogo;

end;

procedure TfmPrognozOplatPeriod.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acPrintGroup.Enabled:=(mdPrognozGroup.Active) and (not mdPrognozGroup.IsEmpty);
 acPrintDetails.Enabled:=(mdPrognoz.Active) and (not mdPrognoz.IsEmpty);
 acPrintExport.Enabled:=(mdPrognoz.Active) and (not mdPrognoz.IsEmpty);
 if PageControl1.ActivePageIndex=0
 then
  acExportToExcel.Enabled:=(mdPrognozGroup.Active) and (not mdPrognozGroup.IsEmpty)
 else
   acExportToExcel.Enabled:=(mdPrognoz.Active) and (not mdPrognoz.IsEmpty);
 acExporttoExcelExt.Enabled:=(mdPrognoz.Active) and (not mdPrognoz.IsEmpty);  
 acOnlyTovarKredit.Enabled:=(mdPrognozGroup.Active) and (not mdPrognozGroup.IsEmpty);
 acOnlyTovarKreditDetail.Enabled:=(mdPrognoz.Active) and (not mdPrognoz.IsEmpty);
 acExportExcelGroupByPoint.Enabled:=(mdPrognoz.Active) and (not mdPrognoz.IsEmpty);
end;

procedure TfmPrognozOplatPeriod.acInfoExecute(Sender: TObject);
begin
 frmInfo:=TfrmInfo.create(Application);
 frmInfo.Caption:='Детализация долга по '+mdPrognozGroup.fieldByName('NamePost').AsString;
 PageControl1.Tag:=1;
 mdPrognoz.First;
 frmInfo.DBGridEh1.Columns:=RxDBGrid1.Columns;
 frmInfo.DBGridEh1.Columns.Items[1].Visible:=false;
 frmInfo.DBGridEh1.FrozenCols:=RxDBGrid1.FrozenCols;
 frmInfo.ShowModal;
 PageControl1.Tag:=0;
 mdPrognoz.First;
end;

procedure TfmPrognozOplatPeriod.acPrintDetailsExecute(Sender: TObject);
begin
 SummaDolg:=0;
 summaKOplat:=0;
 mdPrognoz.First;
 mdPrognoz.DisableControls;
 SetLength(DayPointItogo,mdPrognoz.FieldCount-FColumn);
 SetLength(dayresult,mdPrognoz.FieldCount-FColumn);
 While Not(mdPrognoz.eof) do
 Begin
  summaKOplat:=summaKOplat+mdPrognoz.fieldByName('SummaKOplat').AsCurrency;
  SummaDolg:=SummaDolg+mdPrognoz.fieldByName('SummaDolg').AsCurrency;
  mdPrognoz.next;
 end;
 mdPrognoz.First;
 try
  SummItogo:=0;
  mdPrognoz.SortOnFields('PointNo;NamePost');
  frxDBDataset1.DataSource:=dsPrognoz;
  frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'PrognozOplatPeriodExt.fr3');
  frxReport1.ShowReport;
 finally
  mdPrognoz.SortOnFields('NamePost;PointNo');
  mdPrognoz.EnableControls;
 end;
end;

procedure TfmPrognozOplatPeriod.acPrintExportExecute(Sender: TObject);
begin
 SummaDolg:=0;
 summaKOplat:=0;
 mdPrognozGroup.First;
 mdPrognozGroup.DisableControls;
 mdPrognoz.First;
 mdPrognoz.DisableControls;
 SetLength(DayPointItogo,mdPrognoz.FieldCount-FColumn);
 try
  SummItogo:=0;
  mdPrognoz.SortOnFields('PointNo;NamePost');
  frxDBDataset1.DataSource:=dsPrognoz;
  frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'PrognozOplatPeriodExport.fr3');
  frxReport1.ShowReport;
 finally
  mdPrognoz.SortOnFields('NamePost;PointNo');
  mdPrognozGroup.EnableControls;
  mdPrognoz.EnableControls;
 end;
end;

procedure TfmPrognozOplatPeriod.ToolButton7Click(Sender: TObject);
begin
 //DBGridExportToExcel.ExportDBGrid(nil,RxDBGrid1,nil,True);
 if PageControl1.ActivePageIndex=0
 then
   DBGridExportToExcel.SendtoExcel(nil,RxDBGrid2,nil)
 else
   DBGridExportToExcel.SendtoExcel(nil,RxDBGrid1,nil);
end;

procedure TfmPrognozOplatPeriod.acExporttoExcelExtExecute(Sender: TObject);
begin
//
 DBGridExportToExcel.SendtoExcel(DBGrid1,RxDBGrid1,nil);
end;

procedure TfmPrognozOplatPeriod.N3Click(Sender: TObject);
begin
 cxGrid1DBTableView1.ViewData.Expand(true);
end;

procedure TfmPrognozOplatPeriod.N4Click(Sender: TObject);
begin
cxGrid1DBTableView1.ViewData.Collapse(true);
end;

procedure TfmPrognozOplatPeriod.FormShow(Sender: TObject);
begin
PageControl1.ActivePageIndex:=0;
end;

procedure TfmPrognozOplatPeriod.acExportExcelGroupByPointExecute(
  Sender: TObject);
var
 i:integer; 
begin
 mdPrognozGroupByPoint.DisableControls;
 mdPrognozGroupByPoint.Close;
 mdPrognozGroupByPoint.FieldDefs.Clear;
 mdPrognozGroupByPoint.CopyStructure(mdPrognoz);
 mdPrognozGroupByPoint.Open;

 mdPrognoz.DisableControls;
 try
 mdPrognoz.First;
 while not mdPrognoz.Eof do
  begin
   if mdPrognozGroupByPoint.Locate('PointNo',mdPrognoz.FieldByName('PointNo').AsInteger,[]) then
    mdPrognozGroupByPoint.Edit
   else
    mdPrognozGroupByPoint.Append;
   for i:=0 to mdPrognoz.FieldCount-1 do
    begin
     if (Pos('.',mdPrognoz.Fields[i].FieldName)>0)  or
        (mdPrognoz.Fields[i].FieldName='SummaKOplat') or
        (mdPrognoz.Fields[i].FieldName='SummaDolg')
      then
      begin
       mdPrognozGroupByPoint.Fields[i].AsCurrency:=mdPrognozGroupByPoint.Fields[i].AsCurrency+mdPrognoz.Fields[i].AsCurrency;
      end
     else
      begin
       mdPrognozGroupByPoint.Fields[i].Value:=mdPrognoz.Fields[i].Value;
      end;
    end;
   mdPrognozGroupByPoint.Post;
   mdPrognoz.Next;
  end;
 finally
 mdPrognoz.EnableControls;
 end;

 mdPrognozGroupByPoint.EnableControls;
 mdPrognozGroupByPoint.FieldByName('PointNo').Visible:=False;
 mdPrognozGroupByPoint.FieldByName('DayDelay').Visible:=False;
 mdPrognozGroupByPoint.FieldByName('TovarKredit').Visible:=False;
 mdPrognozGroupByPoint.FieldByName('OstTovarKredit').Visible:=False;
 mdPrognozGroupByPoint.FieldByName('NamePost').Visible:=False;
 mdPrognozGroupByPoint.FieldByName('OKPO').Visible:=False;
 mdPrognozGroupByPoint.FieldByName('SummaDolg').DisplayLabel:='Сумма долга';
 mdPrognozGroupByPoint.FieldByName('SummaKOplat').DisplayLabel:='Сумма к оплате';
 mdPrognozGroupByPoint.FieldByName('PointName').DisplayLabel:='Филиал';

 DBGridExportToExcel.SendtoExcel(DBGrid2,nil,nil);
end;

procedure TfmPrognozOplatPeriod.acPrintPlanPlatExecute(Sender: TObject);
begin
 PrintPlanOplat;
end;

procedure TfmPrognozOplatPeriod.acPrintPlanPlatDetailExecute(
  Sender: TObject);
begin
 PrintPlanOplatDetail;
end;

end.
