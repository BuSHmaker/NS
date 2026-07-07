unit Sotrud;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBCtrls, StdCtrls, Buttons, Grids, DBGrids, RXDBCtrl, ExtCtrls, DB,
  DBTables, RxQuery, Menus;

type
  TfmSotrud = class(TForm)
    paTop: TPanel;
    Panel3: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quSotrud: TRxQuery;
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    dsSotrud: TDataSource;
    UpdateSotrud: TUpdateSQL;
    quSotrudGroupNo: TSmallintField;
    quSotrudNotWork: TBooleanField;
    quGroupSotrud: TQuery;
    quGroupSotrudGroupSotrudNo: TSmallintField;
    quGroupSotrudGroupSotrudName: TStringField;
    quSotrudGroupSotrudName: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    quSotrudNotShowInReports: TBooleanField;
    quSotrudEmployeeNo: TSmallintField;
    quSotrudMdPassword: TStringField;
    quSotrudPhone: TStringField;
    procedure FormShow(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quSotrudBeforeDelete(DataSet: TDataSet);
    procedure quSotrudBeforePost(DataSet: TDataSet);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure quSotrudNewRecord(DataSet: TDataSet);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure N1Click(Sender: TObject);
    procedure quSotrudSotrudNameChange(Sender: TField);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }

    SotrudsName,GroupSotrud : string;
    ShowNotWork : Boolean;
    ListAgent: Tlist;
    procedure SetFilter(SetFilterNotWork : Boolean);
  end;
type
 TRetSotrud=record
  SotrudNo  :SmallInt;
  SotrudName:string;
end;

type PListAgent = ^ListAgentName ;
     ListAgentName= record
     Sotrudname: string;
     end;

var
  fmSotrud: TfmSotrud;
  function EditSotrud(Select:boolean):TRetSotrud;
implementation

uses data, SelectItem0, EditSotrud0, Otchets2;

{$R *.DFM}
function EditSotrud(Select:boolean):TRetSotrud;
var
 i: integer;
 NameAgent: PListAgent ;

begin
 Result.SotrudNo:=-1;
 Result.SotrudName:='';
 fmSotrud:=TfmSotrud.Create(Application);
 try
 fmSotrud.bbOk.Default:=Select;
 fmSotrud.GroupSotrud := GetGroupSotrudDefault;

 fmSotrud.SetFilter(True);
 fmSotrud.RxDBGrid1.Col:=2;

 if fmSotrud.ShowModal=mrOk then
  begin
   Result.SotrudNo:=fmSotrud.quSotrudSotrudNo.AsInteger;
   Result.SotrudName:=fmSotrud.quSotrudSotrudName.AsString;
  end;
  
  fmSotrud.ListAgent:=TList.Create;
 fmSotrud.ListAgent.Clear;
 For i:=0 to fmSotrud.RxDBGrid1.SelectedRows.Count-1 do
    begin
      If  fmSotrud.RxDBGrid1.SelectedRows.IndexOf(fmSotrud.RxDBGrid1.SelectedRows.Items[i]) >-1 Then
        begin
         New(NameAgent);
         fmSotrud.RxDBGrid1.DataSource.DataSet.Bookmark:=fmSotrud.RxDBGrid1.SelectedRows.Items[i];
         NameAgent.Sotrudname:=fmSotrud.RxDBGrid1.DataSource.DataSet.Fields[1].AsString;
         fmSotrud.ListAgent.Add(NameAgent);
        end;
    end;
 finally
 fmSotrud.quSotrud.Close;
 fmSotrud.quGroupSotrud.Close;
 fmSotrud.Free;
 end;
end;

procedure TfmSotrud.FormShow(Sender: TObject);
begin
 fmSotrud.ActiveControl:=RxDBGrid1;
end;

procedure TfmSotrud.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN: begin
              SearchString:='';
              Key:=0;
              if (Data.SotrudNoForOrder <> 0) then exit;
              EditSotrud0.EditSotrud;
             end;
  VK_INSERT: begin
              Key:=0;
              if (Data.SotrudNoForOrder <> 0) then exit;
              quSotrud.Append;
              EditSotrud0.EditSotrud;
             end;
{  VK_DELETE:begin
             if not(quSotrud.State in [dsInsert,dsEdit]) then
              begin
               Key:=0;
               if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
                quSotrud.Delete;
              end
            end;  }
  VK_UP,VK_DOWN:SearchString:='';
  VK_SPACE:begin
            Key:=0;
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected; 
           end;
 end;
end;

procedure TfmSotrud.quSotrudBeforeDelete(DataSet: TDataSet);
begin
 UpdateSotrud.Apply(ukDelete);
end;

procedure TfmSotrud.quSotrudBeforePost(DataSet: TDataSet);
begin
 if quSotrud.State=dsInsert then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select Max(SotrudNo) SotrudNo from Sotrud');
   dmDataModule.quWork.Open;
   quSotrudSotrudNo.AsInteger:=dmDataModule.quWork.FieldByName('SotrudNo').AsInteger+1;
   dmDataModule.quWork.Close;
   UpdateSotrud.Apply(ukInsert);
  end
 else
  UpdateSotrud.Apply(ukModify);

end;

procedure TfmSotrud.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 SotrudNo:integer;
begin
 SotrudNo:=quSotrudSotrudNo.AsInteger;
 quSotrud.Close;
 case ACol of
  0:quSotrud.MacroByName('_order').AsString:='Sotrud.GroupNo';
  1:quSotrud.MacroByName('_order').AsString:='SotrudName';
  2:quSotrud.MacroByName('_order').AsString:='SotrudNo';
 end;
 quSotrud.Prepare;
 quSotrud.Open;
 quSotrud.Locate('SotrudNo',SotrudNo,[]);
end;

procedure TfmSotrud.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in Data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   if not quSotrud.Locate('SotrudName',SearchString,[loCaseInsensitive, loPartialKey]) then
    SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else
  SearchString:='';
end;

procedure TfmSotrud.RxDBGrid1DblClick(Sender: TObject);
begin
 if (Data.SotrudNoForOrder <> 0) then exit;
 EditSotrud0.EditSotrud;
end;

procedure TfmSotrud.quSotrudNewRecord(DataSet: TDataSet);
begin
 quSotrudNotWork.AsBoolean:=False;
 quSotrudNotShowInReports.AsBoolean:=False;
end;

procedure TfmSotrud.SetFilter(SetFilterNotWork : Boolean);
var StrFilter : string;
begin
  ShowNotWork := not SetFilterNotWork;
  quSotrud.Close;
  if SetFilterNotWork then StrFilter := ' NotWork = 0 '
                      else StrFilter := ' 0 = 0 ';
  if fmSotrud.GroupSotrud <> '' then
  begin
   fmSotrud.quSotrud.MacroByName('_where').AsString := ' GroupNo IN ' + GroupSotrud +
    ' AND '+ StrFilter ;
  end
  else  fmSotrud.quSotrud.MacroByName('_where').AsString := StrFilter;
  quSotrud.Open;
end;

procedure TfmSotrud.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if quSotrudNotWork.AsBoolean then AFont.Color:= clRed;
end;

procedure TfmSotrud.N1Click(Sender: TObject);
begin
  if not ShowNotWork then N1.Caption := 'Скрытьть уволенных агентов'
                     else N1.Caption := 'Показать уволенных агентов';
  SetFilter(ShowNotWork);
end;

procedure TfmSotrud.quSotrudSotrudNameChange(Sender: TField);
begin
 if quSotrudSotrudName.IsNull or (quSotrudSotrudName.AsString = '') then quSotrud.RevertRecord; 
end;

end.
