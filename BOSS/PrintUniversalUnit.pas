unit PrintUniversalUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frxClass, frxDBSet, RXDBCtrl, DBGridEh, Grids, DBGrids, StdCtrls,
  CheckLst, ExtCtrls, ActnList, ImgList, Buttons, frxExportPDF,
  frxExportRTF, frxExportXLS, frxExportHTML, frxExportTXT;

type
  TfrmPrintUniversal = class(TForm)
    Memo1: TMemo;
    fr3Db: TfrxDBDataset;
    Panel1: TPanel;
    Panel2: TPanel;
    SumCheck: TCheckListBox;
    Panel3: TPanel;
    ColCheck: TCheckListBox;
    Label1: TLabel;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    rgOrient: TRadioGroup;
    frxReport1: TfrxReport;
    frxTXTExport1: TfrxTXTExport;
    frxHTMLExport1: TfrxHTMLExport;
    frxXLSExport1: TfrxXLSExport;
    frxRTFExport1: TfrxRTFExport;
    frxPDFExport1: TfrxPDFExport;
    Splitter1: TSplitter;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrintUniversal: TfrmPrintUniversal;

  Procedure PrintToFr3(DbGr:TObject; Title1,Title2:String);

implementation

uses DB;

{$R *.dfm}

Procedure PrintToFr3(DbGr:TObject; Title1,Title2:String);
Var DbEh:TDBGridEh;
    DbGrClasic:TDBGrid;
    DbRx:TRxDBGrid;
    Alig, orient, varWig:string;
    I,J,ColLeft: Integer;
