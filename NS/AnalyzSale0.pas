unit AnalyzSale0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Mask, ToolEdit, ToolWin, Spin, ExtCtrls, DB,
  RxMemDS, Grids, DBGrids, RXDBCtrl, Menus, ActnList, TeEngine, Series,
  TeeProcs, Chart, DbChart, DBTables, RxQuery, CheckLst;

type
  TfmAnalyzSale = class(TForm)
    StatusBar1: TStatusBar;
    mdCriteria: TRxMemoryData;
    dsCriteria: TDataSource;
    ActionList1: TActionList;
    acAddCriteria: TAction;
    acDelCriteria: TAction;
    acEditCriteria: TAction;
    mdCriteriaNameCriteria: TStringField;
    mdCriteriaCrNo: TSmallintField;
    mdCriteriaTip: TSmallintField;
    mdCriteriaDetail: TRxMemoryData;
    mdCriteriaDetailCrNo: TSmallintField;
    mdCriteriaDetailItemNo: TSmallintField;
    mdCriteriaDetailItemName: TStringField;
    dsCriteriaDetail: TDataSource;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    Label1: TLabel;
    deDateBegin: TDateEdit;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    deDateEnd: TDateEdit;
    Label2: TLabel;
    seDay: TSpinEdit;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    acShowCriteria: TAction;
    acStart: TAction;
    ToolButton5: TToolButton;
    DBChart1: TDBChart;
    mdResult: TRxMemoryData;
    acExit: TAction;
    ToolButton6: TToolButton;
    quQuery: TRxQuery;
    ToolBar2: TToolBar;
    ToolButton7: TToolButton;
    ComboEdit1: TComboEdit;
    ComboEdit2: TComboEdit;
    clbBuh: TCheckListBox;
    clbVidNakl: TCheckListBox;
    acPrint: TAction;
    ToolButton8: TToolButton;
    procedure acEditCriteriaExecute(Sender: TObject);
    procedure acAddCriteriaExecute(Sender: TObject);
    procedure mdCriteriaNewRecord(DataSet: TDataSet);
    procedure RxDBGrid1EditButtonClick(Sender: TObject);
    procedure mdCriteriaDetailFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure acShowCriteriaExecute(Sender: TObject);
    procedure acStartExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acDelCriteriaExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure clbBuhExit(Sender: TObject);
    procedure DBChart1Click(Sender: TObject);
    procedure ComboEdit2ButtonClick(Sender: TObject);
    procedure clbVidNaklExit(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
  private
    { Private declarations }
    Buh,VidNakl:string;
  public
    { Public declarations }
  end;

var
  fmAnalyzSale: TfmAnalyzSale;
  procedure AnalyzSale;
implementation

uses EditAnalyzSaleDetail0, EditAnalyzSale0, EditAnalyzCriteria0, data,
  Math;

{$R *.dfm}
procedure AnalyzSale;
var
 Year,Month,Day:word;
 i:word;
begin
 fmAnalyzSale:=TfmAnalyzSale.Create(Application);
 try
 with fmAnalyzSale do
  begin
   {заполн€ю BUH}
   clbBuh.Items.Clear;
   dmDataModule.quTipNakl.Open;
   dmDataModule.quTipNakl.First;
   while not dmDataModule.quTipNakl.Eof do
    begin
     i:=clbBuh.Items.AddObject(dmDataModule.quTipNaklTipName.AsString,TObject(dmDataModule.quTipNaklTipNo.AsInteger));
     clbBuh.Checked[i]:=True;
     dmDataModule.quTipNakl.Next;
    end;
   dmDataModule.quTipNakl.Close;
   ComboEdit1.Text:='';
   clbBuhExit(nil);
   {заполн€ю VidNakl}
   clbVidNakl.Items.Clear;
   dmDataModule.quVidNaklR.Open;
   dmDataModule.quVidNaklR.First;
   while not dmDataModule.quVidNaklR.Eof do
    begin
     i:=clbVidNakl.Items.AddObject(dmDataModule.quVidNaklRVidNaklName.AsString,TObject(dmDataModule.quVidNaklRVidNaklNo.AsInteger));
     clbVidNakl.Checked[i]:=True;
     dmDataModule.quVidNaklR.Next;
    end;
   dmDataModule.quVidNaklR.Close;
   ComboEdit2.Text:='';
   clbVidNaklExit(nil);

   DecodeDate(Date(),Year,Month,Day);
   deDateBegin.Date:=EncodeDate(Year,Month,1);
   deDateEnd.Date:=Date();
   mdCriteria.Open;
   mdCriteriaDetail.Open;
   fmAnalyzSale.ShowModal;
  end;
 finally
 fmAnalyzSale.Free;
 end;
end;

procedure TfmAnalyzSale.acEditCriteriaExecute(Sender: TObject);
begin
 AnalyzSaleEditCriteria;
end;

procedure TfmAnalyzSale.acAddCriteriaExecute(Sender: TObject);
begin
 mdCriteria.Append;
 mdCriteriaNameCriteria.AsString:=' ритерий '+mdCriteriaCrNo.AsString;
 AnalyzSaleEditCriteria;
end;

procedure TfmAnalyzSale.mdCriteriaNewRecord(DataSet: TDataSet);
begin
 mdCriteriaCrNo.AsInteger:=mdCriteria.RecNo;
end;

procedure TfmAnalyzSale.RxDBGrid1EditButtonClick(Sender: TObject);
begin
 EditAnalyzSaleDetail;
end;

procedure TfmAnalyzSale.mdCriteriaDetailFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=mdCriteriaDetailCrNo.AsInteger=mdCriteriaCrNo.AsInteger;
end;

procedure TfmAnalyzSale.acShowCriteriaExecute(Sender: TObject);
begin
 fmEditAnalyzCriteria:=TfmEditAnalyzCriteria.Create(Application);
 try
 fmEditAnalyzCriteria.ShowModal;
 finally
 fmEditAnalyzCriteria.Free;
 end;
end;

procedure TfmAnalyzSale.acStartExecute(Sender: TObject);
var
 i:integer;
 Series:TBarSeries;
 ///Series:TLineSeries;
 InStr:string;
begin
 mdResult.Close;
 mdResult.FieldDefs.Clear;
 mdResult.FieldDefs.Add('Date',ftDate);
 mdResult.FieldDefs.Add('NameDate',ftString,50);
 mdResult.Fields.Clear;
 mdCriteria.First;
 while not mdCriteria.Eof do
  begin
   mdResult.FieldDefs.Add('CrNo'+mdCriteriaCrNo.AsString,ftCurrency);
   mdCriteria.Next;
  end;
 mdResult.Open;

 i:=Trunc(deDateBegin.Date);
 while i<Trunc(deDateEnd.Date) do
  begin
   mdResult.Append;
   mdResult.FieldByName('date').AsDateTime:=i;
   mdResult.FieldByName('NameDate').AsString:=FormatDateTime('dd.mm',i)+'-'+FormatDateTime('dd.mm',i+seDay.Value-1);
   Inc(i,seDay.Value);
   mdResult.Post;
  end;

 mdCriteria.First;
 while not mdCriteria.Eof do
  begin
   case mdCriteriaTip.AsInteger of
    0:begin
       InStr:='';
       mdCriteriaDetail.First;
       if (mdCriteriaDetail.Locate('CrNo',mdCriteriaCrNo.AsInteger,[])) then
        begin
         while (not mdCriteriaDetail.Eof) and
               (mdCriteriaDetailCrNo.AsInteger=mdCriteriaCrNo.AsInteger) do
          begin
           InStr:=InStr+mdCriteriaDetailItemNo.AsString+',';
           mdCriteriaDetail.Next;
          end;
        end;
       if InStr<>'' then
        begin
         InStr:='('+InStr;
         InStr[length(InStr)]:=')';
        end;
       quQuery.Close;
       quQuery.SQL.Clear;
       quQuery.SQL.Add('SELECT NaklR.DateNakl,SUM((ISNULL(Kol,0)+ISNULL(KolAdd,0)-ISNULL(KolSub,0)-ISNULL(KolBreak,0))*PriceOut) Summa '+
                       'FROM NaklR,Rashod,Tovar '+
                       'WHERE NaklR.DateNakl>=:DateBegin and '+
                       '      NaklR.DateNakl<=:DateEnd   and '+
                       '      NaklR.Buh in '+Buh+'       and '+
                       '      NaklR.VidNaklNo in '+VidNakl+' and '+
                       '      NaklR.NaklNo=Rashod.NaklNo and '+
                       '      Rashod.TovarNo=Tovar.TovarNo and '+
                       '      Tovar.CompanyNo in '+InStr+'   '+
                       'GROUP BY NaklR.DateNakl              '+
                       'ORDER BY NaklR.DateNakl ');
       quQuery.ParamByName('DateBegin').AsDate:=deDateBegin.Date;
       quQuery.ParamByName('DateEnd').AsDate:=deDateEnd.Date;
       quQuery.Open;
      end;
    1:begin
       InStr:='';
       mdCriteriaDetail.First;
       if (mdCriteriaDetail.Locate('CrNo',mdCriteriaCrNo.AsInteger,[])) then
        begin
         while (not mdCriteriaDetail.Eof) and
               (mdCriteriaDetailCrNo.AsInteger=mdCriteriaCrNo.AsInteger) do
          begin
           InStr:=InStr+mdCriteriaDetailItemNo.AsString+',';
           mdCriteriaDetail.Next;
          end;
        end;
       if InStr<>'' then
        begin
         InStr:='('+InStr;
         InStr[length(InStr)]:=')';
        end;
       quQuery.Close;
       quQuery.SQL.Clear;
       quQuery.SQL.Add('SELECT NaklR.DateNakl,SUM((ISNULL(Kol,0)+ISNULL(KolAdd,0)-ISNULL(KolSub,0)-ISNULL(KolBreak,0))*PriceOut) Summa '+
                       'FROM NaklR,Rashod '+
                       'WHERE NaklR.DateNakl>=:DateBegin and '+
                       '      NaklR.DateNakl<=:DateEnd   and '+
                       '      NaklR.Buh in '+Buh+'       and '+
                       '      NaklR.VidNaklNo in '+VidNakl+' and '+
                       '      NaklR.NaklNo=Rashod.NaklNo and '+
                       '      Rashod.TovarNo in '+InStr+'   '+
                       'GROUP BY NaklR.DateNakl              '+
                       'ORDER BY NaklR.DateNakl ');
       quQuery.ParamByName('DateBegin').AsDate:=deDateBegin.Date;
       quQuery.ParamByName('DateEnd').AsDate:=deDateEnd.Date;
       quQuery.Open;
      end;
    2:begin
       quQuery.Close;
       quQuery.SQL.Clear;
       quQuery.SQL.Add('SELECT NaklR.DateNakl,SUM((ISNULL(Kol,0)+ISNULL(KolAdd,0)-ISNULL(KolSub,0)-ISNULL(KolBreak,0))*PriceOut) Summa '+
                       'FROM NaklR,Rashod '+
                       'WHERE NaklR.DateNakl>=:DateBegin and '+
                       '      NaklR.DateNakl<=:DateEnd   and '+
                       '      NaklR.Buh in '+Buh+'       and '+
                       '      NaklR.VidNaklNo in '+VidNakl+' and '+
                       '      NaklR.NaklNo=Rashod.NaklNo     '+
                       'GROUP BY NaklR.DateNakl              '+
                       'ORDER BY NaklR.DateNakl ');
       quQuery.ParamByName('DateBegin').AsDate:=deDateBegin.Date;
       quQuery.ParamByName('DateEnd').AsDate:=deDateEnd.Date;
       quQuery.Open;
      end;
   end;//case

   mdResult.First;
   while (not quQuery.Eof) and
         (not mdResult.Eof) do
    begin
     if (quQuery.FieldByName('DateNakl').AsDateTime>=mdResult.FieldByName('Date').AsDateTime) and
        (quQuery.FieldByName('DateNakl').AsDateTime<(mdResult.FieldByName('Date').AsDateTime+seDay.Value)) then
      begin
       mdResult.Edit;
       mdResult.FieldByName('CrNo'+mdCriteriaCrNo.AsString).AsCurrency:=mdResult.FieldByName('CrNo'+mdCriteriaCrNo.AsString).AsCurrency+quQuery.FieldByName('Summa').AsCurrency;
       mdResult.Post;
       quQuery.Next;
      end
     else
      begin
       mdResult.Next;
      end;
    end;
   quQuery.Close;

   mdCriteria.Next;
  end;


 DBChart1.Enabled:=False;
 DBChart1.SeriesList.Clear;
 mdCriteria.First;
 while not mdCriteria.Eof do
  begin
   //Series:=TLineSeries.Create(DBChart1);

   Series:=TBarSeries.Create(DBChart1);
   Series.BarStyle:=bsRectangle;
   Series.Marks.Visible:=False;

   Series.ParentChart:=DBChart1;

   Series.Title:=mdCriteriaNameCriteria.AsString;
   Series.DataSource:=mdResult;
   Series.XValues.ValueSource:='Date';
   Series.XValues.DateTime:=False;
   Series.XLabelsSource:='NameDate';

   Series.YValues.ValueSource:=mdResult.FieldByName('CrNo'+mdCriteriaCrNo.AsString).FieldName;
   Series.YValues.DateTime:=False;
   DBChart1.AddSeries(Series);
   mdCriteria.Next;
  end;
 DBChart1.Enabled:=True;
end;

procedure TfmAnalyzSale.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acStart.Enabled:=not mdCriteria.IsEmpty;
end;

procedure TfmAnalyzSale.acDelCriteriaExecute(Sender: TObject);
begin
 while mdCriteriaDetail.Locate('CrNo',mdCriteriaCrNo.AsInteger,[]) do mdCriteriaDetail.Delete;
 mdCriteria.Delete;
end;

procedure TfmAnalyzSale.acExitExecute(Sender: TObject);
begin
 fmAnalyzSale.Close;
end;

procedure TfmAnalyzSale.ComboEdit1ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbBuh.Width:=ComboEdit1.Width;
 P.x:=0;
 P.y:=ComboEdit1.Height;
 clbBuh.Left:=fmAnalyzSale.ScreenToClient(ComboEdit1.ClientToScreen(P)).x;
 clbBuh.Top:=fmAnalyzSale.ScreenToClient(ComboEdit1.ClientToScreen(P)).y;
 clbBuh.Ctl3D:=False;
 clbBuh.Show;
 clbBuh.SetFocus;
end;

procedure TfmAnalyzSale.clbBuhExit(Sender: TObject);
var
 i:integer;
begin
 clbBuh.Visible:=False;
 Buh:='';
 ComboEdit1.Text:='';
 for i:=0 to clbBuh.Items.Count-1 do
  begin
   if clbBuh.Checked[i] then
    begin
     Buh:=Buh+IntToStr(Integer(clbBuh.Items.Objects[i]))+',';
     ComboEdit1.Text:=ComboEdit1.Text+clbBuh.Items[i]+',';
    end
  end;
 if Length(Buh)>0 then
  begin
   Buh:='('+Buh;
   Buh[Length(Buh)]:=')';
  end;
end;

procedure TfmAnalyzSale.DBChart1Click(Sender: TObject);
begin
 if clbBuh.Visible then
  clbBuhExit(Sender);
 if clbVidNakl.Visible then
  clbVidNaklExit(Sender);
end;

procedure TfmAnalyzSale.ComboEdit2ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbVidNakl.Width:=ComboEdit2.Width;
 P.x:=0;
 P.y:=ComboEdit2.Height;
 clbVidNakl.Left:=fmAnalyzSale.ScreenToClient(ComboEdit2.ClientToScreen(P)).x;
 clbVidNakl.Top:=fmAnalyzSale.ScreenToClient(ComboEdit2.ClientToScreen(P)).y;
 clbVidNakl.Ctl3D:=False;
 clbVidNakl.Show;
 clbVidNakl.SetFocus;

end;

procedure TfmAnalyzSale.clbVidNaklExit(Sender: TObject);
var
 i:integer;
begin
 clbVidNakl.Visible:=False;
 VidNakl:='';
 ComboEdit2.Text:='';
 for i:=0 to clbVidNakl.Items.Count-1 do
  begin
   if clbVidNakl.Checked[i] then
    begin
     VidNakl:=VidNakl+IntToStr(Integer(clbVidNakl.Items.Objects[i]))+',';
     ComboEdit2.Text:=ComboEdit2.Text+clbVidNakl.Items[i]+',';
    end
  end;
 if Length(VidNakl)>0 then
  begin
   VidNakl:='('+VidNakl;
   VidNakl[Length(VidNakl)]:=')';
  end;

end;

procedure TfmAnalyzSale.acPrintExecute(Sender: TObject);
begin
 DBChart1.PrintMargins.Left:=10;
 DBChart1.PrintMargins.Right:=10;
 DBChart1.PrintMargins.Top:=10;
 DBChart1.PrintMargins.Bottom:=10;
 DBChart1.PrintLandscape;
end;

end.
