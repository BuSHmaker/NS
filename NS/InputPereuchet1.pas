unit InputPereuchet1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons,
  Mask, ToolEdit, RxQuery, DBCtrls, ComCtrls,BDE, Menus, StrUtils,
  frxDBSet, frxClass, ToolWin, ActnList, rxStrUtils, RxMemDS;

type
  TfmInpPere = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quWork: TQuery;
    spInputPereuchet: TStoredProc;
    dsInputPereuchet: TDataSource;
    spInputPereuchetTovarNo: TSmallintField;
    spInputPereuchetOstatokIn: TBCDField;
    spInputPereuchetKolPrih: TBCDField;
    spInputPereuchetKolRas: TBCDField;
    spInputPereuchetKolCalc: TBCDField;
    spInputPereuchetKolPere: TBCDField;
    spInputPereuchetKolOstatok: TBCDField;
    spInputPereuchetPriceOut: TBCDField;
    spInputPereuchetNameTovar: TStringField;
    spInputPereuchetVidName: TStringField;
    spInputPereuchetPriceIn: TBCDField;
    quPereuchet: TQuery;
    UpdateSQL1: TUpdateSQL;
    spInpPereForOst: TStoredProc;
    spInpPereForOstTovarNo: TSmallintField;
    spInpPereForOstKolCalc: TBCDField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    spInputPereuchetCompanyNo: TSmallintField;
    spInputPereuchetCompanyName: TStringField;
    frxDBInputPereuchet: TfrxDBDataset;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    cbSklad: TComboBox;
    Label2: TLabel;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    Label3: TLabel;
    deDatePere: TDateEdit;
    ToolBar2: TToolBar;
    ToolButton3: TToolButton;
    StatusBar1: TStatusBar;
    ProgressBar1: TProgressBar;
    ActionList1: TActionList;
    acRecount: TAction;
    acKartPere: TAction;
    N2: TMenuItem;
    acEqualOst: TAction;
    N3: TMenuItem;
    acExit: TAction;
    ToolButton4: TToolButton;
    acWritePere: TAction;
    ToolButton5: TToolButton;
    acOnlyRed: TAction;
    N4: TMenuItem;
    acPrintBlank: TAction;
    acPrintItog: TAction;
    tbPrint: TToolButton;
    PopupMenu2: TPopupMenu;
    N5: TMenuItem;
    N6: TMenuItem;
    acKart: TAction;
    N7: TMenuItem;
    quActTovarD: TQuery;
    quOstatok: TQuery;
    quOstatokPartyNo: TStringField;
    quOstatokKol: TBCDField;
    quOstatokPriceIn: TBCDField;
    quOstatokPriceOut: TBCDField;
    spGetOstatokForRashod: TStoredProc;
    quOstatokAdd: TRxQuery;
    UpdateSQL2: TUpdateSQL;
    quOstatokAddPartyNo: TStringField;
    quOstatokAddKol: TBCDField;
    quOstatokAddPriceOut: TBCDField;
    quOstatokAddPriceIn: TBCDField;
    N8: TMenuItem;
    acPrintBlankWOOstatok: TAction;
    spCorrOstatok: TStoredProc;
    frxReport1: TfrxReport;
    quOstatokTipNDS: TSmallintField;
    acLoadFromFile: TAction;
    ToolButton6: TToolButton;
    OpenDialog1: TOpenDialog;
    mdTovar: TRxMemoryData;
    quGetPriceTovar: TQuery;
    quGetPriceTovarPriceOut: TBCDField;
    quGetPriceTovarPriceIn: TBCDField;
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure spInputPereuchetFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acRecountExecute(Sender: TObject);
    procedure acKartPereExecute(Sender: TObject);
    procedure acEqualOstExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acWritePereExecute(Sender: TObject);
    procedure acOnlyRedExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acPrintBlankExecute(Sender: TObject);
    procedure acPrintItogExecute(Sender: TObject);
    procedure acKartExecute(Sender: TObject);
    procedure acPrintBlankWOOstatokExecute(Sender: TObject);
    procedure acLoadFromFileExecute(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
    Companyes,RepTitle:string;
    DatePere,DateLastPere:TDateTime;
    SkladNo:integer;
    SkladName :string;
    procedure spInputPereuchetFilterCompany(DataSet: TDataSet;
      var Accept: Boolean);
  public
    { Public declarations }
  end;

var
  fmInpPere: TfmInpPere;
  procedure InputPereuchet;
implementation

uses data, qrPrintPere0, Tovar0, KartTovarPere0, SelectItem0,
  SelectCompany0, Kart2,ResultProc0 ;

{$R *.DFM}
procedure InputPereuchet;
begin
 fmInpPere:=TfmInpPere.Create(Application);
 try
 with fmInpPere do
  begin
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
     cbSklad.ItemIndex:=0;
    end;
   deDatePere.Date:=Date();
  end;
 fmInpPere.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmInpPere.spInputPereuchet.Close;
 fmInpPere.Free;
 end;
end;

procedure TfmInpPere.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean;
begin
 Found:=False;
 if RxDBGrid1.Col<>1 then
  begin
   if (Key in ['A'..'Z','a'..'z','а'..'я','А'..'Я',' ']) then
    begin
     SearchString:=SearchString+Key;
     if not spInputPereuchet.Locate('NameTovar',SearchString,[loPartialKey,loCaseInsensitive])then
      begin
       Beep;
       SearchString:=Copy(SearchString,1,length(Trim(SearchString))-1);
      end;
      Key:=Chr(0);
    end
   end
  else
   if (Key in Data.SearchSet) then
    begin
     SearchString:=SearchString+Key;

     try
     Found:=spInputPereuchet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
     except
     SearchString:='';
     end;
     if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
      if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
     Key:=Chr(0);
    end
end;

procedure TfmInpPere.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 RetTovar:TRetTovar;
begin
 case Key of
  VK_DOWN,VK_UP :SearchString:='';
  VK_INSERT:begin
             Key:=0;
             RetTovar:=Tovar(True);
             if (RetTovar.TovarNo>0) and (not spInputPereuchet.Locate('TovarNo',RetTovar.TovarNo,[])) then
              begin
               quGetPriceTovar.Close;
               quGetPriceTovar.ParamByName('DatePere').AsDate:=DatePere;
               quGetPriceTovar.ParamByName('TovarNo').AsInteger:=RetTovar.TovarNo;
               quGetPriceTovar.Open;
               spInputPereuchet.Append;
               spInputPereuchetTovarNo.AsInteger:=RetTovar.TovarNo;
               spInputPereuchetNameTovar.AsString:=RetTovar.NameTovar;
               spInputPereuchetKolPere.AsCurrency:=0;
               spInputPereuchetOstatokIn.AsCurrency:=0;
               spInputPereuchetPriceIn.AsCurrency:=quGetPriceTovarPriceIn.AsCurrency;
               spInputPereuchetPriceOut.AsCurrency:=quGetPriceTovarPriceOut.AsCurrency;
               spInputPereuchet.Post;
               quGetPriceTovar.Close;
              end;

            end;
  VK_RETURN     :begin
                  SearchString:='';
                  if spInputPereuchet.State in [dsEdit] then spInputPereuchet.Next;
                 end;
 end;
end;

procedure TfmInpPere.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if spInputPereuchetKolCalc.AsCurrency<>spInputPereuchetKolPere.AsCurrency then
  AFont.Color:=clRed;
end;

procedure TfmInpPere.RxDBGrid1DblClick(Sender: TObject);
begin
 KartTovarPere(SkladNo,spInputPereuchetTovarNo.AsInteger,DateLastPere);
end;

procedure TfmInpPere.spInputPereuchetFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=(spInputPereuchetKolCalc.AsCurrency<>spInputPereuchetKolPere.AsCurrency);
end;

procedure TfmInpPere.spInputPereuchetFilterCompany(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=IsWordPresent(spInputPereuchetCompanyNo.AsString,Companyes,[',',')','(']);
end;

procedure TfmInpPere.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

procedure TfmInpPere.acRecountExecute(Sender: TObject);
begin
 if ((Date - deDatePere.Date > 3)and (Data.CodeAccess <> 1)) then
  begin
   Application.MessageBox('Нельзя записать переучет задним числом','Внимание!',MB_OK);
   exit;
  end ;

 if spInputPereuchet.Active then Exit;
 spInputPereuchet.ParamByName('@EqualOst').AsBoolean:=(Application.MessageBox('Сравнять остатки ?','Переучет',MB_YESNO)=IDYES);
 Screen.Cursor:=crHourGlass;
 SkladNo:=Integer(cbSklad.Items.Objects[cbSklad.ItemIndex]);
 SkladName:=cbSklad.Items.Strings[cbSklad.ItemIndex];
 cbSklad.Enabled:=False;
 deDatePere.Enabled:=False;
 DateLastPere:=0;
 DatePere:=deDatePere.Date;

 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(DatePere) DatePere '+
                'from Pereuchet                '+
                'where (SkladNo=:SkladNo) and  '+
                '      (DatePere<:DatePere)    ');
 quWork.ParamByName('DatePere').AsDate:=DatePere;
 quWork.ParamByName('SkladNo').AsSmallInt:=SkladNo;
 quWork.Open;
 DateLastPere:=quWork.FieldByName('DatePere').AsDateTime;
 quWork.Close;
 StatusBar1.Panels[1].Text:='Предыдущий переучет :'+DateToStr(DateLastPere);
 spInputPereuchet.ParamByName('@DatePere').AsDate:=DatePere;
 spInputPereuchet.ParamByName('@SkladNo').AsSmallInt:=SkladNo;
 spInputPereuchet.Open;
 Screen.Cursor:=crDefault;
end;

procedure TfmInpPere.acKartPereExecute(Sender: TObject);
begin
 KartTovarPere(SkladNo,spInputPereuchetTovarNo.AsInteger,DateLastPere);
end;

procedure TfmInpPere.acEqualOstExecute(Sender: TObject);
var
 i:integer;
begin
 if Application.MessageBox('Вы уверены ?','Переучет',MB_YESNO)=IDYES then
  begin
   spInputPereuchet.DisableControls;
   try
   ProgressBar1.Visible:=True;
   ProgressBar1.Position:=0;
   ProgressBar1.Max:=spInputPereuchet.RecordCount;
   spInputPereuchet.First;
   i:=1;
   while not spInputPereuchet.Eof do
    begin
     ProgressBar1.Position:=i;
     if spInputPereuchetKolCalc.AsCurrency<>spInputPereuchetKolPere.AsCurrency then
      begin
       spInputPereuchet.Edit;
       spInputPereuchetKolPere.AsCurrency:=spInputPereuchetKolCalc.AsCurrency;
       spInputPereuchet.Post;
      end;
     Inc(I);
     spInputPereuchet.Next;
    end;
   finally
   spInputPereuchet.EnableControls;
   ProgressBar1.Visible:=False;
   end;
  end;
end;

procedure TfmInpPere.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acRecount.Enabled:=not spInputPereuchet.Active;
 acWritePere.Enabled:=spInputPereuchet.Active;
 acLoadFromFile.Enabled:=spInputPereuchet.Active;
 tbPrint.Enabled:=spInputPereuchet.Active;
 acKart.Enabled:=spInputPereuchet.Active;
 acKartPere.Enabled:=spInputPereuchet.Active;
 acEqualOst.Enabled:=spInputPereuchet.Active;
end;

procedure TfmInpPere.acWritePereExecute(Sender: TObject);
var
 i,ActNoTip1,ActNoTip2,ActNo:integer;
 KolCorr, KolCorr2:Currency;
begin
if Application.MessageBox('Записать переучет ?','Переучет', MB_YESNO or MB_DEFBUTTON2)=IDYES then
begin
 Screen.Cursor:=crHourGlass;
 spInputPereuchet.Filtered:=False;
 StatusBar1.Panels[1].Text:='Удаление...';
 Application.ProcessMessages;
 quWork.SQL.Clear;
 quWork.SQL.Add('delete from Pereuchet where (DatePere=:DatePere) and (SkladNo=:SkladNo)');
 quWork.ParamByName('DatePere').AsDate:=DatePere;
 quWork.ParamByName('SkladNo').AsSmallInt:=SkladNo;
 quWork.ExecSQL;

 StatusBar1.Panels[1].Text:='Блокировка накладных...';
 Application.ProcessMessages;
 quWork.SQL.Clear;
 quWork.SQL.Add('update NaklR set Locked=1 where Locked=0 and DateNakl<=:DatePere');
 quWork.ParamByName('DatePere').AsDate:=DatePere;
 quWork.ExecSQL;

 quWork.SQL.Clear;
 quWork.SQL.Add('update NaklP set Locked=1 where Locked=0 and DateNakl<=:DatePere');
 quWork.ParamByName('DatePere').AsDate:=DatePere;
 quWork.ExecSQL;

 quWork.SQL.Clear;
 quWork.SQL.Add('update NaklM set Locked=1 where Locked=0 and DateNakl<=:DatePere and (SkladNoSender=:SkladNo or SkladNoReceiver=:SkladNo)');
 quWork.ParamByName('DatePere').AsDate:=DatePere;
 quWork.ParamByName('SkladNo').AsSmallInt:=SkladNo;
 quWork.ExecSQL;

 quWork.SQL.Clear;
 quWork.SQL.Add('insert into DaysD (DateDay,ItemNo,UserNo,ActionNo,Description) '+
                ' select DateDay,(SELECT ISNULL(MAX(ItemNo),0)+1 '+
                '                 FROM DaysD '+
                '                 WHERE DaysD.DateDay=DaysM.DateDay), '+
                '        -1,2,''Закрытие дня переучетом '' '+
                ' from DaysM '+
                ' WHERE Closed=0 and DateDay<=:DatePere');
 quWork.ParamByName('DatePere').AsDate:=DatePere;
 quWork.ExecSQL;

 quWork.SQL.Clear;
 quWork.SQL.Add('UPDATE DaysM SET Closed=1 '+
               ' WHERE Closed=0 and DateDay<=:DatePere');
 quWork.ParamByName('DatePere').AsDate:=DatePere;
 quWork.ExecSQL;


 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(ActNo) ActNo from ActTovarM');
 quWork.Open;
 ActNoTip2:=quWork.FieldByName('ActNo').AsInteger+1;
 quWork.Close;

 quWork.SQL.Clear;
 quWork.SQL.Add('insert into ActTovarM '+
                ' (ActNo,Tip,DateAct,OtdelNo,IsAuto,Spravka) '+
                'values '+
                ' (:ActNo,2,:DatePere,:OtdelNo,1,''Переучет'')');
 quWork.ParamByName('ActNo').AsInteger:=ActNoTip2;
 quWork.ParamByName('DatePere').AsDate:=DatePere;
 quWork.ParamByName('OtdelNo').AsInteger:=SkladNo;
 quWork.ExecSQL;

 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(ActNo) ActNo from ActTovarM');
 quWork.Open;
 ActNoTip1:=quWork.FieldByName('ActNo').AsInteger+1;
 quWork.Close;

 quWork.SQL.Clear;
 quWork.SQL.Add('insert into ActTovarM '+
                ' (ActNo,Tip,DateAct,OtdelNo,IsAuto,Spravka) '+
                'values '+
                ' (:ActNo,1,:DatePere,:OtdelNo,1,''Переучет'')');
 quWork.ParamByName('ActNo').AsInteger:=ActNoTip1;
 quWork.ParamByName('DatePere').AsDate:=DatePere;
 quWork.ParamByName('OtdelNo').AsInteger:=SkladNo;
 quWork.ExecSQL;

 StatusBar1.Panels[1].Text:='Запись переучета...';
 Application.ProcessMessages;
 spInputPereuchet.DisableControls;
 spInputPereuchet.First;
 ProgressBar1.Visible:=True;
 ProgressBar1.Max:=spInputPereuchet.RecordCount;
 i:=1;
 while not spInputPereuchet.EOF do
  begin
   ProgressBar1.Position:=i;
   quPereuchet.ParamByName('SkladNo').AsSmallInt:=SkladNo;
   quPereuchet.ParamByName('DatePere').AsDateTime:=DatePere;
   quPereuchet.ParamByName('KolOst').AsCurrency:=spInputPereuchetKolPere.AsCurrency;
   quPereuchet.ParamByName('TovarNo').AsInteger:=spInputPereuchetTovarNo.AsInteger;
   quPereuchet.ParamByName('KolCalc').AsCurrency:=spInputPereuchetKolCalc.AsCurrency;
   quPereuchet.ParamByName('PriceOut').AsCurrency:=spInputPereuchetPriceOut.AsCurrency;
   quPereuchet.ParamByName('PriceIn').AsCurrency:=spInputPereuchetPriceIn.AsCurrency;
   quPereuchet.ParamByName('UserNo').AsSmallInt:=Data.UserNo;
   quPereuchet.ExecSQL;

   KolCorr:=spInputPereuchetKolCalc.AsCurrency-spInputPereuchetKolPere.AsCurrency;
   KolCorr2 := KolCorr;
   if KolCorr>0 then //недостача
    begin
     ActNo:=ActNoTip2;
    end
   else
    begin
     ActNo:=ActNoTip1;
    end;

   quOstatok.Close;
   quOstatok.ParamByName('SkladNo').AsInteger:=SkladNo;
   quOstatok.ParamByName('TovarNo').AsInteger:=spInputPereuchetTovarNo.AsInteger;
   quOstatok.ParamByName('DatePere').AsDate:=DatePere;
   quOstatok.Open;

   if KolCorr<0 then //излишек
    begin
     //сначала ищу и закрываю минуса
     quOstatokAdd.Close;
     quOstatokAdd.ParamByName('SkladNo').AsInteger:=SkladNo;
     quOstatokAdd.ParamByName('TovarNo').AsInteger:=spInputPereuchetTovarNo.AsInteger;
     quOstatokAdd.ParamByName('DatePere').AsDate:=DatePere;
     quOstatokAdd.MacroByName('_where').AsString:='Kol<0';
     quOstatokAdd.MacroByName('_order').AsString:='Kol desc';
     quOstatokAdd.Open;

     while (not quOstatokAdd.Eof) and (KolCorr<>0) do
      begin
       quActTovarD.ParamByName('ActNo').AsInteger:=ActNo;
       quActTovarD.ParamByName('TovarNo').AsSmallInt:=spInputPereuchetTovarNo.AsInteger;
       quActTovarD.ParamByName('PartyNo').AsString:=quOstatokAddPartyNo.AsString;
       quActTovarD.ParamByName('PriceIn').AsCurrency:=quOstatokAddPriceIn.AsCurrency;
       quActTovarD.ParamByName('PriceOut').AsCurrency:=quOstatokAddPriceOut.AsCurrency;
       quActTovarD.ParamByName('TipNDS').AsInteger:=quOstatokTipNDS.AsInteger;
       if quOstatokAddKol.AsCurrency<0 then
        begin
         if quOstatokAddKol.AsCurrency<=KolCorr then
          begin
           quActTovarD.ParamByName('Kol').AsCurrency:=-KolCorr;
           KolCorr:=0;
           quOstatokAdd.Edit;
           quOstatokAddKol.AsCurrency:=quOstatokAddKol.AsCurrency-KolCorr;
           quOstatokAdd.Post;
          end
         else
          begin
           quActTovarD.ParamByName('Kol').AsCurrency:=-quOstatokAddKol.AsCurrency;
           KolCorr:=quOstatokAddKol.AsCurrency-KolCorr;
           quOstatokAdd.Edit;
           quOstatokAddKol.AsCurrency:=0;
           quOstatokAdd.Post;
          end;
         quActTovarD.ExecSQL;
        end;
       if quOstatokAddKol.AsCurrency=0 then
        quOstatokAdd.Next;
      end;

      if KolCorr<0 then
       begin
        quOstatokAdd.Close;
        quOstatokAdd.ParamByName('SkladNo').AsInteger:=SkladNo;
        quOstatokAdd.ParamByName('TovarNo').AsInteger:=spInputPereuchetTovarNo.AsInteger;
        quOstatokAdd.ParamByName('DatePere').AsDate:=DatePere;
        quOstatokAdd.MacroByName('_where').AsString:='0=0';
        quOstatokAdd.MacroByName('_order').AsString:='DateParty';
        quOstatokAdd.Open;
        quOstatokAdd.Last;
        if not quOstatokAdd.IsEmpty then
         begin
          quActTovarD.ParamByName('ActNo').AsInteger:=ActNo;
          quActTovarD.ParamByName('TovarNo').AsSmallInt:=spInputPereuchetTovarNo.AsInteger;
          quActTovarD.ParamByName('PartyNo').AsString:=quOstatokAddPartyNo.AsString;
          quActTovarD.ParamByName('PriceIn').AsCurrency:=quOstatokAddPriceIn.AsCurrency;
          quActTovarD.ParamByName('PriceOut').AsCurrency:=quOstatokAddPriceOut.AsCurrency;
          quActTovarD.ParamByName('TipNDS').AsInteger:=quOstatokTipNDS.AsInteger;
          quActTovarD.ParamByName('Kol').AsCurrency:=-KolCorr;
          quActTovarD.ExecSQL;
         end;
        quOstatokAdd.Close;
       end;

     {quActTovarD.ParamByName('ActNo').AsInteger:=ActNo;
     quActTovarD.ParamByName('TovarNo').AsSmallInt:=spInputPereuchetTovarNo.AsInteger;
     quActTovarD.ParamByName('PartyNo').AsString:=quOstatokPartyNo.AsString;
     quActTovarD.ParamByName('PriceIn').AsCurrency:=quOstatokPriceIn.AsCurrency;
     quActTovarD.ParamByName('PriceOut').AsCurrency:=quOstatokPriceOut.AsCurrency;
     quActTovarD.ParamByName('Kol').AsCurrency:=-KolCorr;
     quActTovarD.ExecSQL;}
    end
   else
    begin
     while (not quOstatok.Eof) and (KolCorr<>0) do
      begin
       quActTovarD.ParamByName('ActNo').AsInteger:=ActNo;
       quActTovarD.ParamByName('TovarNo').AsSmallInt:=spInputPereuchetTovarNo.AsInteger;
       quActTovarD.ParamByName('PartyNo').AsString:=quOstatokPartyNo.AsString;
       quActTovarD.ParamByName('PriceIn').AsCurrency:=quOstatokPriceIn.AsCurrency;
       quActTovarD.ParamByName('PriceOut').AsCurrency:=quOstatokPriceOut.AsCurrency;
       quActTovarD.ParamByName('TipNDS').AsInteger:=quOstatokTipNDS.AsInteger;
       if quOstatokKol.AsCurrency>0 then
        begin
         if quOstatokKol.AsCurrency>=KolCorr then
          begin
           quActTovarD.ParamByName('Kol').AsCurrency:=KolCorr;
           KolCorr:=0;
          end
         else
          begin
           quActTovarD.ParamByName('Kol').AsCurrency:=quOstatokKol.AsCurrency;
           KolCorr:=KolCorr-quOstatokKol.AsCurrency;
          end;
         quActTovarD.ExecSQL;
        end;
       quOstatok.Next;
      end;
     if KolCorr>0 then
      begin
       if KolCorr = KolCorr2 then
          begin
             quActTovarD.ParamByName('ActNo').AsInteger:=ActNo;
             quActTovarD.ParamByName('TovarNo').AsSmallInt:=spInputPereuchetTovarNo.AsInteger;
             quActTovarD.ParamByName('PartyNo').AsString:=quOstatokPartyNo.AsString;
             quActTovarD.ParamByName('PriceIn').AsCurrency:=quOstatokPriceIn.AsCurrency;
             quActTovarD.ParamByName('PriceOut').AsCurrency:=quOstatokPriceOut.AsCurrency;
             quActTovarD.ParamByName('TipNDS').AsInteger:=quOstatokTipNDS.AsInteger;
          end;
       quActTovarD.ParamByName('Kol').AsCurrency:=KolCorr;
       quActTovarD.ExecSQL;
      end;
     quOstatok.Close;
    end;
   spInputPereuchet.Next;
   Inc(i);
  end;

 ProgressBar1.Position:=0;
 {
 StatusBar1.Panels[1].Text:='Запись остатков...';
 Application.ProcessMessages;
 spInpPereForOst.ParamByName('@DatePere').AsDate:=Date()+1;
 spInpPereForOst.ParamByName('@SkladNo').AsInteger:=SkladNo;
 spInpPereForOst.Open;
 ProgressBar1.Max:=spInpPereForOst.RecordCount;
 i:=1;
 while not spInpPereForOst.Eof do
  begin
   ProgressBar1.Position:=i;

   quOstatok.ParamByName('SkladNo').AsSmallInt:=SkladNo;
   quOstatok.ParamByName('TovarNo').AsInteger:=spInpPereForOstTovarNo.AsInteger;
   quOstatok.ParamByName('Kol').AsCurrency:=spInpPereForOstKolCalc.AsCurrency;
   quOstatok.ExecSQL;
   Inc(i);
   spInpPereForOst.Next;
  end;
 spInpPereForOst.Close;
 }
 //Корректировка Остатков
 StatusBar1.Panels[1].Text:='Запись остатков...';

 Application.ProcessMessages;
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT MAX(DateNakl) DateNakl FROM NaklR');
 quWork.Open;
 if quWork.FieldByName('DateNakl').AsDateTime>Date() then
  spInpPereForOst.ParamByName('@DatePere').AsDate:=quWork.FieldByName('DateNakl').AsDateTime+1
 else
  spInpPereForOst.ParamByName('@DatePere').AsDate:=Date()+1;
 quWork.Close;
 spInpPereForOst.ParamByName('@SkladNo').AsInteger:=SkladNo;
 spInpPereForOst.Open;
 ProgressBar1.Max:=spInpPereForOst.RecordCount;
 i:=1;
 while not spInpPereForOst.Eof do
  begin
   ProgressBar1.Position:=i;
     
   spCorrOstatok.ParamByName('@SkladNo').AsSmallInt:=SkladNo;
   spCorrOstatok.ParamByName('@TovarNo').AsInteger:=spInpPereForOstTovarNo.AsInteger;
   spCorrOstatok.ParamByName('@KolRight').AsCurrency:=spInpPereForOstKolCalc.AsCurrency;
   spCorrOstatok.ExecProc;
   Inc(i);
   spInpPereForOst.Next;
  end;
 spInpPereForOst.Close;
 ProgressBar1.Visible:=False;
 Screen.Cursor:=crDefault;

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo,TipChange) '+
                           ' VALUES(16, 0, :Spravka,:UserNo,5)');
            quWork.Prepare;
            quWork.ParamByName('Spravka').AsString := 'Записан переучет по товару по складу <'+ SkladName+'> датой '+DateToStr(DatePere);
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;

 Application.MessageBox('Переучет записан!', 'Переучет', MB_ICONINFORMATION);
 {qrPrintPere:=TqrPrintPere.Create(Application);
 try
 qrPrintPere.QRLabel9.Caption:=DateToStr(DatePere);
 qrPrintPere.Preview;
 finally
 qrPrintPere.Free;
 end;}
 fmInpPere.Close;
 fmInpPere.ModalResult:=mrOk;
 //
