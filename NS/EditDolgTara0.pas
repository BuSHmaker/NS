unit EditDolgTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, IniFiles, RxQuery, ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, frxDBSet, frxClass, Mask, Menus;

type
  TfmEditDolgTara = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    UpdateSQL1: TUpdateSQL;
    bbOtchet: TBitBtn;
    bbCancel: TBitBtn;
    frxDBDolgTaraPost: TfrxDBDataset;
    spDolgTaraPost: TStoredProc;
    spDolgTaraPostKolInSaldo: TBCDField;
    spDolgTaraPostKolRas: TBCDField;
    spDolgTaraPostKolPrih: TBCDField;
    spDolgTaraPostNameTara: TStringField;
    dsDolgTaraPost: TDataSource;
    spDolgTaraPostKolDolg: TBCDField;
    spDolgTaraPostPrice: TBCDField;
    quWork: TQuery;
    spDolgTaraPostTaraNo: TSmallintField;
    meDateSaldo: TMaskEdit;
    quWriteSaldo: TQuery;
    bbWriteSaldo: TBitBtn;
    spDolgTaraPostKolOplat: TBCDField;
    Label1: TLabel;
    edSum: TMaskEdit;
    bbPrintAct: TBitBtn;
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
    frDBDolgTaraPostForAct: TfrxDBDataset;
    dsDolgTaraPostForAct: TDataSource;
    frxReport3: TfrxReport;
    spDolgTaraPostForActAddressNo: TSmallintField;
    spDolgTaraPostForActAddress: TStringField;
    frxReport2: TfrxReport;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    spDolgTaraToMoney: TStoredProc;
    spDolgTaraToMoneyNaklNo: TIntegerField;
    spDolgTaraToMoneyDateNakl: TDateTimeField;
    spDolgTaraToMoneyNom: TIntegerField;
    spDolgTaraToMoneyTipNo: TSmallintField;
    spDolgTaraToMoneyTipName: TStringField;
    frxReport1: TfrxReport;
    procedure bbOtchetClick(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure meDateSaldoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbCancelClick(Sender: TObject);
    procedure bbWriteSaldoClick(Sender: TObject);
    procedure ShowSumDolg;
    procedure spDolgTaraPostAfterPost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure bbPrintActClick(Sender: TObject);
    procedure ReadConst;
    procedure N1Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
  private
    { Private declarations }
    DateBegin,DateEnd:TDate;
    Titul, FirmName,PostName,
    StringSumma,Srok,LastSrok,DirFirmName,BuhFirmName:string;
    DebetPrev,KreditPrev,DebetRes, SumRas, SumPrih,
    KreditRes : double;
  public
    PostNoL:integer;
    { Public declarations }
  end;

var
  fmEditDolgTara: TfmEditDolgTara;
  procedure EditDolgTara(PostNo:integer);
implementation

uses DolgTara0, Utils, data, SelectPeriod0 , ListCreatedNakl0;

{$R *.DFM}
procedure EditDolgTara(PostNo:integer);
var
 RetPeriod:TRetPeriod;
 MinPostDateNaklR, MinPostDateNaklP : TDateTime;
begin
 fmEditDolgTara:=TfmEditDolgTara.Create(Application);
 try
 with fmEditDolgTara do
  begin
   PostNoL:=PostNo;
   if Data.CodeAccess<>1 then
    RxDBGrid1.ReadOnly:=True;
   quWork.SQL.Clear;
   quWork.SQL.Add('select ISNULL(Min(DateNakl),''01.01.1990'') MinPostDate from NaklR where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=PostNo;
   quWork.Open;
   MinPostDateNaklR:=quWork.FieldByName('MinPostDate').AsDateTime;
   quWork.Close;

   quWork.SQL.Clear;
   quWork.SQL.Add('select ISNULL(Min(DateNakl),''01.01.1990'') MinPostDate from NaklP where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=PostNo;
   quWork.Open;
   MinPostDateNaklP:=quWork.FieldByName('MinPostDate').AsDateTime;
   quWork.Close;

   quWork.SQL.Clear;
   quWork.SQL.Add('select ISNULL(Max(DateBegin),''01.01.1990'') DateBegin from SaldoTara where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=PostNo;
   quWork.Open;
   DateBegin:=quWork.FieldByName('DateBegin').AsDateTime;
   quWork.Close;
   DateEnd:=Date();
   if DateBegin = StrToDate('01.01.1990') then
      begin
        if MinPostDateNaklP > MinPostDateNaklR then DateBegin := MinPostDateNaklR
                                               else DateBegin := MinPostDateNaklP;
        if DateBegin = StrToDate('01.01.1990') then
            begin
              if MinPostDateNaklP > MinPostDateNaklR then DateBegin := MinPostDateNaklP
                                                     else DateBegin := MinPostDateNaklR;
            end;

      end;

   RetPeriod:=SelectPeriod(DateBegin,-1);
   if RetPeriod.DateBegin<>0 then
    begin
     DateBegin:=RetPeriod.DateBegin;
     DateEnd:=RetPeriod.DateEnd;
     Screen.Cursor:=crHourGlass;
     spDolgTaraPost.ParamByName('@DateBegin').AsDate:=DateBegin;
     spDolgTaraPost.ParamByName('@DateEnd').AsDate:=DateEnd;
     spDolgTaraPost.ParamByName('@PostNo').AsInteger:=PostNo;
     spDolgTaraPost.Open;
     ReadConst;
     RxDBGrid1.Columns[1].Title.Caption:='На '+FormatDateTime('dd.mm.yy',DateBegin);
     RxDBGrid1.Columns[5].Title.Caption:='На '+FormatDateTime('dd.mm.yy',DateEnd);
    end;
  end;
 Screen.Cursor:=crDefault;
 if RetPeriod.DateBegin<>0 then
  fmEditDolgTara.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmEditDolgTara.spDolgTaraPost.Open;
 fmEditDolgTara.Free;
 end;
end;
procedure TfmEditDolgTara.PopupMenu1Popup(Sender: TObject);
begin
 N1.Enabled := (not spDolgTaraPost.IsEmpty);
end;

procedure TfmEditDolgTara.bbOtchetClick(Sender: TObject);
begin
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'OborotTara0.fr3');
 frxReport1.ShowReport;
end;

procedure TfmEditDolgTara.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='DateBegin' then
  ParValue:=DateBegin;

 if ParName='DateEnd' then
  ParValue:=DateEnd;

 if ParName='Titul' then ParValue:=Titul;
 if ParName='FirmName' then ParValue:=FirmName;
 if ParName='FirmName1' then
   begin
     if DebetRes > KreditRes then ParValue:=PostName
                             else ParValue:=FirmName;
   end;
 if ParName='FirmName2' then
   begin
     if DebetRes > KreditRes then ParValue:=FirmName
                             else ParValue:=PostName;
   end;
 if ParName='PostName' then ParValue:=PostName;
 if ParName='DatePrev' then ParValue:=DateToStr(DateBegin);
 if ParName='DateRes' then ParValue:=DateToStr(DateEnd);
 if ParName='CurDate' then ParValue:=DateToStr(GetDateFromSQL);
 if ParName='DebetPrev' then ParValue:=DebetPrev;
 if ParName='KreditPrev' then ParValue:=KreditPrev;
 if ParName='SumRas' then ParValue:=SumRas;
 if ParName='SumPrih' then ParValue:=SumPrih;
 if ParName='DebetRes' then ParValue:=DebetRes;
 if ParName='KreditRes' then ParValue:=KreditRes;
 if ParName='StringSumma' then ParValue:=StringSumma;
 if ParName='Srok' then ParValue:=Srok;
 if ParName='LastSrok' then ParValue:=LastSrok;
 if ParName='DirFirmName' then ParValue:=DirFirmName;
 if ParName='BuhFirmName' then ParValue:=BuhFirmName;

 if ParName='RepTitle' then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
   dmDataModule.quWork.ParamByName('PostNo').AsInteger:=fmDolgTara.spDolgTaraPostNo.AsInteger;
   dmDataModule.quWork.Open;
   ParValue:='Отчет по таре за '+DateToStr(DateBegin)+' '+DateToStr(DateEnd)+' по '+dmDataModule.quWork.FieldByName('NameLong').AsString;
   dmDataModule.quWork.Close;
  end;
end;

procedure TfmEditDolgTara.meDateSaldoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if Key =VK_DOWN then
  RxDBGrid1.SetFocus;
end;

procedure TfmEditDolgTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (meDateSaldo.Visible) then
  if  (spDolgTaraPost.Bof) then
   if   (Key =VK_UP)        then
    if  (RxDBGrid1.Col=6)    then meDateSaldo.SetFocus;
end;

procedure TfmEditDolgTara.bbCancelClick(Sender: TObject);
begin
 if (meDateSaldo.Visible) and
    (Application.MessageBox('Записать сальдо ?','Долг по таре',MB_YESNO)=IDYES) then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('delete from SaldoTara where DateBegin=:DateBegin and PostNo=:PostNo');
   quWork.ParamByName('DateBegin').AsDate:=StrToDate(meDateSaldo.Text);
   quWork.ParamByName('PostNo').AsInteger:=PostNoL;
   quWork.ExecSQL;
   spDolgTaraPost.First;
   while not spDolgTaraPost.Eof do
    begin
     quWriteSaldo.ParamByName('DateBegin').AsDate:=StrToDate(meDateSaldo.Text);
     quWriteSaldo.ParamByName('PostNo').AsInteger:=PostNoL;
     quWriteSaldo.ParamByName('TaraNo').AsInteger:=spDolgTaraPostTaraNo.AsInteger;
     quWriteSaldo.ParamByName('KolSaldo').AsFloat:=spDolgTaraPostKolDolg.AsFloat;
     quWriteSaldo.ParamByName('Price').AsFloat:=spDolgTaraPostPrice.AsFloat;
     quWriteSaldo.ExecSQL;
     spDolgTaraPost.Next;
    end;
  end;
end;

procedure TfmEditDolgTara.bbWriteSaldoClick(Sender: TObject);
var
 TmpLeft:integer;
begin
 if not meDateSaldo.Visible then
  begin
   meDateSaldo.Text:=FormatDateTime('dd.mm.yyyy',DateEnd);
   meDateSaldo.Top:=0;
   TmpLeft:=RxDBGrid1.Left+RxDBGrid1.IndicatorOffset+11+1;
   TmpLeft:=TmpLeft+RxDBGrid1.Columns[0].Width+1+
                    RxDBGrid1.Columns[1].Width+1+
                    RxDBGrid1.Columns[2].Width+1+
                    RxDBGrid1.Columns[3].Width+1+
                    RxDBGrid1.Columns[4].Width+1;
   meDateSaldo.Left:=TmpLeft;
   meDateSaldo.Width:=RxDBGrid1.Columns[5].Width+1+1;
   meDateSaldo.Visible:=True;
   meDateSaldo.SetFocus;
  end;

end;

procedure TfmEditDolgTara.ShowSumDolg;
var sBookmark : string;
    Summa : Double;
begin
 spDolgTaraPost.DisableControls;
 sBookmark := spDolgTaraPost.Bookmark;
  spDolgTaraPost.First;
  Summa := 0;
  while not spDolgTaraPost.Eof do
    begin
     Summa := Summa + spDolgTaraPostKolDolg.AsFloat * spDolgTaraPostPrice.AsFloat;
     spDolgTaraPost.Next;
    end;
    edSum.Text := Format('%15.2f',[Summa]);
 spDolgTaraPost.Bookmark := sBookmark;
 spDolgTaraPost.EnableControls;
end;

procedure TfmEditDolgTara.spDolgTaraPostAfterPost(DataSet: TDataSet);
begin
ShowSumDolg;
end;

procedure TfmEditDolgTara.FormShow(Sender: TObject);
begin
ShowSumDolg;
end;

procedure TfmEditDolgTara.bbPrintActClick(Sender: TObject);
begin
 spDolgTaraPostForAct.ParamByName('@DateBegin').AsDate:=DateBegin;
 spDolgTaraPostForAct.ParamByName('@DateEnd').AsDate:=DateEnd;
 spDolgTaraPostForAct.ParamByName('@PostNo').AsInteger:=PostNoL;
 spDolgTaraPostForAct.Open;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'ActTara0.fr3');
// frxReport2.LoadFromFile(PathFR3+'ActTara1.fr3');
// frxReport3.LoadFromFile(PathFR3+'ActTara2.fr3');
//  frxReport1.Reports.Clear;
//  frxReport1.Reports.Add(frxReport1);
 frxReport1.ShowReport(true);
//  frxReport1.Reports.Add(frxReport2);
// frxReport2.ShowReport(true);
//  frxReport1.Reports.Add(frxReport3);
// frxReport3.ShowReport(true);
//  frxReport1.ShowReport;
 spDolgTaraPostForAct.Close;
end;

procedure TfmEditDolgTara.ReadConst;
var Dolg:Double;
    Ini:TIniFile;
begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=PostNoL;
   quWork.Open;
   PostName:=quWork.FieldByName('NameLong').AsString;
   quWork.Close;
   quWork.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quWork.Open;
   FirmName:=quWork.FieldByName('NameLong').AsString;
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
   Srok :=Ini.ReadString('TaraAct','Srok','9');
   LastSrok :=Ini.ReadString('TaraAct','LastSrok','14');
   DirFirmName := GetDBUserFIO(Ini.ReadInteger('Options','DirUserNo',-1));
   BuhFirmName := GetDBUserFIO(Ini.ReadInteger('Options','BuhUserNo',-1));
  Ini.Free;

end;

procedure TfmEditDolgTara.N1Click(Sender: TObject);
begin
if (Application.MessageBox('Перевести тарный долг в денежный?','Долг по таре',MB_YESNO)=IDYES) then
  begin
   spDolgTaraToMoney.ParamByName('@DateBegin').AsDate:=DateBegin;
   spDolgTaraToMoney.ParamByName('@DateEnd').AsDate:=DateEnd;
   spDolgTaraToMoney.ParamByName('@PostNo').AsInteger:=PostNoL;
   spDolgTaraToMoney.ParamByName('@UserNo').AsInteger:=data.UserNo;
   spDolgTaraToMoney.Open;
   if not spDolgTaraToMoney.IsEmpty then
       begin
        ListCreatedNakl;
        fmDolgTara.spDolgTara.Close;
        spDolgTaraPost.Close;
        fmDolgTara.spDolgTara.Open;
        fmDolgTara.spDolgTara.Locate('PostNo',PostNoL,[]);
        spDolgTaraPost.Open;
        ShowSumDolg;
       end
   else Application.MessageBox('Перевести тарный долг не возможности','Долг по таре',MB_OK);
     
  end;
end;

end.
