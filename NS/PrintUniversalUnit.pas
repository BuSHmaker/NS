unit PrintUniversalUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frxClass, frxDBSet, RXDBCtrl, DBGridEh, Grids, DBGrids, StdCtrls,
  CheckLst, ExtCtrls, ActnList, ImgList, Buttons, frxExportPDF,
  frxExportRTF, frxExportXLS, frxExportHTML, frxExportTXT, Printers,
  frxExportText, frxExportMail, cxButtons, DB, RxMemDS,
  cxLookAndFeelPainters, Menus;

type
  TfrmPrintUniversal = class(TForm)
    fr3Db: TfrxDBDataset;
    Panel1: TPanel;
    Panel2: TPanel;
    SumCheck: TCheckListBox;
    Panel3: TPanel;
    ColCheck: TCheckListBox;
    Label1: TLabel;
    Label2: TLabel;
    rgOrient: TRadioGroup;
    frxTXTExport1: TfrxTXTExport;
    frxHTMLExport1: TfrxHTMLExport;
    frxXLSExport1: TfrxXLSExport;
    frxRTFExport1: TfrxRTFExport;
    frxPDFExport1: TfrxPDFExport;
    frxMailExport1: TfrxMailExport;
    frxSimpleTextExport1: TfrxSimpleTextExport;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    Label3: TLabel;
    GroupCheck: TCheckListBox;
    Panel4: TPanel;
    SumGroupCheck: TCheckListBox;
    btnUp: TSpeedButton;
    btnDown: TSpeedButton;
    ActionList1: TActionList;
    AcUp: TAction;
    AcDown: TAction;
    ImageList1: TImageList;
    MD: TRxMemoryData;
    frxReport1: TfrxReport;
    procedure AcUpExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure AcDownExecute(Sender: TObject);
    procedure GroupCheckMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupCheckMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupCheckMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure ColCheckKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SumCheckKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrintUniversal: TfrmPrintUniversal;
  moving: boolean;
  ItemMov : integer;
  Procedure PrintToFr3(DbGr:TObject; Title1,Title2:String);
  Procedure SendToMD(DBGr2: TObject);

implementation

{$R *.dfm}

Procedure PrintToFr3(DbGr:TObject; Title1,Title2:String);
Var DbEh:TDBGridEh;
    DbGrClasic:TDBGrid;
    DbRx:TRxDBGrid;
    I,J,l,ColLeft, BandTop: Integer;
    Page: TfrxReportPage;
    Band, ReportSum: TfrxBand;
    GroupHeader: TfrxGroupHeader;
    GroupFooter: TfrxGroupFooter;
    DataBand: TfrxMasterData;
    Memo: TfrxMemoView;
    MemoSum: TfrxSysMemoView;
    WS:WideString;
    s:string;