end;
end;

procedure TfmInpPere.acOnlyRedExecute(Sender: TObject);
begin
 acOnlyRed.Checked:=not acOnlyRed.Checked;
 spInputPereuchet.Filtered:=acOnlyRed.Checked;
end;

procedure TfmInpPere.acExitExecute(Sender: TObject);
begin
 fmInpPere.Close;
end;

procedure TfmInpPere.acPrintBlankExecute(Sender: TObject);
var
 j:integer;
begin
 j:=SelectItem('Бланк',['Всё','Выбранные производители']);
 if j=1 then
  begin
   Companyes:=SelectCompany;
   if Companyes='' then exit;
   spInputPereuchet.OnFilterRecord:=spInputPereuchetFilterCompany;
   spInputPereuchet.Filtered:=True;
  end;

 RepTitle:='Переучет '+DateToStr(DatePere)+' '+cbSklad.Text;
 spInputPereuchet.DisableControls;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'BlankPere0.fr3');
 frxReport1.ShowReport;
 finally
 spInputPereuchet.Filtered:=False;
 spInputPereuchet.OnFilterRecord:=spInputPereuchetFilterRecord;
 spInputPereuchet.EnableControls;
 end;

end;

procedure TfmInpPere.acPrintItogExecute(Sender: TObject);
begin
 qrPrintPere:=TqrPrintPere.Create(Application);
 try
 qrPrintPere.QRLabel9.Caption:=DateToStr(DatePere)+' '+cbSklad.Text;
 qrPrintPere.Preview;
 finally
 qrPrintPere.Free;
 end;
