unit PostForRashod0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, Grids, DBGrids, RXDBCtrl, DBTables,
  RxQuery, ComCtrls, ToolWin, ActnList;

type
  TfmPostForRashod = class(TForm)
    quPost: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    dsPost: TDataSource;
    quWork: TQuery;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acExtSearch: TAction;
    ToolButton5: TToolButton;
    Label1: TLabel;
    edName: TEdit;
    Label2: TLabel;
    edAddress: TEdit;
    ToolButton2: TToolButton;
    CoolBar2: TCoolBar;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    acOk: TAction;
    ToolButton3: TToolButton;
    acCancel: TAction;
    ToolButton4: TToolButton;
    quPostPostNo: TSmallintField;
    quPostName: TStringField;
    quPostNameLong: TStringField;
    quPostAddressNo: TSmallintField;
    quPostAddress: TStringField;
    quPostCategorNo: TSmallintField;
    quPostOKPO: TStringField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure quPostBeforeClose(DataSet: TDataSet);
    procedure quPostAfterOpen(DataSet: TDataSet);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure acExtSearchExecute(Sender: TObject);
    procedure edNameChange(Sender: TObject);
    procedure acOkExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure edNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    SearchString:string;
    SotrudNo:integer;
  public
    { Public declarations }
  end;

type TRetPostForRashod=record
  PostNo    : integer;
  NamePost  : string;
  NameLong  : string;
  AddressNo : SmallInt;
  SotrudNo  : SmallInt;
  CategorNo : SmallInt;
  Address   : string;
  OKPO      : string;
end;

var
  fmPostForRashod: TfmPostForRashod;
  function PostForRashod(SotrudNo1:integer):TRetPostForRashod;
  function PostForRashodOnPostNo(PostNo:integer):TRetPostForRashod;
implementation

uses data, Post;

{$R *.DFM}

function PostForRashod(SotrudNo1: integer):TRetPostForRashod;
begin
 Result.PostNo:=0;
 fmPostForRashod:=TfmPostForRashod.Create(Application);
 fmPostForRashod.SotrudNo:=SotrudNo1;
 try
 with fmPostForRashod do
  begin
   fmPostForRashod.acExtSearch.Checked:=True;
   fmPostForRashod.acExtSearch.Execute;

   fmPostForRashod.quPost.ParamByName('SotrudNo').AsInteger := fmPostForRashod.SotrudNo;
   fmPostForRashod.quPost.MacroByName('_where').AsString:='0=0';
   fmPostForRashod.quPost.Open;
   fmPostForRashod.RxDBGrid1.Col:=2;
   if fmPostForRashod.ShowModal=mrOk then
    begin
     Result.PostNo:=fmPostForRashod.quPostPostNo.AsInteger;
     Result.NamePost:=fmPostForRashod.quPostName.AsString;
     Result.NameLong:=fmPostForRashod.quPostNameLong.AsString;
     Result.AddressNo:=fmPostForRashod.quPostAddressNo.AsInteger;
     Result.CategorNo:=fmPostForRashod.quPostCategorNo.AsInteger;
     Result.Address:=fmPostForRashod.quPostAddress.AsString;
     Result.OKPO:=fmPostForRashod.quPostOKPO.AsString;

     quWork.SQL.Clear;
     quWork.SQL.Add('SELECT TOP 1 SotrudNo from AddressPostToSotrud WHERE PostNo=:PostNo and AddressNo=:AddressNo');
     quWork.ParamByName('PostNo').AsInteger:=fmPostForRashod.quPostPostNo.AsInteger;
     quWork.ParamByName('AddressNo').AsInteger:=fmPostForRashod.quPostAddressNo.AsInteger;
     quWork.Open;
     Result.SotrudNo:=quWork.FieldByName('SotrudNo').AsInteger;
     quWork.Close;
    end;
  end;
 finally
 fmPostForRashod.quPost.Close;
 fmPostForRashod.Free;
 end;
