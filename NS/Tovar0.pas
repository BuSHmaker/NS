unit Tovar0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, DBCtrls, StdCtrls, Buttons, DB,
  ActnList, Menus, DBTables;

type
  TTovar = class
            TovarNo : integer;
            TovarName : string;
            constructor Create(No:integer;Name:string);
           end;
  TfmTovar = class(TForm)
    paBottom: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    bbInsert: TBitBtn;
    ActionList1: TActionList;
    acAdd: TAction;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    acEdit: TAction;
    N3: TMenuItem;
    acSertificatCompany: TAction;
    N4: TMenuItem;
    N5: TMenuItem;
    acSertificatSelect: TAction;
    N6: TMenuItem;
    spCopyTovarToNSLtd: TStoredProc;
    acCopyTovarToNSLtd: TAction;
    N7: TMenuItem;
    acFilterOnlySale: TAction;
    N8: TMenuItem;
    acSetCodeUKT: TAction;
    N9: TMenuItem;
    acFilterOnlyNewTovar: TAction;
    N10: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acEditExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure acSertificatCompanyExecute(Sender: TObject);
    procedure acSertificatSelectExecute(Sender: TObject);
    procedure acCopyTovarToNSLtdExecute(Sender: TObject);
    procedure acFilterOnlySaleExecute(Sender: TObject);
    procedure acSetCodeUKTExecute(Sender: TObject);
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
  function Tovar(Select:boolean;ExceptedTovarList: string=''; TovarNo : integer=0):TRetTovar;
  function TovarMultiSelect(ExceptedTovarList: string=''):TList;

implementation

uses data, EditTovar0, IUtils, SelectCompany0, EditSertificat0, EditValue0;

{$R *.DFM}
function Tovar(Select:boolean;ExceptedTovarList: string=''; TovarNo : integer=0):TRetTovar;
begin
 Result.TovarNo:=0;
 fmTovar:=TfmTovar.Create(Application);
 try
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select * from dbo.sysobjects where id = object_id(N''[dbo].[CopyTovarToNSLtd]'') and OBJECTPROPERTY(id, N''IsProcedure'') = 1');
 dmDataModule.quWork.Open;
 fmTovar.acCopyTovarToNSLtd.Enabled:=not dmDataModule.quWork.IsEmpty;
 dmDataModule.quWork.Close;

 fmTovar.acDel.Enabled:=(Data.CodeAccess=1);
 dmDataModule.quGetUsers.Close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (not dmDataModule.quGetUsersEnableEditTovar.AsBoolean) then
  begin
   fmTovar.acAdd.Enabled:= false;
   fmTovar.acDel.Enabled:= false;
   fmTovar.acSertificatCompany.Enabled:= false;
   fmTovar.acSertificatSelect.Enabled:= false;
  end;

 fmTovar.bbOk.Default:=Select;
 fmTovar.Rashod:=Select;
 dmDataModule.quMonopolVidNo.Open;
 dmDataModule.quCompany.Open;
 dmDataModule.quVidTov.Open;
 dmDataModule.quTovar.Close;
 if ExceptedTovarList <> '' then
  begin
  if TovarNo = 0 then dmDataModule.quTovar.MacroByName('_Where').AsString := ' Tovar.TovarNo not in ('+ExceptedTovarList+')'
                 else dmDataModule.quTovar.MacroByName('_Where').AsString := ' Tovar.TovarNo not in ('+ExceptedTovarList+') or Tovar.TovarNo = '+IntToStr(TovarNo);
  end
  else dmDataModule.quTovar.MacroByName('_Where').AsString := ' 0=0';

 dmDataModule.quTovar.Open;
 if TovarNo <> 0 then dmDataModule.quTovar.Locate('TovarNo',TovarNo,[]);
 if fmTovar.ShowModal=mrOK then
  begin
   Result.TovarNo:=dmDataModule.quTovarTovarNo.AsInteger;
   Result.NameTovar:=dmDataModule.quTovarNameTovar.AsString;
  end;
 finally
 dmDataModule.quTovar.Close;;
 dmDataModule.quCompany.Close;
 dmDataModule.quMonopolVidNo.Close;
 dmDataModule.quVidTov.Close;
 dmDataModule.quMonVidTovTobaco.Close;
 fmTovar.Free;
 end;
end;

