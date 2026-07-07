unit SelectCompany0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons,
  RxQuery, DBGridEh;

type
  TRCompany = class
              CompanyNo   : integer;
              CompanyName : string;
              constructor Create(sNo: integer;sName : string);
            end;

  TfmSelectCompany = class(TForm)
    Panel1: TPanel;
    DBGridEh1: TDBGridEh;
    dsCompany: TDataSource;
    bbCancel: TBitBtn;
    bbOk: TBitBtn;
    BitBtn1: TBitBtn;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName: TStringField;
    quCompanyIsBrand: TBooleanField;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmSelectCompany: TfmSelectCompany;
  function SelectCompany:string;
  function SelectCompany1(s:string):string;
  function SelectOneCompany:integer;
  function SelectCompanyList:TList;
implementation

uses data0;

{$R *.DFM}
{¬ыбираютс€ компании, кодов которых нет среди кодов в передаваемой строке S}
function SelectCompany1(s:string):string;
var
 i:integer;
begin
 Result:='';
 fmSelectCompany:=TfmSelectCompany.Create(Application);
 try
 fmSelectCompany.quCompany.Close;
 if s <> '' then fmSelectCompany.quCompany.MacroByName('_where').AsString:='CompanyNo not in '+s;
 fmSelectCompany.quCompany.Open;
 fmSelectCompany.DBGridEh1.Col:=2;
 fmSelectCompany.Panel1.Height := 80;
 if fmSelectCompany.ShowModal=mrOk then
  begin
   if fmSelectCompany.DBGridEh1.SelectedRows.Count>0 then
    begin
     Result:='(';
     for i:=0 to fmSelectCompany.DBGridEh1.SelectedRows.Count-1 do
      begin
       fmSelectCompany.quCompany.Bookmark:=fmSelectCompany.DBGridEh1.SelectedRows[i];
       Result:=Result+fmSelectCompany.quCompanyCompanyNo.AsString+',';
      end;
     Result:=Copy(Result,1,Length(Result)-1);
     Result:=Result+')';
    end;
  end;
 finally
 fmSelectCompany.quCompany.Close;
 fmSelectCompany.quCompany.MacroByName('_where').AsString:='0=0';
 fmSelectCompany.Free;
 end;
end;

function SelectCompany:string;
var
 i:integer;
begin
 Result:='';
 fmSelectCompany:=TfmSelectCompany.Create(Application);
 try
 fmSelectCompany.quCompany.MacroByName('_where').AsString:='0=0';
 fmSelectCompany.quCompany.Open;
 fmSelectCompany.DBGridEh1.Col:=2;
 if fmSelectCompany.ShowModal=mrOk then
  begin
   if fmSelectCompany.DBGridEh1.SelectedRows.Count>0 then
    begin
     if fmSelectCompany.DBGridEh1.SelectedRows.Count=fmSelectCompany.DBGridEh1.DataSource.DataSet.RecordCount then
      begin
       Result:='(select CompanyNo from Company)';
      end
     else
      begin
       Result:='(';
       for i:=0 to fmSelectCompany.DBGridEh1.SelectedRows.Count-1 do
        begin
         fmSelectCompany.quCompany.Bookmark:=fmSelectCompany.DBGridEh1.SelectedRows[i];
         Result:=Result+fmSelectCompany.quCompanyCompanyNo.AsString+',';
        end;
       Result:=Copy(Result,1,Length(Result)-1);
       Result:=Result+')';
      end;
    end;
  end;
 finally
 fmSelectCompany.quCompany.Close;
 fmSelectCompany.Free;
 end;
end;

function SelectCompanyList:TList;
var
 i:integer;
begin
 Result := TList.Create;
 fmSelectCompany:=TfmSelectCompany.Create(Application);
 try
 fmSelectCompany.quCompany.MacroByName('_where').AsString:='0=0';
 fmSelectCompany.quCompany.Open;
 fmSelectCompany.DBGridEh1.Col:=2;
 if fmSelectCompany.ShowModal = mrOK then
  begin
   if fmSelectCompany.DBGridEh1.SelectedRows.Count > 0 then
     begin
      for i := 0 to fmSelectCompany.DBGridEh1.SelectedRows.Count-1 do
        begin
         fmSelectCompany.quCompany.Bookmark := fmSelectCompany.DBGridEh1.SelectedRows[i];
         Result.Add(TRCompany.Create(fmSelectCompany.quCompanyCompanyNo.asInteger, fmSelectCompany.quCompanyCompanyName.AsString ));
       end;
     end;
  end;
 finally
 fmSelectCompany.quCompany.Close;
 fmSelectCompany.Free;
 end;
