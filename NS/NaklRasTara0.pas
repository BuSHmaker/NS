unit NaklRasTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, data, RxQuery, Grids, DBGrids, RXDBCtrl, ExtCtrls, SelNakl0,
  StdCtrls, Buttons;

type
  TfmNaklRasTara = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    quNaklRasTara: TRxQuery;
    dsNaklRasTara: TDataSource;
    bbExit: TBitBtn;
    UpdateSQL1: TUpdateSQL;
    quNaklRasTaraNaklNo: TIntegerField;
    quNaklRasTaraNom: TStringField;
    quNaklRasTaraPostNo: TSmallintField;
    quNaklRasTaraName: TStringField;
    quNaklRasTaraUserNo: TSmallintField;
    quNaklRasTaraUserName: TStringField;
    quNaklRasTaraTipTara: TSmallintField;
    bbOtchet: TBitBtn;
    quNaklRasTaraSumma: TBCDField;
    quUsers: TQuery;
    quUsersUserNo: TSmallintField;
    quUsersUserName: TStringField;
    quNaklRasTaraDateNakl: TDateTimeField;
    quNaklRasTaraOtdelNo: TSmallintField;
    quNaklRasTaraLocked: TBooleanField;
    quWork: TQuery;
    quNaklRasTaraUserNoLocked: TSmallintField;
    quNaklRasTaraAddressNo: TSmallintField;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure quNaklRasTaraBeforePost(DataSet: TDataSet);
    procedure quNaklRasTaraBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure quNaklRasTaraNewRecord(DataSet: TDataSet);
    procedure bbOtchetClick(Sender: TObject);
    procedure quNaklRasTaraLockedChange(Sender: TField);
  private
    { Private declarations }
    SearchString:string;
    DateBegin,DateEnd:TDate;
  public
    { Public declarations }
  end;

var
  fmNaklRasTara: TfmNaklRasTara;
  procedure NaklRasTara(RetSelNakl:TRetSelNakl);

implementation

uses  SelectItem0, EditNaklRasTara0, qrNaklRasTara0, PasswArhiv ;

