unit Ostatok4;

interface

uses
  Windows, ShellAPI, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, frxClass, frxDBSet, ActnList, Menus, ImgList, ComCtrls,
  ToolWin, Provider, DBClient, ADODB, IniFiles, RXCtrls, Mask,
  ToolEdit, DateUtil, Placemnt;
Const
    CountPeriod = 4;
    _Precision = 0.01;
type
  TfmOstatok4 = class(TForm)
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
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    aZak: TAction;
    ToolButton8: TToolButton;
    PopupMenu: TPopupMenu;
    N1: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    ToolButton2: TToolButton;
    spOstatokAndSaleBarCode: TStringField;
    aXML: TAction;
    SaveDialog: TSaveDialog;
    PopupMenuPrint: TPopupMenu;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    frxUserDataset1: TfrxUserDataset;
    acExcel: TAction;
    PopupMenuSave: TPopupMenu;
    XML1: TMenuItem;
    Excel1: TMenuItem;
    SaveDialogForExcel: TSaveDialog;
    acExcelOstatki: TAction;
    Excel2: TMenuItem;
    aReadZakaz: TAction;
    acDelZakaz: TAction;
    OpenDialogXML: TOpenDialog;
    Panel1: TPanel;
    deBegin: TDateEdit;
    RxLabel1: TRxLabel;
    RxLabel2: TRxLabel;
    deEnd: TDateEdit;
    ToolButton3: TToolButton;
    acAll: TAction;
    N11: TMenuItem;
    N2: TMenuItem;
    spOstatokAndSaleKolZakInPak: TBCDField;
    acTruncation: TAction;
    ToolButton4: TToolButton;
    N5: TMenuItem;
    rxlPak: TRxLabel;
    rxlWeight: TRxLabel;
    quCountPak: TQuery;
    quCountPakPak: TBCDField;
    quCountPakWeightPak: TBCDField;
    acToFirst: TAction;
    N9: TMenuItem;
    acFilterColor: TAction;
    acSetFilter: TAction;
    acSetColor: TAction;
    spOstatokAndSaleColor: TIntegerField;
    ColorDialog1: TColorDialog;
    acFilterNotBuy: TAction;
    N10: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    ac1: TMenuItem;
    acAutoZakaz: TAction;
    spOstatokAndSaleKolZakaz: TBCDField;
    acConstructor: TAction;
    N14: TMenuItem;
    spOstatokAndSaleKolInZakaz: TBCDField;
    acFilterONTipNakl: TAction;
    N15: TMenuItem;
    StatusBar1: TStatusBar;
    spOstatokAndSaleKolDay: TSmallintField;
    spOstatokAndSalePrice5: TBCDField;
    spOstatokAndSaleNacenkaOPT2: TBCDField;
    frxReport1: TfrxReport;
    frxReport2: TfrxReport;
    spOstatokAndSaleKolPrihod: TBCDField;
    acAutoZakazX: TAction;
    N151: TMenuItem;
    spOstatokAndSaleKolPakOnTray: TSmallintField;
    quColTovar: TRxQuery;
    quColTovarKol: TBCDField;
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
    procedure deEndExit(Sender: TObject);
    procedure deBeginExit(Sender: TObject);
    procedure acAllExecute(Sender: TObject);
    procedure spOstatokAndSaleKolZakInPakChange(Sender: TField);
    procedure spOstatokAndSaleKolZakChange(Sender: TField);
    procedure acTruncationExecute(Sender: TObject);
    procedure ReCountPak;
    procedure FormShow(Sender: TObject);
    procedure spOstatokAndSaleAfterPost(DataSet: TDataSet);
    procedure acToFirstExecute(Sender: TObject);
    procedure acFilterColorExecute(Sender: TObject);
    procedure acSetFilterExecute(Sender: TObject);
    procedure acSetColorExecute(Sender: TObject);
    procedure acFilterNotBuyExecute(Sender: TObject);
    procedure acAutoZakazExecute(Sender: TObject);
    procedure acConstructorExecute(Sender: TObject);
    procedure acFilterONTipNaklExecute(Sender: TObject);
    procedure acAutoZakazXExecute(Sender: TObject);
  private
    { Private declarations }
   DateBegin,DateEnd:TDate;
   SearchString:string;
   lPakZakaz : Boolean;
   RowNo, Tip : integer;
   AllSum : Real;
  public
    Regim : integer;
    { Public declarations }
  end;

