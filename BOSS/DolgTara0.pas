unit DolgTara0;

interface

uses
  Windows, Messages, SysUtils, IniFiles, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, StdCtrls, CheckLst, Mask, ToolEdit, DB,
  DBTables, Grids, DBGridEh, ExtCtrls, Menus, ActnList, frxExportPDF,
  frxExportTXT, frxExportRTF, frxClass, frxExportXLS, frxDBSet;

type
  TfmDolgTara = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    dsDolgTara: TDataSource;
    spDolgTara: TStoredProc;
    acExit: TAction;
    acRecount: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    spDolgTaraPost: TStoredProc;
    dsDolgTaraPost: TDataSource;
    PageControl1: TPageControl;
    tsAll: TTabSheet;
    DBGridEh1: TDBGridEh;
    tsItems: TTabSheet;
    DBGridEh2: TDBGridEh;
    ToolButton4: TToolButton;
    ToolButton8: TToolButton;
    ToolButton10: TToolButton;
    ToolButton11: TToolButton;
    clbPoints: TCheckListBox;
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
    spDolgTaraName: TStringField;
    spDolgTaraOKPO: TStringField;
    spDolgTaraDateSaldoIn: TDateTimeField;
    spDolgTaraSummaDolg: TBCDField;
    spDolgTaraSummaIn: TBCDField;
    spDolgTaraSummaRas: TBCDField;
    spDolgTaraSummaPrih: TBCDField;
    spDolgTaraSummaOplat: TBCDField;
    ComboEdit1: TComboEdit;
    Label2: TLabel;
    spDolgTaraPointName: TStringField;
    tsPost: TTabSheet;
    DBGridEh3: TDBGridEh;
    spDolgTaraPostKolInSaldo: TBCDField;
    spDolgTaraPostKolRas: TBCDField;
    spDolgTaraPostKolPrih: TBCDField;
    spDolgTaraPostKolOplat: TBCDField;
    spDolgTaraPostKolDolg: TBCDField;
    spDolgTaraPostPrice: TBCDField;
    spDolgTaraPostNameTara: TStringField;
    spDolgTaraPostTaraNo: TSmallintField;
    spMinDateBeginRetTara: TStoredProc;
    spMinDateBeginRetTaraMinDateBegin: TDateTimeField;
    frDBDolgTaraPostForAct: TfrxDBDataset;
    frxDBDolgTaraPost: TfrxDBDataset;
    spDolgTaraPostForAct: TStoredProc;
    spDolgTaraPostForActTipDoc: TSmallintField;
    spDolgTaraPostForActNaklNo: TIntegerField;
    spDolgTaraPostForActNum: TStringField;
    spDolgTaraPostForActDateNakl: TDateTimeField;
    spDolgTaraPostForActTaraNo: TSmallintField;
    spDolgTaraPostForActPrice: TBCDField;
    spDolgTaraPostForActKolDebet: TBCDField;
    spDolgTaraPostForActKolKredit: TBCDField;
    spDolgTaraPostForActSumDebet: TBCDField;
    spDolgTaraPostForActSumKredit: TBCDField;
    spDolgTaraPostForActNameTara: TStringField;
    spDolgTaraPostForActPointName: TStringField;
    acAct: TAction;
    N8: TMenuItem;
    quWork: TQuery;
    spDolgTaraPostForActAddressNo: TSmallintField;
    spDolgTaraPostForActAddress: TStringField;
    acRefresh: TAction;
    frxReport3: TfrxReport;
    procedure clbPointsExit(Sender: TObject);
    procedure clbPointsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acRecountExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure deDateBeginChange(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure frxReport3GetValue(const VarName: String;
      var Value: Variant);
    procedure acActExecute(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure DBGridEh2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh2KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh3KeyPress(Sender: TObject; var Key: Char);
  private
      Points, TipPlats, Buhs,
      Filials, TipBuhs:string;
      ReCountAll, ReCountItems : Boolean;
      SummaBegin, SummaEnd, SummaPrih, SummaRash : Double;
    DateBegin,DateEnd:TDate;
    PostNoL:integer;
    Titul, FirmName,PostName,
    StringSumma,Srok,LastSrok,DirFirmName,BuhFirmName:string;
    DebetPrev,KreditPrev,DebetRes, SumRas, SumPrih,
    KreditRes : double;
    SearchString : string;
    { Private declarations }

  public
     procedure ReadConst;
     procedure ReadPoints;
     procedure SetPeriod;
     function ReadDateBegin:TDate;
    { Public declarations }
  end;

var
  fmDolgTara: TfmDolgTara;

  procedure DolgTara;
implementation

uses Data0, Utils, SelectPeriod0, IUtils;

{$R *.dfm}
procedure DolgTara;
var
 i:integer;
begin
 fmDolgTara := TfmDolgTara.Create(Application);
 try

 with fmDolgTara do
  begin
   ReCountAll:= True;
   ReCountItems := True;
   ReadPoints;
   fmDolgTara.ShowModal;
  end;
 finally
 fmDolgTara.Free;
 end;
end;



procedure TfmDolgTara.clbPointsExit(Sender: TObject);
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

procedure TfmDolgTara.clbPointsKeyDown(Sender: TObject; var Key: Word;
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
  VK_RETURN:fmDolgTara.SelectNext(clbPoints,True,True); //потеря фокуса
 end;
end;

procedure TfmDolgTara.ComboEdit1ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbPoints.Width:=ComboEdit1.Width;
 clbPoints.Height:=225;
 P.x:=0;
 P.y:=ComboEdit1.Height;
 clbPoints.Left:= fmDolgTara.ScreenToClient(ComboEdit1.ClientToScreen(P)).x;
 clbPoints.Top := fmDolgTara.ScreenToClient(ComboEdit1.ClientToScreen(P)).y;
 clbPoints.Ctl3D:=False;
 clbPoints.Show;
 clbPoints.SetFocus;
end;

procedure TfmDolgTara.ReadPoints;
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

procedure TfmDolgTara.SetPeriod;

begin
end;

procedure TfmDolgTara.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmDolgTara.acRecountExecute(Sender: TObject);
var RetPeriod : TRetPeriod;
begin
 if  ReCountAll then
 if (PageControl1.ActivePage = tsAll)  then
  begin
   spDolgTara.Close;
   spDolgTara.ParamByName('@Points').AsString:=Points;
   spDolgTara.ParamByName('@Order').AsInteger:=1;
   spDolgTara.Open;
   ReCountAll:= False;
  end;
  if ReCountAll then
  if (PageControl1.ActivePage = tsItems)  then
  begin
   spDolgTara.Close;
   spDolgTara.ParamByName('@Points').AsString:=Points;
   spDolgTara.ParamByName('@Order').AsInteger:=2;
   spDolgTara.Open;
   ReCountAll:= False;
  end;
  if (PageControl1.ActivePage = tsPost)  then
  begin
   if spDolgTara.Active then
    begin
    if not spDolgTara.IsEmpty then
     begin
      RetPeriod:=SelectPeriod(ReadDateBegin(),-1);
      if RetPeriod.DateBegin <> 0 then
        begin
         spDolgTaraPost.Close;
         spDolgTaraPost.ParamByName('@DateBegin').AsDate:=RetPeriod.DateBegin;
         spDolgTaraPost.ParamByName('@DateEnd').AsDate:=RetPeriod.DateEnd;
         DateBegin := RetPeriod.DateBegin;
         DateEnd := RetPeriod.DateEnd;
         spDolgTaraPost.ParamByName('@OKPO').AsString:=spDolgTaraOKPO.AsString;
         spDolgTaraPost.ParamByName('@Points').AsString:=Points;
         spDolgTaraPost.ParamByName('@Order').AsInteger:=1;
         spDolgTaraPost.Open;
         ReCountItems:= False;
        end;
     end
    else Application.MessageBox('Выберите партнера','Информация',MB_OK)
    end
   else Application.MessageBox('Выберите партнера','Информация',MB_OK);

  end;

{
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
  }

end;

procedure TfmDolgTara.FormShow(Sender: TObject);
begin
  PageControl1.ActivePageIndex := 0;
end;

procedure TfmDolgTara.PageControl1Change(Sender: TObject);
begin
  acRecount.Execute;
end;

procedure TfmDolgTara.deDateBeginChange(Sender: TObject);
begin
   ReCountAll:= True;
   ReCountItems := True;
end;

procedure TfmDolgTara.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acAct.Enabled := (spDolgTara.Active) and (not spDolgTara.IsEmpty)
                    and (spDolgTaraPost.Active)and (not spDolgTaraPost.IsEmpty);


end;

procedure TfmDolgTara.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
  if VarName = 'RepTitul'   then Value := 'Оборот денежных средств';
  if VarName = 'Titul'   then
   begin
     Value := 'Движение денежных средств';
{     if deDateBegin.Date = deDateEnd.Date
       then
        Value := Value + ' за ' +DateToStr(deDateBegin.Date)
     else
        Value := Value + ' за период с ' +DateToStr(deDateBegin.Date) +' по '+DateToStr(deDateEnd.Date);}
   end;
  if VarName = 'Filials'    then Value := ComboEdit1.Text;
//  if VarName = 'DateBegin'  then Value := 'Сальдо на '+DateToStr(deDateBegin.Date);
//  if VarName = 'DateEnd'    then Value := 'Сальдо на '+DateToStr(deDateEnd.Date);

  if VarName = 'SummaBegin' then Value :=  SummaBegin;
  if VarName = 'SummaEnd'   then Value :=  SummaEnd;
  if VarName = 'SummaPrih'  then Value :=  SummaPrih;
  if VarName = 'SummaRash'  then Value :=  SummaRash;
end;

function TfmDolgTara.ReadDateBegin: TDate;
begin
 spMinDateBeginRetTara.Close;
 spMinDateBeginRetTara.ParamByName('@Points').AsString := Points;
 spMinDateBeginRetTara.ParamByName('@OKPO').AsString   := spDolgTaraOKPO.AsString;
 spMinDateBeginRetTara.Open;
 Result := spMinDateBeginRetTaraMinDateBegin.AsDateTime;
end;

procedure TfmDolgTara.frxReport3GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='DateBegin' then
  Value:=DateBegin;

 if VarName='DateEnd' then
  Value:=DateEnd;

 if VarName='Titul' then Value:=Titul;
 if VarName='FirmName' then Value:=FirmName;
 if VarName='FirmName1' then
   begin
     if DebetRes > KreditRes then Value:=PostName
                             else Value:=FirmName;
   end;
 if VarName='FirmName2' then
   begin
     if DebetRes > KreditRes then Value:=FirmName
                             else Value:=PostName;
   end;
 if VarName='PostName' then Value:=PostName;
 if VarName='DatePrev' then Value:=DateToStr(DateBegin);
 if VarName='DateRes' then Value:=DateToStr(DateEnd);
 if VarName='CurDate' then Value:=DateToStr(now());
 if VarName='DebetPrev' then Value:=DebetPrev;
 if VarName='KreditPrev' then Value:=KreditPrev;
 if VarName='SumRas' then Value:=SumRas;
 if VarName='SumPrih' then Value:=SumPrih;
 if VarName='DebetRes' then Value:=DebetRes;
 if VarName='KreditRes' then Value:=KreditRes;
 if VarName='StringSumma' then Value:=StringSumma;
 if VarName='Srok' then Value:=Srok;
 if VarName='LastSrok' then Value:=LastSrok;
 if VarName='DirFirmName' then Value:=DirFirmName;
 if VarName='BuhFirmName' then Value:=BuhFirmName;
end;

procedure TfmDolgTara.ReadConst;
var Dolg:Double;
    Ini:TIniFile;
    FirmNo, PointNo: integer;
    BaseName : string;
begin
   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   FirmNo :=Ini.ReadInteger('Options','FirmNo',1);
   PointNo :=Ini.ReadInteger('Options','PointNo',1);

   quWork.SQL.Clear;
   quWork.SQL.Add('select DatabaseName from Points where PointNo=:PointNo');
   quWork.Prepare;
   quWork.ParamByName('PointNo').AsInteger:=PointNo;
   quWork.Open;
   BaseName:=quWork.FieldByName('DataBaseName').AsString;
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('select NameLong from '+BaseName+'.dbo.Post where PostNo=:PostNo');
   quWork.Prepare;
   quWork.ParamByName('PostNo').AsInteger:=FirmNo;
   quWork.Open;
   FirmName:= quWork.FieldByName('NameLong').AsString;
   PostName:=spDolgTaraName.AsString;
   quWork.Close;
   DebetPrev := 0;
   KreditPrev := 0;
   DebetRes := 0;
   KreditRes := 0;
   SumRas := 0;
   SumPrih := 0;
   spDolgTaraPost.First;
   while not spDolgTaraPost.Eof  do
   begin
     SumRas := SumRas + spDolgTaraPostKolRas.AsCurrency * spDolgTaraPostPrice.AsCurrency;
     SumPrih := SumPrih + spDolgTaraPostKolPrih.AsCurrency * spDolgTaraPostPrice.AsCurrency;
     DebetPrev := DebetPrev + spDolgTaraPostKolInSaldo.AsCurrency * spDolgTaraPostPrice.AsCurrency;
     DebetRes := DebetRes + spDolgTaraPostKolDolg.AsCurrency * spDolgTaraPostPrice.AsCurrency;
     spDolgTaraPost.Next;
   end;
   Dolg := DebetRes;
   if DebetPrev < 0 then
       begin
         KreditPrev := -DebetPrev;
         DebetPrev:= 0;
       end;
   if DebetRes < 0 then
       begin
         KreditRes := -DebetRes;
         DebetRes:= 0;
         Dolg := KreditRes;
       end;
   spDolgTaraPost.First;
   StringSumma := IntToString(Trunc(Dolg))+ 'грн. '+IntToStr(Round(100*(Dolg - Int(Dolg))))+' коп.';
   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   Titul:=Ini.ReadString('TaraAct','Titul','');
   Srok :=Ini.ReadString('TaraAct','Srok','7');
   LastSrok :=Ini.ReadString('TaraAct','LastSrok','30');
   DirFirmName := Ini.ReadString('Options','DirName','');
   BuhFirmName := Ini.ReadString('TaraAct','BuhName','');
  Ini.Free;

end;

procedure TfmDolgTara.acActExecute(Sender: TObject);
begin
  ReadConst;
  spDolgTaraPostForAct.ParamByName('@DateBegin').AsDate:=DateBegin;
  spDolgTaraPostForAct.ParamByName('@DateEnd').AsDate:=DateEnd;
  spDolgTaraPostForAct.ParamByName('@OKPO').AsString:=spDolgTaraOKPO.AsString;
  spDolgTaraPostForAct.ParamByName('@Points').AsString:=Points;
  spDolgTaraPostForAct.ParamByName('@Order').AsInteger:=1;
  spDolgTaraPostForAct.Open;
  ChDir(ExtractFilePath(ParamStr(0)));
  frxReport3.LoadFromFile('ActTara0.fr3');
  frxReport3.ShowReport(true);
  spDolgTaraPostForAct.Close;
end;

procedure TfmDolgTara.acRefreshExecute(Sender: TObject);
begin
   ReCountAll := True;
//   ReCountAllR := True;
   ReCountItems := True;
   acRecount.Execute;
end;

procedure TfmDolgTara.DBGridEh2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
case Key of
  VK_DOWN,VK_UP:SearchString:='';
end;
end;

procedure TfmDolgTara.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1,Key, SearchString, True);
end;

procedure TfmDolgTara.DBGridEh2KeyPress(Sender: TObject; var Key: Char);
begin
 SearchInDBGridEhKeyPress(DBGridEh2,Key, SearchString, True);
end;

procedure TfmDolgTara.DBGridEh3KeyPress(Sender: TObject; var Key: Char);
begin
   SearchInDBGridEhKeyPress(DBGridEh3,Key, SearchString, True);
end;

end.