end;

procedure TfmInpPere.acKartExecute(Sender: TObject);
begin
 KartTovar2(SkladNo,spInputPereuchetTovarNo.AsInteger);
end;

procedure TfmInpPere.acPrintBlankWOOstatokExecute(Sender: TObject);
var
 j:integer;
begin
 j:=SelectItem('Бланк без остатков',['Всё','Выбранные производители']);
 if j=1 then
  begin
   Companyes:=SelectCompany;
   if Companyes='' then exit;
   spInputPereuchet.OnFilterRecord:=spInputPereuchetFilterCompany;
   spInputPereuchet.Filtered:=True;
  end;

 RepTitle:='Переучет '+DateToStr(DatePere)+' '+cbSklad.Text;
 spInputPereuchet.DisableControls;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'BlankPere1.fr3');
 frxReport1.ShowReport;
 finally
 spInputPereuchet.Filtered:=False;
 spInputPereuchet.OnFilterRecord:=spInputPereuchetFilterRecord;
 spInputPereuchet.EnableControls;
 end;

end;

procedure TfmInpPere.acLoadFromFileExecute(Sender: TObject);
var f:TextFile;
    st,str1,str2:string;
    TempDS:char;
    TovarNo,CountStr: integer;
    Kol: currency;
    Error: boolean;
    fmResultProc:TfmResultProc;
