unit Cennik0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl, Db, DBTables,
  frxClass, ActnList, ComCtrls, ToolWin, Menus, RxQuery, frxDBSet, RxMemDS;

type
  TfmCennikOtdel = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quOstatok: TRxQuery;
    dsOstatok: TDataSource;
    quOstatokNameTovar: TStringField;
    quOstatokTip: TSmallintField;
    quOstatokCompanyName: TStringField;
    quOstatokTovarNo: TSmallintField;
    quOstatokPrice0: TBCDField;
    quOstatokSurPrice0: TBCDField;
    quOstatokPrice6: TBCDField;
    quOstatokTipNDS: TSmallintField;
    ActionList1: TActionList;
    acExit: TAction;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    StatusBar1: TStatusBar;
    quOstatokPrice1: TBCDField;
    quOstatokPrice2: TBCDField;
    quOstatokPrice3: TBCDField;
    quOstatokPrice4: TBCDField;
    quOstatokPrice5: TBCDField;
    quOstatokPrice7: TBCDField;
    quOstatokPrice8: TBCDField;
    frxDBOstatok: TfrxDBDataset;
    spPrintPriceTag: TStoredProc;
    spPrintPriceTagTovarNo: TSmallintField;
    spPrintPriceTagNameTovar: TStringField;
    spPrintPriceTagCompanyName: TStringField;
    spPrintPriceTagPrice1: TBCDField;
    spPrintPriceTagPrice2: TBCDField;
    spPrintPriceTagPrice3: TBCDField;
    spPrintPriceTagDatePereoc: TDateTimeField;
    N20231: TMenuItem;
    mdPrintPriceTag: TRxMemoryData;
    mdPrintPriceTagTovarNo: TIntegerField;
    mdPrintPriceTagNameTovar: TStringField;
    mdPrintPriceTagCompanyName: TStringField;
    mdPrintPriceTagPrice1: TCurrencyField;
    mdPrintPriceTagPrice2: TCurrencyField;
    mdPrintPriceTagPrice3: TCurrencyField;
    frxDBPrintPriceTag: TfrxDBDataset;
    spPrintPriceTagBarCode: TStringField;
    mdPrintPriceTagBarCode: TStringField;
    frxReport1: TfrxReport;
    spPrintPriceTagkol: TBCDField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure frxDBPrintPriceTagFirst(Sender: TObject);
    procedure frxDBPrintPriceTagNext(Sender: TObject);
    procedure frxDBPrintPriceTagCheckEOF(Sender: TObject; var EOF: Boolean);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure frxReport1BeginDoc(Sender: TfrxReportComponent);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure N20231Click(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
    RecNo:integer;
    FirmName:string;
  public
    { Public declarations }
  end;

var
  fmCennikOtdel: TfmCennikOtdel;
  procedure PrintCennik;
  procedure PrintCennik2023;
implementation

uses qrCennik0, qrCennik1, data;

{$R *.DFM}
procedure PrintCennik2023;
begin

 fmCennikOtdel:=TfmCennikOtdel.Create(Application);
 try
 fmCennikOtdel.spPrintPriceTag.Close;
 fmCennikOtdel.RxDBGrid1.Col:=2;
 fmCennikOtdel.spPrintPriceTag.Open;
 fmCennikOtdel.ShowModal;
 finally
 fmCennikOtdel.spPrintPriceTag.Close;
 fmCennikOtdel.Free;
 end;
end;


procedure PrintCennik;
begin

 fmCennikOtdel:=TfmCennikOtdel.Create(Application);
 try
 fmCennikOtdel.quOstatok.Open;
 fmCennikOtdel.RxDBGrid1.Col:=2;
 fmCennikOtdel.ShowModal;
 finally
 fmCennikOtdel.quOstatok.Close;
 fmCennikOtdel.Free;
 end;
end;

procedure TfmCennikOtdel.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_SPACE     :begin
                RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
                fmCennikOtdel.SearchString:='';
               end;
  VK_DOWN,VK_UP:fmCennikOtdel.SearchString:='';
 end;
end;

procedure TfmCennikOtdel.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if (Key in data.SearchSet) then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=spPrintPriceTag.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,AnsiUpperCase(SearchString),[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmCennikOtdel.frxDBPrintPriceTagFirst(Sender: TObject);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  quOstatok.First
 else
  begin
   RecNo:=0;
   quOstatok.Bookmark:=RxDBGrid1.SelectedRows[RecNo];
  end
end;

procedure TfmCennikOtdel.frxDBPrintPriceTagNext(Sender: TObject);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  quOstatok.Next
 else
  begin
   Inc(RecNo);
   if RecNo<RxDBGrid1.SelectedRows.Count then
    quOstatok.Bookmark:=RxDBGrid1.SelectedRows[RecNo];
  end;
end;

procedure TfmCennikOtdel.frxDBPrintPriceTagCheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  EOF:=quOstatok.Eof
 else
  EOF:=(RecNo=RxDBGrid1.SelectedRows.Count);
end;

procedure TfmCennikOtdel.N1Click(Sender: TObject);
var
 Rec:TBookmarkStr;
begin
 Screen.Cursor:=crHourGlass;
 Rec:=quOstatok.Bookmark;
 quOstatok.DisableControls;
 qrCennikOtdel:=TqrCennikOtdel.Create(Application);
 try
 Screen.Cursor:=crDefault;
 qrCennikOtdel.PrintAll:=(RxDBGrid1.SelectedRows.Count=0);
 qrCennikOtdel.Preview;
 finally
 Screen.Cursor:=crDefault;
 quOstatok.Bookmark:=Rec;
 quOstatok.EnableControls;
 qrCennikOtdel.Free;
 end;
end;

procedure TfmCennikOtdel.N2Click(Sender: TObject);
var
 Rec:TBookmarkStr;
 PrintOpt:boolean;
begin
 PrintOpt:=(Application.MessageBox(PChar('Печатать две цены ?'),'Ценники',MB_YESNO)=IDYES);

 Screen.Cursor:=crHourGlass;
 Rec:=quOstatok.Bookmark;
 quOstatok.DisableControls;
 qrCennikOtdel_1:=TqrCennikOtdel_1.Create(Application);
 try
 qrCennikOtdel_1.QRLabel1.Enabled:=PrintOpt;
 qrCennikOtdel_1.QRDBText4.Enabled:=PrintOpt;
 if PrintOpt then
  qrCennikOtdel_1.QRDBText4.DataField:='Price6';
 Screen.Cursor:=crDefault;
 qrCennikOtdel_1.PrintAll:=(RxDBGrid1.SelectedRows.Count=0);
 qrCennikOtdel_1.Preview;
 finally
 quOstatok.Bookmark:=Rec;
 quOstatok.EnableControls;
 qrCennikOtdel_1.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmCennikOtdel.acExitExecute(Sender: TObject);
begin
 fmCennikOtdel.Close;
end;

procedure TfmCennikOtdel.N3Click(Sender: TObject);
begin
 quOstatok.DisableControls;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'Cennik0.fr3');
 frxReport1.ShowReport;
 finally
 quOstatok.EnableControls;
 end;
end;

procedure TfmCennikOtdel.frxReport1BeginDoc;
begin
 dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
 dmDataModule.quGetPost.Open;
 FirmName:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
 dmDataModule.quGetPost.Close;
end;

procedure TfmCennikOtdel.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='FirmName' then
  ParValue:=FirmName;
end;

procedure TfmCennikOtdel.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 TovarNo:integer;
begin
 TovarNo:=spPrintPriceTagTovarNo.AsInteger;
 spPrintPriceTag.Close;
 {case ACol of
  0:spPrintPriceTag.ParamByName('@orderBy').AsString:='t.TovarNo';
  1:spPrintPriceTag.ParamByName('@orderBy').AsString:='t.BarCode';
  2:spPrintPriceTag.ParamByName('@orderBy').AsString:='c.CompanyName,t.NameTovar';
  3:spPrintPriceTag.ParamByName('@orderBy').AsString:='t.NameTovar';
  8:spPrintPriceTag.ParamByName('@orderBy').AsString:='dp.DatePereoc desc, t.NameTovar';
 end;   }
 if Field.FieldName = 'TovarNo'     then spPrintPriceTag.ParamByName('@orderBy').AsString:='t.TovarNo';
 if Field.FieldName = 'BarCode'     then spPrintPriceTag.ParamByName('@orderBy').AsString:='t.BarCode';
 if Field.FieldName = 'CompanyName' then spPrintPriceTag.ParamByName('@orderBy').AsString:='c.CompanyName,t.NameTovar';
 if Field.FieldName = 'NameTovar'   then spPrintPriceTag.ParamByName('@orderBy').AsString:='t.NameTovar';
 if Field.FieldName = 'DatePereoc'  then spPrintPriceTag.ParamByName('@orderBy').AsString:='dp.DatePereoc desc, t.NameTovar';

 spPrintPriceTag.Open;
 spPrintPriceTag.Locate('TovarNo',TovarNo,[]);
end;

procedure TfmCennikOtdel.N20231Click(Sender: TObject);
var
 Rec:TBookmarkStr;
 j: integer;
begin
 spPrintPriceTag.DisableControls;
 Rec:=spPrintPriceTag.Bookmark;
 //
 if RxDBGrid1.SelectedRows.Count<> 0 then
  begin
   mdPrintPriceTag.Open;
   for j:=0 to RxDBGrid1.SelectedRows.Count-1 do
    begin
     mdPrintPriceTag.Insert;
     spPrintPriceTag.Bookmark:= RxDBGrid1.SelectedRows[j];

     mdPrintPriceTagTovarNo.AsInteger:=spPrintPriceTagTovarNo.AsInteger;
     mdPrintPriceTagBarCode.AsString:=spPrintPriceTagBarCode.asString;
     mdPrintPriceTagNameTovar.AsString:=spPrintPriceTagNameTovar.asString;
     mdPrintPriceTagCompanyName.AsString:=spPrintPriceTagCompanyName.AsString;
     mdPrintPriceTagPrice1.AsCurrency:=spPrintPriceTagPrice1.AsCurrency;
     mdPrintPriceTagPrice2.AsCurrency:=spPrintPriceTagPrice2.AsCurrency;
     mdPrintPriceTagPrice3.AsCurrency:=spPrintPriceTagPrice3.AsCurrency;
     mdPrintPriceTag.Post;
    end;

 //  mdOstatok.SortOnFields('CompanyName;NameTovar;PartyNo');
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'Cennik2023.fr3');
   frxReport1.ShowReport;

   mdPrintPriceTag.Close;

  end;
 spPrintPriceTag.Bookmark:=Rec;
 spPrintPriceTag.EnableControls;

end;

end.
