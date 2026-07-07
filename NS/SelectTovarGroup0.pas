unit SelectTovarGroup0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, Grids, DBGridEh, StdCtrls, Buttons,
  ExtCtrls;

type
  TfmSelectTovarGroup = class(TForm)
    Panel1: TPanel;
    bbCancel: TBitBtn;
    bbOk: TBitBtn;
    BitBtn2: TBitBtn;
    dsTovarGroup: TDataSource;
    quTovarGroup: TRxQuery;
    quTovarGroupTovarGroupNo: TAutoIncField;
    quTovarGroupTovarGroupName: TStringField;
    RxDBGrid1: TDBGridEh;
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
  private
    { Private declarations }
   SearchString:string;
  public
    { Public declarations }
  end;

var
  fmSelectTovarGroup: TfmSelectTovarGroup;
  function SelectTovarGroup:string;

implementation

{$R *.dfm}
function SelectTovarGroup:string;
var
 i:integer;
begin
 Result:='';
 fmSelectTovarGroup:=TfmSelectTovarGroup.Create(Application);
 try
 fmSelectTovarGroup.quTovarGroup.MacroByName('_where').AsString:='0=0';
 fmSelectTovarGroup.quTovarGroup.Open;
 fmSelectTovarGroup.RxDBGrid1.Col:=1;
 if fmSelectTovarGroup.ShowModal=mrOk then
  begin
   if fmSelectTovarGroup.RxDBGrid1.SelectedRows.Count>0 then
    begin
     if fmSelectTovarGroup.RxDBGrid1.SelectedRows.Count=fmSelectTovarGroup.RxDBGrid1.DataSource.DataSet.RecordCount then
      begin
       Result:='(select TovarGroupNo from TovarGroup)';
      end
     else
      begin
       Result:='(';
       for i:=0 to fmSelectTovarGroup.RxDBGrid1.SelectedRows.Count-1 do
        begin
         fmSelectTovarGroup.quTovarGroup.Bookmark:=fmSelectTovarGroup.RxDBGrid1.SelectedRows[i];
         Result:=Result+fmSelectTovarGroup.quTovarGroupTovarGroupNo.AsString+',';
        end;
       Result:=Copy(Result,1,Length(Result)-1);
       Result:=Result+')';
      end;
    end;
  end;
 finally
 fmSelectTovarGroup.quTovarGroup.Close;
 fmSelectTovarGroup.Free;
 end;
end;

procedure TfmSelectTovarGroup.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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
          Rec:=quTovarGroup.Bookmark;
          quTovarGroup.DisableControls;
          quTovarGroup.First;
          while not quTovarGroup.Eof do
           begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=True;
            quTovarGroup.Next;
           end;
          quTovarGroup.Bookmark:=Rec;
          quTovarGroup.EnableControls;
         end;
  VK_SUBTRACT:begin
               Rec:=quTovarGroup.Bookmark;
               quTovarGroup.DisableControls;
               quTovarGroup.First;
               while not quTovarGroup.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=False;
                 quTovarGroup.Next;
                end;
               quTovarGroup.Bookmark:=Rec;
               quTovarGroup.EnableControls;
              end;
 VK_MULTIPLY:begin
               Rec:=quTovarGroup.Bookmark;
               quTovarGroup.DisableControls;
               quTovarGroup.First;
               while not quTovarGroup.Eof do
                begin
                 RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
                 quTovarGroup.Next;
                end;
               quTovarGroup.Bookmark:=Rec;
               quTovarGroup.EnableControls;
             end;
 end;
end;

procedure TfmSelectTovarGroup.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
var
 TovarGroupNo:SmallInt;
begin
 TovarGroupNo:=quTovarGroupTovarGroupNo.AsInteger;
 quTovarGroup.Close;
 case ACol of
  0:quTovarGroup.MacroByName('_order').AsString:='TovarGroupNo';
  1:quTovarGroup.MacroByName('_order').AsString:='TovarGroupName';
 end;
 quTovarGroup.Open;
 quTovarGroup.Locate('TovarGroupNo',TovarGroupNo,[]);

end;

end.
