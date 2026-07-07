unit Ostatok3;

interface

uses
  Windows, ShellAPI, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, frxClass, frxDBSet, ActnList, Menus, ImgList, ComCtrls,
  ToolWin, Provider, DBClient, ADODB, IniFiles;
Const
    CountPeriod = 4;
type
  TfmOstatok3 = class(TForm)
    RxDBGrid1: TRxDBGrid;
    dsOstatokAndSale: TDataSource;
    spOstatokAndSale: TStoredProc;
    spOstatokAndSaleTovarNo: TSmallintField;
    spOstatokAndSaleKol: TBCDField;
    spOstatokAndSaleLastPriceIn: TBCDField;
    spOstatokAndSaleNameTovar: TStringField;
    spOstatokAndSaleCompanyName: TStringField;
    spOstatokAndSalePrice: TBCDField;
    spOstatokAndSaleNacenka: TBCDField;
    spOstatokAndSalePrice3: TBCDField;
    spOstatokAndSaleNacenkaOPT: TBCDField;
    spOstatokAndSaleKolRashod: TBCDField;
    UpdateSQL1: TUpdateSQL;
    spOstatokAndSaleKolZak: TBCDField;
    spOstatokAndSaleWeight: TBCDField;
    spOstatokAndSaleNotBuy: TBooleanField;
    quUpdTovar: TQuery;
    spOstatokAndSaleKolNorma: TBCDField;
    quUpdateOstatok: TQuery;
    frxDBOstatokAndSale: TfrxDBDataset;
    spOstatokAndSaleKolPerPak: TBCDField;
    ActionList: TActionList;
    aCard: TAction;
    aPrint: TAction;
    aExit: TAction;
    aZak: TAction;
    PopupMenu: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    quColTovar: TQuery;
    spOstatokAndSaleBarCode: TStringField;
    aXML: TAction;
    N5: TMenuItem;
    SaveDialog: TSaveDialog;
    PopupMenuPrint: TPopupMenu;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    frxUserDataset1: TfrxUserDataSet;
    acExcel: TAction;
    PopupMenuSave: TPopupMenu;
    XML1: TMenuItem;
    Excel1: TMenuItem;
    SaveDialogForExcel: TSaveDialog;
    acExcelOstatki: TAction;
    Excel2: TMenuItem;
    aReadZakaz: TAction;
    acDelZakaz: TAction;
    N10: TMenuItem;
    OpenDialogXML: TOpenDialog;
    N9: TMenuItem;
    acAutoZakaz: TAction;
    N11: TMenuItem;
    acSotruds: TAction;
    acNotSotruds: TAction;
    PopupMenuSotrud: TPopupMenu;
    N12: TMenuItem;
    N13: TMenuItem;
    acFilterOnVidNaklR: TAction;
    N14: TMenuItem;
    StatusBar1: TStatusBar;
    spOstatokAndSaleKolDay: TSmallintField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton6: TToolButton;
    ToolButton8: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton7: TToolButton;
    ToolButton2: TToolButton;
    spOstatokAndSalePrice5: TBCDField;
    spOstatokAndSaleNacenkaOPT2: TBCDField;
    frxReport2: TfrxReport;
    frxReport3: TfrxReport;
    spOstatokAndSaleKolMaxOnSklad: TBCDField;
    frxReport1: TfrxReport;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1CheckButton(Sender: TObject; ACol: Integer;
      Field: TField; var Enabled: Boolean);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure spOstatokAndSaleNotBuyChange(Sender: TField);
    procedure spOstatokAndSaleKolNormaChange(Sender: TField);
    procedure aCardExecute(Sender: TObject);
    procedure aPrintExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
    procedure aZakExecute(Sender: TObject);
    procedure CalcAndSaveZakaz(DBegin,DEnd : TDate; lPak: Boolean);
    Function CalcZakazForTovar(DateBegin,DateEnd : TDate;Koef:Real;TovarNo : integer):integer;
    procedure aXMLExecute(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure N8Click(Sender: TObject);
    procedure frxUserDataset1First(Sender: TObject);
    procedure frxUserDataset1CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxUserDataset1Next(Sender: TObject);
    procedure acExcelExecute(Sender: TObject);
    procedure acExcelOstatkiExecute(Sender: TObject);
    procedure aReadZakazExecute(Sender: TObject);
    procedure spOstatokAndSaleBeforePost(DataSet: TDataSet);
    procedure acDelZakazExecute(Sender: TObject);
    procedure acAutoZakazExecute(Sender: TObject);
    procedure acSotrudsExecute(Sender: TObject);
    procedure acNotSotrudsExecute(Sender: TObject);
    procedure acFilterOnVidNaklRExecute(Sender: TObject);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
   DateBegin,DateEnd:TDate;
   SearchString:string;
   lPakZakaz : Boolean;
   RowNo : integer;
   AllSum,AllOstatok,AllRashod : Real;

  public
    { Public declarations }
  end;

var
  fmOstatok3: TfmOstatok3;
  procedure OstatokZerro(ServiceNo:SmallInt);
implementation

uses GetDate0, qrOstatokZerro0, data, LastPrihod0, SelectItem0, Kart, zakaz,
  IUtils, SelectSotrud0, SelectVidNakl0;

{$R *.DFM}

procedure OstatokZerro(ServiceNo:SmallInt);
var
 Period:TPeriodDate;
  Ini:TIniFile;
  VidNakls:string;
begin
 Period:=ZapDate(8);
 if Period[1]=0 then exit;

 VidNakls := SelectVidNakl;
 if VidNakls = '' then Exit;

 Screen.Cursor:=crHourGlass;
 fmOstatok3:=TfmOstatok3.Create(Application);
 try
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 if Ini.ReadInteger('Options','AutoDelZakaz',1) = 1 then dmDataModule.ADODelZakaz.ExecSQL;;
 Ini.Free;

 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (not dmDataModule.quGetUsersEnableEditTovar.AsBoolean) then
  begin
   fmOstatok3.RxDbGrid1.SelectedField := fmOstatok3.spOstatokAndSale.FieldByName('KolNorma');
   fmOstatok3.RxDbGrid1.SelectedField.ReadOnly := true;
   fmOstatok3.RxDbGrid1.SelectedField := fmOstatok3.spOstatokAndSale.FieldByName('KolMaxOnSklad');
   fmOstatok3.RxDbGrid1.SelectedField.ReadOnly := true;

   fmOstatok3.RxDbGrid1.SelectedField := fmOstatok3.spOstatokAndSale.FieldByName('NameTovar');
  end;

 fmOstatok3.DateBegin:=Period[1];
 fmOstatok3.DateEnd:=Period[2];
 fmOstatok3.spOstatokAndSale.ParamByName('@DateBegin').AsDate:=Period[1];
 fmOstatok3.spOstatokAndSale.ParamByName('@DateEnd').AsDate:=Period[2];
 fmOstatok3.spOstatokAndSale.ParamByName('@VidNakls').AsString := VidNakls;
 fmOstatok3.StatusBar1.Panels[2].Text := '('+DateToStr(Period[1])+'-'+DateToStr(Period[2])+') - '+IntToStr(Round(Period[2]-Period[1]+1))+'дн.';
 fmOstatok3.lPakZakaz := False;
 if ServiceNo=1 then
  fmOstatok3.spOstatokAndSale.ParamByName('@Where').AsString:='Company.ToPrice=1'
 else
//  fmOstatok3.spOstatokAndSale.ParamByName('@Where').AsString:='Company.ToPrice=0';
  fmOstatok3.spOstatokAndSale.ParamByName('@Where').AsString:='Tovar.TovarGroupNo=2';

 fmOstatok3.spOstatokAndSale.ParamByName('@Sotruds').AsString:='';
 fmOstatok3.spOstatokAndSale.Open;
 Screen.Cursor:=crDefault;
 fmOstatok3.StatusBar1.Panels[0].Text := 'Всего: ' + IntToStr(fmOstatok3.spOstatokAndSale.RecordCount);
 fmOstatok3.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 dmDataModule.quGetUsers.Close;
 fmOstatok3.spOstatokAndSale.Close;
 fmOstatok3.Free;
 end;
end;

procedure TfmOstatok3.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 Rec:string;
begin
 case Key of
   VK_ADD:begin
          with RxDBGrid1.DataSource.DataSet do
            begin
              Rec:=Bookmark;
              DisableControls;
              First;
              while not Eof do
               begin
                RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
                Next;
               end;
              Bookmark:=Rec;
              EnableControls;
             end;
           end;

  VK_DELETE:begin
             if not(spOstatokAndSale.State in [dsInsert,dsEdit]) and
                (Application.MessageBox('Вы уверены?','Убрать из закупки',MB_YESNO)=IDYES) then
              begin
               spOstatokAndSale.Edit;
               spOstatokAndSaleNotBuy.AsBoolean:=not spOstatokAndSaleNotBuy.AsBoolean;
               spOstatokAndSale.Post;
              end;
            end;
  VK_SPACE :begin
             RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
             SearchString:='';
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmOstatok3.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if (Key in data.SearchSetWithoutDigits) then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmOstatok3.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 TovarNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 TovarNo:=spOstatokAndSaleTovarNo.AsInteger;
 spOstatokAndSale.Close;
 case ACol of
  0:spOstatokAndSale.ParamByName('@orderBy').AsString:='Tovar.NameTovar,Company.CompanyName';
  1:spOstatokAndSale.ParamByName('@orderBy').AsString:='Company.CompanyName,Tovar.NameTovar';
 end;
 spOstatokAndSale.Prepare;
 spOstatokAndSale.Open;
 fmOstatok3.StatusBar1.Panels[0].Text := 'Всего: ' + IntToStr(spOstatokAndSale.RecordCount);
 spOstatokAndSale.Locate('TovarNo',TovarNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmOstatok3.RxDBGrid1CheckButton(Sender: TObject; ACol: Integer;
  Field: TField; var Enabled: Boolean);
begin
 if ACol in [0,1] then
  Enabled:=True
 else
  Enabled:=False;
end;

procedure TfmOstatok3.RxDBGrid1DblClick(Sender: TObject);
begin
 LastPrihod(spOstatokAndSaleTovarNo.AsInteger);
end;

procedure TfmOstatok3.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (not Highlight) and
    (spOstatokAndSaleNotBuy.AsBoolean) then
  AFont.Color:=clRed;

end;

procedure TfmOstatok3.spOstatokAndSaleNotBuyChange(Sender: TField);
begin
 quUpdTovar.ParamByName('TovarNo').AsInteger:=spOstatokAndSaleTovarNo.AsInteger;
 if spOstatokAndSaleNotBuy.AsBoolean then
  quUpdTovar.ParamByName('NotBuy').AsInteger:=1
 else
  quUpdTovar.ParamByName('NotBuy').AsInteger:=0;
 quUpdTovar.ExecSQL;
end;

procedure TfmOstatok3.spOstatokAndSaleKolNormaChange(Sender: TField);
begin
 quUpdateOstatok.ParamByName('TovarNo').AsInteger:=spOstatokAndSaleTovarNo.AsInteger;
 quUpdateOstatok.ParamByName('KolNorma').AsCurrency:=spOstatokAndSaleKolNorma.AsCurrency;
 quUpdateOstatok.ParamByName('KolMaxOnSklad').AsCurrency:=spOstatokAndSaleKolMaxOnSklad.AsCurrency;
 quUpdateOstatok.ExecSQL;
end;

procedure TfmOstatok3.aCardExecute(Sender: TObject);
begin
 dmDataModule.BlocKartochka:=True;
 KartTovar(spOstatokAndSaleTovarNo.AsInteger);
end;

procedure TfmOstatok3.aPrintExecute(Sender: TObject);
var
 i:integer;
begin
 i:=SelectItem('Печать',['Заказ','Нормы','Остатки']);
 case i of
  0: N6Click(Sender);
  1: N7Click(Sender);
  2: N8Click(Sender);
 end;
end;

procedure TfmOstatok3.aExitExecute(Sender: TObject);
begin
close;
end;

procedure TfmOstatok3.aZakExecute(Sender: TObject);
var dBegin,dEnd : TDate;
    CountDays : integer;
begin
    dBegin := fmOstatok3.DateBegin;
    dEnd   := fmOstatok3.DateEnd;
    if dEnd > dBegin then CountDays := Round((dEnd - dBegin + 1)*CountPeriod)
                     else CountDays := CountPeriod;

    frmZakaz := TfrmZakaz.Create(Application);
    with frmZakaz do
      begin
       seDays.Value := CountDays;
       lbDiapazon.Caption := 'Диапазон запроса с '+ DateToStr(fmOstatok3.DateBegin)+' по '+ DateToStr(fmOstatok3.DateEnd) + ' (Дней: '+ IntToStr(Round(dEnd - dBegin + 1))+')';
      end;
    try
     with frmZakaz do
      if ShowModal = mrOK then
         begin
           try
              dBegin := dEnd - seDays.Value;
           except
              dBegin := dEnd - CountDays;
           end;
          CalcAndSaveZakaz(dBegin,dEnd,cbPak.Checked);
         end;
    finally
      frmZakaz.Free;
    end;
end;

procedure TfmOstatok3.CalcAndSaveZakaz(DBegin,DEnd : TDate;lPak: Boolean);
var i, TovarNo, Zakaz, CountPak : integer;
    Koef : Real;
begin
  fmOstatok3.lPakZakaz := lPak;
  if fmOstatok3.DateEnd <> fmOstatok3.DateBegin then
      Koef := (DEnd - DBegin) / (fmOstatok3.DateEnd - fmOstatok3.DateBegin)
     else Koef := DEnd - DBegin;
  if Koef = 0 then koef := 1;
  if RxDBGrid1.SelectedRows.Count>0 then
    begin
    with RxDBGrid1.DataSource.DataSet do
      for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
        GotoBookmark(pointer(RxDBGrid1.SelectedRows.Items[i]));
        TovarNo := FieldByName('TovarNo').asInteger;
        CountPak := FieldByName('KolPerPak').asInteger;
        Edit;
           Zakaz  := CalcZakazForTovar(DBegin,DEnd,Koef,TovarNo);
           if lPak then FieldByName('KolZak').asInteger := Round(Zakaz/CountPak)
                   else FieldByName('KolZak').asInteger := Zakaz;
        Post;
      end;
    end
    else
     begin
     // Тоже для всей выборки
       with RxDBGrid1.DataSource.DataSet do
          begin
            First;
             while not Eof do
               begin
                 TovarNo := FieldByName('TovarNo').asInteger;
                 Edit;
                    FieldByName('KolZak').asInteger := CalcZakazForTovar(DBegin,DEnd,Koef,TovarNo);
                 Post;
                 Next;
               end;
          end;
     end;
end;

function TfmOstatok3.CalcZakazForTovar(DateBegin,DateEnd : TDate;Koef:Real; TovarNo: integer):integer;
var count : integer;
begin
 with quColTovar do
  begin
   Close;
    ParamByName('TovarNo').AsInteger := TovarNo;
    ParamByName('DateBegin').AsDate := DateBegin;
    ParamByName('DateEnd').AsDate := DateEnd;
   Open;
    Count:= Round(FieldByName('Kol').AsInteger/Koef);
   Close;
  end;
  Result := Count;
end;

procedure TfmOstatok3.aXMLExecute(Sender: TObject);
Var 
    CurrentFolder: string;
begin
GetDir(0,CurrentFolder);
with spOstatokAndSale do
 begin
  with dmDataModule do
    begin
        quGetPost.ParamByName('PostNo').AsInteger :=FirmNo;
        quGetPost.Open;
        SaveDialog.FileName := 'Заказ от '+quGetPost.FieldByName('Name').AsString+' за '+ReplaceStr(ReplaceStr(DateTimeToStr(Now()),':','_'),':','_') +'.xml';
        quGetPost.Close;
       { ADOTZakaz.Close;{Это не ADO a DBE - таблица}
        ADOConnection.Open;
        ADOTZakaz1.Open;
        if SaveDialog.Execute then
          begin
             if FileExists(SaveDialog.FileName) then DeleteFile(SaveDialog.FileName);
             ADOTZakaz1.SaveToFile(SaveDialog.FileName,pfXML);
          end;
     //   ADODelZakaz.ExecSQL;

        ADOConnection.Close;
   end;
  EnableControls;
 end;
CurrentFolder := ExtractFilePath(ParamStr(0));
ChDir(CurrentFolder);
end;

procedure TfmOstatok3.N6Click(Sender: TObject);
var
 Rec:TBookmarkStr;
// s: string;
begin
{   qrOstatokZerro:=TqrOstatokZerro.Create(Application);
 try
   Rec:=spOstatokAndSale.Bookmark;
 if fmOstatok3.lPakZakaz then s:= '(заказ в упаковках)' else s:= '(заказ в штуках)';
   qrOstatokZerro.QRLabel18.Caption:='(Продажи с '+FormatDateTime('dd.mm',DateBegin)+' по '+FormatDateTime('dd.mm',DateEnd)+')';
   qrOstatokZerro.Preview;
 finally
   qrOstatokZerro.Free;
   spOstatokAndSale.Bookmark:=Rec;
 end;    }
 try
  Rec:=spOstatokAndSale.Bookmark;
  ChDir(ExtractFilePath(ParamStr(0)));
  frxReport3.LoadFromFile(PathFR3+'OtchetZakaz0.fr3');
  frxReport3.ShowReport;

 finally
  spOstatokAndSale.Bookmark:=Rec;
 end;

end;

procedure TfmOstatok3.N7Click(Sender: TObject);
var
 Rec:TBookmarkStr;
begin
 Rec:=spOstatokAndSale.Bookmark;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'OtchetNorma0.fr3');
 frxReport1.ShowReport;
 spOstatokAndSale.Bookmark:=Rec;
end;

procedure TfmOstatok3.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
 var r:Real;
begin
 if (ParName <> 'ALLSUM') and (ParName <> 'ALLOSTATOK') and (ParName <> 'ALLRASHOD') then
   begin
    if RowNo < RxDBGrid1.SelectedRows.Count then
    spOstatokAndSale.GotoBookmark(pointer(RxDBGrid1.SelectedRows.Items[RowNo]));
   end;
 if ParName = 'RepTitle' then
    ParValue := 'Выбранные остатки и продажи за период '+DateToStr(DateBegin)+'-'+DateToStr(DateEnd);
 if ParName = 'NAMETOVAR' then
       ParValue := spOstatokAndSaleNameTovar.AsString;
 if ParName = 'NAMEPOST' then
     ParValue := spOstatokAndSaleCompanyName.AsString;
 if ParName = 'OSTATOK' then
    ParValue := Format('%*.*f',[8,3,spOstatokAndSaleKol.AsFloat]);
 if ParName = 'RASHOD' then
    ParValue := Format('%*.*f',[8,3,spOstatokAndSaleKolRashod.AsFloat]);

 if ParName = 'PRICE' then
     ParValue := Format('%8.2f',[spOstatokAndSaleLastPriceIn.AsFloat]);
 if ParName = 'SUM' then
    begin
     r := spOstatokAndSaleKol.AsFloat * spOstatokAndSaleLastPriceIn.AsFloat;
     ParValue := Format('%8.2f',[r]);
     AllSum := AllSum + r;
     AllOstatok:= AllOstatok+spOstatokAndSaleKol.AsFloat;
     AllRashod:= AllRashod+spOstatokAndSaleKolRashod.AsFloat;
    end;
 if ParName = 'ALLOSTATOK' then
    begin
      ParValue := Format('%18.3f',[AllOstatok]);;
      AllOstatok := 0;
    end;
 if ParName = 'ALLRASHOD' then
    begin
      ParValue := Format('%18.3f',[AllRashod]);;
      AllRashod := 0;
    end;

 if ParName = 'ALLSUM' then
    begin
      ParValue := Format('%18.2f',[AllSum]);;
      RowNo := 0;
      AllSum := 0;
    end;
end;

procedure TfmOstatok3.N8Click(Sender: TObject);
var
 Rec:TBookmarkStr;
begin
spOstatokAndSale.DisableConstraints;
 Rec:=spOstatokAndSale.Bookmark;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport2.LoadFromFile(PathFR3+'Ostatki0.fr3');
 frxReport2.ShowReport;
 spOstatokAndSale.Bookmark:=Rec;
spOstatokAndSale.EnableConstraints;
end;

procedure TfmOstatok3.frxUserDataset1First(Sender: TObject);
begin
RowNo := 0;
AllSum := 0;
end;

procedure TfmOstatok3.frxUserDataset1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
EOF := (RowNo=(RxDBGrid1.SelectedRows.Count));
end;

procedure TfmOstatok3.frxUserDataset1Next(Sender: TObject);
begin
RowNo := RowNo + 1;
end;

procedure TfmOstatok3.acExcelExecute(Sender: TObject);
var  Excel : TExcel;
     i,nRow:integer;
     AllWeight, AllSum, AllPak : Real;
     CurrentFolder: string;
begin
GetDir(0,CurrentFolder);
with dmDataModule do
begin
quGetPost.ParamByName('PostNo').AsInteger :=FirmNo;
quGetPost.Open;
SaveDialogForExcel.FileName := 'Заказ от '+quGetPost.FieldByName('Name').AsString+' за '+DateToStr(Date()) +'.xls';
quGetPost.Close;
end;
if SaveDialogForExcel.Execute then
begin
  Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
  with Excel do
  begin
   i:=1;
   NameSheet(1,'Заказ');
   Header(i,8, 'К закупке '+DateToStr(Date())+'(Продажи с '+FormatDateTime('dd.mm',DateBegin)+' по '+FormatDateTime('dd.mm',DateEnd)+')');
   HeaderCol(i, 1, 1,25, 'Наименование');
   HeaderCol(i, 2, 1,20, 'Производитель');
   HeaderCol(i, 3, 4,10, 'В упаковке');
   HeaderCol(i, 4, 4,8, 'Заказ');
   HeaderCol(i, 5, 4,14, 'Послед.вх.цена');
   HeaderCol(i, 6, 4,12, 'Остатки');
   HeaderCol(i, 7, 4,8, 'Продано');
   HeaderCol(i, 8, 3,4, 'Вес');
   with spOstatokAndSale do
     begin
       DisableConstraints;
       Filter := 'KolZak > 0';
       Filtered := True;
       First;
       nRow := 5;
       AllWeight := 0;
       AllSum := 0;
       AllPak :=0;
       while not EOF do
          begin
           if FieldByName('KolZak').asInteger > 0 then
             begin
                AllWeight := AllWeight+spOstatokAndSaleWeight.AsFloat*spOstatokAndSaleKolZak.AsFloat*spOstatokAndSaleKolPerPak.AsFloat;
                AllSum := AllSum+spOstatokAndSaleLastPriceIn.AsFloat *spOstatokAndSaleKolZak.AsFloat*spOstatokAndSaleKolPerPak.AsFloat;
                AllPak :=AllPak+spOstatokAndSaleKolZak.AsFloat;
                InsertCell(i, 1, nRow,spOstatokAndSaleNameTovar.AsString );
                InsertCell(i, 2, nRow,spOstatokAndSaleCompanyName.AsString );
                InsertCell(i, 3, nRow,spOstatokAndSaleKolPerPak.AsString );
                InsertCell(i, 4, nRow,spOstatokAndSaleKolZak.AsString );
                InsertCell(i, 5, nRow,ReplaceStr(spOstatokAndSaleLastPriceIn.AsString,',','.'));
                InsertCell(i, 6, nRow,spOstatokAndSaleKol.AsString );
                InsertCell(i, 7, nRow,spOstatokAndSaleKolRashod.AsString );
                InsertCell(i, 8, nRow,ReplaceStr(spOstatokAndSaleWeight.AsString ,',','.'));
                nRow := nRow+1;
             end;
            Next;
         end;
      BoldRow(i, nRow);
      InsertCell(i, 5, nRow,'ИТОГО ВЕС:');
      InsertCell(i, 6, nRow,ReplaceStr(Format('%8.2f',[AllWeight]),',','.'));
      BoldRow(i, nRow+1);
      InsertCell(i, 5, nRow+1,'Итого сумма:');
      InsertCell(i, 6, nRow+1,ReplaceStr(Format('%8.2f',[AllSum]),',','.'));
      BoldRow(i, nRow+2);
      InsertCell(i, 5, nRow+2,'Итого ящиков:');
      InsertCell(i, 6, nRow+2,ReplaceStr(Format('%8.2f',[AllPak]),',','.'));

       Filtered := False;
       Filter := '';
       EnableControls;
     end;
   Show;
   Save;
   Excel.Free;
 end;
end;
CurrentFolder := ExtractFilePath(ParamStr(0));
ChDir(CurrentFolder);
end;

procedure TfmOstatok3.acExcelOstatkiExecute(Sender: TObject);
var  Excel : TExcel;
     i,j,nRow:integer;
     Sum, AllSum : Real;
     CurrentFolder: string;
begin
GetDir(0,CurrentFolder);
with dmDataModule do
begin
quGetPost.ParamByName('PostNo').AsInteger :=FirmNo;
quGetPost.Open;
SaveDialogForExcel.FileName := 'Остатки по '+quGetPost.FieldByName('Name').AsString+' за '+DateToStr(Date()) +'.xls';
quGetPost.Close;
end;
if SaveDialogForExcel.Execute then
begin
  Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
  with Excel do
  begin
   i:=1;
   NameSheet(1,'Остатки');
   Header(i,5, 'Выбранные остатки на '+DateToStr(Date()));
   HeaderCol(i, 1, 1,30, 'Наименование');
   HeaderCol(i, 2, 1,25, 'Производитель');
   HeaderCol(i, 3, 4,15, 'Остатки');
   HeaderCol(i, 4, 4,15, 'Послед.вх.цена');
   HeaderCol(i, 5, 4,15, 'Сумма');
   with spOstatokAndSale do
     begin
       DisableConstraints;
       First;
       nRow := 5;
       AllSum :=0;
       for j:=0 to RxDBGrid1.SelectedRows.Count-1 do
           begin
                GotoBookmark(pointer(RxDBGrid1.SelectedRows.Items[j]));
                Sum :=spOstatokAndSaleLastPriceIn.AsFloat*spOstatokAndSaleKol.AsFloat;
                AllSum := AllSum+Sum;
                InsertCell(i, 1, nRow,spOstatokAndSaleNameTovar.AsString );
                InsertCell(i, 2, nRow,spOstatokAndSaleCompanyName.AsString );
                InsertCell(i, 3, nRow,spOstatokAndSaleKol.AsString );
                InsertCell(i, 4, nRow,ReplaceStr(spOstatokAndSaleLastPriceIn.AsString,',','.'));
                InsertCell(i, 5, nRow,ReplaceStr(FloatToStr(Sum),',','.') );
                nRow := nRow+1;
           end;
      BoldRow(i, nRow);
      InsertCell(i, 4, nRow,'ИТОГО:');
      InsertCell(i, 5, nRow,ReplaceStr(Format('%8.2f',[AllSum]),',','.'));
       Filtered := False;
       Filter := '';
       EnableControls;
     end;
   Show;
   Save;
   Excel.Free;
 end;
end;
CurrentFolder := ExtractFilePath(ParamStr(0));
ChDir(CurrentFolder);
end;

procedure TfmOstatok3.aReadZakazExecute(Sender: TObject);
begin
with spOstatokAndSale do
 begin
 DisableControls;
  with dmDataModule do
    begin
    if OpenDialogXML.Execute then
      begin
      ADODelZakaz.ExecSQL;
      ADOConnection.Open;
      ADOTZakaz2.Close;
      ADOTZakaz2.LoadFromFile(OpenDialogXML.FileName);
      ADOTZakaz2.open;
      ADOTZakaz2.First;
      ADOTZakaz.Open;
{      ADOTZakaz1.UpdateBatch(arAll);}
         while not ADOTZakaz2.Eof do
            begin
              ADOTZakaz.Append;
              ADOTZakazTovarNo.AsInteger := ADOTZakaz2.FieldByName('TovarNo').AsInteger;
              ADOTZakazNameTovar.AsString := ADOTZakaz2.FieldByName('NameTovar').AsString;
              ADOTZakazBarCode.AsString := ADOTZakaz2.FieldByName('BarCode').AsString;
              ADOTZakazKol.AsFloat := ADOTZakaz2.FieldByName('Kol').AsFloat;
              ADOTZakazDateZakaz.AsDateTime := GetDateFromSQL;
              ADOTZakazFirmNo.AsInteger := FirmNo ;
              ADOTZakaz.Post;
              ADOTZakaz2.Next;
            end;
      ADOTZakaz2.CancelUpdates;
      ADOTZakaz2.Close;
      ADOTZakaz.Close;
      spOstatokAndSale.Close;
      spOstatokAndSale.Open;
      spOstatokAndSale.First;
      ADOConnection.Close;
      end;
    end;
   EnableControls;
 end;
ChDir(ExtractFilePath(ParamStr(0)));
end;

procedure TfmOstatok3.spOstatokAndSaleBeforePost(DataSet: TDataSet);
Var FindRec : Boolean;
begin
with dmDataModule do
 begin
  ADOTZakaz.Open;
  FindRec := ADOTZakaz.FindKey([spOstatokAndSale.FieldByName('TovarNo').AsInteger]);
  if spOstatokAndSale.FieldByName('KolZak').asInteger > 0 then
    begin
     if FindRec then ADOTZakaz.Edit
                else ADOTZakaz.Append;
        ADOTZakazTovarNo.AsInteger := spOstatokAndSale.FieldByName('TovarNo').AsInteger;
        ADOTZakazNameTovar.AsString := spOstatokAndSale.FieldByName('NameTovar').AsString;
        ADOTZakazBarCode.AsString := spOstatokAndSale.FieldByName('BarCode').AsString;
        ADOTZakazKol.AsFloat := spOstatokAndSale.FieldByName('KolZak').AsFloat;
        ADOTZakazDateZakaz.AsDateTime := GetDateFromSQL;
        ADOTZakazFirmNo.AsInteger := FirmNo ;
        ADOTZakazAddressNo.AsInteger := 1;
      ADOTZakaz.Post;
    end else if FindRec and (spOstatokAndSale.FieldByName('KolZak').asInteger=0) then ADOTZakaz.Delete;
   ADOTZakaz.Close;
 end;
end;
procedure TfmOstatok3.acDelZakazExecute(Sender: TObject);
begin
 if Application.MessageBox('Удалить заказ?','Удаление',MB_YESNO)=ID_YES then
    begin
      dmDataModule.ADODelZakaz.ExecSQL;
      spOstatokAndSale.Close;
      spOstatokAndSale.Open;
      fmOstatok3.StatusBar1.Panels[0].Text := 'Всего: ' + IntToStr(spOstatokAndSale.RecordCount);
    end;
end;

procedure TfmOstatok3.acAutoZakazExecute(Sender: TObject);
var CountPak, i : integer;
begin
   if RxDBGrid1.SelectedRows.Count>0 then
    begin
    with RxDBGrid1.DataSource.DataSet do
      for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
        GotoBookmark(pointer(RxDBGrid1.SelectedRows.Items[i]));
        CountPak := FieldByName('KolPerPak').asInteger;
        Edit;
         if CountPak > 0 then
           FieldByName('KolZak').asInteger  := Round((FieldByName('KolRashod').asInteger-
               FieldByName('Kol').asInteger) / CountPak)
                else FieldByName('KolZak').asInteger  := 0;
        Post;
      end;
    end

end;

procedure TfmOstatok3.acSotrudsExecute(Sender: TObject);
var Sotruds : string;
begin
  Sotruds := SelectSotrud;
  if Sotruds = '' then exit;
  spOstatokAndSale.Close;
  spOstatokAndSale.ParamByName('@TipSelectSotruds').AsInteger:=1;
  spOstatokAndSale.ParamByName('@Sotruds').AsString:=Sotruds;
  spOstatokAndSale.Open;
  fmOstatok3.StatusBar1.Panels[0].Text := 'Всего: ' + IntToStr(spOstatokAndSale.RecordCount);
end;

procedure TfmOstatok3.acNotSotrudsExecute(Sender: TObject);
var Sotruds : string;
begin
  Sotruds := SelectSotrud;
  if Sotruds = '' then exit;
  spOstatokAndSale.Close;
  spOstatokAndSale.ParamByName('@TipSelectSotruds').AsInteger:=0;
  spOstatokAndSale.ParamByName('@Sotruds').AsString:=Sotruds;
  spOstatokAndSale.Open;
  fmOstatok3.StatusBar1.Panels[0].Text := 'Всего: ' + IntToStr(spOstatokAndSale.RecordCount);
end;

procedure TfmOstatok3.acFilterOnVidNaklRExecute(Sender: TObject);
var VidNakls : string;
begin
 VidNakls := SelectVidNakl;
 if VidNakls = '' then Exit;

 spOstatokAndSale.Close;
 spOstatokAndSale.ParamByName('@VidNakls').AsString := VidNakls;
 spOstatokAndSale.Open;
 StatusBar1.Panels[0].Text := 'Всего: ' + IntToStr(spOstatokAndSale.RecordCount);
 StatusBar1.Panels[1].Text := 'Установлен фильтр по типам накладных';
end;

procedure TfmOstatok3.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName = 'RepTitle' then
    ParValue := 'Заказ за период '+DateToStr(DateBegin)+'-'+DateToStr(DateEnd);
 if ParName = 'Print' then
    ParValue :=RxDBGrid1.SelectedRows.CurrentRowSelected or (spOstatokAndSaleKolZak.AsFloat<>0);
end;

end.