begin
 TempDS:= DecimalSeparator;
 DecimalSeparator:='.' ;
 fmResultProc:=TfmResultProc.Create(Application);
 CountStr:=0;

 try
 if OpenDialog1.Execute then begin
  AssignFile(f,OpenDialog1.FileName);
  {$I-}
  Reset(f);
  {$I+}
  if IOResult <> 0 then
   begin
    ShowMessage('Ошибка открытия файла '+OpenDialog1.FileName);
    Exit; // выход из процедуры при ошибке открытия файла
   end;

   While not EOF(f) do
    begin
      inc(CountStr);
      ReadLn(f,st);
      // формат строки файла: код товара, количество. Разделитель - табуляция. 
      str1:=Copy(st,1,Pos(chr($09),st)-1);
      str2:=Copy(st,Pos(chr($09),st)+1,length(st));
      Error:= false;
      try
      TovarNo:=StrToInt(str1);
      except
       on Exception : EConvertError do Error:= true;
      end;

      try
      Kol:=StrToFloat(str2);
      except
       on Exception : EConvertError do Error:= true;
      end;


      if not Error then begin
       if spInputPereuchet.Locate('TovarNo',TovarNo,[]) then begin
        spInputPereuchet.Edit;
        spInputPereuchetKolPere.AsCurrency := Kol;
        fmResultProc.Memo1.Lines.Add('Строка файла №'+IntToStr(CountStr)+': успешно обработана. Для позиции "'+spInputPereuchetNameTovar.AsString+'" установлено количество '+str2);
        spInputPereuchet.Post;
       end
       else begin
         quWork.Close;
         quWork.SQL.Clear;
         quWork.SQL.Add('SELECT NameTovar, ISNULL(LastPriceIn,0) LastPriceIn FROM Tovar WHERE TovarNo =:TovarNo');
         quWork.ParamByName('TovarNo').AsInteger := TovarNo;
         quWork.Open;
         if (quWork.RecordCount =0) then  fmResultProc.Memo1.Lines.Add('Строка файла №'+IntToStr(CountStr)+': ошибка загрузки. Товара с кодом '+Str1+' нет в справочнике товаров' )
         else
          begin
            spInputPereuchet.Append;
            spInputPereuchetTovarNo.AsInteger:=TovarNo;
            spInputPereuchetNameTovar.AsString:=quWork.FieldValues['NameTovar'];
            spInputPereuchetKolPere.AsCurrency:=Kol;
            spInputPereuchetOstatokIn.AsCurrency:=0;
            spInputPereuchetPriceIn.AsCurrency:= quWork.FieldValues['LastPriceIn'];
            spInputPereuchet.Post;

            fmResultProc.Memo1.Lines.Add('Строка файла №'+IntToStr(CountStr)+': успешно обработана. Добавлен товар с кодом '+Str1+' "'+spInputPereuchetNameTovar.AsString+'" в количестве '+str2 )
          end
       end
      end
       else  fmResultProc.Memo1.Lines.Add('Строка файла №'+IntToStr(CountStr)+': ошибка загрузки. Неверный формат строки. "'+st+'"');

    end;
   CloseFile(f);
   fmResultProc.ShowModal;
 end;

 finally
  DecimalSeparator:=TempDS ;
  fmResultProc.Free;

 end;
end;

end.