var
  fmOstatok4: TfmOstatok4;
  procedure TovarInDemand(NaklNo,rTip:integer);
implementation

uses GetDate0, qrOstatokZerro0, data, LastPrihod0, SelectItem0, Kart, zakaz,
  IUtils, EditDemand0, Demand0, SelectVidNakl0, AutoCalcZakaz0;

{$R *.DFM}

procedure TovarInDemand(NaklNo,rTip:integer);
begin
 Screen.Cursor:=crHourGlass;
 fmOstatok4:=TfmOstatok4.Create(Application);
 try
 fmOstatok4.lPakZakaz := False;
 fmOstatok4.Tip := 2;
 fmOstatok4.Regim := rTip;
 fmOstatok4.DateEnd := GetDateFromSQL;
 fmOstatok4.DateBegin := IncMonth(fmOstatok4.DateEnd,-1);
 fmOstatok4.deEnd.Date   := fmOstatok4.DateEnd;
 fmOstatok4.deBegin.Date := fmOstatok4.DateBegin;

 fmOstatok4.spOstatokAndSale.ParamByName('@NaklNo').AsInteger:=NaklNo;
 fmOstatok4.spOstatokAndSale.ParamByName('@DateBegin').AsDate:=fmOstatok4.deBegin.Date;
 fmOstatok4.spOstatokAndSale.ParamByName('@DateEnd').AsDate:=fmOstatok4.deEnd.Date;
 fmOstatok4.spOstatokAndSale.ParamByName('@Tip').AsInteger := fmOstatok4.Tip;
 fmOstatok4.spOstatokAndSale.ParamByName('@VidNakls').AsString := '(1,4,5,6)';
 fmOstatok4.spOstatokAndSale.Open;
 fmOstatok4.StatusBar1.Panels[1].Text := 'Продажи без учета возвратов';
 with fmOstatok4 do
  StatusBar1.Panels[2].Text := '('+DateToStr(deBegin.Date)+'-'+DateToStr(deEnd.Date)+') - '+IntToStr(Round(deEnd.Date-deBegin.Date+1))+'дн.';
 Screen.Cursor:=crDefault;
 fmOstatok4.ShowModal;
 if fmOstatok4.spOstatokAndSale.State in [dsInsert,dsEdit] then
    fmOstatok4.spOstatokAndSale.Post;
 finally
 Screen.Cursor:=crDefault;
 fmOstatok4.spOstatokAndSale.Close;
 fmOstatok4.Free;
 end;
end;

procedure TfmOstatok4.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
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
  VK_SPACE :begin
             RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
             SearchString:='';
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmOstatok4.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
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