{$R *.DFM}
procedure NaklRasTara(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 Screen.Cursor:=crHourGlass;
 fmNaklRasTara:=TfmNaklRasTara.Create(Application);
 try
 fmNaklRasTara.quUsers.Open;
 fmNaklRasTara.DateBegin:=RetSelNakl.DateBegin;
 fmNaklRasTara.DateEnd:=RetSelNakl.DateEnd;
 if RetSelNakl.PostNo>0 then
  TmpSql:='(NaklRasTara.PostNo='+IntToStr(RetSelNakl.PostNo)+')';
 if (RetSelNakl.DateBegin>0) then
  begin
   if Length(TmpSql)>0 then
    TmpSql:=TmpSql+' and ';
   TmpSql:=TmpSql+'(DateNakl>=:DateBegin) and (DateNakl<=:DateEnd) ';
  end;

 //
 if Length(TmpSql)>0 then
  begin
   fmNaklRasTara.quNaklRasTara.MacroByName('_where').AsString:=TmpSQL;
   fmNaklRasTara.quNaklRasTara.Prepare;
   if (RetSelNakl.DateBegin>0) then
    begin
     fmNaklRasTara.quNaklRasTara.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     fmNaklRasTara.quNaklRasTara.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end;
  end;
 fmNaklRasTara.quNaklRasTara.Open;
 fmNaklRasTara.quNaklRasTara.Last;
 Screen.Cursor:=crDefault;
 fmNaklRasTara.ShowModal
 finally
 Screen.Cursor:=crDefault;
 fmNaklRasTara.quNaklRasTara.Close;
 fmNaklRasTara.quUsers.Close;
 fmNaklRasTara.Free;
 end;
end;

procedure TfmNaklRasTara.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 NaklNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quNaklRasTaraNaklNo.AsInteger;
 quNaklRasTara.Close;
 case ACol of
  0:quNaklRasTara.MacroByName('_order').AsString:='NaklNo';
  1:quNaklRasTara.MacroByName('_order').AsString:='Nom,DateNakl';
  2:quNaklRasTara.MacroByName('_order').AsString:='DateNakl,Name';
  3:quNaklRasTara.MacroByName('_order').AsString:='Summa,DateNakl';
 end;
 quNaklRasTara.Prepare;
 quNaklRasTara.Open;
 quNaklRasTara.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmNaklRasTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditNaklRasTara;
            end;
  VK_INSERT:begin
             Key:=0;
             fmNaklRasTara.quNaklRasTara.Insert;
             EditNaklRasTara;
            end;
  VK_DELETE:begin
             Key:=0;
             if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
              begin
               try
               quNaklRasTara.Delete;
               except
               end;
              end;
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmNaklRasTara.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=quNaklRasTara.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmNaklRasTara.quNaklRasTaraBeforePost(DataSet: TDataSet);
begin
 if quNaklRasTara.State = dsInsert then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select Max(NaklNo) NaklNo from NaklRasTara');
   dmDataModule.quWork.Open;
   quNaklRasTaraNaklNo.AsInteger:=dmDataModule.quWork.FieldByName('NaklNo').AsInteger+1;
   dmDataModule.quWork.Open;
   UpdateSQL1.Apply(ukInsert);
  end
 else
  UpdateSQL1.Apply(ukModify);
end;

procedure TfmNaklRasTara.quNaklRasTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
end;

procedure TfmNaklRasTara.RxDBGrid1DblClick(Sender: TObject);
begin
 EditNaklRasTara;
end;

procedure TfmNaklRasTara.quNaklRasTaraNewRecord(DataSet: TDataSet);
begin
 quNaklRasTaraSumma.AsFloat:=0;
 quNaklRasTaraUserNo.AsInteger:=data.UserNo;
 quNaklRasTaraTipTara.AsInteger:=1;
 quNaklRasTaraDateNakl.AsDateTime:=Date();
 quNaklRasTaraOtdelNo.AsInteger:=1;
 quNaklRasTaraLocked.AsBoolean:=False;
end;

procedure TfmNaklRasTara.bbOtchetClick(Sender: TObject);
begin
 qrNaklRasTara:=TqrNaklRasTara.Create(Application);
 try
 qrNaklRasTara.QRLabel7.Caption:='Расход по таре за ';
 if fmNaklRasTara.DateBegin=fmNaklRasTara.DateEnd then
  qrNaklRasTara.QRLabel7.Caption:=qrNaklRasTara.QRLabel7.Caption+DateToStr(fmNaklRasTara.DateBegin)
 else
  qrNaklRasTara.QRLabel7.Caption:=qrNaklRasTara.QRLabel7.Caption+DateToStr(fmNaklRasTara.DateBegin)+' - '+DateToStr(fmNaklRasTara.DateEnd);
 qrNaklRasTara.Preview;
 finally
 qrNaklRasTara.Free;
 end;
end;

procedure TfmNaklRasTara.quNaklRasTaraLockedChange(Sender: TField);
begin
 if quNaklRasTara.State = dsInsert then Exit;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (not dmDataModule.quGetUsersEnableUnlock.AsBoolean) and
    (not quNaklRasTaraLocked.AsBoolean) then
  begin
   quNaklRasTara.RevertRecord;
   exit;
  end;

 quWork.SQL.Clear;
 quWork.SQL.Add('select Password2,ColorLocked from Users where UserNo=:UserNo');
 quWork.ParamByName('UserNo').AsInteger:=data.UserNo;
 quWork.Open;
 if not (
    (quWork.FieldByName('Password2').AsString<>'' ) and
    (GetPasswordArhiv=quWork.FieldByName('Password2').AsString)
    ) then
  begin
   quNaklRasTara.RevertRecord;
   quWork.Close;
   exit;
  end;

 quNaklRasTaraUserNoLocked.AsInteger:=data.UserNo;
 quWork.Close;

end;

end.