end;

function SelectOneCompany:integer;
begin
 Result:=-1;
 fmSelectCompany:=TfmSelectCompany.Create(Application);
 try
 fmSelectCompany.quCompany.MacroByName('_where').AsString:='0=0';
 fmSelectCompany.quCompany.Open;
 fmSelectCompany.DBGridEh1.Col:=2;
 if fmSelectCompany.ShowModal=mrOk then
     Result:=fmSelectCompany.quCompanyCompanyNo.asInteger;
 finally
 fmSelectCompany.quCompany.Close;
 fmSelectCompany.Free;
 end;
end;

procedure TfmSelectCompany.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 Rec:string;
begin
 case Key of
  VK_SPACE:begin
            DBGridEh1.SelectedRows.CurrentRowSelected:=not DBGridEh1.SelectedRows.CurrentRowSelected;
            SearchString:='';
           end;
  VK_UP,VK_DOWN:SearchString:='';
  VK_ADD:begin
          Rec:=quCompany.Bookmark;
          quCompany.DisableControls;
          quCompany.First;
          while not quCompany.Eof do
           begin
            DBGridEh1.SelectedRows.CurrentRowSelected:=True;
            quCompany.Next;
           end;
          quCompany.Bookmark:=Rec;
          quCompany.EnableControls;
         end;
  VK_SUBTRACT:begin
               Rec:=quCompany.Bookmark;
               quCompany.DisableControls;
               quCompany.First;
               while not quCompany.Eof do
                begin
                 DBGridEh1.SelectedRows.CurrentRowSelected:=False;
                 quCompany.Next;
                end;
               quCompany.Bookmark:=Rec;
               quCompany.EnableControls;
              end;
 VK_MULTIPLY:begin
               Rec:=quCompany.Bookmark;
               quCompany.DisableControls;
               quCompany.First;
               while not quCompany.Eof do
                begin
                 DBGridEh1.SelectedRows.CurrentRowSelected:=not DBGridEh1.SelectedRows.CurrentRowSelected;
                 quCompany.Next;
                end;
               quCompany.Bookmark:=Rec;
               quCompany.EnableControls;
             end;


 end;
end;

procedure TfmSelectCompany.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in data0.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   if not quCompany.Locate('CompanyName',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';

end;

procedure TfmSelectCompany.BitBtn1Click(Sender: TObject);
var
 Rec:TBookmarkStr;
begin
 Rec:=quCompany.Bookmark;
 quCompany.DisableControls;
 quCompany.First;
 while not quCompany.Eof do
  begin
   DBGridEh1.SelectedRows.CurrentRowSelected:=quCompanyIsBrand.AsBoolean;
   quCompany.Next;
  end;
 quCompany.Bookmark:=Rec;
 quCompany.EnableControls;

end;

procedure TfmSelectCompany.BitBtn2Click(Sender: TObject);
var
 Rec:TBookmarkStr;
begin
 Rec:=quCompany.Bookmark;
 quCompany.DisableControls;
 quCompany.First;
 while not quCompany.Eof do
  begin
   DBGridEh1.SelectedRows.CurrentRowSelected:=True;
   quCompany.Next;
  end;
 quCompany.Bookmark:=Rec;
 quCompany.EnableControls;
end;

procedure TfmSelectCompany.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
var
 CompanyNo:SmallInt;
begin
 CompanyNo:=quCompanyCompanyNo.AsInteger;
 quCompany.Close;
 case ACol of
  0:quCompany.MacroByName('_order').AsString:='CompanyNo';
  1:quCompany.MacroByName('_order').AsString:='CompanyName';
  2:quCompany.MacroByName('_order').AsString:='IsBrand desc,CompanyName';
 end;
 quCompany.Open;
 quCompany.Locate('CompanyNo',CompanyNo,[]);
end;

procedure TfmSelectCompany.BitBtn3Click(Sender: TObject);
var
 Rec:TBookmarkStr;
begin
 Rec:=quCompany.Bookmark;
 quCompany.DisableControls;
 quCompany.First;
 while not quCompany.Eof do
  begin
   DBGridEh1.SelectedRows.CurrentRowSelected:=not quCompanyIsBrand.AsBoolean;
   quCompany.Next;
  end;
 quCompany.Bookmark:=Rec;
 quCompany.EnableControls;
end;

constructor TRCompany.Create(sNo: integer; sName: string);
begin
 CompanyNo   := sNo;
 CompanyName := sName;
end;

end.