procedure TfmOstatok4.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 TovarNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 TovarNo:=spOstatokAndSaleTovarNo.AsInteger;
 spOstatokAndSale.Close;
 case ACol of
  0:spOstatokAndSale.ParamByName('@orderBy').AsString:=' Tovar.NameTovar,Company.CompanyName ';
  1:spOstatokAndSale.ParamByName('@orderBy').AsString:=' Company.CompanyName,Tovar.NameTovar ';
 end;
 spOstatokAndSale.Prepare;
 spOstatokAndSale.Open;
 spOstatokAndSale.Locate('TovarNo',TovarNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmOstatok4.RxDBGrid1CheckButton(Sender: TObject; ACol: Integer;
  Field: TField; var Enabled: Boolean);
begin
 if ACol in [0,1] then
  Enabled:=True
 else
  Enabled:=False;
end;

procedure TfmOstatok4.RxDBGrid1DblClick(Sender: TObject);
begin
 LastPrihod(spOstatokAndSaleTovarNo.AsInteger);
end;

procedure TfmOstatok4.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (not Highlight) and
    (spOstatokAndSaleNotBuy.AsBoolean) then
  AFont.Color:=clRed;
 if spOstatokAndSaleColor.AsInteger<>0 then
  AFont.Color:=spOstatokAndSaleColor.AsInteger;
end;

procedure TfmOstatok4.spOstatokAndSaleNotBuyChange(Sender: TField);
begin
 quUpdTovar.ParamByName('TovarNo').AsInteger:=spOstatokAndSaleTovarNo.AsInteger;
 if spOstatokAndSaleNotBuy.AsBoolean then
  quUpdTovar.ParamByName('NotBuy').AsInteger:=1
 else
  quUpdTovar.ParamByName('NotBuy').AsInteger:=0;
 quUpdTovar.ParamByName('Color').AsInteger:=spOstatokAndSaleColor.AsInteger;
 quUpdTovar.ExecSQL;
end;

procedure TfmOstatok4.spOstatokAndSaleKolNormaChange(Sender: TField);
begin
 quUpdateOstatok.ParamByName('TovarNo').AsInteger:=spOstatokAndSaleTovarNo.AsInteger;
 quUpdateOstatok.ParamByName('KolNorma').AsCurrency:=spOstatokAndSaleKolNorma.AsCurrency;
 quUpdateOstatok.ExecSQL;
end;

procedure TfmOstatok4.aCardExecute(Sender: TObject);
begin
 KartTovarPeriod(spOstatokAndSaleTovarNo.AsInteger, DateBegin, DateEnd);
// KartTovar(spOstatokAndSaleTovarNo.AsInteger);
end;

procedure TfmOstatok4.aPrintExecute(Sender: TObject);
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

procedure TfmOstatok4.aExitExecute(Sender: TObject);
begin
close;
end;

procedure TfmOstatok4.aZakExecute(Sender: TObject);
var dBegin,dEnd : TDate;
    CountDays : integer;
begin
    dBegin := fmOstatok4.DateBegin;
    dEnd   := fmOstatok4.DateEnd;
    if dEnd > dBegin then CountDays := Round((dEnd - dBegin + 1)*CountPeriod)
                     else CountDays := CountPeriod;

    frmZakaz:= TfrmZakaz.Create(Application);
    with frmZakaz do
      begin
       seDays.Value := CountDays;
       lbDiapazon.Caption := 'Диапазон запроса с '+ DateToStr(fmOstatok4.DateBegin)+' по '+ DateToStr(fmOstatok4.DateEnd) + ' (Дней: '+ IntToStr(Round(dEnd - dBegin + 1))+')';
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

procedure TfmOstatok4.CalcAndSaveZakaz(DBegin,DEnd : TDate;lPak: Boolean);
var i, TovarNo, Zakaz, CountPak : integer;
    Koef : Real;
begin
  fmOstatok4.lPakZakaz := lPak;
  if fmOstatok4.DateEnd <> fmOstatok4.DateBegin then
      Koef := (DEnd - DBegin) / (fmOstatok4.DateEnd - fmOstatok4.DateBegin)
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

function TfmOstatok4.CalcZakazForTovar(DateBegin,DateEnd : TDate;Koef:Real; TovarNo: integer):integer;
var count : integer;
begin
 with quColTovar do
  begin
   Close;
    ParamByName('TovarNo').AsInteger := TovarNo;
    ParamByName('DateBegin').AsDate := DateBegin;
    ParamByName('DateEnd').AsDate := DateEnd;
   Open;
    Count:= Round(quColTovarKol.AsInteger/Koef);
   Close;
  end;
  Result := Count;
end;

procedure TfmOstatok4.aXMLExecute(Sender: TObject);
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
        SaveDialog.FileName := 'Заказ от '+quGetPost.FieldByName('Name').AsString+' за '+ReplaceStr(DateTimeToStr(Now()),':','_') +'.xml';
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

procedure TfmOstatok4.N6Click(Sender: TObject);
var
 Rec:TBookmarkStr;
 s: string;
begin
   qrOstatokZerro:=TqrOstatokZerro.Create(Application);
 try
   Rec:=spOstatokAndSale.Bookmark;
 if fmOstatok4.lPakZakaz then s:= '(заказ в упаковках)' else s:= '(заказ в штуках)';
   qrOstatokZerro.QRLabel18.Caption:='(Продажи с '+FormatDateTime('dd.mm',DateBegin)+' по '+FormatDateTime('dd.mm',DateEnd)+')';
   qrOstatokZerro.Preview;
 finally
   qrOstatokZerro.Free;
   spOstatokAndSale.Bookmark:=Rec;
 end;
end;

procedure TfmOstatok4.N7Click(Sender: TObject);
var
 Rec:TBookmarkStr;
begin
 Rec:=spOstatokAndSale.Bookmark;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'OtchetNorma0.fr3');
 frxReport1.ShowReport;
 spOstatokAndSale.Bookmark:=Rec;
