unit Kart2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, Db, DBTables, StdCtrls, Buttons,
  RxQuery, ActnList, Menus, frxDBSet, frxClass, ComCtrls, ToolWin;

type
  TfmKart2 = class(TForm)
    RxDBGrid1: TRxDBGrid;
    dsKartTovar: TDataSource;
    spKartTovar: TStoredProc;
    spKartTovarNaklNo: TIntegerField;
    spKartTovarName: TStringField;
    quWork: TQuery;
    UpdateSQL1: TUpdateSQL;
    spKartTovarKolPrih: TBCDField;
    spKartTovarKolRas: TBCDField;
    spKartTovarPrice: TBCDField;
    spKartTovarOstatok: TBCDField;
    spKartTovarDateKart: TDateTimeField;
    spKartTovarTip: TSmallintField;
    spKartTovarNameBuh: TStringField;
    Panel2: TPanel;
    Label2: TLabel;
    cbSklad: TComboBox;
    spKartTovarPartyNo: TStringField;
    ActionList1: TActionList;
    acFilterParty: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    acReplaceParty: TAction;
    N2: TMenuItem;
    spKartTovarPostNo: TSmallintField;
    acFilterPost: TAction;
    acFilterPost1: TMenuItem;
    frDBdsKartTovar: TfrxDBDataset;
    Label1: TLabel;
    PopupMenuPrint: TPopupMenu;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    acPrintKart: TAction;
    N3: TMenuItem;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    acExit: TAction;
    acPrintBuhKart: TAction;
    N4: TMenuItem;
    frxReportKartTovar: TfrxReport;
    spKartTovarNom: TStringField;
    ComboBox1: TComboBox;
    procedure bbPrintClick(Sender: TObject);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure cbSkladChange(Sender: TObject);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure acFilterPartyExecute(Sender: TObject);
    procedure acReplacePartyExecute(Sender: TObject);
    procedure acFilterPostExecute(Sender: TObject);
    procedure frxReportKartTovarGetValue(const ParName: String;
      var ParValue: Variant);
    procedure acExitExecute(Sender: TObject);
    procedure acPrintKartExecute(Sender: TObject);
    procedure acPrintBuhKartExecute(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
  private
    { Private declarations }
    pSkladNo,TovarNoL:SmallInt;
    Ostatok : Double;
    RepTitle : string;
  public
    { Public declarations }
  end;

var
  fmKart2: TfmKart2;
  procedure KartTovar2(SkladNo,TovarNo:SmallInt);
implementation

uses data, Tovar0, GetDate0, NaklR0, NaklP0, post,NaklRRet0,ActTovarM0 ;

{$R *.DFM}
procedure KartTovar2(SkladNo,TovarNo:SmallInt);
var
 RetTovar:TRetTovar;
 Period:TPeriodDate;
 i:integer;
begin
 if TovarNo=0 then
  begin
   RetTovar:=Tovar(True);
  end
 else
  begin
   RetTovar.TovarNo:=TovarNo;
  end;
  if RetTovar.TovarNo=0 then Exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmKart2:=TfmKart2.Create(Application);
 try
 with fmKart2 do
  begin
   TovarNoL:=RetTovar.TovarNo;

   quWork.SQL.Clear;
   quWork.SQL.Add('select NameTovar from Tovar where TovarNo=:TovarNo');
   quWork.ParamByName('TovarNo').AsInteger:=RetTovar.TovarNo;
   quWork.Open;
   RetTovar.NameTovar:=quWork.FieldByName('NameTovar').AsString;
   quWork.Close;
   fmKart2.Caption:=RetTovar.NameTovar;
   if Data.CodeAccess=3 then
    begin
     spKartTovar.ParamByName('@BuhBegin').AsInteger:=1;
     spKartTovar.ParamByName('@BuhEnd').AsInteger:=2;
    end
   else
    begin
     spKartTovar.ParamByName('@BuhBegin').AsInteger:=1;
     spKartTovar.ParamByName('@BuhEnd').AsInteger:=3;
    end;
   spKartTovar.ParamByName('@TovarNo').AsInteger:=RetTovar.TovarNo;
   spKartTovar.ParamByName('@DateBegin').AsDate:=Period[1];
   spKartTovar.ParamByName('@DateEnd').AsDate:=Period[2];

   RepTitle := 'Карточка товара ';
   if Period[1] <> Period[2] then RepTitle := RepTitle + 'за период с '+DateToStr(Period[1])+ ' по '+DateToStr(Period[2])
                             else RepTitle := RepTitle + 'за '+DateToStr(Period[1]);
   cbSklad.Items.Clear;
   quWork.SQL.Clear;
   quWork.SQL.Add('select SkladNo,SkladName '+
                  'from Sklads              '+
                  'order by SkladNo         ');
   quWork.Open;
   while not quWork.Eof do
    begin
     cbSklad.Items.AddObject(quWork.FieldByName('SkladName').AsString,TObject(quWork.FieldByName('SkladNo').AsInteger));
     quWork.Next;
    end;
   quWork.Close;
   if cbSklad.Items.Count>0 then
    begin
     if SkladNo<>0 then
      begin
       for i:=0 to cbSklad.Items.Count-1 do
        begin
         if SkladNo=Integer(cbSklad.Items.Objects[i]) then
          begin
           cbSklad.ItemIndex:=i;
           break;
          end;
        end;
      end
     else
      cbSklad.ItemIndex:=0;
     cbSkladChange(nil);
    end;
  end;
 //
 Screen.Cursor:=crDefault;
 fmKart2.ShowModal;
 finally
 fmKart2.spKartTovar.Close;
 fmKart2.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmKart2.bbPrintClick(Sender: TObject);
begin

{ qrKart:=TqrKart.Create(Application);
 try
 qrKart.Preview;
 finally
 qrKart.Free;
 end;}
end;

procedure TfmKart2.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (not Highlight) and
    (spKartTovarTip.AsInteger=10) then
  AFont.Color:=clBlue;
end;

procedure TfmKart2.cbSkladChange(Sender: TObject);
begin
 pSkladNo:=Integer(cbSklad.Items.Objects[cbSklad.ItemIndex]);
 quWork.SQL.Clear;
 quWork.SQL.Add('select Sum(Kol) Kol from Ostatok where SkladNo=:SkladNo and TovarNo=:TovarNo');
 quWork.ParamByName('TovarNo').AsInteger:=TovarNoL;
 quWork.ParamByName('SkladNo').AsInteger:=pSkladNo;
 quWork.Open;
 Ostatok := quWork.FieldByName('Kol').AsFloat;
 fmKart2.Label1.Caption:=format('Текущий остаток %.2f',[Ostatok]);
 quWork.Close;

 spKartTovar.Close;
 spKartTovar.ParamByName('@SkladNo').AsInteger:=pSkladNo;
 spKartTovar.Open;
end;

procedure TfmKart2.RxDBGrid1DblClick(Sender: TObject);
begin
 if spKartTovarTip.AsInteger=1 then
  EditNaklPEx(spKartTovarNaklNo.AsInteger);

 if spKartTovarTip.AsInteger=5 then
  EditNaklREx(spKartTovarNaklNo.AsInteger);

 if spKartTovarTip.AsInteger=7 then
  EditActTovarEx(2,spKartTovarNaklNo.AsInteger);

 if spKartTovarTip.AsInteger=3 then
  EditActTovarEx(1,spKartTovarNaklNo.AsInteger);

 if spKartTovarTip.AsInteger=4 then
  EditNaklRRetEx(spKartTovarNaklNo.AsInteger);

end;

procedure TfmKart2.acFilterPartyExecute(Sender: TObject);
var
 S:string;
begin
 S:=spKartTovarPartyNo.AsString;
 if not (acFilterParty.Checked) and
    (InputQuery('Введите название партии', ' > ', s)) then
  begin
   acFilterParty.Checked:=not acFilterParty.Checked;
   spKartTovar.Filtered:=False;
   spKartTovar.Filter:='PartyNo='''+S+'''';
   spKartTovar.Filtered:=True;
   acFilterPost.Checked := False;
  end
 else
  begin
   acFilterParty.Checked:=not acFilterParty.Checked;
   spKartTovar.Filtered:=False;
   acFilterPost.Checked := False;
  end;
end;

procedure TfmKart2.acReplacePartyExecute(Sender: TObject);
var
 i:integer;
 S:string;
begin
 S:=spKartTovarPartyNo.AsString;
 if (InputQuery('Введите название партии', ' > ', s)) then
  begin
   for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
    begin
     spKartTovar.Bookmark:=RxDBGrid1.SelectedRows[i];
     quWork.SQL.Clear;
     quWork.SQL.Add('update Rashod set PartyNo=:NewPartyNo where NaklNo=:NaklNo and PartyNo=:OldPartyNo and TovarNo=:TovarNo');
     quWork.ParamByName('NaklNo').AsInteger:=spKartTovarNaklNo.AsInteger;
     quWork.ParamByName('OldPartyNo').AsString:=spKartTovarPartyNo.AsString;
     quWork.ParamByName('NewPartyNo').AsString:=S;
     quWork.ParamByName('TovarNo').AsInteger:=TovarNoL;
     quWork.ExecSQL;
    end;
  end;
end;

procedure TfmKart2.acFilterPostExecute(Sender: TObject);
var
 RetPost:TRetPost;
begin
// S:=spKartTovarPostNo.AsString;
 if not (acFilterPost.Checked)  then
  begin
    RetPost:=EditPost(True,True);
    if RetPost.PostNo<>0 then
      begin
       acFilterPost.Checked:=not acFilterPost.Checked;
       spKartTovar.Filtered:=False;
       spKartTovar.Filter:=' PostNo= '+IntToStr(RetPost.PostNo);
       spKartTovar.Filtered:=True;
       acFilterParty.Checked := False;
      end;
 end
 else
  begin
   acFilterPost.Checked:=not acFilterPost.Checked;
   spKartTovar.Filtered:=False;
   acFilterParty.Checked := False;
  end;
end;

procedure TfmKart2.frxReportKartTovarGetValue(const ParName: String;
  var ParValue: Variant);
begin
   if ParName='RepTitle' then ParValue:=RepTitle;
   if ParName='Tovar' then    ParValue:=Caption;
   if ParName='Ostatok' then  ParValue:=Ostatok;
end;

procedure TfmKart2.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmKart2.acPrintKartExecute(Sender: TObject);
begin
 spKartTovar.DisableConstraints;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReportKartTovar.LoadFromFile(PathFR3+'Kart0.fr3');
 frxReportKartTovar.ShowReport;
 spKartTovar.EnableControls;
end;

procedure TfmKart2.acPrintBuhKartExecute(Sender: TObject);
begin
 spKartTovar.DisableConstraints;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReportKartTovar.LoadFromFile(PathFR3+'Kart1.fr3');
 frxReportKartTovar.ShowReport;
 spKartTovar.EnableControls;
end;

procedure TfmKart2.ComboBox1Change(Sender: TObject);
begin
 spKartTovar.Close;
 if ComboBox1.ItemIndex = 0 then
 begin
     spKartTovar.ParamByName('@BuhBegin').AsInteger:=1;
     spKartTovar.ParamByName('@BuhEnd').AsInteger:=3;
 end;
  if ComboBox1.ItemIndex = 1 then
 begin
     spKartTovar.ParamByName('@BuhBegin').AsInteger:=2;
     spKartTovar.ParamByName('@BuhEnd').AsInteger:=2;
 end;
  if ComboBox1.ItemIndex = 2 then
 begin
     spKartTovar.ParamByName('@BuhBegin').AsInteger:=3;
     spKartTovar.ParamByName('@BuhEnd').AsInteger:=3;
 end;
  if ComboBox1.ItemIndex = 3 then
 begin
     spKartTovar.ParamByName('@BuhBegin').AsInteger:=1;
     spKartTovar.ParamByName('@BuhEnd').AsInteger:=1;
 end;
  if ComboBox1.ItemIndex = 4 then
 begin
     spKartTovar.ParamByName('@BuhBegin').AsInteger:=1;
     spKartTovar.ParamByName('@BuhEnd').AsInteger:=2;
 end;
  if ComboBox1.ItemIndex = 5 then
 begin
     spKartTovar.ParamByName('@BuhBegin').AsInteger:=3;
     spKartTovar.ParamByName('@BuhEnd').AsInteger:=1;
 end;
 spKartTovar.Open;
end;

end.
