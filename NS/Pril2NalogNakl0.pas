unit Pril2NalogNakl0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBTables, DB, RxQuery, Menus, ActnList, Grids, DBGrids,
  RXDBCtrl, ComCtrls, ToolWin, data;

type
  TfmPril2NalogNakl = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    RxDBGrid1: TRxDBGrid;
    ActionList1: TActionList;
    acPrint: TAction;
    acExit: TAction;
    acAdd: TAction;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    quNalogNaklM: TRxQuery;
    dsNalogNaklM: TDataSource;
    UpdateNalogNaklM: TUpdateSQL;
    quWork: TQuery;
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
    quTipDoc: TQuery;
    quTipDocTipDocNo: TSmallintField;
    quTipDocTipDocName: TStringField;
    quNalogNaklMTipDocName: TStringField;
    quNalogNaklMUserNo: TSmallintField;
    quNalogNaklMDateInsert: TDateTimeField;
    N3: TMenuItem;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNalogNaklMBeforePost(DataSet: TDataSet);
    procedure quNalogNaklMBeforeDelete(DataSet: TDataSet);
    procedure quNalogNaklMNewRecord(DataSet: TDataSet);
    procedure acExitExecute(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure acPrintExecute(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure quNalogNaklMDateReestrChange(Sender: TField);
    procedure N3Click(Sender: TObject);
  private
    { Private declarations }
    RepTitle:string;
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmPril2NalogNakl: TfmPril2NalogNakl;
  procedure Pril2NalogNakl(RetSelNakl:TRetSelNakl);

implementation

uses EditPril2NalogNakl0, EditHistoryDoc0, WriteHistoryDoc0;
{$R *.dfm}

procedure Pril2NalogNakl(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 fmPril2NalogNakl:=TfmPril2NalogNakl.Create(Application);
 try
 with fmPril2NalogNakl do
  begin
   RepTitle:='Реестр корректировок ';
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
   fmPril2NalogNakl.ShowModal;
  end
 finally
 fmPril2NalogNakl.quNalogNaklM.Close;
 fmPril2NalogNakl.Free;
 end;
end;

procedure TfmPril2NalogNakl.RxDBGrid1DblClick(Sender: TObject);
begin
 EditPril2NalogNakl;
end;

procedure TfmPril2NalogNakl.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditPril2NalogNakl;
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;

end;

procedure TfmPril2NalogNakl.quNalogNaklMBeforePost(DataSet: TDataSet);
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

procedure TfmPril2NalogNakl.quNalogNaklMBeforeDelete(DataSet: TDataSet);
begin
 UpdateNalogNaklM.Apply(ukDelete);
end;

procedure TfmPril2NalogNakl.quNalogNaklMNewRecord(DataSet: TDataSet);
begin
 quNalogNaklMDateReestr.AsDateTime:=Date();
 quNalogNaklMTipDocNo.AsInteger:=11;
 quNalogNaklMIsExport.AsBoolean:=False;
 quNalogNaklMIsCorrect.AsBoolean:=False;
 quNalogNaklMTipReestr.AsInteger:=2;
 quNalogNaklMUserNo.AsInteger:=Data.UserNo;
end;

procedure TfmPril2NalogNakl.acExitExecute(Sender: TObject);
begin
 fmPril2NalogNakl.Close;
end;

procedure TfmPril2NalogNakl.acAddExecute(Sender: TObject);
var i : integer;
begin
 i:= GetInfoDay(Date());
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('Откройте текущий день!')
   else
    ShowMessage('Текущий день закрыт!');
   exit;
  end;
 quNalogNaklM.Append;
 EditPril2NalogNakl;
end;

procedure TfmPril2NalogNakl.acDelExecute(Sender: TObject);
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
   s:='Удалена корректировка № '+quNalogNaklMNalogNom.AsString+' от '+quNalogNaklMDateReestr.AsString+' '+quNalogNaklMName.AsString ;

   quNalogNaklM.Delete;
   WriteHistoryDoc(17,ReestrNo,s,4);
  end;

end;

procedure TfmPril2NalogNakl.RxDBGrid1TitleBtnClick(Sender: TObject;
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
  3:quNalogNaklM.MacroByName('_order').AsString:='TipDocNo,DateReestr,ReestrNo';
  4:quNalogNaklM.MacroByName('_order').AsString:='Post.Name,DateReestr';
  5:quNalogNaklM.MacroByName('_order').AsString:='Summa,DateReestr';
  6:quNalogNaklM.MacroByName('_order').AsString:='SummaNDS,DateReestr';
 end;
 quNalogNaklM.Prepare;
 quNalogNaklM.Open;
 quNalogNaklM.Locate('ReestrNo',ReestrNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmPril2NalogNakl.acPrintExecute(Sender: TObject);
begin
 ShowMessage('Печать');
end;

procedure TfmPril2NalogNakl.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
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

procedure TfmPril2NalogNakl.quNalogNaklMDateReestrChange(Sender: TField);
var i:integer;
begin
 i:=GetInfoDay(fmPril2NalogNakl.quNalogNaklMDateReestr.AsDateTime);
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

   fmEditPril2NalogNakl.ActiveControl := fmEditPril2NalogNakl.deDateReestr ;
  end;
end;



procedure TfmPril2NalogNakl.N3Click(Sender: TObject);
begin
 EditHistoryDoc(9,quNalogNaklMReestrNo.AsInteger);
end;

end.