Begin
 if not((DbGr.ClassType=TDBGrid) or (DbGr.ClassType=TDBGridEh) or (DbGr.ClassType=TRxDBGrid)) then Exit;
 try
  frmPrintUniversal:=TfrmPrintUniversal.Create(Application);
  frmPrintUniversal.ColCheck.Items.Clear;
  frmPrintUniversal.SumCheck.Items.Clear;
  frmPrintUniversal.GroupCheck.Items.Clear;
  if DbGr.ClassType=TDBGridEh then
  Begin
   DbEh:=(DbGr as TDBGridEh);
   for I := 0 to DbEh.Columns.Count - 1 do    // Iterate
   begin
    frmPrintUniversal.ColCheck.Items.Add(TDBGridColumnEh(DBEh.Columns.Items[i]).Title.Caption);
    frmPrintUniversal.ColCheck.Checked[i]:=TDBGridColumnEh(DBEh.Columns.Items[i]).Visible;
    frmPrintUniversal.SumCheck.Items.Add(TDBGridColumnEh(DBEh.Columns.Items[i]).Title.Caption);
    frmPrintUniversal.SumCheck.Checked[i]:=TDBGridColumnEh(DBEh.Columns.Items[i]).Footer.ValueType = fvtSum;
    frmPrintUniversal.GroupCheck.Items.AddObject(TDBGridColumnEh(DBEh.Columns.Items[i]).Title.Caption,TDBGridColumnEh(DBEh.Columns.Items[i]));
   end;
  end;
  if DbGr.ClassType=TDBGrid then
  Begin
   DbGrClasic:=(DbGr as TDBGrid);
   for I := 0 to DbGrClasic.Columns.Count - 1 do    // Iterate
   begin
    frmPrintUniversal.ColCheck.Items.Add(TColumn(DbGrClasic.Columns.Items[i]).Title.Caption);
    frmPrintUniversal.ColCheck.Checked[i]:=TColumn(DbGrClasic.Columns.Items[i]).Visible;
    frmPrintUniversal.SumCheck.Items.Add(TColumn(DbGrClasic.Columns.Items[i]).Title.Caption);
    frmPrintUniversal.SumCheck.Checked[i]:=false;
    frmPrintUniversal.GroupCheck.Items.AddObject(TColumn(DbGrClasic.Columns.Items[i]).Title.Caption,TColumn(DbGrClasic.Columns.Items[i]));
   end;
  end;
  if DbGr.ClassType=TRxDBGrid then
  Begin
   DbRx:=(DbGr as TRxDBGrid);
   for I := 0 to DbRx.Columns.Count - 1 do    // Iterate
   begin
    frmPrintUniversal.ColCheck.Items.Add(TColumn(DbRx.Columns.Items[i]).Title.Caption);
    frmPrintUniversal.ColCheck.Checked[i]:=TColumn(DbRx.Columns.Items[i]).Visible;
    frmPrintUniversal.SumCheck.Items.Add(TColumn(DbRx.Columns.Items[i]).Title.Caption);
    frmPrintUniversal.SumCheck.Checked[i]:=false;
    frmPrintUniversal.GroupCheck.Items.AddObject(TColumn(DbRx.Columns.Items[i]).Title.Caption,TColumn(DbRx.Columns.Items[i]));
   end;
  end;
  frmPrintUniversal.ShowModal;
  if frmPrintUniversal.ModalResult <> mrOk then Exit;
  With frmPrintUniversal do
  Begin
   // загнать все данные в MemoryData
   SendToMD(DbGr);
   {if DbGr.ClassType=TDBGrid then
    fr3Db.DataSource:=(DbGr as TDBGrid).DataSource;
   if DbGr.ClassType=TDBGridEh then
    fr3Db.DataSource:=(DbGr as TDBGridEh).DataSource;
   if DbGr.ClassType=TRxDBGrid then
    fr3Db.DataSource:=(DbGr as TRxDBGrid).DataSource;}
   fr3Db.DataSet:=frmPrintUniversal.MD;
   frxReport1.Clear;
   frxReport1.DataSets.Add(fr3Db);
   // создать страницу
   Page:=TfrxReportPage.Create(frxReport1);
   Page.CreateUniqueName;
   Page.SetDefaults;
   if rgOrient.ItemIndex=0 then
    Page.Orientation:=poPortrait
   else
    Page.Orientation:=poLandscape;
   // Создать шапку  отчёта
   BandTop:=0;
   Band:=TfrxReportTitle.Create(Page); band.CreateUniqueName;
   Band.Top:=BandTop; Band.Height:=50;
   BandTop:=Trunc(Band.Top+Band.Height);
   Memo:=TfrxMemoView.Create(Band); Memo.CreateUniqueName;
   Memo.Text:=Title1; Memo.Top:=0; memo.Height:=20; Memo.Align:=baWidth;
   Memo:=TfrxMemoView.Create(Band); Memo.CreateUniqueName;
   Memo.Text:=Title2; Memo.Top:=20; memo.Height:=20; Memo.Align:=baWidth;
   // Создать шапку страницы
   Band:=TfrxPageHeader.Create(Page); Band.CreateUniqueName;
   Band.Top:=BandTop+50; Band.Height:=18;
   Band.Stretched:=true;
   BandTop:=Trunc(Band.Top+Band.Height);
   // Если есть то создать шапки групп
   s:='';
   for I := 0 to GroupCheck.Items.Count - 1 do    // Iterate
   begin
    if GroupCheck.Checked[i] then
    Begin
     GroupHeader:= TfrxGroupHeader.Create(Page); GroupHeader.CreateUniqueName;
     GroupHeader.Top:=BandTop+50; GroupHeader.Height:=18;
     if dbGr.ClassType=TDBGridEh then
      GroupHeader.Condition:='fr3Db."'+TDBGridColumnEh(GroupCheck.Items.Objects[i]).FieldName+'"';
     if dbGr.ClassType=TRxDBGrid then
      GroupHeader.Condition:='fr3Db."'+TColumn(GroupCheck.Items.Objects[i]).FieldName+'"';
     if dbGr.ClassType=TDBGrid then
      GroupHeader.Condition:='fr3Db."'+TColumn(GroupCheck.Items.Objects[i]).FieldName+'"';
     Memo:=TfrxMemoView.Create(GroupHeader); Memo.CreateUniqueName;
     WS:=GroupCheck.Items.Strings[i]+':  ';
     Memo.Text:=WS;
     if DbGr.ClassType=TDBGridEh then
      Memo.SetBounds(0,0,TDBGridColumnEh(GroupCheck.Items.Objects[i]).Width,18);
     if DbGr.ClassType=TRxDBGrid then
      Memo.SetBounds(0,0,TColumn(GroupCheck.Items.Objects[i]).Width,18);
     if DbGr.ClassType=TDBGrid then
      Memo.SetBounds(0,0,TColumn(GroupCheck.Items.Objects[i]).Width,18);

     Memo:=TfrxMemoView.Create(GroupHeader); Memo.CreateUniqueName;
     Memo.DataSet:=fr3Db;
     if DbGr.ClassType=TDBGridEh then
     Begin
      Memo.DataField:=TDBGridColumnEh(GroupCheck.Items.Objects[i]).FieldName;
      Memo.SetBounds(TDBGridColumnEh(GroupCheck.Items.Objects[i]).Width,0,TDBGridColumnEh(GroupCheck.Items.Objects[i]).Width,18);
     end;
     if DbGr.ClassType=TRxDBGrid then
     Begin
      Memo.DataField:=TColumn(GroupCheck.Items.Objects[i]).FieldName;
      Memo.SetBounds(TColumn(GroupCheck.Items.Objects[i]).Width,0,TColumn(GroupCheck.Items.Objects[i]).Width,18);
     end;
     if DbGr.ClassType=TDBGrid then
     Begin
      Memo.DataField:=TColumn(GroupCheck.Items.Objects[i]).FieldName;
      Memo.SetBounds(TColumn(GroupCheck.Items.Objects[i]).Width,0,TColumn(GroupCheck.Items.Objects[i]).Width,18);
     end;
     Memo.Font.Style:=[fsBold,fsItalic];
     BandTop:=Trunc(GroupHeader.Top+GroupHeader.Height);

     if DbGr.ClassType=TDBGridEh then
      s:=s+(TDBGridColumnEh(GroupCheck.Items.Objects[i])).FieldName+';';
     if DbGr.ClassType=TRxDBGrid then
      s:=s+(TColumn(GroupCheck.Items.Objects[i])).FieldName+';';
     if DbGr.ClassType=TDBGrid then
      s:=s+(TColumn(GroupCheck.Items.Objects[i])).FieldName+';';
    end;
   end;    // for
   delete(s,Length(s),1);
   frmPrintUniversal.MD.SortOnFields(s);
   // Создать Бенд данных
   DataBand:=TfrxMasterData.Create(Page); DataBand.CreateUniqueName;
   DataBand.DataSet:=fr3Db; DataBand.Top:=BandTop+50; DataBand.Height:=18;
   BandTop:=Trunc(DataBand.Top+DataBand.Height);
   // Если необходимо то создать GroupFooter-ы
   if SumGroupCheck.Checked[0] then
   Begin
    for I := 0 to GroupCheck.Items.Count - 1 do    // Iterate
    begin
     if GroupCheck.Checked[i] then
     Begin
      GroupFooter:=TfrxGroupFooter.Create(Page); GroupFooter.CreateUniqueName;
      GroupFooter.Top:=BandTop+50; GroupFooter.Height:=18;
      BandTop:=Trunc(GroupFooter.Top+GroupFooter.Height);
     end;
    end;    // for
   end;
   // создать бенд Футер отчёта
   ReportSum:=TfrxReportSummary.Create(Page); ReportSum.CreateUniqueName;
   ReportSum.Top:=BandTop+50; ReportSum.Height:=20;
   ColLeft:=0;
