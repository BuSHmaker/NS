unit SelectCompany0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons,
  RxQuery, DBGridEh, ComCtrls;

type
  TRCompany = class
              CompanyNo   : integer;
              CompanyName : string;
              constructor Create(sNo: integer;sName : string);
            end;

  TfmSelectCompany = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TDBGridEh;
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
    Filter: TEdit;
    StatusBar1: TStatusBar;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure BitBtn3Click(Sender: TObject);
    procedure FilterChange(Sender: TObject);
    procedure RxDBGrid1CellClick(Column: TColumnEh);
    procedure RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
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

{$IFDEF BOSS}     // для программы Босс используем модуль Data0, для программы NS модуль Data
  uses data0;
{$ELSE}
  uses data;
{$ENDIF}


{$R *.DFM}
{Выбираются компании, кодов которых нет среди кодов в передаваемой строке S}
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
 fmSelectCompany.StatusBar1.Panels[4].Text:=IntToStr(fmSelectCompany.RxDBGrid1.DataSource.DataSet.RecordCount);
 fmSelectCompany.RxDBGrid1.Col:=2;
 fmSelectCompany.Panel1.Height := 80;
 if fmSelectCompany.ShowModal=mrOk then
  begin
   if fmSelectCompany.RxDBGrid1.SelectedRows.Count>0 then
    begin
     Result:='(';
     for i:=0 to fmSelectCompany.RxDBGrid1.SelectedRows.Count-1 do
      begin
       fmSelectCompany.quCompany.Bookmark:=fmSelectCompany.RxDBGrid1.SelectedRows[i];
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
 CompanyIDlist:string;
 i:integer;
 cnt:integer;
begin
 Result:='';
 fmSelectCompany:=TfmSelectCompany.Create(Application);
 try
 fmSelectCompany.quCompany.MacroByName('_where').AsString:='0=0';
 fmSelectCompany.quCompany.Open;
 fmSelectCompany.StatusBar1.Panels[4].Text:=IntToStr(fmSelectCompany.RxDBGrid1.DataSource.DataSet.RecordCount);
 fmSelectCompany.RxDBGrid1.Col:=2;
 cnt:=fmSelectCompany.RxDBGrid1.DataSource.DataSet.RecordCount;
 if fmSelectCompany.ShowModal=mrOk then
  begin
   if fmSelectCompany.RxDBGrid1.SelectedRows.Count>0 then
    begin
     if fmSelectCompany.RxDBGrid1.SelectedRows.Count=cnt then
      begin
       Result:='(select CompanyNo from Company)';
      end
     else
      begin
       CompanyIDlist:='(';
       for i:=0 to fmSelectCompany.RxDBGrid1.SelectedRows.Count-1 do
        begin
         fmSelectCompany.quCompany.Bookmark:=fmSelectCompany.RxDBGrid1.SelectedRows[i];
         CompanyIDlist:=CompanyIDlist+fmSelectCompany.quCompanyCompanyNo.AsString+',';
        end;
       CompanyIDlist:=Copy(CompanyIDlist,1,Length(CompanyIDlist)-1);
       Result:=CompanyIDlist+')';
       // ShowMessage(' '+inttostr(Length(CompanyIDlist))+' CompanyIDlist \t\n '+Result);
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
 fmSelectCompany.StatusBar1.Panels[4].Text:=IntToStr(fmSelectCompany.RxDBGrid1.DataSource.DataSet.RecordCount);
 fmSelectCompany.RxDBGrid1.Col:=2;
 if fmSelectCompany.ShowModal = mrOK then
  begin
   if fmSelectCompany.RxDBGrid1.SelectedRows.Count > 0 then
     begin
      for i := 0 to fmSelectCompany.RxDBGrid1.SelectedRows.Count-1 do
        begin
         fmSelectCompany.quCompany.Bookmark := fmSelectCompany.RxDBGrid1.SelectedRows[i];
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
 fmSelectCompany.StatusBar1.Panels[4].Text:=IntToStr(fmSelectCompany.RxDBGrid1.DataSource.DataSet.RecordCount);
 fmSelectCompany.RxDBGrid1.Col:=2;
 if fmSelectCompany.ShowModal=mrOk then
     Result:=fmSelectCompany.quCompanyCompanyNo.asInteger;
 finally
 fmSelectCompany.quCompany.Close;
 fmSelectCompany.Free;
 end;