Begin
 if DbGr is TDBGrid then
 Begin
  DbGrClasic:=(DbGr as TDBGrid);
  try
   frmPrintUniversal:=TfrmPrintUniversal.Create(Application);
   frmPrintUniversal.ColCheck.Items.Clear;
   frmPrintUniversal.SumCheck.Items.Clear;
   for I := 0 to DbGrClasic.Columns.Count - 1 do    // Iterate
   begin
    frmPrintUniversal.ColCheck.Items.Add(DbGrClasic.Columns.Items[i].Title.Caption);
    frmPrintUniversal.ColCheck.Checked[i]:=DbGrClasic.Columns.Items[i].Visible;
    frmPrintUniversal.SumCheck.Items.Add(DbGrClasic.Columns.Items[i].Title.Caption);
    frmPrintUniversal.SumCheck.Checked[i]:=false;
   end;
   frmPrintUniversal.ShowModal;
   if frmPrintUniversal.ModalResult <> mrOk then Exit;
   With frmPrintUniversal do
   Begin
    fr3Db.DataSet:=DbGrClasic.DataSource.DataSet;
    Memo1.Lines.Add('<?xml version="1.0" encoding="utf-8"?>');
    Memo1.Lines.Add('<TfrxReport Name="" DotMatrixReport="False" EngineOptions.MaxMemSize="10000000" IniFile="\Software\Fast Reports" PreviewOptions.Buttons="2047" PreviewOptions.Zoom="1"'+
                    ' PrintOptions.Printer="Default" ReportOptions.CreateDate="38723,492538206" ReportOptions.Description.Text="" ReportOptions.LastChange="38723,5013335185"'+
                    ' ScriptLanguage="PascalScript" ScriptText.Text="begin&#13;&#10;&#13;&#10;end."'+
                    ' PropData="044C656674024803546F7002480844617461736574730E010744617461536574071766726D5072696E74556E6976657273616C2E66723344620B446174615365744E616D65060566723344620000095661726961626C65730E00055374796C650E00">');
    if rgOrient.ItemIndex=0 then
    Begin
     varWig:='1046,92981';
     orient:='PaperWidth="210" PaperHeight="297"';
    end
    else
    Begin
     orient:='Orientation="poLandscape" PaperWidth="297" PaperHeight="210"';
     varWig:='697,89775';
    end;
    Memo1.Lines.Add('  <TfrxReportPage Name="Page1" '+orient+' PaperSize="9" LeftMargin="10" RightMargin="10" TopMargin="10" BottomMargin="10" ColumnWidth="0" ColumnPositions.Text="" HGuides.Text="" VGuides.Text="">');
    Memo1.Lines.Add('    <TfrxReportTitle Name="ReportTitle1" GroupIndex="0" Height="60,47248" Left="0" Top="18,89765" Width="718,009912533334">');
    Memo1.Lines.Add('      <TfrxMemoView Name="Memo1" GroupIndex="0" Left="15" Top="3,77953" Width="690" Height="18,89765" StretchMode="smActualHeight" Memo.Text="'+Title1+'"/>');
    Memo1.Lines.Add('      <TfrxMemoView Name="Memo2" GroupIndex="0" Left="15,11812" Top="26,45671" Width="'+varWig+'" Height="22,67718" StretchMode="smActualHeight" Memo.Text="'+Title2+'"/>');
    Memo1.Lines.Add('    </TfrxReportTitle>');
    Memo1.Lines.Add('    <TfrxPageHeader Name="PageHeader1" GroupIndex="0" Height="18,89765" Left="0" Top="102,04731" Width="'+varWig+'" Stretched="True">');
    // Переписать колумны
    J:=3;
    ColLeft:=10;
    for I := 0 to DbGrClasic.Columns.Count - 1 do    // Iterate
    begin
     if ColCheck.Checked[i] then
     Begin
      Memo1.Lines.Add('      <TfrxMemoView Name="Memo'+inttostr(j)+'" GroupIndex="0" Left="'+inttostr(Colleft)+'" Top="0" Width="'+inttostr(DbGrClasic.Columns.Items[i].Width)+'" Height="18,89765" StretchMode="smMaxHeight"'+
                             ' DataSet="fr3Db" DataSetName="fr3Db" Font.Charset="1" Font.Color="0" Font.Height="-12" Font.Name="Arial" Font.Style="1" Frame.Typ="15" HAlign="haCenter" Memo.Text="'+DbGrClasic.Columns.Items[i].Title.Caption+'" ParentFont="False"/>');
      inc(J);
      ColLeft:=ColLeft+DbGrClasic.Columns.Items[i].Width;
     end;
    end;    // for
    Memo1.Lines.Add('    </TfrxPageHeader>');
    Memo1.Lines.Add('    <TfrxMasterData Name="MasterData1" GroupIndex="0" Height="18,89765" Left="0" Top="181,41744" Width="'+varWig+'" ColumnWidth="0" ColumnGap="0" DataSet="fr3Db" DataSetName="fr3Db" RowCount="0">');
    ColLeft:=10;
    for I := 0 to DbGrClasic.Columns.Count - 1 do    // Iterate
    begin
     if ColCheck.Checked[i] then
     Begin
     if DbGrClasic.Columns.Items[i].Alignment=taRightJustify then Alig:='haRight';
     if DbGrClasic.Columns.Items[i].Alignment=taLeftJustify then Alig:='haLeft';
     if DbGrClasic.Columns.Items[i].Alignment=taCenter then Alig:='haCenter';
     Memo1.Lines.Add('      <TfrxMemoView Name="Memo'+inttostr(J)+'" GroupIndex="0" Left="'+inttostr(ColLeft)+'" Top="0" Width="'+inttostr(DbGrClasic.Columns.Items[i].Width)+'" Height="18,89765" '+
                            'DataField="'+DbGrClasic.Columns.Items[i].FieldName+'" DataSet="fr3Db" DataSetName="fr3Db" Frame.Typ="15" HAlign="'+Alig+'" Memo.Text="[fr3Db.&#34;'+DbGrClasic.Columns.Items[i].FieldName+'&#34;]"/>');
        inc(J);
        ColLeft:=ColLeft+DbGrClasic.Columns.Items[i].Width;
     end;
    end;    // for
    Memo1.Lines.Add('    </TfrxMasterData>');
    ColLeft:=10;
    J:=1;
    Memo1.Lines.Add('    <TfrxReportSummary Name="ReportSummary1" GroupIndex="0" Height="18,89765" Left="0" Top="260,78757" Width="'+varWig+'">');
    for I := 0 to SumCheck.Items.Count - 1 do    // Iterate
    begin
     if (SumCheck.Checked[i]) and (ColCheck.Checked[i]) then
     Begin
      if DbGrClasic.Columns.Items[i].Alignment=taRightJustify then Alig:='haRight';
      if DbGrClasic.Columns.Items[i].Alignment=taLeftJustify then Alig:='haLeft';
      if DbGrClasic.Columns.Items[i].Alignment=taCenter then Alig:='haCenter';
      Memo1.Lines.Add('      <TfrxSysMemoView Name="SysMemo'+inttostr(J)+'" GroupIndex="0" Left="'+inttostr(ColLeft)+'" Top="0" Width="'+inttostr(DbGrClasic.Columns.Items[i].Width)+'" Height="18,89765" '+
                           'DisplayFormat.DecimalSeparator="," DisplayFormat.FormatStr="%2.2n" DisplayFormat.Kind="fkNumeric" Frame.Typ="15" HAlign="'+Alig+'" Memo.Text="[SUM(&#60;fr3Db.&#34;'+DbGrClasic.Columns.Items[i].FieldName+'&#34;&#62;,MasterData1)]"/>');
      inc(J);
     end;
     ColLeft:=ColLeft+DbGrClasic.Columns.Items[i].Width;
    end;    // for
    Memo1.Lines.Add('    </TfrxReportSummary>');
    Memo1.Lines.Add('  </TfrxReportPage>');
    Memo1.Lines.Add('</TfrxReport>');
    Memo1.Lines.SaveToFile(ExtractFilePath(Application.ExeName)+'Temp.fr3');
    frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'Temp.fr3');
    frxReport1.ShowReport(true);
    DeleteFile(ExtractFilePath(Application.ExeName)+'Temp.fr3');
   end;
  Finally
   frmPrintUniversal.Free;
  end;
 end;

 if (DbGr is TDBGridEh) then
 Begin
  DbEh:=(DbGr as TDBGridEh);
  try
   frmPrintUniversal:=TfrmPrintUniversal.Create(Application);
   frmPrintUniversal.ColCheck.Items.Clear;
   frmPrintUniversal.SumCheck.Items.Clear;
   for I := 0 to DbEh.Columns.Count - 1 do    // Iterate
   begin
    frmPrintUniversal.ColCheck.Items.Add(DbEh.Columns.Items[i].Title.Caption);
    frmPrintUniversal.ColCheck.Checked[i]:=DbEh.Columns.Items[i].Visible;
    frmPrintUniversal.SumCheck.Items.Add(DbEh.Columns.Items[i].Title.Caption);
    frmPrintUniversal.SumCheck.Checked[i]:=TDBGridColumnEh(DbEh.Columns.Items[i]).Footer.ValueType = fvtSum;
   end;
   frmPrintUniversal.ShowModal;
   if frmPrintUniversal.ModalResult <> mrOk then Exit;
   With frmPrintUniversal do
   Begin
    fr3Db.DataSet:=DbEh.DataSource.DataSet;
    Memo1.Lines.Add('<?xml version="1.0" encoding="utf-8"?>');
    Memo1.Lines.Add('<TfrxReport Name="" DotMatrixReport="False" EngineOptions.MaxMemSize="10000000" IniFile="\Software\Fast Reports" PreviewOptions.Buttons="2047" PreviewOptions.Zoom="1"'+
                    ' PrintOptions.Printer="Default" ReportOptions.CreateDate="38723,492538206" ReportOptions.Description.Text="" ReportOptions.LastChange="38723,5013335185"'+
                    ' ScriptLanguage="PascalScript" ScriptText.Text="begin&#13;&#10;&#13;&#10;end."'+
                    ' PropData="044C656674024803546F7002480844617461736574730E010744617461536574071766726D5072696E74556E6976657273616C2E66723344620B446174615365744E616D65060566723344620000095661726961626C65730E00055374796C650E00">');
    if rgOrient.ItemIndex=0 then
    Begin
     varWig:='1046,92981';
     orient:='PaperWidth="210" PaperHeight="297"';
    end
    else
    Begin
     orient:='Orientation="poLandscape" PaperWidth="297" PaperHeight="210"';
     varWig:='697,89775';
    end;
    Memo1.Lines.Add('  <TfrxReportPage Name="Page1" '+orient+' PaperSize="9" LeftMargin="10" RightMargin="10" TopMargin="10" BottomMargin="10" ColumnWidth="0" ColumnPositions.Text="" HGuides.Text="" VGuides.Text="">');
    Memo1.Lines.Add('    <TfrxReportTitle Name="ReportTitle1" GroupIndex="0" Height="60,47248" Left="0" Top="18,89765" Width="718,009912533334">');
    Memo1.Lines.Add('      <TfrxMemoView Name="Memo1" GroupIndex="0" Left="15" Top="3,77953" Width="690" Height="18,89765" StretchMode="smActualHeight" Memo.Text="'+Title1+'"/>');
    Memo1.Lines.Add('      <TfrxMemoView Name="Memo2" GroupIndex="0" Left="15,11812" Top="26,45671" Width="'+varWig+'" Height="22,67718" StretchMode="smActualHeight" Memo.Text="'+Title2+'"/>');
    Memo1.Lines.Add('    </TfrxReportTitle>');
    Memo1.Lines.Add('    <TfrxPageHeader Name="PageHeader1" GroupIndex="0" Height="18,89765" Left="0" Top="102,04731" Width="'+varWig+'" Stretched="True">');
    // Переписать колумны
    J:=3;
    ColLeft:=10;
    for I := 0 to DbEh.Columns.Count - 1 do    // Iterate
    begin
     if ColCheck.Checked[i] then
     Begin
      Memo1.Lines.Add('      <TfrxMemoView Name="Memo'+inttostr(j)+'" GroupIndex="0" Left="'+inttostr(Colleft)+'" Top="0" Width="'+inttostr(DbEh.Columns.Items[i].Width)+'" Height="18,89765" StretchMode="smMaxHeight"'+
                             ' DataSet="fr3Db" DataSetName="fr3Db" Font.Charset="1" Font.Color="0" Font.Height="-12" Font.Name="Arial" Font.Style="1" Frame.Typ="15" HAlign="haCenter" Memo.Text="'+DbEh.Columns.Items[i].Title.Caption+'" ParentFont="False"/>');
      inc(J);
      ColLeft:=ColLeft+Dbeh.Columns.Items[i].Width;
     end;
    end;    // for
    Memo1.Lines.Add('    </TfrxPageHeader>');
    Memo1.Lines.Add('    <TfrxMasterData Name="MasterData1" GroupIndex="0" Height="18,89765" Left="0" Top="181,41744" Width="'+varWig+'" ColumnWidth="0" ColumnGap="0" DataSet="fr3Db" DataSetName="fr3Db" RowCount="0">');
    ColLeft:=10;
    for I := 0 to DbEh.Columns.Count - 1 do    // Iterate
    begin
     if ColCheck.Checked[i] then
     Begin
     if Dbeh.Columns.Items[i].Alignment=taRightJustify then Alig:='haRight';
     if Dbeh.Columns.Items[i].Alignment=taLeftJustify then Alig:='haLeft';
     if Dbeh.Columns.Items[i].Alignment=taCenter then Alig:='haCenter';
     Memo1.Lines.Add('      <TfrxMemoView Name="Memo'+inttostr(J)+'" GroupIndex="0" Left="'+inttostr(ColLeft)+'" Top="0" Width="'+inttostr(DbEh.Columns.Items[i].Width)+'" Height="18,89765" '+
                            'DataField="'+Dbeh.Columns.Items[i].FieldName+'" DataSet="fr3Db" DataSetName="fr3Db" Frame.Typ="15" HAlign="'+Alig+'" Memo.Text="[fr3Db.&#34;'+Dbeh.Columns.Items[i].FieldName+'&#34;]"/>');
        inc(J);
        ColLeft:=ColLeft+Dbeh.Columns.Items[i].Width;
     end;
    end;    // for
    Memo1.Lines.Add('    </TfrxMasterData>');
    ColLeft:=10;
    J:=1;
    Memo1.Lines.Add('    <TfrxReportSummary Name="ReportSummary1" GroupIndex="0" Height="18,89765" Left="0" Top="260,78757" Width="'+varWig+'">');
    for I := 0 to SumCheck.Items.Count - 1 do    // Iterate
    begin
     if (SumCheck.Checked[i]) and (ColCheck.Checked[i]) then
     Begin
      if Dbeh.Columns.Items[i].Alignment=taRightJustify then Alig:='haRight';
      if Dbeh.Columns.Items[i].Alignment=taLeftJustify then Alig:='haLeft';
      if Dbeh.Columns.Items[i].Alignment=taCenter then Alig:='haCenter';
      Memo1.Lines.Add('      <TfrxSysMemoView Name="SysMemo'+inttostr(J)+'" GroupIndex="0" Left="'+inttostr(ColLeft)+'" Top="0" Width="'+inttostr(DbEh.Columns.Items[i].Width)+'" Height="18,89765" '+
                           'DisplayFormat.DecimalSeparator="," DisplayFormat.FormatStr="%2.2n" DisplayFormat.Kind="fkNumeric" Frame.Typ="15" HAlign="'+Alig+'" Memo.Text="[SUM(&#60;fr3Db.&#34;'+Dbeh.Columns.Items[i].FieldName+'&#34;&#62;,MasterData1)]"/>');
      inc(J);
     end;
     ColLeft:=ColLeft+Dbeh.Columns.Items[i].Width;
    end;    // for
    Memo1.Lines.Add('    </TfrxReportSummary>');
    Memo1.Lines.Add('  </TfrxReportPage>');
    Memo1.Lines.Add('</TfrxReport>');
    Memo1.Lines.SaveToFile(ExtractFilePath(Application.ExeName)+'Temp.fr3');
    frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'Temp.fr3');
    frxReport1.ShowReport(true);
    DeleteFile(ExtractFilePath(Application.ExeName)+'Temp.fr3');
   end;
  Finally
   frmPrintUniversal.Free;
  end;
 end;

 if DbGr is TRxDBGrid then
 Begin
  DbRx:=(DbGr as TRxDBGrid);
  try
   frmPrintUniversal:=TfrmPrintUniversal.Create(Application);
   frmPrintUniversal.ColCheck.Items.Clear;
   frmPrintUniversal.SumCheck.Items.Clear;
   for I := 0 to DbRx.Columns.Count - 1 do    // Iterate
   begin
    frmPrintUniversal.ColCheck.Items.Add(DbRx.Columns.Items[i].Title.Caption);
    frmPrintUniversal.ColCheck.Checked[i]:=DbRx.Columns.Items[i].Visible;
    frmPrintUniversal.SumCheck.Items.Add(DbRx.Columns.Items[i].Title.Caption);
    frmPrintUniversal.SumCheck.Checked[i]:=false;
   end;
   frmPrintUniversal.ShowModal;
   if frmPrintUniversal.ModalResult <> mrOk then Exit;
   With frmPrintUniversal do
   Begin
    fr3Db.DataSet:=DbRx.DataSource.DataSet;
    Memo1.Lines.Add('<?xml version="1.0" encoding="utf-8"?>');
    Memo1.Lines.Add('<TfrxReport Name="" DotMatrixReport="False" EngineOptions.MaxMemSize="10000000" IniFile="\Software\Fast Reports" PreviewOptions.Buttons="2047" PreviewOptions.Zoom="1"'+
                    ' PrintOptions.Printer="Default" ReportOptions.CreateDate="38723,492538206" ReportOptions.Description.Text="" ReportOptions.LastChange="38723,5013335185"'+
                    ' ScriptLanguage="PascalScript" ScriptText.Text="begin&#13;&#10;&#13;&#10;end."'+
                    ' PropData="044C656674024803546F7002480844617461736574730E010744617461536574071766726D5072696E74556E6976657273616C2E66723344620B446174615365744E616D65060566723344620000095661726961626C65730E00055374796C650E00">');
    if rgOrient.ItemIndex=0 then
    Begin
     varWig:='1046,92981';
     orient:='PaperWidth="210" PaperHeight="297"';
    end
    else
    Begin
     orient:='Orientation="poLandscape" PaperWidth="297" PaperHeight="210"';
     varWig:='697,89775';
    end;
    Memo1.Lines.Add('  <TfrxReportPage Name="Page1" '+orient+' PaperSize="9" LeftMargin="10" RightMargin="10" TopMargin="10" BottomMargin="10" ColumnWidth="0" ColumnPositions.Text="" HGuides.Text="" VGuides.Text="">');
    Memo1.Lines.Add('    <TfrxReportTitle Name="ReportTitle1" GroupIndex="0" Height="60,47248" Left="0" Top="18,89765" Width="718,009912533334">');
    Memo1.Lines.Add('      <TfrxMemoView Name="Memo1" GroupIndex="0" Left="15" Top="3,77953" Width="690" Height="18,89765" StretchMode="smActualHeight" Memo.Text="'+Title1+'"/>');
    Memo1.Lines.Add('      <TfrxMemoView Name="Memo2" GroupIndex="0" Left="15,11812" Top="26,45671" Width="'+varWig+'" Height="22,67718" StretchMode="smActualHeight" Memo.Text="'+Title2+'"/>');
    Memo1.Lines.Add('    </TfrxReportTitle>');
    Memo1.Lines.Add('    <TfrxPageHeader Name="PageHeader1" GroupIndex="0" Height="18,89765" Left="0" Top="102,04731" Width="'+varWig+'" Stretched="True">');
    // Переписать колумны
    J:=3;
    ColLeft:=10;
    for I := 0 to DbRx.Columns.Count - 1 do    // Iterate
    begin
     if ColCheck.Checked[i] then
     Begin
      Memo1.Lines.Add('      <TfrxMemoView Name="Memo'+inttostr(j)+'" GroupIndex="0" Left="'+inttostr(Colleft)+'" Top="0" Width="'+inttostr(DbRx.Columns.Items[i].Width)+'" Height="18,89765" StretchMode="smMaxHeight"'+
                             ' DataSet="fr3Db" DataSetName="fr3Db" Font.Charset="1" Font.Color="0" Font.Height="-12" Font.Name="Arial" Font.Style="1" Frame.Typ="15" HAlign="haCenter" Memo.Text="'+DbRx.Columns.Items[i].Title.Caption+'" ParentFont="False"/>');
      inc(J);
      ColLeft:=ColLeft+DbRx.Columns.Items[i].Width;
     end;
    end;    // for
    Memo1.Lines.Add('    </TfrxPageHeader>');
    Memo1.Lines.Add('    <TfrxMasterData Name="MasterData1" GroupIndex="0" Height="18,89765" Left="0" Top="181,41744" Width="'+varWig+'" ColumnWidth="0" ColumnGap="0" DataSet="fr3Db" DataSetName="fr3Db" RowCount="0">');
    ColLeft:=10;
    for I := 0 to DbRx.Columns.Count - 1 do    // Iterate
    begin
     if ColCheck.Checked[i] then
     Begin
     if DbRx.Columns.Items[i].Alignment=taRightJustify then Alig:='haRight';
     if DbRx.Columns.Items[i].Alignment=taLeftJustify then Alig:='haLeft';
     if DbRx.Columns.Items[i].Alignment=taCenter then Alig:='haCenter';
     Memo1.Lines.Add('      <TfrxMemoView Name="Memo'+inttostr(J)+'" GroupIndex="0" Left="'+inttostr(ColLeft)+'" Top="0" Width="'+inttostr(DbRx.Columns.Items[i].Width)+'" Height="18,89765" '+
                            'DataField="'+DbRx.Columns.Items[i].FieldName+'" DataSet="fr3Db" DataSetName="fr3Db" Frame.Typ="15" HAlign="'+Alig+'" Memo.Text="[fr3Db.&#34;'+DbRx.Columns.Items[i].FieldName+'&#34;]"/>');
        inc(J);
        ColLeft:=ColLeft+DbRx.Columns.Items[i].Width;
     end;
    end;    // for
    Memo1.Lines.Add('    </TfrxMasterData>');
    ColLeft:=10;
    J:=1;
    Memo1.Lines.Add('    <TfrxReportSummary Name="ReportSummary1" GroupIndex="0" Height="18,89765" Left="0" Top="260,78757" Width="'+varWig+'">');
    for I := 0 to SumCheck.Items.Count - 1 do    // Iterate
    begin
     if (SumCheck.Checked[i]) and (ColCheck.Checked[i]) then
     Begin
      if DbRx.Columns.Items[i].Alignment=taRightJustify then Alig:='haRight';
      if DbRx.Columns.Items[i].Alignment=taLeftJustify then Alig:='haLeft';
      if DbRx.Columns.Items[i].Alignment=taCenter then Alig:='haCenter';
      Memo1.Lines.Add('      <TfrxSysMemoView Name="SysMemo'+inttostr(J)+'" GroupIndex="0" Left="'+inttostr(ColLeft)+'" Top="0" Width="'+inttostr(DbRx.Columns.Items[i].Width)+'" Height="18,89765" '+
                           'DisplayFormat.DecimalSeparator="," DisplayFormat.FormatStr="%2.2n" DisplayFormat.Kind="fkNumeric" Frame.Typ="15" HAlign="'+Alig+'" Memo.Text="[SUM(&#60;fr3Db.&#34;'+DbRx.Columns.Items[i].FieldName+'&#34;&#62;,MasterData1)]"/>');
      inc(J);
     end;
     ColLeft:=ColLeft+DbRx.Columns.Items[i].Width;
    end;    // for
    Memo1.Lines.Add('    </TfrxReportSummary>');
    Memo1.Lines.Add('  </TfrxReportPage>');
    Memo1.Lines.Add('</TfrxReport>');
    Memo1.Lines.SaveToFile(ExtractFilePath(Application.ExeName)+'Temp.fr3');
    frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'Temp.fr3');
    frxReport1.ShowReport(true);
    DeleteFile(ExtractFilePath(Application.ExeName)+'Temp.fr3');
   end;
  Finally
   frmPrintUniversal.Free;
  end;
 end;
end;

end.