// для TDBGridEh
   if (dbGr.ClassType=TDBGridEh) then
   for I := 0 to DBEh.Columns.Count - 1 do    // Iterate
   if ColCheck.Checked[i] then
   Begin
    Memo:=TfrxMemoView.Create(Band); Memo.CreateUniqueName;
    Memo.HAlign:=haCenter; Memo.Font.Style:=[fsBold];
    Memo.Text:=DBEh.Columns.Items[i].Title.Caption;
    Memo.SetBounds(ColLeft,0,DbEh.Columns.Items[i].Width,18);
    Memo.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
    Memo:=TfrxMemoView.Create(DataBand);
    Memo.CreateUniqueName;
    Memo.DataSet:=fr3Db;
    Memo.DataField:=DbEh.Columns[i].FieldName;
    if DbEh.Columns.Items[i].Alignment= taRightJustify then
     Memo.HAlign:=frxClass.haRight;
    if DbEh.Columns.Items[i].Alignment= taLeftJustify then
     Memo.HAlign:=frxClass.haLeft;
    if DbEh.Columns.Items[i].Alignment= taCenter then
     Memo.HAlign:=frxClass.haCenter;
    Memo.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
    Memo.DisplayFormat.FormatStr:=DbEh.Columns.Items[i].DisplayFormat;
    Memo.SetBounds(ColLeft,0,DbEh.Columns.Items[i].Width,18);

    Memo:=TfrxMemoView.Create(DataBand);
    Memo.CreateUniqueName;
    Memo.DataSet:=fr3Db;
    Memo.DataField:=DbEh.Columns[i].FieldName;
    if DbEh.Columns.Items[i].Alignment= taRightJustify then
     Memo.HAlign:=frxClass.haRight;
    if DbEh.Columns.Items[i].Alignment= taLeftJustify then
     Memo.HAlign:=frxClass.haLeft;
    if DbEh.Columns.Items[i].Alignment= taCenter then
     Memo.HAlign:=frxClass.haCenter;
    Memo.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
    Memo.DisplayFormat.FormatStr:=DbEh.Columns.Items[i].DisplayFormat;
    Memo.SetBounds(ColLeft,0,DbEh.Columns.Items[i].Width,18);

    if SumCheck.Checked[i] then
    Begin
     MemoSum:=TfrxSysMemoView.Create(ReportSum); MemoSum.CreateUniqueName;
     WS:='[SUM(<fr3Db."'+DbEh.Columns[i].FieldName+'">,'+DataBand.Name+')]';
     MemoSum.Memo.Text:=WS;
     MemoSum.HAlign:=frxClass.haRight;
     MemoSum.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
     MemoSum.Font.Style:=[fsBold];
     MemoSum.SetBounds(ColLeft,0,DbEh.Columns.Items[i].Width,18);
     if SumGroupCheck.Checked[0] then
     Begin
      l:=1;
      for J:=0 to GroupCheck.Items.Count - 1 do    // Iterate
      begin
       if GroupCheck.Checked[J] then
       Begin
        GroupFooter := TfrxGroupFooter(frxReport1.FindObject('GroupFooter'+inttostr(l)));
        inc(l);
        MemoSum:=TfrxSysMemoView.Create(GroupFooter); MemoSum.CreateUniqueName;
        WS:='[SUM(<fr3Db."'+DbEh.Columns[i].FieldName+'">,'+DataBand.Name+')]';
        MemoSum.Memo.Text:=WS;
        MemoSum.HAlign:=frxClass.haRight;
        MemoSum.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
        MemoSum.Font.Style:=[fsBold, fsItalic];
        MemoSum.SetBounds(ColLeft,0,DbEh.Columns.Items[i].Width,18);
       end;
      end;    // for
     end;
    end;

    ColLeft:=ColLeft+DbEh.Columns.Items[i].Width;
   end;    // for
