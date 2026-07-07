unit Ostatok2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons, DB, DBTables,
  DBCtrls, RxQuery, Menus, ActnList, frxClass, frxDBSet, RxMemDS;

type
  TfmOstatok2 = class(TForm)
    paBottom: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    bbPrint: TBitBtn;
    quOstatok: TRxQuery;
    dsOstatok: TDataSource;
    UpdateSQL1: TUpdateSQL;
    Panel1: TPanel;
    cbSklad: TComboBox;
    Label1: TLabel;
    quWork: TQuery;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    ActionList1: TActionList;
    acKartTovar: TAction;
    N2: TMenuItem;
    frxDBOstatki: TfrxDBDataset;
    mdOstatok: TRxMemoryData;
    mdOstatokNameTovar: TStringField;
    mdOstatokKol: TCurrencyField;
    mdOstatokCompanyName: TStringField;
    mdOstatokLiters: TCurrencyField;
    mdOstatokPartyNo: TStringField;
    mdOstatokLastPriceIn: TCurrencyField;
    mdOstatokSeriesNumber: TStringField;
    mdOstatokInventoryNumber: TStringField;
    BitBtn1: TBitBtn;
    frxDBExpDate: TfrxDBDataset;
    mdExpDate: TRxMemoryData;
    mdExpDateNameTovar: TStringField;
    mdExpDateCompanyName: TStringField;
    mdExpDateTimeLife: TBCDField;
    mdExpDatePartyNo: TStringField;
    mdExpDateKol: TCurrencyField;
    mdExpDateExpDate: TDateTimeField;
    mdExpDatePriceIn: TCurrencyField;
    mdExpDateTovarNo: TIntegerField;
    acLastPrihod: TAction;
    frxReport1: TfrxReport;
    quOstatokSkladNo: TSmallintField;
    quOstatokTovarNo: TSmallintField;
    quOstatokNameTovar: TStringField;
    quOstatokKol: TBCDField;
    quOstatokPrice: TBCDField;
    quOstatokPriceIn: TBCDField;
    quOstatokCompanyName: TStringField;
    quOstatokKolPerPak: TBCDField;
    quOstatokTip: TSmallintField;
    quOstatokKolHold: TBCDField;
    quOstatokPartyNo: TStringField;
    quOstatokExpDate: TDateTimeField;
    quOstatokSeriesNumber: TStringField;
    quOstatokInventoryNumber: TStringField;
    quOstatokNameTara: TStringField;
    quOstatokLiters: TBCDField;
    quOstatokTimeLife: TBCDField;
    quOstatok2: TRxQuery;
    quOstatok2SkladNo: TSmallintField;
    quOstatok2TovarNo: TSmallintField;
    quOstatok2NameTovar: TStringField;
    quOstatok2CompanyName: TStringField;
    quOstatok2KolPerPak: TBCDField;
    quOstatok2Kol: TBCDField;
    quOstatok2KolPak: TStringField;
    frxReport2: TfrxReport;
    procedure bbOkClick(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure quOstatokAfterInsert(DataSet: TDataSet);
    procedure quOstatokPercent1Change(Sender: TField);
    procedure quOstatokPercent2Change(Sender: TField);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure cbSkladChange(Sender: TObject);
    procedure quOstatokPercent4Change(Sender: TField);
    procedure N1Click(Sender: TObject);
    procedure quOstatokKolHoldChange(Sender: TField);
    procedure acKartTovarExecute(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure acLastPrihodExecute(Sender: TObject);
    procedure quOstatokExpDateChange(Sender: TField);
  private
    { Private declarations }
    SearchString:string;
    SkladNo:integer;
    ColnPriceNo:integer;
    ColnPriceName:string;
    modePrint:byte;
  public
    { Public declarations }
  end;

var
  fmOstatok2: TfmOstatok2;
  procedure ShowOstatki;
implementation

uses data, qrOstatki, GetPercent0, qrOstatokSelection0, LastPrihod0, Kart2, iUtils;

{$R *.DFM}
procedure ShowOstatki;
var
 i:integer;
begin
  fmOstatok2:=TfmOstatok2.Create(Application);
  try
  with fmOstatok2 do
   begin
    quWork.Close;
    quWork.SQL.Clear;
    quWork.SQL.Add('select ISNULL(ValueInt,1) ValueInt from Setup where SetupName = ''ColnPriceNoForOstatok ''');
    quWork.Open;
    if quWork.RecordCount > 0 then
     ColnPriceNo:= quWork.FieldByName('ValueInt').AsInteger
    else
     ColnPriceNo:=1;
    quWork.Close;
    quWork.SQL.Clear;
    quWork.SQL.Add('SELECT ColnPriceName FROM ColnPrice WHERE ColnPriceNo=:ColnPriceNo');
    quWork.ParamByName('ColnPriceNo').asInteger:=ColnPriceNo;
    quWork.Open;
    ColnPriceName:=quWork.FieldByName('ColnPriceName').AsString;
    if ColnPriceName <> '' then
     for i:=0 to RxDBGrid1.Columns.Count-1 do
      if RxDBGrid1.Columns[i].FieldName = 'Price' then
       RxDBGrid1.Columns[i].Title.Caption:=ColnPriceName;
    quWork.Close;
    quOstatok.MacroByName('_Price').AsString:='Tovar.Price'+IntToStr(ColnPriceNo);

  //--------------------------------------------------------
    for i:=0 to RxDBGrid1.Columns.Count-1 do
     begin
      if RxDBGrid1.Columns[i].FieldName <> 'KolHold'
       then RxDBGrid1.Columns[i].ReadOnly :=true;
      if (data.CodeAccess = 1) and (RxDBGrid1.Columns[i].FieldName = 'ExpDate') then
       RxDBGrid1.Columns[i].ReadOnly :=false;
     end;

    for i:=0 to quOstatok.Fields.Count -1 do
     quOstatok.Fields[i].Tag:=0;

    if data.UsersGroups <> '' then    // ограничения для супервайзеров
     begin
      for i:=0 to RxDBGrid1.Columns.Count-1 do
       begin
        if RxDBGrid1.Columns[i].FieldName = 'PriceIn' then  RxDBGrid1.Columns[i].Visible:= false;
        if RxDBGrid1.Columns[i].FieldName = 'AVGPriceIn'  then  RxDBGrid1.Columns[i].Visible:= false;
        if RxDBGrid1.Columns[i].FieldName = 'KolHold'     then  RxDBGrid1.Columns[i].Visible:= false;
       end;

      acKartTovar.Enabled:=false;
      acLastPrihod.Enabled:=false;
      quOstatok.MacroByName('_FilterTovar').AsString:=' Tovar.CompanyNo in (SELECT CompanyNo FROM CompanyToGroupSotrud CGS '+
                                                      ' WHERE CGS.GroupSotrudNo in '+data.UsersGroups+')';
      modePrint:=1;
     end
    else
     begin
      quOstatok.MacroByName('_FilterTovar').AsString:='0=0';
      modePrint:=0;
     end;

  // устанавливаем Tag=1 для тех полей quOstatok, которые выводятся в грид. Поля с Tag=1 будут сбрасываться в Excel
    for i:=0 to RxDBGrid1.Columns.Count-1 do
      if  RxDBGrid1.Columns[i].Visible then
       quOstatok.FieldByName(RxDBGrid1.Columns[i].FieldName).Tag:=1 ;

  //--------------------------------------------------------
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
      cbSkladChange(nil);
     end;
    //quOstatok.Open;
   end;
  fmOstatok2.ShowModal;
  finally
  fmOstatok2.quOstatok.Close;
  fmOstatok2.Free;
  end;
end;

procedure TfmOstatok2.bbOkClick(Sender: TObject);
begin
 if RxDBGrid1.DataSource.DataSet.State in [dsEdit] then
  quOstatok.Post;
end;

procedure TfmOstatok2.bbPrintClick(Sender: TObject);
var
 Rec:TBookmarkStr;
 j,i: integer;
begin
 quOstatok.DisableControls;
 Rec:=quOstatok.Bookmark;
 if RxDBGrid1.SelectedRows.Count=0 then
  if (Application.MessageBox('Учитывать партии прихода товара?','Печать остатков',MB_YESNO)=IDYES) then
   begin
    //PrintOstatki(SkladNo);
    CreateAndShowExcelFilterColumn('Остатки','Остатки',quOstatok);
   end
  else
   begin
    quOstatok2.Close;
    quOstatok2.MacroByName('_FilterTovar').AsString:=quOstatok.MacroByName('_FilterTovar').AsString;
    quOstatok2.ParamByName('SkladNo').AsInteger:=SkladNo;
    for i:=1 to quOstatok2.Fields.Count -1 do     //без поля SkladNo
     quOstatok2.Fields[i].Tag:=1;
    quOstatok2.Open;
    CreateAndShowExcelFilterColumn('Остатки','Остатки',quOstatok2);
   end
 else
  begin
   mdOstatok.Open;
   for j:=0 to RxDBGrid1.SelectedRows.Count-1 do
    begin
     mdOstatok.Insert;
     quOstatok.Bookmark:= RxDBGrid1.SelectedRows[j];
     mdOstatokNameTovar.AsString:=quOstatokNameTovar.AsString;
     mdOstatokKol.AsCurrency:=quOstatokKol.AsCurrency;
     mdOstatokCompanyName.AsString:=quOstatokCompanyName.AsString;
     mdOstatokLiters.AsCurrency:=quOstatokLiters.AsCurrency;
     mdOstatokLastPriceIn.AsCurrency:=quOstatokPriceIn.AsCurrency;
     mdOstatokPartyNo.AsString:=quOstatokPartyNo.AsString;
     mdOstatokSeriesNumber.AsString:=quOstatokSeriesNumber.AsString;
     mdOstatokInventoryNumber.AsString:=quOstatokInventoryNumber.AsString;
     mdOstatok.Post;
    end;

   mdOstatok.SortOnFields('CompanyName;NameTovar;PartyNo');
   ChDir(ExtractFilePath(ParamStr(0)));
   if modePrint =0 then   frxReport1.LoadFromFile(PathFR3+'SelectedOstatki0.fr3');
   if modePrint =1 then   frxReport1.LoadFromFile(PathFR3+'SelectedOstatki1.fr3');
   frxReport1.ShowReport;

   mdOstatok.Close;
 {  for j:=0 to RxDBGrid1.SelectedRows.Count-1 do
    begin
     quOstatok.Bookmark:= RxDBGrid1.SelectedRows[j];
     quOstatok.Edit;
     quOstatokPrint1.AsInteger:=1;
     quOstatok.Post;
    end;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'SelectedOstatki.fr3');
   frxReport1.ShowReport;

   for j:=0 to RxDBGrid1.SelectedRows.Count-1 do
    begin
     quOstatok.Bookmark:= RxDBGrid1.SelectedRows[j];
     quOstatok.Edit;
     quOstatokPrint1.AsInteger:=0;
     quOstatok.Post;
    end;
   }
{   qrOstatokSelection:=TqrOstatokSelection.Create(Application);
   try
   qrOstatokSelection.Preview;
   finally
   qrOstatokSelection.Free;
   end; }
  end;
 quOstatok.Bookmark:=Rec;
 quOstatok.EnableControls;
end;

procedure TfmOstatok2.FormShow(Sender: TObject);
begin
 fmOstatok2.SearchString:='';
 fmOstatok2.ActiveControl:=RxDBGrid1;
 RxDBGrid1.Col:=2;
 if data.CodeAccess<>1 then
  begin
   RxDBGrid1.Columns[1].ReadOnly:=True;//Kol
  end;
end;

procedure TfmOstatok2.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:fmOstatok2.SearchString:='';
  VK_DELETE:if ssCtrl in Shift then Key := 0 ;
  ord('A'): if ssCtrl in Shift then
      begin
       RxDBGrid1.SelectedRows.Clear;
       with RxDBGrid1.Datasource.DataSet do
        begin
         First;
         DisableControls;
         try
         while not EOF do
          begin
           RxDBGrid1.SelectedRows.CurrentRowSelected := True;
           Next;
          end;
         finally
         EnableControls;
         end;
        end;
      end;
 end;
end;

procedure TfmOstatok2.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if (Key in data.SearchSet) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].ReadOnly) then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=quOstatok.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,AnsiUpperCase(SearchString),[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmOstatok2.quOstatokAfterInsert(DataSet: TDataSet);
begin
 fmOstatok2.quOstatok.Cancel;
end;

procedure TfmOstatok2.quOstatokPercent1Change(Sender: TField);
begin
 //quOstatokPrice1.AsFloat:=round((quOstatokPrice0.AsFloat*(1+(quOstatokPercent1.AsFloat/100)))*100)/100;
end;

procedure TfmOstatok2.quOstatokPercent2Change(Sender: TField);
begin
 //quOstatokPrice2.AsFloat:=round((quOstatokPrice0.AsFloat*(1+(quOstatokPercent2.AsFloat/100)))*100)/100;
end;

procedure TfmOstatok2.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 TovarNo:integer;
 tmp    :string;
begin
 Screen.Cursor:=crHourGlass;
 TovarNo:=quOstatokTovarNo.AsInteger;
 quOstatok.Close;
 if Field.FieldName = 'NameTovar' then
  tmp:=Field.FieldName
 else
  tmp:=Field.FieldName+',NameTovar';

 quOstatok.MacroByName('_order').AsString:=tmp;
 quOstatok2.MacroByName('_order').AsString:=tmp;

{   case ACol of
  0:begin
     quOstatok.MacroByName('_order').AsString:='Ostatok.TovarNo';
     quOstatok2.MacroByName('_order').AsString:='Ostatok.TovarNo';
    end;
  1:begin
     quOstatok.MacroByName('_order').AsString:='NameTovar';
     quOstatok2.MacroByName('_order').AsString:='NameTovar';
    end;
  2:begin
     quOstatok.MacroByName('_order').AsString:='Kol,NameTovar';
     quOstatok2.MacroByName('_order').AsString:='Kol,NameTovar';
    end;
  3:begin
     quOstatok.MacroByName('_order').AsString:='CompanyName,NameTovar';
     quOstatok2.MacroByName('_order').AsString:='CompanyName,NameTovar';
    end;
  8:  quOstatok.MacroByName('_order').AsString:='PartyNo,NameTovar';
  9:  quOstatok.MacroByName('_order').AsString:='ExpDate, NameTovar';
  10: quOstatok.MacroByName('_order').AsString:='NameTara desc, NameTovar';
  11: quOstatok.MacroByName('_order').AsString:='SeriesNumber, NameTovar';
  12: quOstatok.MacroByName('_order').AsString:='InventoryNumber, NameTovar';
 end;      }
 quOstatok.Prepare;
 quOstatok.Open;
 quOstatok.Locate('TovarNo',TovarNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmOstatok2.RxDBGrid1DblClick(Sender: TObject);
begin
 //LastPrihod(quOstatokTovarNo.AsInteger);
 acLastPrihod.Execute;
end;

procedure TfmOstatok2.cbSkladChange(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 SkladNo:=Integer(cbSklad.Items.Objects[cbSklad.ItemIndex]);
 quOstatok.Close;
 quOstatok.ParamByName('SkladNo').AsInteger:=SkladNo;
 quOstatok.Open;
 quOstatok.Last;
 quOstatok.First;
 Screen.Cursor:=crDefault;
end;

procedure TfmOstatok2.quOstatokPercent4Change(Sender: TField);
begin
 //quOstatokPrice4.AsFloat:=round((quOstatokPrice3.AsFloat*(1+(quOstatokPercent4.AsFloat/100)))*100)/100;
end;

procedure TfmOstatok2.N1Click(Sender: TObject);
begin
  //LastPrihod(quOstatokTovarNo.AsInteger);
end;

procedure TfmOstatok2.quOstatokKolHoldChange(Sender: TField);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('update Tovar set KolHold=:KolHold where TovarNo=:TovarNo');
 quWork.ParamByName('TovarNo').AsInteger:=quOstatokTovarNo.AsInteger;
 quWork.ParamByName('KolHold').AsCurrency:=quOstatokKolHold.AsCurrency;
 quWork.ExecSQL;
end;

procedure TfmOstatok2.acKartTovarExecute(Sender: TObject);
begin
 KartTovar2(SkladNo,quOstatokTovarNo.AsInteger);
end;

procedure TfmOstatok2.BitBtn1Click(Sender: TObject);
var
 Rec:TBookmarkStr;
 j: integer;
 tmp: string;
begin
 try
{ quExpDate.Close;
 quExpDate.ParamByName('SkladNo').AsInteger:=SkladNo;
 quExpDate.Open;                     }
 Rec:=quOstatok.Bookmark;
 tmp:= quOstatok.MacroByName('_order').AsString;

 ChDir(ExtractFilePath(ParamStr(0)));
 if modePrint =0 then frxReport2.LoadFromFile(PathFR3+'ExpDate0.fr3');
 if modePrint =1 then frxReport2.LoadFromFile(PathFR3+'ExpDate1.fr3');

 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   quOstatok.MacroByName('_order').AsString:='ExpDate, CompanyName,NameTovar';
   quOstatok.Close;
   quOstatok.Open;
   frxDBExpDate.DataSet:= quOstatok;

   frxReport2.ShowReport;
   quOstatok.MacroByName('_order').AsString:=tmp;
   quOstatok.Close;
   quOstatok.Open;
   quOstatok.Bookmark:=Rec;
  end
 else
  begin
   mdExpDate.Open;
   for j:=0 to RxDBGrid1.SelectedRows.Count-1 do
    begin
     mdExpDate.Insert;
     quOstatok.Bookmark:= RxDBGrid1.SelectedRows[j];
     mdExpDateNameTovar.AsString:=quOstatokNameTovar.AsString;
     mdExpDateKol.AsCurrency:=quOstatokKol.AsCurrency;
     mdExpDateCompanyName.AsString:=quOstatokCompanyName.AsString;
     mdExpDateTimeLife.AsCurrency:=quOstatokTimeLife.AsCurrency;
     mdExpDateExpDate.AsDateTime:=quOstatokExpdate.AsDateTime;
     mdExpDatePartyNo.AsString:=quOstatokPartyNo.AsString;
     mdExpDatePriceIn.AsCurrency:=quOstatokPriceIn.AsCurrency;
     mdExpDateTovarNo.AsInteger:=quOstatokTovarNo.AsInteger;
     mdExpDate.Post;
    end;

   mdExpdate.SortOnFields('ExpDate;CompanyName;NameTovar');
   ChDir(ExtractFilePath(ParamStr(0)));
   frxDBExpDate.DataSet:= mdExpDate;
   frxReport2.ShowReport;

  end;

 finally
 mdExpDate.Close;
 end;
end;

procedure TfmOstatok2.acLastPrihodExecute(Sender: TObject);
begin
  LastPrihod(quOstatokTovarNo.AsInteger);
end;

procedure TfmOstatok2.quOstatokExpDateChange(Sender: TField);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('update Prihod set ExpDate=:ExpDate where TovarNo=:TovarNo and PartyNo=:PartyNo');
 quWork.ParamByName('TovarNo').AsInteger:=quOstatokTovarNo.AsInteger;
 quWork.ParamByName('PartyNo').AsString :=quOstatokPartyNo.AsString;
 quWork.ParamByName('ExpDate').AsDateTime :=quOstatokExpDate.AsDateTime;
 quWork.ExecSQL;

end;

end.
