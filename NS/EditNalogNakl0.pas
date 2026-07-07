unit EditNalogNakl0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBTables, DB, RxQuery, Grids, DBGrids, RXDBCtrl, ExtCtrls,
  StdCtrls, Mask, DBCtrls, Menus, ActnList, Buttons, frxClass, frxDBSet,DateUtils;

type
  TfmEditNalogNakl = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    RxDBGrid1: TRxDBGrid;
    quNalogNaklD: TRxQuery;
    dsNalogNaklD: TDataSource;
    UpdateNalogNaklD: TUpdateSQL;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    ActionList1: TActionList;
    acAddDoc: TAction;
    acDelDoc: TAction;
    quWork: TQuery;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    quSummaReestr: TQuery;
    bbPrint: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    deDateReestr: TDBEdit;
    deNalogNakl: TDBEdit;
    deNamePost: TDBEdit;
    deSumma: TDBEdit;
    deSummaNDS: TDBEdit;
    frxDBReestrNaklM: TfrxDBDataset;
    frxDBReestrNaklD: TfrxDBDataset;
    frxReport1: TfrxReport;
    DBCheckBox1: TDBCheckBox;
    deDateRetBegin: TDBEdit;
    deDateRetEnd: TDBEdit;
    quNalogNaklDReestrNo: TIntegerField;
    quNalogNaklDDocNo: TIntegerField;
    quNalogNaklDDateNakl: TDateTimeField;
    quNalogNaklDNom: TStringField;
    quNalogNaklDSumma: TBCDField;
    quNalogNaklDSummaNDS: TFloatField;
    quSummaReestrSumma: TBCDField;
    quSummaReestrSummaNDS: TFloatField;
    procedure deNamePostEnter(Sender: TObject);
    procedure deNamePostDblClick(Sender: TObject);
    procedure ChangePostNew;
    procedure Panel1Exit(Sender: TObject);
    procedure quNalogNaklDBeforePost(DataSet: TDataSet);
    procedure quNalogNaklDBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNalogNaklDAfterPost(DataSet: TDataSet);
    procedure acAddDocExecute(Sender: TObject);
    procedure SetReadOnly(ReadOnly:boolean);
    procedure acDelDocExecute(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure DBCheckBox1Enter(Sender: TObject);
    procedure deDateRetBeginEnter(Sender: TObject);
    procedure deDateRetEndEnter(Sender: TObject);

  private
    DayClosed : Boolean;
    EnableCreateSvodNalog : Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditNalogNakl: TfmEditNalogNakl;
  procedure EditNalogNakl;

implementation

uses Data, NalogNakl0, SelPostForReestr0, SelNaklForReestr0, SelectItem0,
     NaklNDS2011, GlobalNomForDoc0;

{$R *.dfm}
procedure EditNalogNakl;
begin
 fmEditNalogNakl:=TfmEditNalogNakl.Create(Application);

 try
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 fmEditNalogNakl.EnableCreateSvodNalog :=dmDataModule.quGetUsersEnableCreateSvodNalog.AsBoolean ;
 fmEditNalogNakl.deDateRetBegin.Visible:= fmEditNalogNakl.EnableCreateSvodNalog;
 fmEditNalogNakl.deDateRetEnd.Visible:= fmEditNalogNakl.EnableCreateSvodNalog;
 fmEditNalogNakl.DBCheckBox1.Enabled:=  fmEditNalogNakl.EnableCreateSvodNalog;
 dmDataModule.quGetUsers.close;

 fmEditNalogNakl.DayClosed :=GetInfoDay(fmNalogNakl.quNalogNaklMDateReestr.AsDateTime)<>0;
 fmEditNalogNakl.SetReadOnly(fmEditNalogNakl.DayClosed);

 with fmEditNalogNakl do
  begin

   quNalogNaklD.ParamByName('ReestrNo').AsInteger:=fmNalogNakl.quNalogNaklMReestrNo.AsInteger;
//   quNalogNaklD.ParamByName('IsSvod').AsBoolean  :=fmNalogNakl.quNalogNaklMIsSvod.AsBoolean;

   quNalogNaklD.Open;
   DBCheckBox1.Enabled := quNalogNaklD.IsEmpty and EnableCreateSvodNalog;
   deDateRetBegin.Enabled:= quNalogNaklD.IsEmpty and EnableCreateSvodNalog;
   deDateRetEnd.Enabled:= quNalogNaklD.IsEmpty and EnableCreateSvodNalog;

   if fmEditNalogNakl.ShowModal=mrOk then
    begin
     if fmNalogNakl.quNalogNaklM.State in [dsInsert,dsEdit] then
      fmNalogNakl.quNalogNaklM.Post;
    end
   else
    begin
     if fmNalogNakl.quNalogNaklM.State in [dsInsert,dsEdit] then
      fmNalogNakl.quNalogNaklM.Cancel;
    end;
  end
 finally
 fmEditNalogNakl.quNalogNaklD.Close;
 fmEditNalogNakl.Free;
 end;
end;

procedure TfmEditNalogNakl.Panel1Exit(Sender: TObject);
var  Year,Month,Day:word;
     Res:integer;
begin
 if fmNalogNakl.quNalogNaklMPostNo.AsInteger=0 then
  begin
   deNamePost.SetFocus;
   exit;
  end;
/////////////////////////////////////////////////////////
{ if MonthOf(fmNalogNakl.quNalogNaklMDateSvodBegin.AsDateTime) <> MonthOf(fmNalogNakl.quNalogNaklMDateReestr.AsDateTime) then
  begin
   ShowMessage('Месяц должен быть равен месяцу в поле "Дата"');
   deDateRetBegin.SetFocus;
   exit;
  end;
 if YearOf(fmNalogNakl.quNalogNaklMDateSvodBegin.AsDateTime) <> YearOf(fmNalogNakl.quNalogNaklMDateReestr.AsDateTime) then
  begin
   ShowMessage('Год должен быть равен году в поле "Дата"');
   deDateRetBegin.SetFocus;
   exit;
  end;}
////////////////////////////////////////////////////////////////////////////////////

 if fmNalogNakl.quNalogNaklM.State in [dsInsert] then
  begin
   DecodeDate(fmNalogNakl.quNalogNaklMDateReestr.AsDateTime,Year,Month,Day);
   Res:= GetGlobalNomForDoc(1,Year,Month);
   if (Res = -1) then
    begin
     ShowMessage('Невозможно получить номер накладной');
     fmEditNalogNakl.ActiveControl := fmEditNalogNakl.deDateReestr ;
     exit;
    end
   else
    fmNalogNakl.quNalogNaklMNalogNom.AsInteger := Res;
  end;

 if fmNalogNakl.quNalogNaklM.State in [dsInsert,dsEdit] then
  fmNalogNakl.quNalogNaklM.Post;
  
 fmEditNalogNakl.quNalogNaklD.Close;
// fmEditNalogNakl.quNalogNaklD.ParamByName('IsSvod').AsBoolean  :=fmNalogNakl.quNalogNaklMIsSvod.AsBoolean;
 fmEditNalogNakl.quNalogNaklD.Open;
end;


procedure TfmEditNalogNakl.ChangePostNew;
var
 RetPostForReestr:TRetPostForReestr;
 DateBegin,DateEnd:TDate;
 Year,Month,Day:word;
begin
 DecodeDate(fmNalogNakl.quNalogNaklMDateReestr.AsDateTime,Year,Month,Day);
 DateBegin:=EncodeDate(Year,Month,1);
 if Month=12 then
  DateEnd:=EncodeDate(Year+1,1,1)-1
 else
  DateEnd:=EncodeDate(Year,Month+1,1)-1;
 //ShowMessage(DateToStr(DateBegin)+' '+DateToStr(DateEnd));
 RetPostForReestr:=SelPostForReestrNalog(DateBegin,DateEnd,fmNalogNakl.quNalogNaklMTipDocNo.AsInteger);
 if RetPostForReestr.PostNo>0 then
  begin
   if not (fmNalogNakl.quNalogNaklM.State in [dsInsert,dsEdit]) then
    fmNalogNakl.quNalogNaklM.Edit;
   fmNalogNakl.quNalogNaklMPostNo.AsInteger:=RetPostForReestr.PostNo;
   fmNalogNakl.quNalogNaklMName.AsString:=RetPostForReestr.NamePost;
  end;
end;

procedure TfmEditNalogNakl.deNamePostEnter(Sender: TObject);
begin
 if fmNalogNakl.quNalogNaklMPostNo.AsInteger=0 then
  ChangePostNew;
end;

procedure TfmEditNalogNakl.deNamePostDblClick(Sender: TObject);
begin
 if (not DayClosed) then
  begin
   try
   quWork.SQL.Clear;
   quWork.SQL.Add('select * from ReestrNalogNaklD where ReestrNo = :ReestrNo');
   quWork.ParamByName('ReestrNo').AsInteger:=fmNalogNakl.quNalogNaklMReestrNo.AsInteger;
   quWork.Open;
   if (quWork.RecordCount = 0) then
    ChangePostNew;
   finally
   quWork.Close;
   end;
  end;
end;



procedure TfmEditNalogNakl.quNalogNaklDBeforePost(DataSet: TDataSet);
begin
 if quNalogNaklD.State=dsInsert then
  begin
   quNalogNaklDReestrNo.AsInteger:=fmNalogNakl.quNalogNaklMReestrNo.AsInteger;
   UpdateNalogNaklD.Apply(ukInsert);
  end
 else
  UpdateNalogNaklD.Apply(ukModify);

end;

procedure TfmEditNalogNakl.quNalogNaklDBeforeDelete(DataSet: TDataSet);
begin
 UpdateNalogNaklD.Apply(ukDelete);
end;

procedure TfmEditNalogNakl.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             Key:=0;
             acDelDoc.Execute;
            end;
  VK_INSERT:begin
             Key:=0;
             acAddDoc.Execute;
            end;
 end;
end;

procedure TfmEditNalogNakl.quNalogNaklDAfterPost(DataSet: TDataSet);
var
 Summa,SummaNDS:double;
begin
 if fmNalogNakl.quNalogNaklMReestrNo.AsInteger=0 then exit;
 quSummaReestr.ParamByName('ReestrNo').AsInteger:=fmNalogNakl.quNalogNaklMReestrNo.AsInteger;
 quSummaReestr.Open;
 Summa:=0; SummaNDS:=0;
 while not quSummaReestr.EOF do
  begin
   Summa:=Summa+quSummaReestrSumma.AsFloat;
   SummaNDS:=SummaNDS+quSummaReestrSummaNDS.AsFloat;
   quSummaReestr.Next;
  end;
 fmNalogNakl.quNalogNaklM.Edit;
 fmNalogNakl.quNalogNaklMSumma.AsFloat:=Summa;
 fmNalogNakl.quNalogNaklMSummaNDS.AsFloat:=SummaNDS;
 fmNalogNakl.quNalogNaklM.Post;
 quSummaReestr.Close;
end;

procedure TfmEditNalogNakl.acAddDocExecute(Sender: TObject);
var
 Year,Month,Day,i:word;
 DateBegin,DateEnd:TDate;
 ListNakl:TStringList;
begin
// if (DayClosed) then exit;
 DecodeDate(fmNalogNakl.quNalogNaklMDateReestr.AsDateTime,Year,Month,Day);
 DateBegin:=EncodeDate(Year,Month,1);
 if Month=12 then
  DateEnd:=EncodeDate(Year+1,1,1)-1
 else
  DateEnd:=EncodeDate(Year,Month+1,1)-1;
 ListNakl:=TStringList.Create;
 try
 SelNaklForReestr(DateBegin,
                  DateEnd,
                  fmNalogNakl.quNalogNaklMPostNo.AsInteger,
                  fmNalogNakl.quNalogNaklMTipDocNo.AsInteger,
                  fmNalogNakl.quNalogNaklMTipReestr.AsInteger,
                  ListNakl);
 if ListNakl.Count>0 then
  begin
   for i:=0 to ListNakl.Count-1 do
    begin
     quNalogNaklD.Append;
     quNalogNaklDDocNo.AsString:=ListNakl[i];
     quNalogNaklD.Post;
    end;
   quNalogNaklD.Close;
   quNalogNaklD.ParamByName('ReestrNo').AsInteger:=fmNalogNakl.quNalogNaklMReestrNo.AsInteger;
   quNalogNaklD.Open;
  end
 finally
 ListNakl.Free;
 end;
end;

procedure TfmEditNalogNakl.SetReadOnly(ReadOnly:boolean);
begin
 deDateReestr.ReadOnly := ReadOnly;
 RxDBGrid1.ReadOnly := ReadOnly;
 deNamePost.ReadOnly := ReadOnly;
 acAddDoc.Enabled:= not ReadOnly;
 acDelDoc.Enabled:= not ReadOnly;
 DBCheckBox1.ReadOnly := ReadOnly or (not EnableCreateSvodNalog);
 deDateRetBegin.ReadOnly := ReadOnly;
 deDateRetEnd.ReadOnly := ReadOnly;
end;


procedure TfmEditNalogNakl.acDelDocExecute(Sender: TObject);
begin
 if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
  quNalogNaklD.Delete;
end;

procedure TfmEditNalogNakl.bbPrintClick(Sender: TObject);
var
 i:integer;
begin
 i:=SelectItem('Печать',['Налоговая','Приложение']);
 case i of
  0:begin
     PrintNaklNds2011Svod(quNalogNaklDReestrNo.AsInteger);

    end;
  1:begin
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport1.LoadFromFile(PathFR3+'ReestrNakl0.fr3');
     frxReport1.ShowReport;
    end;
 end;
end;

procedure TfmEditNalogNakl.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='FirmName' then
  begin
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   Value:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if VarName='NamePost' then
  begin
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=fmNalogNakl.quNalogNaklMPostNo.AsInteger;
   dmDataModule.quGetPost.Open;
   Value:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if VarName='SotrudName' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select FIO from Users where UserNo=:UserNo');
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.Open;
   Value:=quWork.FieldByName('FIO').AsString;
   quWork.Close;
  end;

 if VarName='SUMMA' then
   Value:= fmNalogNakl.quNalogNaklMSumma.AsFloat;
 if VarName='SUMMANDS' then
   Value:= fmNalogNakl.quNalogNaklMSummaNDS.AsFloat;

end;

procedure TfmEditNalogNakl.DBCheckBox1Enter(Sender: TObject);
begin
 DBCheckBox1.Enabled := quNalogNaklD.IsEmpty;
end;

procedure TfmEditNalogNakl.deDateRetBeginEnter(Sender: TObject);
begin
 deDateRetBegin.Enabled := quNalogNaklD.IsEmpty;
end;

procedure TfmEditNalogNakl.deDateRetEndEnter(Sender: TObject);
begin
 deDateRetEnd.Enabled := quNalogNaklD.IsEmpty;
end;

end.