// для TRxDBGrid
   if (dbGr.ClassType=TRxDBGrid) then
   for I := 0 to DbRx.Columns.Count - 1 do    // Iterate
   if ColCheck.Checked[i] then
   Begin
    Memo:=TfrxMemoView.Create(Band); Memo.CreateUniqueName;
    Memo.HAlign:=haCenter; Memo.Font.Style:=[fsBold];
    Memo.Text:=DbRx.Columns.Items[i].Title.Caption;
    Memo.SetBounds(ColLeft,0,DbRx.Columns.Items[i].Width,18);
    Memo.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
    Memo:=TfrxMemoView.Create(DataBand);
    Memo.CreateUniqueName;
    Memo.DataSet:=fr3Db;
    Memo.DataField:=DbRx.Columns[i].FieldName;
    if DbRx.Columns.Items[i].Alignment= taRightJustify then
     Memo.HAlign:=frxClass.haRight;
    if DbRx.Columns.Items[i].Alignment= taLeftJustify then
     Memo.HAlign:=frxClass.haLeft;
    if DbRx.Columns.Items[i].Alignment= taCenter then
     Memo.HAlign:=frxClass.haCenter;
    Memo.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
    //Memo.DisplayFormat.FormatStr:=DbRx.Columns.Items[i].DisplayFormat;
    Memo.SetBounds(ColLeft,0,DbRx.Columns.Items[i].Width,18);

    Memo:=TfrxMemoView.Create(DataBand);
    Memo.CreateUniqueName;
    Memo.DataSet:=fr3Db;
    Memo.DataField:=DbRx.Columns[i].FieldName;
    if DbRx.Columns.Items[i].Alignment= taRightJustify then
     Memo.HAlign:=frxClass.haRight;
    if DbRx.Columns.Items[i].Alignment= taLeftJustify then
     Memo.HAlign:=frxClass.haLeft;
    if DbRx.Columns.Items[i].Alignment= taCenter then
     Memo.HAlign:=frxClass.haCenter;
    Memo.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
    //Memo.DisplayFormat.FormatStr:=DbRx.Columns.Items[i].DisplayFormat;
    Memo.SetBounds(ColLeft,0,DbRx.Columns.Items[i].Width,18);

    if SumCheck.Checked[i] then
    Begin
     MemoSum:=TfrxSysMemoView.Create(ReportSum); MemoSum.CreateUniqueName;
     WS:='[SUM(<fr3Db."'+DbRx.Columns[i].FieldName+'">,'+DataBand.Name+')]';
     MemoSum.Memo.Text:=WS;
     MemoSum.HAlign:=frxClass.haRight;
     MemoSum.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
     MemoSum.Font.Style:=[fsBold];
     MemoSum.SetBounds(ColLeft,0,DbRx.Columns.Items[i].Width,18);
     if SumGroupCheck.Checked[0] then
     Begin
      l:=1;
      for J:=0 to GroupCheck.Items.Count - 1 do    // Iterate
      begin
       if GroupCheck.Checked[J] then
       Begin
        GroupFooter := TfrxGroupFooter(frxReport1.FindObject('GroupFooter'+inttostr(l)));
        inc(l);
        MemoSum:=TfrxSysMemoView.Create(GroupFooter); MemoSum.CreateUniqueName;
        WS:='[SUM(<fr3Db."'+DbRx.Columns[i].FieldName+'">,'+DataBand.Name+')]';
        MemoSum.Memo.Text:=WS;
        MemoSum.HAlign:=frxClass.haRight;
        MemoSum.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
        MemoSum.Font.Style:=[fsBold, fsItalic];
        MemoSum.SetBounds(ColLeft,0,DbRx.Columns.Items[i].Width,18);
       end;
      end;    // for
     end;
    end;

    ColLeft:=ColLeft+DbRx.Columns.Items[i].Width;
   end;    // for
