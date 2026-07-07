unit PostupOplatUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, ToolEdit, ComCtrls, Mask, ToolWin,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  RxMemDS, DB, DBTables, ActnList, Grids, DBGrids, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, cxButtons, frxClass, frxDBSet, CurrEdit, ExtCtrls,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit, cxDBData,
  cxLookAndFeelPainters, cxDataStorage;

type
  TfrmPostupOplat = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    deDateBegin: TDateEdit;
    ToolButton3: TToolButton;
    deDateEnd: TDateEdit;
    ToolButton5: TToolButton;
    ToolButton1: TToolButton;
    ToolButton6: TToolButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    DSPostupOplat: TDataSource;
    spPrognozPlatP: TStoredProc;
    mdPrognozPlat: TRxMemoryData;
    ActionList1: TActionList;
    ReportExec: TAction;
    ComboEdit1: TComboEdit;
    ToolButton2: TToolButton;
    clbPoints: TCheckListBox;
    DBGrid1: TDBGrid;
    ToolButton4: TToolButton;
    ExportToExcel: TAction;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxButton1: TcxButton;
    PopupMenu4: TPopupMenu;
    N4: TMenuItem;
    N5: TMenuItem;
    ReportPrint: TAction;
    frxUserDataSet1: TfrxUserDataSet;
    frxDBDataset1: TfrxDBDataset;
    acExit: TAction;
    ToolButton7: TToolButton;
    spFactPostOplat: TStoredProc;
    frxReport1: TfrxReport;
    procedure clbPointsExit(Sender: TObject);
    procedure clbPointsKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure ReportExecExecute(Sender: TObject);
    procedure ExportToExcelExecute(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure ReportPrintExecute(Sender: TObject);
    procedure frxUserDataSet1CheckEOF(Sender: TObject; var Eof: Boolean);
    procedure frxUserDataSet1First(Sender: TObject);
    procedure frxUserDataSet1Next(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure acExitExecute(Sender: TObject);
    procedure mdPrognozPlatFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure FormShow(Sender: TObject);
    procedure cxGrid1DBTableView1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
  private
   Points:string;
   pColn:integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPostupOplat: TfrmPostupOplat;

  const Fcolumn:integer=4;
  procedure PostupOplat;

implementation

uses Data0,  DBGridExportToExcel;

{$R *.dfm}
procedure PostupOplat;
var
 Year,Month,Day:word;
 i:integer;
begin
 frmPostupOplat:=TfrmPostupOplat.Create(Application);
 try
 with frmPostupOplat do
  begin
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

   deDateBegin.Date:=Date();
   DecodeDate(Date(),Year,Month,Day);
   if Month=12 then
    deDateEnd.Date:=EncodeDate(Year+1,1,1)-1
   else
    deDateEnd.Date:=EncodeDate(Year,Month+1,1)-1;
   frmPostupOplat.ShowModal;
  end;
 finally
  frmPostupOplat.Free;
 end;
end;

procedure TfrmPostupOplat.clbPointsExit(Sender: TObject);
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

procedure TfrmPostupOplat.clbPointsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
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
  VK_RETURN:frmPostupOplat.SelectNext(clbPoints,True,True); //потеря фокуса
 end;
end;

procedure TfrmPostupOplat.ComboEdit1ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbPoints.Width:=ComboEdit1.Width;
 clbPoints.Height:=225;
 P.x:=0;
 P.y:=ComboEdit1.Height;
 clbPoints.Left:=frmPostupOplat.ScreenToClient(ComboEdit1.ClientToScreen(P)).x;
 clbPoints.Top:=frmPostupOplat.ScreenToClient(ComboEdit1.ClientToScreen(P)).y;
 clbPoints.Ctl3D:=False;
 clbPoints.Show;
 clbPoints.SetFocus;
end;

procedure TfrmPostupOplat.ReportExecExecute(Sender: TObject);
var I,j :integer;
    lFieldName:string;
    sum: Currency;
    r1,r2:Currency;
begin
 if deDateBegin.Date > deDateEnd.Date then
 Begin
  ShowMessage('Неверно указан временной интервал!');
  exit;
 end;

 if clbPoints.Visible then
  clbPointsExit(nil);

 mdPrognozPlat.DisableControls;
 mdPrognozPlat.Close;
 mdPrognozPlat.FieldDefs.Clear;
 mdPrognozPlat.FieldDefs.Add('PointNo',ftSmallint);
 mdPrognozPlat.FieldDefs.Add('PointName',ftString,35);
 mdPrognozPlat.FieldDefs.Add('GroupPlat',ftString,10);
 mdPrognozPlat.FieldDefs.Add('VidPlat',ftString,20);
 j:=4;
 for i:=Trunc(deDateBegin.Date) to Trunc(deDateEnd.Date) do
 begin
  lFieldName:='S'+IntToStr(i);
  mdPrognozPlat.FieldDefs.Add(lFieldName,ftCurrency);
  mdPrognozPlat.FieldDefs[j].Precision:=12;
  mdPrognozPlat.FieldDefs[j].DisplayName:=DateToStr(i);
  Inc(j);
 end;
 mdPrognozPlat.FieldDefs.Add('Itogo',ftCurrency);
 mdPrognozPlat.open;
 try
  spPrognozPlatP.Close;
  spPrognozPlatP.ParamByName('@Points').AsString:=Points;
  spPrognozPlatP.ParamByName('@DateBegin').AsDateTime:=deDateBegin.Date;
  spPrognozPlatP.ParamByName('@DateEnd').AsDateTime:=deDateEnd.Date;
  spPrognozPlatP.Open;

  spFactPostOplat.Close;
  spFactPostOplat.ParamByName('@Points').AsString:=Points;
  spFactPostOplat.ParamByName('@DateBegin').AsDateTime:=deDateBegin.Date;
  spFactPostOplat.ParamByName('@DateEnd').AsDateTime:=deDateEnd.Date;
  spFactPostOplat.Open;

  dmDataModule.quPoints.Open;
  dmDataModule.quPoints.First;
  while not(dmDataModule.quPoints.Eof) do
  Begin
   //ShowMessage(','+dmDataModule.quPointsPointNo.AsString+','+' = '+','+copy(Points,2,length(Points)-2)+',');
   if pos(','+dmDataModule.quPointsPointNo.AsString+',',','+copy(Points,2,length(Points)-2)+',')<>0
   then
   if not(mdPrognozPlat.Locate('PointNo',dmDataModule.quPointsPointNo.AsInteger,[])) then
   Begin
    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='  План';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По кассе';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spPrognozPlatP.fieldByName('summa1').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end; // for

    sum:=0;
    spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spPrognozPlatP.Filtered:=true;
    spPrognozPlatP.First;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency;
      spPrognozPlatP.Next;
     end;
     mdPrognozPlat.FieldByName('Itogo').AsCurrency:=sum;
    end
    else
     mdPrognozPlat.FieldByName('Itogo').AsCurrency:=0;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='  План';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По БАНКУ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spPrognozPlatP.fieldByName('summa2').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end;    // for
    sum:=0;
    spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spPrognozPlatP.Filtered:=true;
    spPrognozPlatP.First;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa2').AsCurrency;
      spPrognozPlatP.Next;
     end;
     mdPrognozPlat.FieldByName('Itogo').AsCurrency:=sum;
    end
    else
      mdPrognozPlat.FieldByName('Itogo').AsCurrency:=0;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='  План';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По КАССЕ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spPrognozPlatP.fieldByName('summa3').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end;    // for
    sum:=0;
    spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spPrognozPlatP.Filtered:=true;
    spPrognozPlatP.First;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
      spPrognozPlatP.Next;
     end;
     mdPrognozPlat.FieldByName('Itogo').AsCurrency:=sum;
    end
    else
      mdPrognozPlat.FieldByName('Itogo').AsCurrency:=0;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='  План';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='Всего:';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spPrognozPlatP.fieldByName('summa1').AsCurrency+spPrognozPlatP.fieldByName('summa2').AsCurrency+spPrognozPlatP.fieldByName('summa3').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end;    // for
    sum:=0;
    spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spPrognozPlatP.Filtered:=true;
    spPrognozPlatP.First;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency+spPrognozPlatP.fieldByName('Summa2').AsCurrency+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
      spPrognozPlatP.Next;
     end;
     mdPrognozPlat.FieldByName('Itogo').AsCurrency:=sum;
    end
    else
      mdPrognozPlat.FieldByName('Itogo').AsCurrency:=0;
    mdPrognozPlat.Post;
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>..
    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:=' Факт';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По кассе';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     if spFactPostOplat.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spFactPostOplat.fieldByName('summa1').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end; // for

    sum:=0;
    spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spFactPostOplat.Filtered:=true;
    spFactPostOplat.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa1').AsCurrency;
      spFactPostOplat.Next;
     end;
     mdPrognozPlat.FieldByName('Itogo').AsCurrency:=sum;
    end
    else
     mdPrognozPlat.FieldByName('Itogo').AsCurrency:=0;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:=' Факт';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По БАНКУ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     if spFactPostOplat.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spFactPostOplat.fieldByName('summa2').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end;    // for
    sum:=0;
    spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spFactPostOplat.Filtered:=true;
    spFactPostOplat.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa2').AsCurrency;
      spFactPostOplat.Next;
     end;
     mdPrognozPlat.FieldByName('Itogo').AsCurrency:=sum;
    end
    else
      mdPrognozPlat.FieldByName('Itogo').AsCurrency:=0;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:=' Факт';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По КАССЕ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     if spFactPostOplat.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spFactPostOplat.fieldByName('summa3').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end;    // for
    sum:=0;
    spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spFactPostOplat.Filtered:=true;
    spFactPostOplat.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa3').AsCurrency;
      spFactPostOplat.Next;
     end;
     mdPrognozPlat.FieldByName('Itogo').AsCurrency:=sum;
    end
    else
      mdPrognozPlat.FieldByName('Itogo').AsCurrency:=0;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:=' Факт';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='Всего:';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     if spFactPostOplat.RecordCount=1 then
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=spFactPostOplat.fieldByName('summa1').AsCurrency+spFactPostOplat.fieldByName('summa2').AsCurrency+spFactPostOplat.fieldByName('summa3').AsCurrency
     else
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=0;
    end;    // for
    sum:=0;
    spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spFactPostOplat.Filtered:=true;
    spFactPostOplat.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa1').AsCurrency+spFactPostOplat.fieldByName('Summa2').AsCurrency+spFactPostOplat.fieldByName('Summa3').AsCurrency;
      spFactPostOplat.Next;
     end;
     mdPrognozPlat.FieldByName('Itogo').AsCurrency:=sum;
    end
    else
      mdPrognozPlat.FieldByName('Itogo').AsCurrency:=0;
    mdPrognozPlat.Post;

//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>..
    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='Разница';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По кассе';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     spPrognozPlatP.Filtered:=true;
     if spFactPostOplat.RecordCount=1 then
      r1:=spFactPostOplat.fieldByName('summa1').AsCurrency
     else r1:=0;
     if spPrognozPlatP.RecordCount=1 then
      r2:=spPrognozPlatP.fieldByName('summa1').AsCurrency
     else r2:=0;
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R2-R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spFactPostOplat.Filtered:=true;
    spFactPostOplat.First;
    spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spPrognozPlatP.Filtered:=true;
    spPrognozPlatP.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa1').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r2:=sum;
    end
    else
     r2:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R2-R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='Разница';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По БАНКУ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     spPrognozPlatP.Filtered:=true;
     if spFactPostOplat.RecordCount=1 then
      r1:=spFactPostOplat.fieldByName('summa2').AsCurrency
     else r1:=0;
     if spPrognozPlatP.RecordCount=1 then
      r2:=spPrognozPlatP.fieldByName('summa2').AsCurrency
     else r2:=0;
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R2-R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spFactPostOplat.Filtered:=true;
    spFactPostOplat.First;
    spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spPrognozPlatP.Filtered:=true;
    spPrognozPlatP.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa2').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa2').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r2:=sum;
    end
    else
     r2:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R2-R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='Разница';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По КАССЕ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     spPrognozPlatP.Filtered:=true;
     if spFactPostOplat.RecordCount=1 then
      r1:=spFactPostOplat.fieldByName('summa3').AsCurrency
     else r1:=0;
     if spPrognozPlatP.RecordCount=1 then
      r2:=spPrognozPlatP.fieldByName('summa3').AsCurrency
     else r2:=0;
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R2-R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spFactPostOplat.Filtered:=true;
    spFactPostOplat.First;
    spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spPrognozPlatP.Filtered:=true;
    spPrognozPlatP.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa3').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r2:=sum;
    end
    else
     r2:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R2-R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=dmDataModule.quPointsPointNo.AsInteger;
    mdPrognozPlat.FieldByName('PointName').AsString:=dmDataModule.quPointsPointName.AsString;
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='Разница';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='Всего:';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+
                            ') and ((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     spPrognozPlatP.Filtered:=true;
     if spFactPostOplat.RecordCount=1 then
      r1:=spFactPostOplat.fieldByName('summa1').AsCurrency+spFactPostOplat.fieldByName('summa2').AsCurrency+spFactPostOplat.fieldByName('summa3').AsCurrency
     else r1:=0;
     if spPrognozPlatP.RecordCount=1 then
      r2:=spPrognozPlatP.fieldByName('summa1').AsCurrency+spPrognozPlatP.fieldByName('summa2').AsCurrency+spPrognozPlatP.fieldByName('summa3').AsCurrency
     else r2:=0;
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R2-R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spFactPostOplat.Filtered:=true;
    spFactPostOplat.First;
    spPrognozPlatP.Filter:='(PointNo='+dmDataModule.quPointsPointNo.AsString+')';
    spPrognozPlatP.Filtered:=true;
    spPrognozPlatP.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('summa1').AsCurrency+spFactPostOplat.fieldByName('summa2').AsCurrency+spFactPostOplat.fieldByName('summa3').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('summa1').AsCurrency+spPrognozPlatP.fieldByName('summa2').AsCurrency+spPrognozPlatP.fieldByName('summa3').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r2:=sum;
    end
    else
     r2:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R2-R1;
    mdPrognozPlat.Post;
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

   end;
   dmDataModule.quPoints.Next;
  end;    // while

  //>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>..
    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='  План';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По кассе';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     r1:=0;
     spPrognozPlatP.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount>0 then
     while not(spPrognozPlatP.Eof)
     do
     begin
      r1:=r1+spPrognozPlatP.fieldByName('Summa1').AsCurrency;
      spPrognozPlatP.Next;
     end;    // while
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R1;
    end; // for

    sum:=0;
    spPrognozPlatP.Filtered:=false;
    spPrognozPlatP.First;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='  План';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По БАНКУ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     r1:=0;
     spPrognozPlatP.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount>0 then
     while not(spPrognozPlatP.Eof)
     do
     begin
      r1:=r1+spPrognozPlatP.fieldByName('Summa2').AsCurrency;
      spPrognozPlatP.Next;
     end;    // while
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R1;
    end; // for

    sum:=0;
    spPrognozPlatP.Filtered:=false;
    spPrognozPlatP.First;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa2').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='  План';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По КАССЕ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     r1:=0;
     spPrognozPlatP.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     if spPrognozPlatP.RecordCount>0 then
     while not(spPrognozPlatP.Eof)
     do
     begin
      r1:=r1+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
      spPrognozPlatP.Next;
     end;    // while
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R1;
    end; // for

    sum:=0;
    spPrognozPlatP.Filtered:=false;
    spPrognozPlatP.First;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='  План';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='Всего:';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spPrognozPlatP.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filtered:=true;
     r1:=0;
     if spPrognozPlatP.RecordCount>0 then
     while not(spPrognozPlatP.Eof)
     do
     begin
      r1:=r1+spPrognozPlatP.fieldByName('Summa1').AsCurrency+spPrognozPlatP.fieldByName('Summa2').AsCurrency+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
      spPrognozPlatP.Next;
     end;    // while
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R1;
    end; // for

    sum:=0;
    spPrognozPlatP.Filtered:=false;
    spPrognozPlatP.First;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency+spPrognozPlatP.fieldByName('Summa2').AsCurrency+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:=' Факт';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По кассе';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     r1:=0;
     spFactPostOplat.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     if spFactPostOplat.RecordCount>0 then
     while not(spFactPostOplat.Eof)
     do
     begin
      r1:=r1+spFactPostOplat.fieldByName('Summa1').AsCurrency;
      spFactPostOplat.Next;
     end;    // while
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filtered:=false;
    spFactPostOplat.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa1').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:=' Факт';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По БАНКУ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     r1:=0;
     spFactPostOplat.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     if spFactPostOplat.RecordCount>0 then
     while not(spFactPostOplat.Eof)
     do
     begin
      r1:=r1+spFactPostOplat.fieldByName('Summa2').AsCurrency;
      spFactPostOplat.Next;
     end;    // while
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filtered:=false;
    spFactPostOplat.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa2').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:=' Факт';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По КАССЕ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     r1:=0;
     spFactPostOplat.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     if spFactPostOplat.RecordCount>0 then
     while not(spFactPostOplat.Eof)
     do
     begin
      r1:=r1+spFactPostOplat.fieldByName('Summa3').AsCurrency;
      spFactPostOplat.Next;
     end;    // while
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filtered:=false;
    spFactPostOplat.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa3').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:=' Факт';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='Всего:';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     r1:=0;
     if spFactPostOplat.RecordCount>0 then
     while not(spFactPostOplat.Eof)
     do
     begin
      r1:=r1+spFactPostOplat.fieldByName('Summa1').AsCurrency+spFactPostOplat.fieldByName('Summa2').AsCurrency+spFactPostOplat.fieldByName('Summa3').AsCurrency;
      spFactPostOplat.Next;
     end;    // while
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filtered:=false;
    spFactPostOplat.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa1').AsCurrency+spFactPostOplat.fieldByName('Summa2').AsCurrency+spFactPostOplat.fieldByName('Summa3').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R1;
    mdPrognozPlat.Post;
//>>>>>>>>>>>>>>>>>>>>>>>>>
    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='Разница';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По кассе';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     spPrognozPlatP.Filtered:=true;
     if spFactPostOplat.RecordCount<>0 then
     Begin
      r1:=0;
      spFactPostOplat.first;
      while not(spFactPostOplat.eof)
      do
      begin
       r1:=r1+spFactPostOplat.fieldByName('summa1').AsCurrency;
       spFactPostOplat.next;
      end;    // while
     end
     else r1:=0;
     if spPrognozPlatP.RecordCount<>0 then
     Begin
      r2:=0;
      spPrognozPlatP.first;
      while not(spPrognozPlatP.eof)
      do
      begin
       r2:=r2+spPrognozPlatP.fieldByName('summa1').AsCurrency;
       spPrognozPlatP.next;
      end;    // while
     end
     else r2:=0;
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R2-R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filtered:=false;
    spFactPostOplat.First;
    spPrognozPlatP.Filtered:=false;
    spPrognozPlatP.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa1').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa1').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r2:=sum;
    end
    else
     r2:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R2-R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='Разница';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По БАНКУ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     spPrognozPlatP.Filtered:=true;
     if spFactPostOplat.RecordCount<>0 then
     Begin
      r1:=0;
      spFactPostOplat.first;
      while not(spFactPostOplat.eof)
      do
      begin
       r1:=r1+spFactPostOplat.fieldByName('summa2').AsCurrency;
       spFactPostOplat.next;
      end;    // while
     end
     else r1:=0;
     if spPrognozPlatP.RecordCount<>0 then
     Begin
      r2:=0;
      spPrognozPlatP.first;
      while not(spPrognozPlatP.eof)
      do
      begin
       r2:=r2+spPrognozPlatP.fieldByName('summa2').AsCurrency;
       spPrognozPlatP.next;
      end;    // while
     end
     else r2:=0;
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R2-R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filtered:=false;
    spFactPostOplat.First;
    spPrognozPlatP.Filtered:=false;
    spPrognozPlatP.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa2').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa2').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r2:=sum;
    end
    else
     r2:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R2-R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='Разница';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='По КАССЕ';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     spPrognozPlatP.Filtered:=true;
     if spFactPostOplat.RecordCount<>0 then
     Begin
      r1:=0;
      spFactPostOplat.first;
      while not(spFactPostOplat.eof)
      do
      begin
       r1:=r1+spFactPostOplat.fieldByName('summa3').AsCurrency;
       spFactPostOplat.next;
      end;    // while
     end
     else r1:=0;
     if spPrognozPlatP.RecordCount<>0 then
     Begin
      r2:=0;
      spPrognozPlatP.first;
      while not(spPrognozPlatP.eof)
      do
      begin
       r2:=r2+spPrognozPlatP.fieldByName('summa3').AsCurrency;
       spPrognozPlatP.next;
      end;    // while
     end
     else r2:=0;
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R2-R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filtered:=false;
    spFactPostOplat.First;
    spPrognozPlatP.Filtered:=false;
    spPrognozPlatP.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('Summa3').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('Summa3').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r2:=sum;
    end
    else
     r2:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R2-R1;
    mdPrognozPlat.Post;

    mdPrognozPlat.Append;
    mdPrognozPlat.FieldByName('PointNo').AsInteger:=-1;
    mdPrognozPlat.FieldByName('PointName').AsString:='Результат';
    mdPrognozPlat.FieldByName('GroupPlat').AsString:='Разница';
    mdPrognozPlat.FieldByName('VidPlat').AsString:='Всего:';
    for I := 4 to (mdPrognozPlat.FieldCount - 2)
    do    // Iterate
    begin
     spFactPostOplat.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spPrognozPlatP.Filter:='((DatePlat>='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName))+
                            ''') and (DatePlat<='''+datetimetostr(strtoDatetime(mdPrognozPlat.Fields[i].FieldName)+1)+'''))';
     spFactPostOplat.Filtered:=true;
     spPrognozPlatP.Filtered:=true;
     if spFactPostOplat.RecordCount<>0 then
     Begin
      r1:=0;
      spFactPostOplat.first;
      while not(spFactPostOplat.eof)
      do
      begin
       r1:=r1+spFactPostOplat.fieldByName('summa1').AsCurrency+spFactPostOplat.fieldByName('summa2').AsCurrency+spFactPostOplat.fieldByName('summa3').AsCurrency;
       spFactPostOplat.next;
      end;    // while
     end
     else r1:=0;
     if spPrognozPlatP.RecordCount<>0 then
     Begin
      r2:=0;
      spPrognozPlatP.first;
      while not(spPrognozPlatP.eof)
      do
      begin
       r2:=r2+spPrognozPlatP.fieldByName('summa1').AsCurrency+spPrognozPlatP.fieldByName('summa2').AsCurrency+spPrognozPlatP.fieldByName('summa3').AsCurrency;
       spPrognozPlatP.next;
      end;    // while
     end
     else r2:=0;
      mdPrognozPlat.FieldByName(mdPrognozPlat.Fields[i].FieldName).AsCurrency:=R2-R1;
    end; // for

    sum:=0;
    spFactPostOplat.Filtered:=false;
    spFactPostOplat.First;
    spPrognozPlatP.Filtered:=false;
    spPrognozPlatP.First;
    if spFactPostOplat.RecordCount<>0 then
    begin
     while not(spFactPostOplat.Eof) do
     begin
      sum:=sum+spFactPostOplat.fieldByName('summa1').AsCurrency+spFactPostOplat.fieldByName('summa2').AsCurrency+spFactPostOplat.fieldByName('summa3').AsCurrency;
      spFactPostOplat.Next;
     end;
     r1:=sum;
    end
    else
     r1:=0;
    sum:=0;
    if spPrognozPlatP.RecordCount<>0 then
    begin
     while not(spPrognozPlatP.Eof) do
     begin
      sum:=sum+spPrognozPlatP.fieldByName('summa1').AsCurrency+spPrognozPlatP.fieldByName('summa2').AsCurrency+spPrognozPlatP.fieldByName('summa3').AsCurrency;
      spPrognozPlatP.Next;
     end;
     r2:=sum;
    end
    else
     r2:=0;
    mdPrognozPlat.FieldByName('Itogo').AsCurrency:=R2-R1;
    mdPrognozPlat.Post;

//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>


  cxGrid1DBTableView1.ClearItems;
  cxGrid1DBTableView1.CreateColumn;
  cxGrid1DBTableView1.Columns[0].DataBinding.FieldName:='PointName';
  cxGrid1DBTableView1.CreateColumn;
  cxGrid1DBTableView1.Columns[1].DataBinding.FieldName:='GroupPlat';
  cxGrid1DBTableView1.CreateColumn;
  cxGrid1DBTableView1.Columns[2].DataBinding.FieldName:='VidPlat';

  for i:=4 to mdPrognozPlat.FieldCount-1 do
  begin
   cxGrid1DBTableView1.CreateColumn;
   cxGrid1DBTableView1.Columns[i-1].DataBinding.FieldName:=mdPrognozPlat.Fields[i].FieldName;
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
     TcxGridTableSummaryGroupItemLink(Links.Add).Column := cxGrid1DBTableView1.Columns[1];
     //Add summary items
     for j :=4  to mdPrognozPlat.FieldCount - 1
     do    // Iterate
     begin
      with SummaryItems.Add as TcxGridDBTableSummaryItem do
      begin
       Column := cxGrid1DBTableView1.Columns[j-1];
       Kind := skSum;
       Position := spFooter;
      end;
     end;    // for
    end;
   finally
    EndUpdate;
   end;
  end;
  cxGrid1DBTableView1.Columns[0].GroupIndex:=0;
  cxGrid1DBTableView1.Columns[0].Visible:=false;
  cxGrid1DBTableView1.Columns[1].GroupIndex:=1;
  cxGrid1DBTableView1.Columns[1].SortOrder:=soAscending;
  cxGrid1DBTableView1.Columns[1].Visible:=false;
  mdPrognozPlat.FieldByName('PointName').DisplayLabel:='Филиал';
  mdPrognozPlat.FieldByName('VidPlat').DisplayLabel:='Вид платежа';
  mdPrognozPlat.FieldByName('Itogo').DisplayLabel:='Итого';
  mdPrognozPlat.FieldByName('GroupPlat').DisplayLabel:='П/Ф';
  cxGrid1DBTableView1.Columns[cxGrid1DBTableView1.ColumnCount-1].Styles.Content:=dmDataModule.cxStyle2;
  cxGrid1DBTableView1.Columns[cxGrid1DBTableView1.ColumnCount-1].Styles.Header:=dmDataModule.cxStyle2;
  cxGrid1DBTableView1.ViewData.Collapse(true);
 finally
  mdPrognozPlat.Filtered:=true;
  mdPrognozPlat.First;
  mdPrognozPlat.EnableControls;
  cxGrid1.SetFocus;
 end;
end;

procedure TfrmPostupOplat.ExportToExcelExecute(Sender: TObject);
begin
 try
  mdPrognozPlat.Filtered:=false;
  SendtoExcel(DBGrid1,nil,nil);
 finally
  mdPrognozPlat.Filtered:=true;
 end; 
end;

procedure TfrmPostupOplat.N4Click(Sender: TObject);
begin
 cxGrid1DBTableView1.ViewData.Expand(true);
end;

procedure TfrmPostupOplat.N5Click(Sender: TObject);
begin
 cxGrid1DBTableView1.ViewData.Collapse(true);
end;

procedure TfrmPostupOplat.ReportPrintExecute(Sender: TObject);
begin
 try
  mdPrognozPlat.Filtered:=false;
  mdPrognozPlat.DisableControls;
  frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'PostOplat.fr3');
  frxReport1.ShowReport(true);
 finally
  mdPrognozPlat.Filtered:=true;
  mdPrognozPlat.First;
  mdPrognozPlat.EnableControls;
 end; 
end;

procedure TfrmPostupOplat.frxUserDataSet1CheckEOF(Sender: TObject;
  var Eof: Boolean);
begin
 EOF:=(pColn=mdPrognozPlat.FieldCount-2);
end;

procedure TfrmPostupOplat.frxUserDataSet1First(Sender: TObject);
begin
pColn:=Fcolumn;
end;

procedure TfrmPostupOplat.frxUserDataSet1Next(Sender: TObject);
begin
Inc(pColn);
end;

procedure TfrmPostupOplat.frxReport1GetValue(const VarName: String;
  var Value: Variant);
Var sum:currency;
begin
 if VarName='Cell' then
  begin
   if mdPrognozPlat.Fields[pColn].AsInteger=0 then
      Value:='' else
      Value:=currtostrf(mdPrognozPlat.Fields[pColn].AsCurrency,ffFixed,2);
  end;

 if VarName='dateCell' then
    Value:=mdPrognozPlat.Fields[pColn].FieldName;

 if VarName='Week' then
 Begin
  Case DayOfWeek(StrToDate(copy(mdPrognozPlat.Fields[pColn].FieldName,pos(' ',mdPrognozPlat.Fields[pColn].FieldName)+1,length(mdPrognozPlat.Fields[pColn].FieldName)))) of
      1: Value:='Воскресенье';
      2: Value:='Понедельник';
      3: Value:='Вторник';
      4: Value:='Среда';
      5: Value:='Четверг';
      6: Value:='Пятница';
      7: Value:='Суббота';
  end;
 end;

 if VarName='itogoCell' then
    Value:=mdPrognozPlat.Fields[mdPrognozPlat.FieldCount-1].Value;
end;

procedure TfrmPostupOplat.acExitExecute(Sender: TObject);
begin
frmPostupOplat.Close;
end;

procedure TfrmPostupOplat.mdPrognozPlatFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
Accept:=mdPrognozPlat.FieldByName('VidPlat').AsString<>'Всего:';
end;

procedure TfrmPostupOplat.FormShow(Sender: TObject);
begin
frmPostupOplat.WindowState:=wsMaximized;
end;

procedure TfrmPostupOplat.cxGrid1DBTableView1KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
case key of    //
  VK_RETURN :Begin
             if mdPrognozPlat.State=dsEdit
             then
             Begin
              mdPrognozPlat.Post ;
             end;
            end;
end;    // case
end;

procedure TfrmPostupOplat.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 ReportPrint.Enabled:=(mdPrognozPlat.Active) and (not mdPrognozPlat.IsEmpty);
 ExportToExcel.Enabled:=(mdPrognozPlat.Active) and (not mdPrognozPlat.IsEmpty);
end;

end.
