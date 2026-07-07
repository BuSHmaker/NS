unit NalogNakl0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, Grids, DBGrids, RXDBCtrl, DBTables, DB,
  RxQuery, Menus, ActnList, data, DateUtils;

type
  TfmNalogNakl = class(TForm)
    RxDBGrid1: TRxDBGrid;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acPrint: TAction;
    acExit: TAction;
    acAdd: TAction;
    acDel: TAction;
    ToolButton2: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    quNalogNaklM: TRxQuery;
    dsNalogNaklM: TDataSource;
    UpdateNalogNaklM: TUpdateSQL;
    quNalogNaklMReestrNo: TIntegerField;
    quNalogNaklMNalogNom: TStringField;
    quNalogNaklMDateReestr: TDateTimeField;
    quNalogNaklMPostNo: TSmallintField;
    quNalogNaklMName: TStringField;
    quNalogNaklMTipDocNo: TSmallintField;
    quNalogNaklMSumma: TBCDField;
    quNalogNaklMSummaNDS: TBCDField;
    quNalogNaklMIsExport: TBooleanField;
    quNalogNaklMIsCorrect: TBooleanField;
    quNalogNaklMTipReestr: TSmallintField;
    quWork: TQuery;
    quNalogNaklMUserNo: TSmallintField;
    quNalogNaklMDateInsert: TDateTimeField;
    N3: TMenuItem;
    quNalogNaklMIsSvod: TBooleanField;
    quNalogNaklMDateSvodBegin: TDateTimeField;
    quNalogNaklMDateSvodEnd: TDateTimeField;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNalogNaklMBeforePost(DataSet: TDataSet);
    procedure quNalogNaklMBeforeDelete(DataSet: TDataSet);
    procedure quNalogNaklMNewRecord(DataSet: TDataSet);
    procedure acExitExecute(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure quNalogNaklMDateReestrChange(Sender: TField);
    procedure N3Click(Sender: TObject);
    procedure quNalogNaklMDateSvodBeginValidate(Sender: TField);
    procedure quNalogNaklMDateSvodEndValidate(Sender: TField);
  private
    { Private declarations }
    RepTitle:string;
    SearchString:string;

  public
    { Public declarations }
  end;

var
  fmNalogNakl: TfmNalogNakl;
  procedure NalogNakl(RetSelNakl:TRetSelNakl);

implementation

uses EditNalogNakl0, EditHistoryDoc0, WriteHistoryDoc0;

{$R *.dfm}

procedure NalogNakl(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 fmNalogNakl:=TfmNalogNakl.Create(Application);
 try
 with fmNalogNakl do
  begin
   RepTitle:='Реестр налоговых накладных ';
   if RetSelNakl.DateBegin>0 then
    RepTitle:=RepTitle+DateToStr(RetSelNakl.DateBegin)+' - '+DateToStr(RetSelNakl.DateEnd);
   TmpSql:='';
   if RetSelNakl.PostNo>0 then
    TmpSql:='R.PostNo='+IntToStr(RetSelNakl.PostNo);

   if RetSelNakl.DateBegin>0 then
    begin
     if TmpSql<>'' then
      TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' (DateReestr>=:DateBegin) and (DateReestr<=:DateEnd) ';
    end;

   if TmpSql<>'' then
    begin
     quNalogNaklM.MacroByName('_where').AsString:=TmpSql;
     quNalogNaklM.Prepare;
    end;

   if RetSelNakl.DateBegin>0 then
    begin
     quNalogNaklM.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     quNalogNaklM.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end;
   quNalogNaklM.Open;
   fmNalogNakl.ShowModal;
  end
 finally
 fmNalogNakl.quNalogNaklM.Close;
// fmNalogNakl.quTipDoc.Close;
 fmNalogNakl.Free;
 end;
end;

procedure TfmNalogNakl.RxDBGrid1DblClick(Sender: TObject);
begin
 EditNalogNakl;
end;

procedure TfmNalogNakl.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditNalogNakl;
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;

end;

procedure TfmNalogNakl.quNalogNaklMBeforePost(DataSet: TDataSet);
begin
 if quNalogNaklM.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(ReestrNo) ReestrNo from ReestrNalogNaklM');
   quWork.Open;
   quNalogNaklMReestrNo.AsInteger:=quWork.FieldByName('ReestrNo').AsInteger+1;
   quWork.Close;
   UpdateNalogNaklM.Apply(ukInsert);
  end
 else
  UpdateNalogNaklM.Apply(ukModify);

end;

procedure TfmNalogNakl.quNalogNaklMBeforeDelete(DataSet: TDataSet);
begin
 UpdateNalogNaklM.Apply(ukDelete);
end;

procedure TfmNalogNakl.quNalogNaklMNewRecord(DataSet: TDataSet);
var
 vYear,vMonth,vDay:word;
begin
 quNalogNaklMDateReestr.AsDateTime:=Date()+1;
 quNalogNaklMTipDocNo.AsInteger:=2;
 quNalogNaklMIsExport.AsBoolean:=False;
 quNalogNaklMIsCorrect.AsBoolean:=False;
 quNalogNaklMTipReestr.AsInteger:=1;
 quNalogNaklMUserNo.AsInteger:=Data.UserNo;
 quNalogNaklMIsSvod.AsBoolean:=false;

 DecodeDate(Date()+1,vYear,vMonth,vDay);
 quNalogNaklMDateSvodBegin.AsString:=DateToStr(EncodeDate(vYear,vMonth,1));
 quNalogNaklMDateSvodEnd.AsString:=DateToStr(EncodeDate(vYear,vMonth,DaysInMonth(Date()+1)));
end;

procedure TfmNalogNakl.acExitExecute(Sender: TObject);
begin
 fmNalogNakl.Close;
end;

procedure TfmNalogNakl.acAddExecute(Sender: TObject);
var i : integer;
begin
 i:= GetInfoDay(Date()+1);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('Откройте день: '+DateToStr(Date()+1))
   else
    ShowMessage('День'+ DateToStr(Date()+1)+'закрыт!');
   exit;
  end;
 quNalogNaklM.Append;
 EditNalogNakl;
end;

procedure TfmNalogNakl.acDelExecute(Sender: TObject);
var
 s:string;
 ReestrNo:integer;
begin
 if(GetInfoDay(quNalogNaklMDateReestr.AsDateTime)<>0) then
  begin
   Application.MessageBox('День закрыт. ','Удаление',MB_OK);
   exit;
  end;
 if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('delete from ReestrNalogNaklD where ReestrNo=:ReestrNo');
   quWork.ParamByName('ReestrNo').AsInteger:=quNalogNaklMReestrNo.AsInteger;
   quWork.ExecSQL;

   ReestrNo:=quNalogNaklMReestrNo.AsInteger;
   s:='Удалена налоговая накладная № '+quNalogNaklMNalogNom.AsString+' от '+quNalogNaklMDateReestr.AsString+' '+quNalogNaklMName.AsString ;

   quNalogNaklM.Delete;
   WriteHistoryDoc(17,ReestrNo,s,4);
  end;

end;


procedure TfmNalogNakl.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);

var
 ReestrNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 ReestrNo:=quNalogNaklMReestrNo.Asinteger;
 quNalogNaklM.Close;
 case ACol of
  0:quNalogNaklM.MacroByName('_order').AsString:='ReestrNo';
  1:quNalogNaklM.MacroByName('_order').AsString:='NalogNom,DateReestr';
  2:quNalogNaklM.MacroByName('_order').AsString:='DateReestr,Post.Name';
  3:quNalogNaklM.MacroByName('_order').AsString:='Post.Name,DateReestr';
  4:quNalogNaklM.MacroByName('_order').AsString:='Summa,DateReestr';
  5:quNalogNaklM.MacroByName('_order').AsString:='SummaNDS,DateReestr';
 end;
 quNalogNaklM.Prepare;
 quNalogNaklM.Open;
 quNalogNaklM.Locate('ReestrNo',ReestrNo,[]);
 Screen.Cursor:=crDefault;
end;


procedure TfmNalogNakl.acPrintExecute(Sender: TObject);
begin
 ShowMessage('Печать');
end;

procedure TfmNalogNakl.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=quNalogNaklM.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;

end;

procedure TfmNalogNakl.quNalogNaklMDateReestrChange(Sender: TField);
var i:integer;
begin
 i:=GetInfoDay(fmNalogNakl.quNalogNaklMDateReestr.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');

   if quNalogNaklM.State in [dsInsert] then
    begin
     quNalogNaklM.RevertRecord;
     quNalogNaklM.Insert;
    end
   else
    quNalogNaklM.RevertRecord;

   fmEditNalogNakl.ActiveControl := fmEditNalogNakl.deDateReestr ;
  end;
end;


procedure TfmNalogNakl.N3Click(Sender: TObject);
begin
 EditHistoryDoc(9,quNalogNaklMReestrNo.AsInteger);
end;

procedure TfmNalogNakl.quNalogNaklMDateSvodBeginValidate(Sender: TField);
var dt:TDate;
begin
 dt:=sender.Value;
{ ShowMessage(DateToStr(dt));
 ShowMessage(quNalogNaklMDateReestr.AsString);

 if MonthOf(dt) <> MonthOf(quNalogNaklMDateReestr.AsDateTime) then
  begin
   raise Exception.Create('Месяц должен быть равен месяцу в поле "Дата"');
  end;
 if YearOf(dt) <> YearOf(quNalogNaklMDateReestr.AsDateTime) then
  begin
   raise Exception.Create('Год должен быть равен году в поле "Дата"');
  end;
 }
end;

procedure TfmNalogNakl.quNalogNaklMDateSvodEndValidate(Sender: TField);
var dt:TDate;
begin
 dt:=sender.Value;
{ if MonthOf(dt) <> MonthOf(quNalogNaklMDateReestr.AsDateTime) then
  begin
   raise Exception.Create('Месяц должен быть равен месяцу в поле "Дата"');
  end;
 if YearOf(dt) <> YearOf(quNalogNaklMDateReestr.AsDateTime) then
  begin
   raise Exception.Create('Год должен быть равен году в поле "Дата"');
  end;}
end;

end.