// Для TDBGrid
   if (dbGr.ClassType=TDBGrid) then
   for I := 0 to DbGrClasic.Columns.Count - 1 do    // Iterate
   if ColCheck.Checked[i] then
   Begin
    Memo:=TfrxMemoView.Create(Band); Memo.CreateUniqueName;
    Memo.HAlign:=haCenter; Memo.Font.Style:=[fsBold];
    Memo.Text:=DbGrClasic.Columns.Items[i].Title.Caption;
    Memo.SetBounds(ColLeft,0,DbGrClasic.Columns.Items[i].Width,18);
    Memo.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
    Memo:=TfrxMemoView.Create(DataBand);
    Memo.CreateUniqueName;
    Memo.DataSet:=fr3Db;
    Memo.DataField:=DbGrClasic.Columns[i].FieldName;
    if DbGrClasic.Columns.Items[i].Alignment= taRightJustify then
     Memo.HAlign:=frxClass.haRight;
    if DbGrClasic.Columns.Items[i].Alignment= taLeftJustify then
     Memo.HAlign:=frxClass.haLeft;
    if DbGrClasic.Columns.Items[i].Alignment= taCenter then
     Memo.HAlign:=frxClass.haCenter;
    Memo.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
    //Memo.DisplayFormat.FormatStr:=DbGrClasic.Columns.Items[i].DisplayFormat;
    Memo.SetBounds(ColLeft,0,DbGrClasic.Columns.Items[i].Width,18);

    Memo:=TfrxMemoView.Create(DataBand);
    Memo.CreateUniqueName;
    Memo.DataSet:=fr3Db;
    Memo.DataField:=DbGrClasic.Columns[i].FieldName;
    if DbGrClasic.Columns.Items[i].Alignment= taRightJustify then
     Memo.HAlign:=frxClass.haRight;
    if DbGrClasic.Columns.Items[i].Alignment= taLeftJustify then
     Memo.HAlign:=frxClass.haLeft;
    if DbGrClasic.Columns.Items[i].Alignment= taCenter then
     Memo.HAlign:=frxClass.haCenter;
    Memo.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
    //Memo.DisplayFormat.FormatStr:=DbGrClasic.Columns.Items[i].DisplayFormat;
    Memo.SetBounds(ColLeft,0,DbGrClasic.Columns.Items[i].Width,18);

    if SumCheck.Checked[i] then
    Begin
     MemoSum:=TfrxSysMemoView.Create(ReportSum); MemoSum.CreateUniqueName;
     WS:='[SUM(<fr3Db."'+DbGrClasic.Columns[i].FieldName+'">,'+DataBand.Name+')]';
     MemoSum.Memo.Text:=WS;
     MemoSum.HAlign:=frxClass.haRight;
     MemoSum.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
     MemoSum.Font.Style:=[fsBold];
     MemoSum.SetBounds(ColLeft,0,DbGrClasic.Columns.Items[i].Width,18);
     if SumGroupCheck.Checked[0] then
     Begin
      l:=1;
      for J:=0 to GroupCheck.Items.Count - 1 do    // Iterate
      begin
       if GroupCheck.Checked[J] then
       Begin
        GroupFooter := TfrxGroupFooter(frxReport1.FindObject('GroupFooter'+inttostr(l)));
        inc(l);
        MemoSum:=TfrxSysMemoView.Create(GroupFooter); MemoSum.CreateUniqueName;
        WS:='[SUM(<fr3Db."'+DbGrClasic.Columns[i].FieldName+'">,'+DataBand.Name+')]';
        MemoSum.Memo.Text:=WS;
        MemoSum.HAlign:=frxClass.haRight;
        MemoSum.Frame.Typ:=[ftLeft, ftRight, ftTop, ftBottom];
        MemoSum.Font.Style:=[fsBold, fsItalic];
        MemoSum.SetBounds(ColLeft,0,DbGrClasic.Columns.Items[i].Width,18);
       end;
      end;    // for
     end;
    end;

    ColLeft:=ColLeft+DbGrClasic.Columns.Items[i].Width;
   end;    // for
