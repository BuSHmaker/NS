unit SelectTovar0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ActnList, ComCtrls, Grids, DBGridEh, DBTables, Menus,
  ToolWin, StdCtrls, CheckLst, Mask, ToolEdit, IUtils;

type
  TRTovar = class
              BarCode   : string;
              NameTovar : string;
              CompanyName : string;
              KolPerPak : double;
              EdIzm     : string;
              constructor Create(sBarCode, sNameTovar, sEdIzm, sCompanyName : string;iKolPerPak : double);
            end;
  TfmSelectTovar = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    dsSelectTovar: TDataSource;
    spSelectTovar: TStoredProc;
    DBGridEh1: TDBGridEh;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    acExit: TAction;
    acSelect: TAction;
    acRefresh: TAction;
    spSelectTovarPointName: TStringField;
    spSelectTovarPointNo: TSmallintField;
    spSelectTovarBarCode: TStringField;
    spSelectTovarVidName: TStringField;
    spSelectTovarNameTovar: TStringField;
    spSelectTovarEdIzm: TStringField;
    spSelectTovarCompanyName: TStringField;
    spSelectTovarKolPerPak: TSmallintField;
    spSelectTovarLiters: TBCDField;
    spSelectTovarSertificat: TStringField;
    ToolButton3: TToolButton;
    cbePoints: TComboEdit;
    ToolButton4: TToolButton;
    clbPoints: TCheckListBox;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    spSelectTovarNotBuy: TBooleanField;
    acFilterAll: TAction;
    acFilterBuyOnly: TAction;
    acFilterNotBuyOnly: TAction;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    c1: TMenuItem;
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure acExitExecute(Sender: TObject);
    procedure acSelectExecute(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure acFilterAllExecute(Sender: TObject);
    procedure SetEnabledFilter(SetValue:Boolean);
    procedure acFilterBuyOnlyExecute(Sender: TObject);
    procedure acFilterNotBuyOnlyExecute(Sender: TObject);
  private
    SearchString, pWhere : String;
    clTocbePoints : TCheckListToComboEdit;
    procedure SortOnColumn(ColumnNo: integer);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectTovar: TfmSelectTovar;
function SelectTovar(sWhere:string) : TList;

implementation

uses Data0;

{$R *.dfm}

function SelectTovar(sWhere:string) : TList;
var i : integer;
begin
fmSelectTovar := TfmSelectTovar.Create(Application);
//fmSelectTovar.DBGridEh1.SelectedIndex:=3;
 try
  with fmSelectTovar do
  begin

   if sWhere = '' then pWhere := '0=0'
                  else pWhere := sWhere;
   Result := TList.Create;
    clTocbePoints := TCheckListToComboEdit.Create(cbePoints, clbPoints,
                     fmSelectTovar, 150, dmDataModule.quPoints,'PointNo','PointName');
    acRefresh.Execute;
    if ShowModal = mrOK then
      begin
       if DBGridEh1.SelectedRows.Count > 0 then
         begin
          for i := 0  to DBGridEh1.SelectedRows.Count-1 do
             begin
               spSelectTovar.Bookmark := DBGridEh1.SelectedRows[i];
               Result.Add(TRTovar.Create(spSelectTovarBarCode.AsString,spSelectTovarNameTovar.AsString, spSelectTovarEdIzm.AsString, spSelectTovarCompanyName.AsString, spSelectTovarKolPerPak.AsCurrency ));
             end;
         end
         else Result.Add(TRTovar.Create(spSelectTovarBarCode.AsString,spSelectTovarNameTovar.AsString, spSelectTovarEdIzm.AsString, spSelectTovarCompanyName.AsString, spSelectTovarKolPerPak.AsCurrency));
      end;
  end;
 finally
   fmSelectTovar.spSelectTovar.Close;
   fmSelectTovar.Free;
 end;
end;
procedure TfmSelectTovar.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
var Found : Boolean;
begin
 if (Key in ['+','*','-']) then Key:=Chr(0);
 if (Key in SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
    Found:=DBGridEh1.DataSource.DataSet.Locate(DBGridEh1.Columns[DBGridEh1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
    Found:=False;
    SearchString:='';
   end;
   if DBGridEh1.Columns[DBGridEh1.Col-1].Field.DataType=ftString then
   if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else SearchString:='';
end;

procedure TfmSelectTovar.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 Rec:string;

begin
 case Key of
  VK_SPACE:begin
            DBGridEh1.SelectedRows.CurrentRowSelected:=not DBGridEh1.SelectedRows.CurrentRowSelected;
            SearchString:='';
           end;
  VK_ADD:begin
          with DBGridEh1.DataSource.DataSet do
            begin
              Rec:=Bookmark;
              DisableControls;
              First;
              while not Eof do
               begin
                DBGridEh1.SelectedRows.CurrentRowSelected:=True;
                Next;
               end;
              Bookmark:=Rec;
              EnableControls;
             end;
           end;
  VK_SUBTRACT:begin
              with DBGridEh1.DataSource.DataSet do
               begin
                 Rec:=Bookmark;
                 DisableControls;
                 First;
                 while not Eof do
                  begin
                   DBGridEh1.SelectedRows.CurrentRowSelected:=False;
                   Next;
                  end;
                 Bookmark:=Rec;
                 EnableControls;
                end;
              end;
 VK_MULTIPLY:begin
              with DBGridEh1.DataSource.DataSet do
               begin
                 Rec:=Bookmark;
                 DisableControls;
                 First;
                 while not Eof do
                  begin
                   DBGridEh1.SelectedRows.CurrentRowSelected:=not DBGridEh1.SelectedRows.CurrentRowSelected;
                   Next;
                  end;
                 Bookmark:=Rec;
                 EnableControls;
              end;
             end;
  VK_DOWN,VK_UP : SearchString := '';
 end;
end;

procedure TfmSelectTovar.SortOnColumn(ColumnNo: integer);
var BarCode : string;
begin
BarCode := spSelectTovarBarCode.AsString;
if ColumnNo <> -1 then
 begin
  if spSelectTovar.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin <> '' then
   begin
      Screen.Cursor:=crHourGlass;
       spSelectTovar.Close;
        spSelectTovar.ParamByName('@Points').AsString := clTocbePoints.Value;
        spSelectTovar.ParamByName('@Order').AsString := spSelectTovar.FieldByName(DBGridEh1.Columns[ColumnNo].FieldName).Origin;
       spSelectTovar.Open;
      spSelectTovar.Locate('BarCode', BarCode, []);
     Screen.Cursor:=crDefault;
   end;
 end
 else
 begin
    spSelectTovar.Close;
    spSelectTovar.Open;
    spSelectTovar.Locate('BarCode', BarCode, []);
 end;
end;


procedure TfmSelectTovar.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
   SortOnColumn(ACol);
end;

procedure TfmSelectTovar.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmSelectTovar.acSelectExecute(Sender: TObject);
begin
 ModalResult := mrOk;
end;

procedure TfmSelectTovar.acRefreshExecute(Sender: TObject);
var BarCode : string;
begin
 Screen.Cursor:=crHourGlass;
   BarCode := spSelectTovarBarCode.AsString;
   spSelectTovar.Close;
    spSelectTovar.ParamByName('@Points').AsString := clTocbePoints.Value;
    spSelectTovar.ParamByName('@Where').AsString := pWhere;
   spSelectTovar.Open;
   spSelectTovar.Locate('BarCode', BarCode, []);
   acFilterAll.Execute;
 Screen.Cursor:=crDefault;
end;

{ TRTovar }

constructor TRTovar.Create(sBarCode, sNameTovar, sEdIzm,  sCompanyName: string; iKolPerPak : double);
begin
 BarCode   := sBarCode;
 NameTovar := sNameTovar;
 KolPerPak := iKolPerPak;
 EdIzm     := sEdIzm;
 CompanyName := sCompanyName;
end;

procedure TfmSelectTovar.acFilterAllExecute(Sender: TObject);
begin
 spSelectTovar.Filtered := False;
 spSelectTovar.Filter := '';
 SetEnabledFilter(True);
end;

procedure TfmSelectTovar.SetEnabledFilter(SetValue:Boolean);
begin
 acFilterAll.Enabled := not SetValue;
 acFilterBuyOnly.Enabled := SetValue;
 acFilterNotBuyOnly.Enabled := SetValue;
end;

procedure TfmSelectTovar.acFilterBuyOnlyExecute(Sender: TObject);
begin
  spSelectTovar.Filtered := False;
  spSelectTovar.Filter := 'NotBuy = 0';
  spSelectTovar.Filtered := True;
  SetEnabledFilter(False);
end;

procedure TfmSelectTovar.acFilterNotBuyOnlyExecute(Sender: TObject);
begin
  spSelectTovar.Filtered := False;
  spSelectTovar.Filter := 'NotBuy = 0';
  spSelectTovar.Filtered := True;
  SetEnabledFilter(False);
end;

end.
