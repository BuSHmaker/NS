unit Tovar0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, DBCtrls, StdCtrls, Buttons, DB,
  ActnList, Menus, DBTables, RxQuery;

type

  TfmTovar = class(TForm)
    paBottom: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    bbInsert: TBitBtn;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    acFilterOnlySale: TAction;
    N8: TMenuItem;
    acFilterOnlyNewTovar: TAction;
    N10: TMenuItem;
    quTovar: TRxQuery;
    dsTovar: TDataSource;
    quTovarTovarNo: TSmallintField;
    quTovarNameTovar: TStringField;
    quTovarVidNo: TSmallintField;
    quTovarEdIzm: TStringField;
    quTovarMonVidNo: TSmallintField;
    quTovarLiters: TBCDField;
    quTovarNameCash: TStringField;
    quTovarKolPerPak: TBCDField;
    quTovarCompanyNo: TSmallintField;
    quTovarVidName: TStringField;
    quTovarCompanyName: TStringField;
    quTovarTip: TSmallintField;
    quTovarMonVidNoTobaco: TSmallintField;
    quTovarKolPerPakCigaret: TSmallintField;
    quTovarWeight: TBCDField;
    quTovarSpirt: TBooleanField;
    quTovarIsTobaco: TBooleanField;
    quTovarNotBuy: TBooleanField;
    quTovarPrice0: TBCDField;
    quTovarPrice1: TBCDField;
    quTovarPrice3: TBCDField;
    quTovarTipNDS: TSmallintField;
    quTovarTimeLife: TBCDField;
    quTovarBarCode: TStringField;
    quTovarMulyazh: TBooleanField;
    quTovarSertificat: TStringField;
    quTovarDateSertificat: TDateTimeField;
    quTovarKolPakOnTray: TSmallintField;
    quTovarMakeWeight: TBCDField;
    quTovarTovarGroupName: TStringField;
    quTovarTovarGroupNo: TIntegerField;
    quTovarVolume: TFloatField;
    quTovarNameTovarFull: TStringField;
    quTovarCodeUKT: TStringField;
    quTovarOldPoz: TBooleanField;
    quTovarUnitNo: TSmallintField;
    quTovarUnitName: TStringField;
    procedure FormShow(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure acFilterOnlySaleExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure acFilterOnlyNewTovarExecute(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
    Rashod:boolean;
  public
    { Public declarations }
  end;

type
  TRetTovar=record
   TovarNo:integer;
   NameTovar:string;
end;

var
  fmTovar: TfmTovar;
function SelectTovar(ExceptedTovarList: string=''):string;
implementation

uses data0, IUtils;

{$R *.DFM}

function SelectTovar(ExceptedTovarList: string=''):string;
var i :integer;
begin
 fmTovar:=TfmTovar.Create(Application);
 try
 Result := '';
 with fmTovar do
 begin
 bbOk.Default:=True;
 Rashod:=True;
 quTovar.Close;
 if ExceptedTovarList <> '' then quTovar.MacroByName('_Where').AsString := ' Tovar.TovarNo not in ('+ExceptedTovarList+')'
                            else quTovar.MacroByName('_Where').AsString := ' 0=0';
 quTovar.Open;
 if ShowModal=mrOK then
  begin
     if RxDBGrid1.SelectedRows.Count > 1  then
      begin
       for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
         begin
          quTovar.Bookmark:=RxDBGrid1.SelectedRows[i];
          Result := Result + quTovarTovarNo.AsString + ',';
         end;
         Result := '('+Result;
         Result[length(Result)] := ')';
      end
      else Result := '('+quTovarTovarNo.AsString+')';
  end;
  end;
 finally
 fmTovar.quTovar.Close;;
 fmTovar.Free;
 end;
end;

procedure TfmTovar.FormShow(Sender: TObject);
begin
 RxDBGrid1.Col:=3;
end;

procedure TfmTovar.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             ModalResult := mrOk;
            end;

  VK_DOWN,VK_UP:SearchString:='';
 end;
 SelectRowInRxDBGridKeyDown(RxDBGrid1,Key, SearchString);
end;

procedure TfmTovar.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if (Key in data0.SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loPartialKey,loCaseInsensitive]);
   except
   Found:=False;
   end;
   if (not Found) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString) then
    begin
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';
end;
procedure TfmTovar.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 TovarNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 TovarNo:=dmDataModule.quTovarTovarNo.AsInteger;
 quTovar.Close;
 case ACol of
  0:quTovar.MacroByName('_order').AsString:='TovarNo';
  1:quTovar.MacroByName('_order').AsString:='VidName,NameTovar';
  2:quTovar.MacroByName('_order').AsString:='NameTovar';
  3:quTovar.MacroByName('_order').AsString:='EdIzm,NameTovar';
  4:quTovar.MacroByName('_order').AsString:='CompanyName,NameTovar';
  5:quTovar.MacroByName('_order').AsString:='KolPerPak,NameTovar';
  6:quTovar.MacroByName('_order').AsString:='Liters,NameTovar';
  7:quTovar.MacroByName('_order').AsString:='BarCode,NameTovar';
  8:quTovar.MacroByName('_order').AsString:='Sertificat';
  9:quTovar.MacroByName('_order').AsString:='Tovar.CodeUKT, NameTovar';
 end;
 quTovar.Prepare;
 quTovar.Open;
 quTovar.Locate('TovarNo',TovarNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmTovar.acFilterOnlySaleExecute(Sender: TObject);
begin

  if not quTovar.Filtered then
   begin
    acFilterOnlySale.Caption := 'Все товары';
    quTovar.Filter := 'NotBuy=0';
    quTovar.Filtered := True;
    acFilterOnlyNewTovar.Enabled:= false;
   end
   else
   begin
    acFilterOnlySale.Caption := 'Товары без пометки "Временно не продается"';
    quTovar.Filtered := False;
    acFilterOnlyNewTovar.Enabled:= true;
   end;

end;

procedure TfmTovar.FormDestroy(Sender: TObject);
begin
 quTovar.Filtered := False;
end;

procedure TfmTovar.acFilterOnlyNewTovarExecute(Sender: TObject);
begin

  if not quTovar.Filtered then
   begin
    acFilterOnlySale.Caption := 'Все товары';
    quTovar.Filter := 'OldPoz=0';
    quTovar.Filtered := True;
    acFilterOnlySale.Enabled:= false;
   end
   else
   begin
    acFilterOnlySale.Caption := 'Товары без пометки "Временно не продается"';
    quTovar.Filtered := False;
    acFilterOnlySale.Enabled:= true;
   end;


end;

end.