end;

procedure TfmOstatok4.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
 var r:Real;
begin
 if ParName <> 'ALLSUM' then
   begin
    if RowNo < RxDBGrid1.SelectedRows.Count then
    spOstatokAndSale.GotoBookmark(pointer(RxDBGrid1.SelectedRows.Items[RowNo]));
   end;
 if ParName = 'RepTitle' then
    ParValue := 'Выбранные остатки';
 if ParName = 'NAMETOVAR' then
       ParValue := spOstatokAndSaleNameTovar.AsString;
 if ParName = 'NAMEPOST' then
     ParValue := spOstatokAndSaleCompanyName.AsString;
 if ParName = 'OSTATOK' then
    ParValue := Format('%*.*f',[8,3,spOstatokAndSaleKol.AsFloat]);
 if ParName = 'PRICE' then
     ParValue := Format('%8.2f',[spOstatokAndSaleLastPriceIn.AsFloat]);
 if ParName = 'SUM' then
    begin
     r := spOstatokAndSaleKol.AsFloat * spOstatokAndSaleLastPriceIn.AsFloat;
     ParValue := Format('%8.2f',[r]);
     AllSum := AllSum + r;
    end;
 if ParName = 'ALLSUM' then
    begin
      ParValue := Format('%8.2f',[AllSum]);;
      RowNo := 0;
      AllSum := 0;
    end;
end;

procedure TfmOstatok4.N8Click(Sender: TObject);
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

procedure TfmOstatok4.frxUserDataset1First(Sender: TObject);
begin
RowNo := 0;
AllSum := 0;
end;

procedure TfmOstatok4.frxUserDataset1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
EOF := (RowNo=(RxDBGrid1.SelectedRows.Count));
end;

procedure TfmOstatok4.frxUserDataset1Next(Sender: TObject);
begin
RowNo := RowNo + 1;
end;

procedure TfmOstatok4.acExcelExecute(Sender: TObject);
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

procedure TfmOstatok4.acExcelOstatkiExecute(Sender: TObject);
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

procedure TfmOstatok4.aReadZakazExecute(Sender: TObject);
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

procedure TfmOstatok4.spOstatokAndSaleBeforePost(DataSet: TDataSet);
Var FindRec : Boolean;
begin
with fmEditDemand do
 begin
  FindRec := quDemandD.Locate('TovarNo',spOstatokAndSale.FieldByName('TovarNo').AsInteger,[]);
//FindKey([spOstatokAndSale.FieldByName('TovarNo').AsInteger]);
  if spOstatokAndSale.FieldByName('KolZak').asInteger > 0 then
    begin
     if FindRec then quDemandD.Edit
                else quDemandD.Append;
        quDemandDTovarNo.AsInteger := spOstatokAndSale.FieldByName('TovarNo').AsInteger;
        quDemandDNameTovar.AsString := spOstatokAndSale.FieldByName('NameTovar').AsString;
        quDemandDPrice.AsCurrency := spOstatokAndSale.FieldByName('LastPriceIn').AsCurrency;