function TovarMultiSelect(ExceptedTovarList: string=''):TList;
var i :integer;
begin
 fmTovar:=TfmTovar.Create(Application);
 try
 Result := TList.Create;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select * from dbo.sysobjects where id = object_id(N''[dbo].[CopyTovarToNSLtd]'') and OBJECTPROPERTY(id, N''IsProcedure'') = 1');
 dmDataModule.quWork.Open;
 fmTovar.acCopyTovarToNSLtd.Enabled:=not dmDataModule.quWork.IsEmpty;
 dmDataModule.quWork.Close;

 fmTovar.acDel.Enabled:=(Data.CodeAccess=1);
 dmDataModule.quGetUsers.Close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (not dmDataModule.quGetUsersEnableEditTovar.AsBoolean) then
  begin
   fmTovar.acAdd.Enabled:= false;
   fmTovar.acDel.Enabled:= false;
   fmTovar.acSertificatCompany.Enabled:= false;
   fmTovar.acSertificatSelect.Enabled:= false;
  end;

 fmTovar.bbOk.Default:=True;
 fmTovar.Rashod:=True;
 dmDataModule.quMonopolVidNo.Open;
 dmDataModule.quCompany.Open;
 dmDataModule.quVidTov.Open;
 dmDataModule.quTovar.Close;
 if ExceptedTovarList <> '' then dmDataModule.quTovar.MacroByName('_Where').AsString := ' Tovar.TovarNo not in ('+ExceptedTovarList+')'
                            else dmDataModule.quTovar.MacroByName('_Where').AsString := ' 0=0';
 dmDataModule.quTovar.Open;
 if fmTovar.ShowModal=mrOK then
  begin
    for i:=0 to fmTovar.RxDBGrid1.SelectedRows.Count-1 do
      begin
        dmDataModule.quTovar.Bookmark:=fmTovar.RxDBGrid1.SelectedRows[i];
        Result.Add(TTovar.Create(dmDataModule.quTovarTovarNo.AsInteger,dmDataModule.quTovarNameTovar.AsString));
      end;
  end;
 finally
 dmDataModule.quGetUsers.Close;
 dmDataModule.quTovar.Close;;
 dmDataModule.quCompany.Close;
 dmDataModule.quMonopolVidNo.Close;
 dmDataModule.quVidTov.Close;
 dmDataModule.quMonVidTovTobaco.Close;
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
             dmDataModule.quTovar.Edit;
             EditTovar;
            end;
  VK_INSERT:begin
             Key:=0;
              dmDataModule.quTovar.Edit;
             acAdd.Execute;
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
 SelectRowInRxDBGridKeyDown(RxDBGrid1,Key, SearchString);
end;