end;
function PostForRashodOnPostNo(PostNo:integer):TRetPostForRashod;
begin
 Result.PostNo:=0;
 fmPostForRashod:=TfmPostForRashod.Create(Application);
 try
 with fmPostForRashod do
  begin
   fmPostForRashod.quPost.ParamByName('SotrudNo').AsInteger := 0;
   fmPostForRashod.quPost.Open;
   if fmPostForRashod.quPost.Locate('PostNo',PostNo, []) then
  // fmPostForRashod.RxDBGrid1.Col:=2;
  // if fmPostForRashod.ShowModal=mrOk then
    begin
     Result.PostNo:=fmPostForRashod.quPostPostNo.AsInteger;
     Result.NamePost:=fmPostForRashod.quPostName.AsString;
     Result.NameLong:=fmPostForRashod.quPostNameLong.AsString;
     Result.AddressNo:=fmPostForRashod.quPostAddressNo.AsInteger;
     Result.CategorNo:=fmPostForRashod.quPostCategorNo.AsInteger;
     Result.Address:=fmPostForRashod.quPostAddress.AsString;
     quWork.SQL.Clear;
     quWork.SQL.Add('SELECT TOP 1 SotrudNo from AddressPostToSotrud WHERE PostNo=:PostNo and AddressNo=:AddressNo');
     quWork.ParamByName('PostNo').AsInteger:=fmPostForRashod.quPostPostNo.AsInteger;
     quWork.ParamByName('AddressNo').AsInteger:=fmPostForRashod.quPostAddressNo.AsInteger;
     quWork.Open;
     Result.SotrudNo:=quWork.FieldByName('SotrudNo').AsInteger;
     quWork.Close;
   end;
  end;
 finally
 fmPostForRashod.quPost.Close;
 fmPostForRashod.Free;
 end;
end;

procedure TfmPostForRashod.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             SearchString:='';
             Key:=0;
            end;
  VK_DOWN,VK_UP, VK_BACK :SearchString:='';
 end;
end;

procedure TfmPostForRashod.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean;  
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,AnsiUpperCase(SearchString),[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;

end;

procedure TfmPostForRashod.quPostBeforeClose(DataSet: TDataSet);
begin
 dmDataModule.PrevPostNo:=quPostPostNo.AsInteger;
end;

procedure TfmPostForRashod.quPostAfterOpen(DataSet: TDataSet);
begin
 quPost.Locate('PostNo',dmDataModule.PrevPostNo,[]);
end;

procedure TfmPostForRashod.RxDBGrid1DblClick(Sender: TObject);
begin
 EditPostEx(quPostPostNo.AsInteger);
end;

procedure TfmPostForRashod.acExtSearchExecute(Sender: TObject);
begin
 acExtSearch.Checked:=not acExtSearch.Checked;
 CoolBar1.Visible:=acExtSearch.Checked;
 if acExtSearch.Checked then
  edName.SetFocus
 else
  begin
   quPost.Close;
   quPost.ParamByName('SotrudNo').AsInteger := fmPostForRashod.SotrudNo;
   quPost.MacroByName('_where').AsString:='0=0';
   quPost.Open;
  end;
end;

procedure TfmPostForRashod.edNameChange(Sender: TObject);
var
 WhereStr:string;
begin
 WhereStr:='0=0';
 if edName.Text<>'' then
  WhereStr:='Name like ''%'+edName.Text+'%''';

 if edAddress.Text<>'' then
  begin
   if WhereStr<>'' then WhereStr:=WhereStr+' and ';
   WhereStr:=WhereStr+'AddressPost.Address like ''%'+edAddress.Text+'%''';
  end;

 quPost.Close;
 quPost.ParamByName('SotrudNo').AsInteger := fmPostForRashod.SotrudNo;
 quPost.MacroByName('_where').AsString:=WhereStr;
 quPost.Open;
end;

procedure TfmPostForRashod.acOkExecute(Sender: TObject);
begin
 fmPostForRashod.Close;
 fmPostForRashod.ModalResult:=mrOk;
end;

procedure TfmPostForRashod.acCancelExecute(Sender: TObject);
begin
 fmPostForRashod.Close;
 fmPostForRashod.ModalResult:=mrCancel;
end;

procedure TfmPostForRashod.edNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_DOWN then
  RxDBGrid1.SetFocus;
end;

end.