//        quDemandDBarCode.AsString := spOstatokAndSale.FieldByName('BarCode').AsString;
        if Regim <> 1 then
           quDemandDKol.AsFloat := spOstatokAndSale.FieldByName('KolZak').AsFloat;
        if Regim = 1 then
           quDemandDKolIn.AsFloat := spOstatokAndSale.FieldByName('KolZak').AsFloat;
      quDemandD.Post;
    end else if FindRec and (spOstatokAndSale.FieldByName('KolZak').asInteger=0) then quDemandD.Delete;
 end;
end;
procedure TfmOstatok4.acDelZakazExecute(Sender: TObject);
begin
{ if Application.MessageBox('Удалить заказ?','Удаление',MB_YESNO)=ID_YES then
    begin
      dmDataModule.ADODelZakaz.ExecSQL;
      spOstatokAndSale.Close;
      spOstatokAndSale.Open;
    end;}
end;

procedure TfmOstatok4.deEndExit(Sender: TObject);
var
 TovarNo:integer;
begin
 if fmOstatok4.deEnd.Date  <> DateEnd then
    begin
      Screen.Cursor:=crHourGlass;
      TovarNo:=spOstatokAndSaleTovarNo.AsInteger;
      spOstatokAndSale.Close;
      DateEnd := fmOstatok4.deEnd.Date;
      fmOstatok4.spOstatokAndSale.ParamByName('@DateBegin').AsDate:=DateBegin;
      fmOstatok4.spOstatokAndSale.ParamByName('@DateEnd').AsDate:=DateEnd;
      fmOstatok4.spOstatokAndSale.Open;
      spOstatokAndSale.Locate('TovarNo',TovarNo,[]);
      StatusBar1.Panels[2].Text := '('+DateToStr(DateBegin)+'-'+DateToStr(DateEnd)+') - '+IntToStr(Round(DateEnd-DateBegin+1))+'дн.';
      Screen.Cursor:=crDefault;
    end;
end;

procedure TfmOstatok4.deBeginExit(Sender: TObject);
var
 TovarNo:integer;
begin
 if fmOstatok4.deBegin.Date  <> DateBegin then
    begin
      Screen.Cursor:=crHourGlass;
      TovarNo:=spOstatokAndSaleTovarNo.AsInteger;
      spOstatokAndSale.Close;
      DateBegin := fmOstatok4.deBegin.Date;
      spOstatokAndSale.ParamByName('@DateBegin').AsDate:=DateBegin;
      spOstatokAndSale.ParamByName('@DateEnd').AsDate:=DateEnd;
      spOstatokAndSale.Open;
      spOstatokAndSale.Locate('TovarNo',TovarNo,[]);
      StatusBar1.Panels[2].Text := '('+DateToStr(DateBegin)+'-'+DateToStr(DateEnd)+') - '+IntToStr(Round(DateEnd-DateBegin+1))+'дн.';
      Screen.Cursor:=crDefault;
    end;
end;

procedure TfmOstatok4.acAllExecute(Sender: TObject);
begin
 spOstatokAndSale.Close;
  if Tip = 2 then
    begin
     Tip := 1;
    end else Tip := 2;
  if Tip = 2 then
    begin
     acAll.Caption := 'Весь товар'
    end else acAll.Caption := 'Спецификация';
 spOstatokAndSale.ParamByName('@Tip').AsInteger := Tip;
 spOstatokAndSale.Open;
end;

procedure TfmOstatok4.spOstatokAndSaleKolZakInPakChange(Sender: TField);
begin
 if (spOstatokAndSaleKolPerPak.AsFloat > 0) and
    (ABS((spOstatokAndSaleKolZak.AsFloat - spOstatokAndSaleKolZakInPak.AsFloat * spOstatokAndSaleKolPerPak.AsFloat)) > _Precision) then
    spOstatokAndSaleKolZak.AsFloat := spOstatokAndSaleKolZakInPak.AsFloat * spOstatokAndSaleKolPerPak.AsFloat;
end;