procedure TfmTovar.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if (Key in data.SearchSet) then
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
 dmDataModule.quTovar.Close;
 case ACol of
  0:dmDataModule.quTovar.MacroByName('_order').AsString:='TovarNo';
  1:dmDataModule.quTovar.MacroByName('_order').AsString:='VidName,NameTovar';
  2:dmDataModule.quTovar.MacroByName('_order').AsString:='NameTovar';
  3:dmDataModule.quTovar.MacroByName('_order').AsString:='EdIzm,NameTovar';
  4:dmDataModule.quTovar.MacroByName('_order').AsString:='CompanyName,NameTovar';
  5:dmDataModule.quTovar.MacroByName('_order').AsString:='KolPerPak,NameTovar';
  6:dmDataModule.quTovar.MacroByName('_order').AsString:='KolPerPakLogistic,NameTovar';
  7:dmDataModule.quTovar.MacroByName('_order').AsString:='Liters,NameTovar';
  8:dmDataModule.quTovar.MacroByName('_order').AsString:='BarCode,NameTovar';
  9:dmDataModule.quTovar.MacroByName('_order').AsString:='Sertificat';
  10:dmDataModule.quTovar.MacroByName('_order').AsString:='Tovar.CodeUKT, NameTovar';
 end;
 dmDataModule.quTovar.Prepare;
 dmDataModule.quTovar.Open;
 dmDataModule.quTovar.Locate('TovarNo',TovarNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmTovar.RxDBGrid1DblClick(Sender: TObject);
begin
 dmDataModule.quTovar.Edit;
 EditTovar;

end;

procedure TfmTovar.acAddExecute(Sender: TObject);
begin
 dmDataModule.quTovar.Append;
 EditTovar;
end;

procedure TfmTovar.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 //acDel.Enabled:=(Data.CodeAccess=1);
end;

procedure TfmTovar.acEditExecute(Sender: TObject);
begin
 EditTovar;
end;

procedure TfmTovar.acDelExecute(Sender: TObject);
begin
 if (Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
  dmDataModule.quTovar.Delete;
end;

procedure TfmTovar.acSertificatCompanyExecute(Sender: TObject);
var CompanyNo,TovarNo:integer;
    RSertificat:TRSertificat;
begin
  CompanyNo := SelectOneCompany;
  if CompanyNo <> -1 then
    begin
      RSertificat.Name := dmDataModule.quTovarSertificat.AsString;
      RSertificat.dDate := dmDataModule.quTovarDateSertificat.AsDateTime;
      EditSertificat(RSertificat);
      if RSertificat.Name <> '' then
         begin
           Screen.Cursor:=crHourGlass;
           TovarNo:=dmDataModule.quTovarTovarNo.AsInteger;
           dmDataModule.quWork.SQL.Clear;
           dmDataModule.quWork.SQL.Add(' update tovar set Sertificat =:Sertificat, DateSertificat =:DateSertificat  ');
           dmDataModule.quWork.SQL.Add(' from tovar where Tovar.CompanyNo = :CompanyNo ');
           dmDataModule.quWork.Prepare;
           dmDataModule.quWork.ParamByName('CompanyNo').AsInteger :=CompanyNo;
           dmDataModule.quWork.ParamByName('Sertificat').asString :=RSertificat.Name;
           dmDataModule.quWork.ParamByName('DateSertificat').AsDate := RSertificat.dDate;
           dmDataModule.quWork.ExecSQL;
           dmDataModule.quTovar.Close;
           dmDataModule.quTovar.Open;
           dmDataModule.quTovar.Locate('TovarNo',TovarNo,[]);
           Screen.Cursor:=crDefault;
         end;
    end;
end;

procedure TfmTovar.acSertificatSelectExecute(Sender: TObject);
var i,TovarNo : integer;
    RSertificat:TRSertificat;
begin
   if RxDBGrid1.SelectedRows.Count>0 then
    begin
      RSertificat.Name := dmDataModule.quTovarSertificat.AsString;
      RSertificat.dDate := dmDataModule.quTovarDateSertificat.AsDateTime;
      EditSertificat(RSertificat);
       if RSertificat.Name <> '' then
        begin
         Screen.Cursor:=crHourGlass;
         TovarNo:=dmDataModule.quTovarTovarNo.AsInteger;
          for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
          begin
           dmDataModule.quTovar.Bookmark:=RxDBGrid1.SelectedRows[i];
           dmDataModule.quWork.SQL.Clear;
           dmDataModule.quWork.SQL.Add('update tovar set Sertificat =:Sertificat, DateSertificat =:DateSertificat  ');
           dmDataModule.quWork.SQL.Add('from tovar where Tovar.TovarNo = :TovarNo ');
           dmDataModule.quWork.Prepare;
           dmDataModule.quWork.ParamByName('TovarNo').AsInteger :=dmDataModule.quTovarTovarNo.AsInteger;
           dmDataModule.quWork.ParamByName('Sertificat').asString :=RSertificat.Name;
           dmDataModule.quWork.ParamByName('DateSertificat').AsDate := RSertificat.dDate;
           dmDataModule.quWork.ExecSQL;
          end;
         dmDataModule.quTovar.Close;
         dmDataModule.quTovar.Open;
         dmDataModule.quTovar.Locate('TovarNo',TovarNo,[]);
         Screen.Cursor:=crDefault;
       end;
    end else Application.MessageBox('Выделите товар','Внимание',MB_OK);
end;

procedure TfmTovar.acCopyTovarToNSLtdExecute(Sender: TObject);
begin
 spCopyTovarToNSLtd.ParamByName('@TovarNo').AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
 try
 spCopyTovarToNSLtd.ExecProc;
 ShowMessage('Скопировано!')
 except
  on E: Exception do ShowMessage('Ошибка при копировании! '+E.Message);
 end;
end;

{ TTovar }

constructor TTovar.Create(No: integer; Name: string);
begin
  TovarNo := No;
  TovarName := Name;
end;

procedure TfmTovar.acFilterOnlySaleExecute(Sender: TObject);
begin
with dmDataModule do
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
end;

procedure TfmTovar.acSetCodeUKTExecute(Sender: TObject);
var
 CodeUKT: string;
 i,TovarNo : integer;
begin
 if RxDBGrid1.SelectedRows.Count>0 then
  begin
   CodeUKT:= EditValue;
//   if CodeUKT <> '' then
//    begin
     Screen.Cursor:=crHourGlass;
     TovarNo:=dmDataModule.quTovarTovarNo.AsInteger;
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       dmDataModule.quTovar.Bookmark:=RxDBGrid1.SelectedRows[i];
       dmDataModule.quWork.SQL.Clear;
       dmDataModule.quWork.SQL.Add('update Tovar set CodeUKT =:CodeUKT');
       dmDataModule.quWork.SQL.Add('from Tovar where Tovar.TovarNo = :TovarNo ');
       dmDataModule.quWork.Prepare;
       dmDataModule.quWork.ParamByName('TovarNo').AsInteger :=dmDataModule.quTovarTovarNo.AsInteger;
       dmDataModule.quWork.ParamByName('CodeUKT').asString :=CodeUKT;
       dmDataModule.quWork.ExecSQL;
      end;
     dmDataModule.quTovar.Close;
     dmDataModule.quTovar.Open;
     dmDataModule.quTovar.Locate('TovarNo',TovarNo,[]);
     Screen.Cursor:=crDefault;
//    end;
  end
    else Application.MessageBox('Выделите товар','Внимание',MB_OK);

end;

procedure TfmTovar.FormDestroy(Sender: TObject);
begin
 dmDataModule.quTovar.Filtered := False;
end;

procedure TfmTovar.acFilterOnlyNewTovarExecute(Sender: TObject);
begin
with dmDataModule do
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

end;

end.