// Сохранить и вывести на печать
  frxReport1.SaveToFile('qwer.fr3');
  frxReport1.ShowReport(true);
  end;
 Finally
  frmPrintUniversal.Free;
 end;
end;

Procedure SendToMD(DBGr2: TObject);
Var
  I,J: Integer;
Begin
// процедура заганяет в MD данные из грида
 if DBGr2.ClassType=TDBGridEh then
 Begin
  frmPrintUniversal.MD.Close;
  frmPrintUniversal.MD.FieldDefs.Clear;
  frmPrintUniversal.MD.CopyStructure((DBGr2 as TDBGridEh).DataSource.DataSet);
  frmPrintUniversal.MD.Open;
  (DBGr2 as TDBGridEh).DataSource.DataSet.DisableControls;
  (DBGr2 as TDBGridEh).DataSource.DataSet.First;
  if (DBGr2 as TDBGridEh).SelectedRows.Count=0 then
  while not((DBGr2 as TDBGridEh).DataSource.DataSet.Eof) do
  begin
   frmPrintUniversal.MD.Append;
   for J := 0 to (DBGr2 as TDBGridEh).DataSource.DataSet.FieldCount - 1 do    // Iterate
   begin
    frmPrintUniversal.MD.Fields.Fields[j].Value:=(DBGr2 as TDBGridEh).DataSource.DataSet.Fields.Fields[J].Value;
   end;    // for
   frmPrintUniversal.MD.Post;
   (DBGr2 as TDBGridEh).DataSource.DataSet.Next;
  end;    // while
  if (DBGr2 as TDBGridEh).SelectedRows.Count>0 then
  for i:=0 to (DBGr2 as TDBGridEh).SelectedRows.Count-1 do
  begin
   frmPrintUniversal.MD.Append;
   for J := 0 to (DBGr2 as TDBGridEh).DataSource.DataSet.FieldCount - 1 do    // Iterate
   begin
    frmPrintUniversal.MD.Fields.Fields[j].Value:=(DBGr2 as TDBGridEh).DataSource.DataSet.Fields.Fields[J].Value;
   end;    // for
   frmPrintUniversal.MD.Post;
   (DBGr2 as TDBGridEh).DataSource.DataSet.GotoBookmark(pointer((DBGr2 as TDBGridEh).SelectedRows.Items[i]));
  end;
  (DBGr2 as TDBGridEh).DataSource.DataSet.EnableControls;
 end;