procedure TfmOstatok4.spOstatokAndSaleKolZakChange(Sender: TField);
begin
   if (spOstatokAndSaleKolPerPak.AsFloat > 0) and
     (ABS((spOstatokAndSaleKolZakInPak.AsFloat - spOstatokAndSaleKolZak.AsFloat / spOstatokAndSaleKolPerPak.AsFloat)) > _Precision) then
    spOstatokAndSaleKolZakInPak.AsFloat := spOstatokAndSaleKolZak.AsFloat / spOstatokAndSaleKolPerPak.AsFloat;
end;

procedure TfmOstatok4.acTruncationExecute(Sender: TObject);
begin
 with spOstatokAndSale do
  begin
   DisableConstraints;
   First;
   Filter := ' KolZakInPak > 0 ';
   Filtered := True;
   while not Eof do
      begin
        if (spOstatokAndSaleKolZakInPak.AsFloat > 0) then
           begin
             Edit;
               spOstatokAndSaleKolZakInPak.AsFloat := Int(spOstatokAndSaleKolZakInPak.AsFloat);
             Post;
           end;
         Next;
      end;
   First;
   Filter := '';
   Filtered := False;
   EnableConstraints;
  end;
end;

procedure TfmOstatok4.ReCountPak;
begin
 quCountPak.Close;
 quCountPak.ParamByName('NaklNo').AsInteger := fmDemand.quDemandMNaklNo.AsInteger;
 quCountPak.Open;
 rxlPak.Caption := 'Ящиков: '+quCountPakPak.AsString;
 rxlWeight.Caption := 'Вес: '+quCountPakWeightPak.AsString;
 quCountPak.Close;
 StatusBar1.Panels[0].Text := 'Всего: ' + IntToStr(spOstatokAndSale.RecordCount);
end;

procedure TfmOstatok4.FormShow(Sender: TObject);
begin
ReCountPak;
end;

procedure TfmOstatok4.spOstatokAndSaleAfterPost(DataSet: TDataSet);
begin
  ReCountPak;
end;

procedure TfmOstatok4.acToFirstExecute(Sender: TObject);
begin
  with spOstatokAndSale do
  begin
   DisableConstraints;
   First;
   while (not Eof) and (spOstatokAndSaleKolZakInPak.AsFloat = 0) do
         Next;
   EnableConstraints;
  end;
end;

procedure TfmOstatok4.acFilterColorExecute(Sender: TObject);
begin
 acFilterColor.Checked:=not acFilterColor.Checked;
 if acFilterColor.Checked then
  begin
   if not ColorDialog1.Execute then
    acFilterColor.Checked:=False;
  end;
 acSetFilter.Execute;
end;

procedure TfmOstatok4.acSetFilterExecute(Sender: TObject);
var
 S:string;
begin
 S:='';
 if acFilterNotBuy.Checked then
  S:='NotBuy=0 ';

 if acFilterColor.Checked then
  begin
   if S<>'' then
    S:=S+' and ';
   S:=S+'Color='+IntToStr(ColorDialog1.Color);
  end;

 if S<>'' then
  begin
   spOstatokAndSale.Filter:=S;
   spOstatokAndSale.Filtered:=True;
  end
 else
  begin
   spOstatokAndSale.Filtered:=False;
  end;end;

procedure TfmOstatok4.acSetColorExecute(Sender: TObject);
var
 i:integer;
begin
 if ColorDialog1.Execute then
  begin
   if RxDBGrid1.SelectedRows.Count=0 then
    begin
     spOstatokAndSale.Edit;
     spOstatokAndSaleColor.AsInteger:=ColorDialog1.Color;
     spOstatokAndSale.Post;
    end
   else
    begin
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       spOstatokAndSale.Bookmark:=RxDBGrid1.SelectedRows[i];
       spOstatokAndSale.Edit;
       spOstatokAndSaleColor.AsInteger:=ColorDialog1.Color;
       spOstatokAndSale.Post;
      end;
    end;
  end;
end;

procedure TfmOstatok4.acFilterNotBuyExecute(Sender: TObject);
begin
 acFilterNotBuy.Checked:=not acFilterNotBuy.Checked;
 acSetFilter.Execute;
