unit StoreChekList0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, StdCtrls, Buttons, ExtCtrls, ComCtrls, DB,
  DBTables, RxQuery,data,IUtils, Menus, ActnList;

type
  TfmStoreCheckList = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    bbExit: TBitBtn;
    bbPrint: TBitBtn;
    DBGridEh1: TDBGridEh;
    quStoreCheck: TRxQuery;
    ActionList1: TActionList;
    acAdd: TAction;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    quWork: TQuery;
    UpScheduleOfVisits: TUpdateSQL;
    UpStoreCheck: TUpdateSQL;
    quStoreCheckNaklNo: TIntegerField;
    quStoreCheckPostNo: TSmallintField;
    quStoreCheckDateStore: TDateTimeField;
    quStoreCheckNamePost: TStringField;
    quStoreCheckUserNo: TSmallintField;
    quStoreCheckUserName: TStringField;
    quStoreCheckDateInsert: TDateTimeField;
    quStoreCheckAddressNo: TSmallintField;
    quStoreCheckAddress: TStringField;
    quStoreCheckSpravka: TStringField;
    dsStoreCheck: TDataSource;
    quSotrud: TQuery;
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    quStoreCheckSotrudNo: TIntegerField;
    quStoreCheckSotrudName: TStringField;
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure acAddExecute(Sender: TObject);
    procedure quStoreCheckBeforePost(DataSet: TDataSet);
    procedure quStoreCheckNewRecord(DataSet: TDataSet);
    procedure quStoreCheckBeforeDelete(DataSet: TDataSet);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure quStoreCheckAfterEdit(DataSet: TDataSet);
  private
    RetSelN:TRetSelNakl;
    SearchString, SQLString:string;
    { Private declarations }
  public
    DateStore_Old:TDateTime;
    { Public declarations }
  end;

var
  fmStoreCheckList: TfmStoreCheckList;
  procedure StoreCheckList(RetSelNakl:TRetSelNakl);

implementation
uses EnterStoreCheck,DateUtils;
{$R *.dfm}

procedure StoreCheckList(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 Screen.Cursor:=crHourGlass;
 fmStoreCheckList:=TfmStoreCheckList.Create(Application);
 fmStoreCheckList.RetSelN := RetSelNakl;

 try
 if (RetSelNakl.DateBegin=0) and
    (RetSelNakl.PostNo=0) then
  begin
   RetSelNakl.DateBegin:=EncodeDate(2002,01,01);
   RetSelNakl.DateEnd:=Date()+10;
  end;

 TmpSql:='0=0 ';
 if RetSelNakl.PostNo>0 then
  TmpSql:=TmpSql+' and (SC.PostNo='+IntToStr(RetSelNakl.PostNo)+')';

 if (RetSelNakl.DateBegin>0) then
  begin
   if Length(TmpSql)>0 then
    TmpSql:=TmpSql+' and ';
   TmpSql:=TmpSql+' (DateStore>=:DateBegin) and (DateStore<=:DateEnd) ';
  end;

 //
 fmStoreCheckList.quSotrud.Open;
 if Length(TmpSql)>0 then
  fmStoreCheckList.quStoreCheck.MacroByName('_where').AsString:=TmpSQL;
 fmStoreCheckList.quStoreCheck.MacroByName('_OrderBy').AsString:= ' NaklNo';
 fmStoreCheckList.quStoreCheck.Prepare;
 if (RetSelNakl.DateBegin>0) then
  begin
   fmStoreCheckList.quStoreCheck.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
   fmStoreCheckList.quStoreCheck.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
  end;
 fmStoreCheckList.quStoreCheck.Open;
 fmStoreCheckList.quStoreCheck.Last;
 Screen.Cursor:=crDefault;
 fmStoreCheckList.SQLString :=fmStoreCheckList.quStoreCheck.MacroByName('_where').AsString;
// fmStoreCheckList.ReCountList;
 fmStoreCheckList.ShowModal
 finally
 Screen.Cursor:=crDefault;
 fmStoreCheckList.quSotrud.Close;
 fmStoreCheckList.quStoreCheck.Close;
 fmStoreCheckList.Free;
 end;


end;
procedure TfmStoreCheckList.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quStoreCheck, DBGridEh1, ACol, 'NaklNo', quStoreCheckNaklNo.AsInteger);
end;

procedure TfmStoreCheckList.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditStoreCheck;
            end;
 end;

end;

procedure TfmStoreCheckList.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);

end;

procedure TfmStoreCheckList.acAddExecute(Sender: TObject);
begin
 quStoreCheck.Append;
 EditStoreCheck;
 SetSortingInDBGridEh(quStoreCheck, DBGridEh1, -1, 'NaklNo', quStoreCheckNaklNo.AsInteger);

end;

procedure TfmStoreCheckList.quStoreCheckBeforePost(DataSet: TDataSet);
begin
 if quStoreCheck.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(NaklNo) NaklNo from StoreCheckM ');
   quWork.Open;
   quStoreCheckNaklNo.AsInteger:=quWork.FieldByName('NaklNo').AsInteger+1;
   quWork.Close;
   UpStoreCheck.Apply(ukInsert);
  end
 else
  begin
   UpStoreCheck.Apply(ukModify);
  end;

end;

procedure TfmStoreCheckList.quStoreCheckNewRecord(DataSet: TDataSet);
begin
 quStoreCheckDateStore.AsDateTime:=Date();
 quStoreCheckUserNo.AsInteger:=data.UserNo;
end;

procedure TfmStoreCheckList.quStoreCheckBeforeDelete(DataSet: TDataSet);
begin
  UpStoreCheck.Apply(ukDelete);
end;

procedure TfmStoreCheckList.DBGridEh1DblClick(Sender: TObject);
begin
 EditStoreCheck;
end;

procedure TfmStoreCheckList.acDelExecute(Sender: TObject);
begin
 if (DaysBetween(fmStoreCheckList.quStoreCheckDateStore.AsDateTime, Date()) >= 7) then
  begin
   Application.MessageBox('День закрыт. ','Удаление',MB_OK);
   exit;
  end;
 if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('delete from StoreCheckD where NaklNo=:NaklNo');
   quWork.ParamByName('NaklNo').AsInteger:=quStoreCheckNaklNo.AsInteger;
   quWork.ExecSQL;
   quStoreCheck.Delete;
  end; 
end;

procedure TfmStoreCheckList.quStoreCheckAfterEdit(DataSet: TDataSet);
begin
 DateStore_Old:=quStoreCheckDateStore.AsDateTime;
end;

end.