////////////////////////////////
 if DBGr2.ClassType=TRxDBGrid then
 Begin
  frmPrintUniversal.MD.Close;
  frmPrintUniversal.MD.FieldDefs.Clear;
  frmPrintUniversal.MD.CopyStructure((DBGr2 as TRxDBGrid).DataSource.DataSet);
  frmPrintUniversal.MD.Open;
  (DBGr2 as TRxDBGrid).DataSource.DataSet.DisableControls;
  (DBGr2 as TRxDBGrid).DataSource.DataSet.First;
  if (DBGr2 as TRxDBGrid).SelectedRows.Count=0 then
  while not((DBGr2 as TRxDBGrid).DataSource.DataSet.Eof) do
  begin
   frmPrintUniversal.MD.Append;
   for J := 0 to (DBGr2 as TRxDBGrid).DataSource.DataSet.FieldCount - 1 do    // Iterate
   begin
    frmPrintUniversal.MD.Fields.Fields[j].Value:=(DBGr2 as TRxDBGrid).DataSource.DataSet.Fields.Fields[J].Value;
   end;    // for
   frmPrintUniversal.MD.Post;
   (DBGr2 as TRxDBGrid).DataSource.DataSet.Next;
  end;    // while
  if (DBGr2 as TRxDBGrid).SelectedRows.Count>0 then
  for i:=0 to (DBGr2 as TRxDBGrid).SelectedRows.Count-1 do
  begin
   frmPrintUniversal.MD.Append;
   for J := 0 to (DBGr2 as TRxDBGrid).DataSource.DataSet.FieldCount - 1 do    // Iterate
   begin
    frmPrintUniversal.MD.Fields.Fields[j].Value:=(DBGr2 as TRxDBGrid).DataSource.DataSet.Fields.Fields[J].Value;
   end;    // for
   frmPrintUniversal.MD.Post;
   (DBGr2 as TRxDBGrid).DataSource.DataSet.GotoBookmark(pointer((DBGr2 as TRxDBGrid).SelectedRows.Items[i]));
  end;
  (DBGr2 as TRxDBGrid).DataSource.DataSet.EnableControls;
 end;
