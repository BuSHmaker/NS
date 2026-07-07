unit SelectCompanyGroups0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons;

type
  TfmSelectGroupCompany = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    quCompanyGroup: TQuery;
    dsCompanyGroup: TDataSource;
    bbCancel: TBitBtn;
    bbOk: TBitBtn;
    quCompanyGroupCompanyGroupNo: TSmallintField;
    quCompanyGroupCompanyGroupName: TStringField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmSelectGroupCompany: TfmSelectGroupCompany;
  function SelectCompanyGroups:string;

implementation

uses data;

{$R *.DFM}
function SelectCompanyGroups:string;
var
 i:integer;
begin
 Result:='';
 fmSelectGroupCompany:=TfmSelectGroupCompany.Create(Application);
 try
 fmSelectGroupCompany.quCompanyGroup.Open;
 fmSelectGroupCompany.RxDBGrid1.Col:=2;
 if fmSelectGroupCompany.ShowModal=mrOk then
  begin
   if fmSelectGroupCompany.RxDBGrid1.SelectedRows.Count>0 then
    begin
     Result:='(';
     for i:=0 to fmSelectGroupCompany.RxDBGrid1.SelectedRows.Count-1 do
      begin
       fmSelectGroupCompany.quCompanyGroup.Bookmark:=fmSelectGroupCompany.RxDBGrid1.SelectedRows[i];
       Result:=Result+fmSelectGroupCompany.quCompanyGroupCompanyGroupNo.AsString+',';
      end;
     Result:=Copy(Result,1,Length(Result)-1);
     Result:=Result+')';
    end;
  end;
 finally
 fmSelectGroupCompany.quCompanyGroup.Close;
 fmSelectGroupCompany.Free;
 end;
end;

procedure TfmSelectGroupCompany.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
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
          Rec:=quCompanyGroup.Bookmark;
          quCompanyGroup.DisableControls;
          quCompanyGroup.First;
          while not quCompanyGroup.Eof do
           begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
            quCompanyGroup.Next;
           end;
          quCompanyGroup.Bookmark:=Rec;
          quCompanyGroup.EnableControls;
         end;
  VK_SUBTRACT:begin
               Rec:=quCompanyGroup.Bookmark;
               quCompanyGroup.DisableControls;
               quCompanyGroup.First;
               while not quCompanyGroup.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=False;
                 quCompanyGroup.Next;
                end;
               quCompanyGroup.Bookmark:=Rec;
               quCompanyGroup.EnableControls;
              end;
 VK_MULTIPLY:begin
               Rec:=quCompanyGroup.Bookmark;
               quCompanyGroup.DisableControls;
               quCompanyGroup.First;
               while not quCompanyGroup.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
                 quCompanyGroup.Next;
                end;
               quCompanyGroup.Bookmark:=Rec;
               quCompanyGroup.EnableControls;
             end;


 end;
end;

procedure TfmSelectGroupCompany.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   if not quCompanyGroup.Locate('CompanyGroupName',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';

end;

end.