end;

procedure TfmSelectCompany.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 Rec:string;
begin
 case Key of
  VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
            SearchString:='';
           end;
  VK_UP,VK_DOWN:SearchString:='';
  VK_ADD:begin
          Rec:=quCompany.Bookmark;
          quCompany.DisableControls;
          quCompany.First;
          while not quCompany.Eof do
           begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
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
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=False;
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
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
                 quCompany.Next;
                end;
               quCompany.Bookmark:=Rec;
               quCompany.EnableControls;
             end;


 end;
fmSelectCompany.StatusBar1.Panels[1].Text := IntToStr(fmSelectCompany.RxDBGrid1.SelectedRows.Count);
end;

procedure TfmSelectCompany.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
{$IFDEF BOSS}
 if Key in data0.SearchSet then
{$ELSE}
 if Key in data.SearchSet then
{$ENDIF}

// if Key in data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   fmSelectCompany.StatusBar1.Panels[1].Text:=IntToStr(fmSelectCompany.RxDBGrid1.SelectedRows.Count);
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
   RxDBGrid1.SelectedRows.CurrentRowSelected:=quCompanyIsBrand.AsBoolean;
   quCompany.Next;
  end;
 quCompany.Bookmark:=Rec;
 fmSelectCompany.StatusBar1.Panels[1].Text := IntToStr(fmSelectCompany.RxDBGrid1.SelectedRows.Count);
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
   RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
   quCompany.Next;
  end;
 quCompany.Bookmark:=Rec;
 fmSelectCompany.StatusBar1.Panels[1].Text := IntToStr(fmSelectCompany.RxDBGrid1.SelectedRows.Count);
 quCompany.EnableControls;
end;

procedure TfmSelectCompany.RxDBGrid1TitleBtnClick(Sender: TObject;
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
   RxDBGrid1.SelectedRows.CurrentRowSelected:=not quCompanyIsBrand.AsBoolean;
   quCompany.Next;
  end;
 quCompany.Bookmark:=Rec;
 fmSelectCompany.StatusBar1.Panels[1].Text := IntToStr(fmSelectCompany.RxDBGrid1.SelectedRows.Count);
 quCompany.EnableControls;
end;

constructor TRCompany.Create(sNo: integer; sName: string);
begin
 CompanyNo   := sNo;
 CompanyName := sName;
end;

procedure TfmSelectCompany.FilterChange(Sender: TObject);
begin
 if Filter.Text <> '' then
 begin
  quCompany.Close;
  quCompany.MacroByName('_where').AsString:='CompanyName like '''+Filter.Text+'%''';
  quCompany.Open;
  RxDBGrid1.Selection.SelectAll;
  StatusBar1.Panels[4].Text := IntToStr(RxDBGrid1.DataSource.DataSet.RecordCount);
  fmSelectCompany.StatusBar1.Panels[1].Text:=IntToStr(fmSelectCompany.RxDBGrid1.SelectedRows.Count);
 end
 else
 fmSelectCompany.quCompany.MacroByName('_where').AsString:='0=0';
end;

procedure TfmSelectCompany.RxDBGrid1CellClick(Column: TColumnEh);
begin
  if GetKeyState(VK_CONTROL) < 0 then
  begin
  //if RxDBGrid1.SelectedRows.CurrentRowSelected then RxDBGrid1.SelectedRows.CurrentRowSelected:=False;
    RxDBGrid1.SelectedRows.CurrentRowSelected := True;
    fmSelectCompany.StatusBar1.Panels[1].Text:=IntToStr(fmSelectCompany.RxDBGrid1.SelectedRows.Count);
  end
  else
  begin
    RxDBGrid1.SelectedRows.CurrentRowSelected := True;
    RxDBGrid1.SelectedRows.Clear;
    fmSelectCompany.StatusBar1.Panels[1].Text:=IntToStr(fmSelectCompany.RxDBGrid1.SelectedRows.Count);
  end;
end;

procedure TfmSelectCompany.RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  fmSelectCompany.StatusBar1.Panels[1].Text:=IntToStr(fmSelectCompany.RxDBGrid1.SelectedRows.Count);
end;

end.
