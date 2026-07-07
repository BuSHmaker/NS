unit Post0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, Grids, DBGrids, RXDBCtrl, DBTables,
  RxQuery, Menus;

type
  TfmPost1 = class(TForm)
    quPostKassa: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    dsPostKassa: TDataSource;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    UpdatePostKassa: TUpdateSQL;
    quWork: TQuery;
    quPostKassaPostNo: TSmallintField;
    quPostKassaNamePost: TStringField;
    quPostKassaOKPO: TStringField;
    quMainPost: TQuery;
    quMainPostOKPO: TStringField;
    quMainPostName: TStringField;
    quPostKassaMainPostName: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quPostKassaBeforePost(DataSet: TDataSet);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure quPostKassaBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure N1Click(Sender: TObject);
  private
    { Private declarations }
   SearchString:string;
  public
    { Public declarations }
  end;
type
 TRetPost=record
  PostNo   :integer;
  NamePost :string;
end;

var
  fmPost1: TfmPost1;
  function Post(Selected:boolean):TRetPost;
implementation

uses EditPost0 , data;

{$R *.DFM}
function Post(Selected:boolean):TRetPost;
begin
 Result.PostNo:=0;
 fmPost1:=TfmPost1.Create(Application);
 try
 fmPost1.bbOk.Default:=Selected;
 fmPost1.quPostKassa.Prepare;
 fmPost1.quPostKassa.Open;
 fmPost1.RxDBGrid1.Col:=2;
 if fmPost1.ShowModal=mrOk then
  begin
   Result.PostNo:=fmPost1.quPostKassaPostNo.AsInteger;
   Result.NamePost:=fmPost1.quPostKassaNamePost.AsString;
  end;
 finally
 fmPost1.quPostKassa.Close;
 fmPost1.Free;
 end;
end;

procedure TfmPost1.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditPost;
            end;
  VK_INSERT:begin
             Key:=0;
             quPostKassa.Insert;
             EditPost;
            end;
  VK_DELETE:begin
             Key:=0;
             if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES then
              quPostKassa.Delete;
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmPost1.quPostKassaBeforePost(DataSet: TDataSet);
begin
 if quPostKassa.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PostNo) PostNo from PostKassa');
   quWork.Open;
   quPostKassaPostNo.AsInteger:=quWork.FieldByName('PostNo').AsInteger+1;
   quWork.Close;
   UpdatePostKassa.Apply(ukInsert);
  end
 else
  UpdatePostKassa.Apply(ukModify);
end;

procedure TfmPost1.RxDBGrid1DblClick(Sender: TObject);
begin
 EditPost;
end;

procedure TfmPost1.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 PostNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 PostNo:=quPostKassaPostNo.AsInteger;
 quPostKassa.Close;
 case ACol of
  0:quPostKassa.MacroByName('_order').AsString:='PostNo';
  1:quPostKassa.MacroByName('_order').AsString:='NamePost';
  2:quPostKassa.MacroByName('_order').AsString:='OKPO';
 end;
 quPostKassa.Open;
 quPostKassa.Locate('PostNo',PostNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmPost1.quPostKassaBeforeDelete(DataSet: TDataSet);
begin
 UpdatePostKassa.Apply(ukDelete);
end;

procedure TfmPost1.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if (Key in ['A'..'Z','a'..'z','а'..'я','А'..'Я','0'..'9']) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   if not quPostKassa.Locate('NamePost',SearchString,[loCaseInsensitive, loPartialKey]) then
    SearchString:=Copy(SearchString,1,Length(SearchString)-1)
  end
 else
  SearchString:='';

end;

procedure TfmPost1.N1Click(Sender: TObject);
begin
  if RxDBGrid1.Columns[3].Visible then
      begin
        N1.Caption := 'Показать партнера из основного списка';
        RxDBGrid1.Columns[3].Visible := False;
        Width := 526;
      end
      else
      begin
       N1.Caption := 'Спрятать партнера из основного списка';
       RxDBGrid1.Columns[3].Visible := True;
       Width := 707;
      end;
end;

end.