//////////////////////////////////////
 if DBGr2.ClassType=TDBGrid then
 Begin
  frmPrintUniversal.MD.Close;
  frmPrintUniversal.MD.FieldDefs.Clear;
  frmPrintUniversal.MD.CopyStructure((DBGr2 as TDBGrid).DataSource.DataSet);
  frmPrintUniversal.MD.Open;
  (DBGr2 as TDBGrid).DataSource.DataSet.DisableControls;
  (DBGr2 as TDBGrid).DataSource.DataSet.First;
  if (DBGr2 as TDBGrid).SelectedRows.Count=0 then
  while not((DBGr2 as TDBGrid).DataSource.DataSet.Eof) do
  begin
   frmPrintUniversal.MD.Append;
   for J := 0 to (DBGr2 as TDBGrid).DataSource.DataSet.FieldCount - 1 do    // Iterate
   begin
    frmPrintUniversal.MD.Fields.Fields[j].Value:=(DBGr2 as TDBGrid).DataSource.DataSet.Fields.Fields[J].Value;
   end;    // for
   frmPrintUniversal.MD.Post;
   (DBGr2 as TDBGrid).DataSource.DataSet.Next;
  end;    // while
  if (DBGr2 as TDBGrid).SelectedRows.Count>0 then
  for i:=0 to (DBGr2 as TDBGrid).SelectedRows.Count-1 do
  begin
   frmPrintUniversal.MD.Append;
   for J := 0 to (DBGr2 as TDBGrid).DataSource.DataSet.FieldCount - 1 do    // Iterate
   begin
    frmPrintUniversal.MD.Fields.Fields[j].Value:=(DBGr2 as TDBGrid).DataSource.DataSet.Fields.Fields[J].Value;
   end;    // for
   frmPrintUniversal.MD.Post;
   (DBGr2 as TDBGrid).DataSource.DataSet.GotoBookmark(pointer((DBGr2 as TDBGrid).SelectedRows.Items[i]));
  end;
  (DBGr2 as TDBGrid).DataSource.DataSet.EnableControls;
 end;
end;

procedure TfrmPrintUniversal.AcUpExecute(Sender: TObject);
 var i:byte;
begin
 if ActiveControl = GroupCheck then
 Begin
  i:=GroupCheck.ItemIndex;
  if i<>0 then
  Begin
   GroupCheck.Items.Move(i,i-1);
   GroupCheck.Selected[i-1]:=true;
  end;
 end;
end;

procedure TfrmPrintUniversal.AcDownExecute(Sender: TObject);
 var i:byte;
begin
 if ActiveControl = GroupCheck then
 Begin
  i:=GroupCheck.ItemIndex;
  if i<>GroupCheck.Items.Count-1 then
  Begin
   GroupCheck.Items.Move(i,i+1);
   GroupCheck.Selected[i+1]:=true;
  end;
 end;
end;

procedure TfrmPrintUniversal.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
AcUp.Enabled:=ActiveControl = GroupCheck;
AcDown.Enabled:=ActiveControl = GroupCheck;
end;

procedure TfrmPrintUniversal.GroupCheckMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 if Button = mbLeft then
 Begin
  moving:=true;
  ItemMov:=GroupCheck.ItemIndex;
 end;
end;

procedure TfrmPrintUniversal.GroupCheckMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 moving:=false;
end;

procedure TfrmPrintUniversal.GroupCheckMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
if moving then
Begin
 if Y<GroupCheck.ItemRect(ItemMov).Top then
 Begin
  if ItemMov<>0 then
  Begin
   GroupCheck.Items.Move(ItemMov,ItemMov-1);
   ItemMov:=ItemMov-1;
   GroupCheck.Selected[ItemMov]:=true;
  end;
 end
 else
 if Y>GroupCheck.ItemRect(ItemMov).Top+13 then
 Begin
  if ItemMov<>GroupCheck.Items.Count-1 then
  Begin
   GroupCheck.Items.Move(ItemMov,ItemMov+1);
   ItemMov:=ItemMov+1;
   GroupCheck.Selected[ItemMov]:=true;
  end;
 end;
end;
end;

procedure TfrmPrintUniversal.ColCheckKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to ColCheck.Items.Count-1 do
                ColCheck.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to ColCheck.Items.Count-1 do
                ColCheck.Checked[i]:=True;
              end;
 end;
end;

procedure TfrmPrintUniversal.SumCheckKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to SumCheck.Items.Count-1 do
                SumCheck.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to SumCheck.Items.Count-1 do
                SumCheck.Checked[i]:=True;
              end;
 end;
end;

end.
