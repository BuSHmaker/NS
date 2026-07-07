unit OborotMoney0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, StdCtrls, CheckLst, Mask, ToolEdit, DB,
  DBTables, Grids, DBGridEh, ExtCtrls, Menus, ActnList, frxExportPDF,
  frxExportTXT, frxExportRTF, frxClass, frxExportXLS, frxDBSet;

type
  TfmOborotMoney = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    dsOborotMoney: TDataSource;
    spOborotMoney: TStoredProc;
    spOborotMoneyPointNo: TSmallintField;
    spOborotMoneyPointName: TStringField;
    spOborotMoneySaldoBegin: TBCDField;
    spOborotMoneySummaPrih: TBCDField;
    spOborotMoneySummaRash: TBCDField;
    spOborotMoneySaldoEnd: TBCDField;
    ToolBar2: TToolBar;
    ComboEdit2: TComboEdit;
    Label3: TLabel;
    acExit: TAction;
    acRecount: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    spOborotMoneyItems: TStoredProc;
    dsOborotMoneyItems: TDataSource;
    spOborotMoneyItemsPointNo: TSmallintField;
    spOborotMoneyItemsPointName: TStringField;
    spOborotMoneyItemsNom: TIntegerField;
    spOborotMoneyItemsDatePlat: TDateTimeField;
    spOborotMoneyItemsBuhName: TStringField;
    spOborotMoneyItemsNamePost: TStringField;
    spOborotMoneyItemsSummaPrih: TBCDField;
    spOborotMoneyItemsSummaRash: TBCDField;
    spOborotMoneyItemsTipPlat: TStringField;
    spOborotMoneyItemsSpravka: TStringField;
    PageControl1: TPageControl;
    tsAll: TTabSheet;
    DBGridEh1: TDBGridEh;
    tsItems: TTabSheet;
    DBGridEh2: TDBGridEh;
    Label2: TLabel;
    ComboEdit1: TComboEdit;
    deDateBegin: TDateEdit;
    ToolButton7: TToolButton;
    deDateEnd: TDateEdit;
    ToolButton4: TToolButton;
    ToolButton8: TToolButton;
    ToolButton10: TToolButton;
    ToolButton11: TToolButton;
    clbPoints: TCheckListBox;
    clbBuhs: TCheckListBox;
    Label1: TLabel;
    ComboEdit3: TComboEdit;
    clbTipPlats: TCheckListBox;
    acPrintSvernuto: TAction;
    acPrintRazvernuto: TAction;
    ToolButton1: TToolButton;
    PopupMenu2: TPopupMenu;
    N3: TMenuItem;
    N4: TMenuItem;
    frxXLSExport1: TfrxXLSExport;
    frxRTFExport1: TfrxRTFExport;
    frxTXTExport1: TfrxTXTExport;
    frxPDFExport1: TfrxPDFExport;
    frxDBDataset2: TfrxDBDataset;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    frxDBDataset1: TfrxDBDataset;
    frxReport1: TfrxReport;
    frxReport2: TfrxReport;
    procedure clbPointsExit(Sender: TObject);
    procedure clbPointsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure clbBuhsExit(Sender: TObject);
    procedure clbBuhsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ComboEdit2ButtonClick(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acRecountExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure deDateBeginChange(Sender: TObject);
    procedure clbTipPlatsExit(Sender: TObject);
    procedure clbTipPlatsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ComboEdit3ButtonClick(Sender: TObject);
    procedure acPrintSvernutoExecute(Sender: TObject);
    procedure acPrintRazvernutoExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
      Points, TipPlats, Buhs,
      Filials, TipBuhs:string;
      ReCountAll, ReCountItems : Boolean;
      SummaBegin, SummaEnd, SummaPrih, SummaRash : Double;
    { Private declarations }
  public
     procedure ReadPoints;
     procedure ReadBuhs;
     procedure ReadTipPlats;
     procedure SetPeriod;
    { Public declarations }
  end;

var
  fmOborotMoney: TfmOborotMoney;

  procedure OborotMoney;
implementation

uses Data0;

{$R *.dfm}
procedure OborotMoney;
var
 i:integer;
begin
 fmOborotMoney:=TfmOborotMoney.Create(Application);
 try

 with fmOborotMoney do
  begin
   ReCountAll:= True;
   ReCountItems := True;
   SetPeriod;
   ReadBuhs;
   ReadPoints;
   ReadTipPlats;
   fmOborotMoney.ShowModal;
  end;
 finally
 fmOborotMoney.Free;
 end;
end;



procedure TfmOborotMoney.clbPointsExit(Sender: TObject);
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

procedure TfmOborotMoney.clbPointsKeyDown(Sender: TObject; var Key: Word;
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
  VK_RETURN:fmOborotMoney.SelectNext(clbPoints,True,True); //потеря фокуса
 end;
end;

procedure TfmOborotMoney.ComboEdit1ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbPoints.Width:=ComboEdit1.Width;
 clbPoints.Height:=225;
 P.x:=0;
 P.y:=ComboEdit1.Height;
 clbPoints.Left:= fmOborotMoney.ScreenToClient(ComboEdit1.ClientToScreen(P)).x;
 clbPoints.Top := fmOborotMoney.ScreenToClient(ComboEdit1.ClientToScreen(P)).y;
 clbPoints.Ctl3D:=False;
 clbPoints.Show;
 clbPoints.SetFocus;
end;

procedure TfmOborotMoney.ReadBuhs;
var i : integer;
begin
 dmDataModule.quTipNakl.Open;
 dmDataModule.quTipNakl.First;
 clbBuhs.Items.Clear;
 while not dmDataModule.quTipNakl.Eof do
   begin
     i:=clbBuhs.Items.AddObject(dmDataModule.quTipNaklTipName.AsString,TObject(dmDataModule.quTipNaklTipNo.AsInteger));
     clbBuhs.Checked[i]:=True;
     dmDataModule.quTipNakl.Next;
   end;
 dmDataModule.quTipNakl.Close;
 ComboEdit2.Text:='';
 clbBuhsExit(nil);
end;

procedure TfmOborotMoney.ReadPoints;
var i : integer;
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
end;

procedure TfmOborotMoney.clbBuhsExit(Sender: TObject);
var
 i:integer;
begin
 clbBuhs.Visible:=False;
 Buhs:='';
 ComboEdit2.Text:='';
 for i:=0 to clbBuhs.Items.Count-1 do
  begin
   if clbBuhs.Checked[i] then
    begin
     Buhs:=Buhs+IntToStr(Integer(clbBuhs.Items.Objects[i]))+',';
     ComboEdit2.Text:=ComboEdit2.Text+clbBuhs.Items[i]+',';
    end
  end;
 if Length(Buhs)>0 then
  begin
   Buhs:='('+Buhs;
   Buhs[Length(Buhs)]:=')';
  end;
end;

procedure TfmOborotMoney.clbBuhsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbBuhs.Items.Count-1 do
                clbBuhs.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbBuhs.Items.Count-1 do
                clbBuhs.Checked[i]:=True;
              end;
  VK_RETURN:fmOborotMoney.SelectNext(clbBuhs,True,True); //потеря фокуса
 end;
end;

procedure TfmOborotMoney.ComboEdit2ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbBuhs.Width:=ComboEdit2.Width;
 clbBuhs.Height:=125;
 P.x:=0;
 P.y:=ComboEdit2.Height;
 clbBuhs.Left:= fmOborotMoney.ScreenToClient(ComboEdit2.ClientToScreen(P)).x;
 clbBuhs.Top := fmOborotMoney.ScreenToClient(ComboEdit2.ClientToScreen(P)).y;
 clbBuhs.Ctl3D:=False;
 clbBuhs.Show;
 clbBuhs.SetFocus;
end;

procedure TfmOborotMoney.SetPeriod;
var
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day);
 deDateBegin.Date:=EncodeDate(Year,Month,1);
 if Month=12 then
  deDateEnd.Date:=EncodeDate(Year+1,1,1)-1
 else
  deDateEnd.Date:=EncodeDate(Year,Month+1,1)-1;
end;

procedure TfmOborotMoney.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmOborotMoney.acRecountExecute(Sender: TObject);
begin

 if (PageControl1.ActivePage = tsAll)  and ReCountAll then
  begin
   spOborotMoney.Close;
   spOborotMoney.ParamByName('@DateBegin').AsDate:=deDateBegin.Date;
   spOborotMoney.ParamByName('@DateEnd').AsDate:=deDateEnd.Date;
   spOborotMoney.ParamByName('@Points').AsString:=Points;
   spOborotMoney.ParamByName('@Buhs').AsString:=Buhs;
   spOborotMoney.ParamByName('@TipPlats').AsString:=TipPlats;
   spOborotMoney.Open;
   ReCountAll:= False;
  end;

  if (PageControl1.ActivePage = tsItems) and ReCountItems then
  begin
   spOborotMoneyItems.Close;
   spOborotMoneyItems.ParamByName('@DateBegin').AsDate:=deDateBegin.Date;
   spOborotMoneyItems.ParamByName('@DateEnd').AsDate:=deDateEnd.Date;
   spOborotMoneyItems.ParamByName('@Points').AsString:=Points;
   spOborotMoneyItems.ParamByName('@Buhs').AsString:=Buhs;
   spOborotMoneyItems.ParamByName('@TipPlats').AsString:=TipPlats;
   spOborotMoneyItems.Open;
   ReCountItems := False;
  end;
end;

procedure TfmOborotMoney.FormShow(Sender: TObject);
begin
  PageControl1.ActivePageIndex := 0;
end;

procedure TfmOborotMoney.PageControl1Change(Sender: TObject);
begin
  acRecount.Execute;
end;

procedure TfmOborotMoney.deDateBeginChange(Sender: TObject);
begin
   ReCountAll:= True;
   ReCountItems := True;
end;

procedure TfmOborotMoney.clbTipPlatsExit(Sender: TObject);
var
 i:integer;
begin
 clbTipPlats.Visible:=False;
 TipPlats:='';
 ComboEdit3.Text:='';
 for i:=0 to clbTipPlats.Items.Count-1 do
  begin
   if clbTipPlats.Checked[i] then
    begin
     TipPlats:=TipPlats+IntToStr(Integer(clbTipPlats.Items.Objects[i]))+',';
     ComboEdit3.Text:=ComboEdit3.Text+clbTipPlats.Items[i]+',';
    end
  end;
 if Length(TipPlats)>0 then
  begin
   TipPlats:='('+TipPlats;
   TipPlats[Length(TipPlats)]:=')';
  end;
 end;

procedure TfmOborotMoney.clbTipPlatsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbTipPlats.Items.Count-1 do
                clbTipPlats.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbTipPlats.Items.Count-1 do
                clbTipPlats.Checked[i]:=True;
              end;
  VK_RETURN:fmOborotMoney.SelectNext(clbTipPlats,True,True); //потеря фокуса
 end;
end;

procedure TfmOborotMoney.ComboEdit3ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbTipPlats.Width:=ComboEdit3.Width;
 clbTipPlats.Height:=125;
 P.x:=0;
 P.y:=ComboEdit3.Height;
 clbTipPlats.Left:= fmOborotMoney.ScreenToClient(ComboEdit3.ClientToScreen(P)).x;
 clbTipPlats.Top := fmOborotMoney.ScreenToClient(ComboEdit3.ClientToScreen(P)).y;
 clbTipPlats.Ctl3D:=False;
 clbTipPlats.Show;
 clbTipPlats.SetFocus;
end;

procedure TfmOborotMoney.ReadTipPlats;
begin
 clbTipPlats.Items.Clear;
 clbTipPlats.Items.AddObject('УЧЕТ ТОВАРА',TObject(0));
 clbTipPlats.Checked[0]:=True;
 clbTipPlats.Items.AddObject('КАССА',TObject(1));
 clbTipPlats.Checked[1]:=True;
 ComboEdit3.Text:='';
 clbTipPlatsExit(nil);
end;

procedure TfmOborotMoney.acPrintSvernutoExecute(Sender: TObject);
begin
  // Печать свернуто
  if spOborotMoney.Active then
    begin
     spOborotMoney.First;
     SummaBegin := 0;
     SummaEnd := 0;
     SummaPrih := 0;
     SummaRash := 0;
     while not spOborotMoney.Eof  do
     begin
       SummaBegin := SummaBegin + spOborotMoneySaldoBegin.AsFloat;
       SummaEnd := SummaEnd + spOborotMoneySaldoEnd.AsFloat;
       SummaPrih := SummaPrih + spOborotMoneySummaPrih.AsFloat;
       SummaRash := SummaRash + spOborotMoneySummaRash.AsFloat;
       spOborotMoney.Next;
     end;    // while
     spOborotMoney.First;
     frxReport1.LoadFromFile(ExtractFilePath(ParamStr(0))+'OborotMoney0.fr3');
     frxReport1.ShowReport;
    end;
end;

procedure TfmOborotMoney.acPrintRazvernutoExecute(Sender: TObject);
begin
  // Печать развернуто
  if spOborotMoneyItems.Active then
    begin
     spOborotMoneyItems.First;
     SummaPrih := 0;
     SummaRash := 0;
     while not spOborotMoneyItems.Eof  do
     begin
       SummaPrih := SummaPrih + spOborotMoneyItemsSummaPrih.AsFloat;
       SummaRash := SummaRash + spOborotMoneyItemsSummaRash.AsFloat;
       spOborotMoneyItems.Next;
     end;    // while
     spOborotMoneyItems.First;
     frxReport2.LoadFromFile(ExtractFilePath(ParamStr(0))+'OborotMoney1.fr3');
     frxReport2.ShowReport;
    end;
end;

procedure TfmOborotMoney.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
   acPrintRazvernuto.Enabled := spOborotMoneyItems.Active;
   acPrintSvernuto.Enabled := spOborotMoney.Active;
end;

procedure TfmOborotMoney.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
  if VarName = 'RepTitul'   then Value := 'Оборот денежных средств';
  if VarName = 'Titul'   then
   begin
     Value := 'Движение денежных средств';
     if deDateBegin.Date = deDateEnd.Date
       then
        Value := Value + ' за ' +DateToStr(deDateBegin.Date)
     else
        Value := Value + ' за период с ' +DateToStr(deDateBegin.Date) +' по '+DateToStr(deDateEnd.Date);
   end;
  if VarName = 'Filials'    then Value := ComboEdit1.Text;
  if VarName = 'Buhs'       then Value := ComboEdit2.Text;
  if VarName = 'TipPlats'   then Value := ComboEdit3.Text;
  if VarName = 'DateBegin'  then Value := 'Сальдо на '+DateToStr(deDateBegin.Date);
  if VarName = 'DateEnd'    then Value := 'Сальдо на '+DateToStr(deDateEnd.Date);

  if VarName = 'SummaBegin' then Value :=  SummaBegin;
  if VarName = 'SummaEnd'   then Value :=  SummaEnd;
  if VarName = 'SummaPrih'  then Value :=  SummaPrih;
  if VarName = 'SummaRash'  then Value :=  SummaRash;
end;

end.