end;

procedure TfmOstatok4.acAutoZakazExecute(Sender: TObject);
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
          if ((FieldByName('KolRashod').asInteger+
               FieldByName('Kol').asInteger)=0) then FieldByName('KolZak').asInteger  :=FieldByName('KolNorma').asInteger;
        Post;
      end;
      acTruncation.Execute;
    end;
end;

procedure TfmOstatok4.acConstructorExecute(Sender: TObject);
begin
  if  RxDBGrid1.TitleButtons then
       begin
        RxDBGrid1.TitleButtons := False;
        acConstructor.Caption := 'Сортировка';
       end
       else
       begin
        RxDBGrid1.TitleButtons := True;
        acConstructor.Caption := 'Конструктор';
       end;
end;

procedure TfmOstatok4.acFilterONTipNaklExecute(Sender: TObject);
var VidNakls : string;
begin
 VidNakls := SelectVidNakl;
 if VidNakls = '' then Exit;

 fmOstatok4.spOstatokAndSale.Close;
 fmOstatok4.spOstatokAndSale.ParamByName('@VidNakls').AsString := VidNakls;
 fmOstatok4.spOstatokAndSale.Open;
 StatusBar1.Panels[1].Text := 'Установлен фильтр по типам накладных';
 ReCountPak;
end;

procedure TfmOstatok4.acAutoZakazXExecute(Sender: TObject);
var Zakaz, i, Rashod  : integer;
    dBegin,dEnd : TDate;
    xKoef, KolPerPakTrunc : Double;
    AutoZakaz : TAutoZakaz;
begin
   if RxDBGrid1.SelectedRows.Count>0 then
    begin
    AutoZakaz := SelectOptionAutoZakaz;
    if AutoZakaz.Period <> -1 then
     begin
        dBegin := fmOstatok4.DateBegin;
        dEnd   := fmOstatok4.DateEnd;
        if AutoZakaz.Period > 0  then
         begin
          if dEnd > dBegin then dBegin := dEnd - Round((dEnd - dBegin + 1)*AutoZakaz.Period)
                           else dBegin := dEnd - AutoZakaz.Period;
         end;
        xKoef := 1.5;
        case AutoZakaz.RuleNo of
          0 : xKoef := 1.5;
          1 : xKoef := 2.0;
          2 : xKoef := 2.5;
          3 : xKoef := 3.0;
        end;
        with RxDBGrid1.DataSource.DataSet do
         begin
          for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
          begin
            GotoBookmark(pointer(RxDBGrid1.SelectedRows.Items[i]));
            if AutoZakaz.Period > 1
              then Rashod := CalcZakazForTovar(dBegin,dEnd,AutoZakaz.Period,spOstatokAndSaleTovarNo.AsInteger)
              else Rashod := spOstatokAndSaleKolRashod.AsInteger;
            Zakaz := Round(Rashod*xKoef-spOstatokAndSaleKol.asInteger);
            KolPerPakTrunc := 0;
            if Zakaz > 0 then
             case AutoZakaz.TruncationNo of
               1: KolPerPakTrunc := spOstatokAndSaleKolPerPak.AsFloat;
               2: KolPerPakTrunc := spOstatokAndSaleKolPerPak.AsFloat*spOstatokAndSaleKolPakOnTray.AsFloat;
               3: KolPerPakTrunc := spOstatokAndSaleKolPerPak.AsFloat*spOstatokAndSaleKolPakOnTray.AsFloat/2;
             end;
            if (KolPerPakTrunc > 0) then
              Zakaz := Round(Round(Zakaz / KolPerPakTrunc)*KolPerPakTrunc);
            if Zakaz > 0 then
               begin
                 Edit;
                  spOstatokAndSaleKolZak.AsInteger := Zakaz;
                 Post;
               end;
          end;
          GotoBookmark(pointer(RxDBGrid1.SelectedRows.Items[0]))
         end;
     end;
    end;
end;

end.
