unit NaklRRet0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, ComCtrls,
  ToolWin, ActnList, Data, Menus, DBGridEh;

type
  TfmNaklRRet = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    RxDBGrid1: TDBGridEh;
    quNaklRRet: TRxQuery;
    dsNaklRRet: TDataSource;
    quNaklRRetNaklNo: TIntegerField;
    quNaklRRetNom: TStringField;
    quNaklRRetPostNo: TSmallintField;
    quNaklRRetAddressNo: TSmallintField;
    quNaklRRetSummaOut: TBCDField;
    quNaklRRetDateNakl: TDateTimeField;
    quNaklRRetSkladNo: TSmallintField;
    quNaklRRetSkladNoTara: TSmallintField;
    quNaklRRetName: TStringField;
    quNaklRRetAddress: TStringField;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    quNaklRRetSkladName: TStringField;
    quNaklRRetSkladNameTara: TStringField;
    quNaklRRetNameBuh: TStringField;
    acEditNaklRRet: TAction;
    quNaklRRetSpravka: TStringField;
    quNaklRRetLocked: TBooleanField;
    quNaklRRetUserNoLocked: TSmallintField;
    quNaklRRetUserName: TStringField;
    UpdateNaklRRet: TUpdateSQL;
    quWork: TQuery;
    quNaklRRetSummaSaleTara: TBCDField;
    quNaklRRetSummaRetTara: TBCDField;
    quNaklRRetSummaTovar: TBCDField;
    quNaklRRetSummaTara: TBCDField;
    quNaklRRetSummaDolg: TBCDField;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    quNaklRRetAsk: TBooleanField;
    N2: TMenuItem;
    quAddressPost: TQuery;
    quAddressPostAddressNo: TSmallintField;
    quNaklRRetAddressLC: TStringField;
    quAddressPostAddress: TStringField;
    quSotrud: TQuery;
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    quNaklRRetSotrudNo: TSmallintField;
    quNaklRRetSotrudName: TStringField;
    procedure acExitExecute(Sender: TObject);
    procedure acEditNaklRRetExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNaklRRetBeforePost(DataSet: TDataSet);
    procedure quNaklRRetBeforeDelete(DataSet: TDataSet);
    procedure quNaklRRetLockedChange(Sender: TField);
    procedure quNaklRRetCalcFields(DataSet: TDataSet);
    procedure quNaklRRetDateNaklChange(Sender: TField);
    procedure acDelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure N2Click(Sender: TObject);
    procedure quNaklRRetAfterEdit(DataSet: TDataSet);
    procedure quNaklRRetAfterScroll(DataSet: TDataSet);
    procedure acDelUpdate(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
  private
    DateNakl_OldValue : TDateTime;
    EnableEdit:boolean;
    { Private declarations }
  public
    { Public declarations }
    function CheckExistsKorr(NaklNo: integer): Boolean;
    function EnableEditNaklRRet:Boolean;

  end;

var
  fmNaklRRet: TfmNaklRRet;
  procedure NaklRRet(RetSelNakl:TRetSelNakl);
  procedure EditNaklRRetEx(NaklNo:integer);

implementation

uses EditNaklRRet0, PasswArhiv, EditHistoryDoc0, WriteHistoryDoc0;

{$R *.dfm}
procedure NaklRRet(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 fmNaklRRet:=TfmNaklRRet.Create(Application);
 fmNaklRRet.EnableEdit:=fmnaklRRet.EnableEditNaklRRet;
 try
 with fmNaklRRet do
  begin
   TmpSql:='';
   if RetSelNakl.PostNo>0 then
    TmpSql:=' (NaklRRet.PostNo='+IntToStr(RetSelNakl.PostNo)+')';

   if (RetSelNakl.DateBegin>0) then
    begin
     if Length(TmpSql)>0 then
      TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' (DateNakl>=:DateBegin) and (DateNakl<=:DateEnd) ';
    end;
   //
   if Length(TmpSql)>0 then
    quNaklRRet.MacroByName('_where').AsString:=TmpSQL;
   quNaklRRet.Prepare;
   if (RetSelNakl.DateBegin>0) then
    begin
     quNaklRRet.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     quNaklRRet.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end;
   quSotrud.Open;
   quNaklRRet.Open;
   fmNaklRRet.ShowModal;
   acDel.Enabled:= {fmNaklRRet.EnableEditNaklRRet and }(GetInfoDay(fmNaklRRet.quNaklRRetDateNakl.AsDateTime)<>0);

  end
 finally
 fmNaklRRet.quSotrud.Close;
 fmNaklRRet.quNaklRRet.Close;
 fmNaklRRet.Free;
 end;
end;

procedure TfmNaklRRet.acExitExecute(Sender: TObject);
begin
 fmNaklRRet.Close;
end;

procedure TfmNaklRRet.acEditNaklRRetExecute(Sender: TObject);
begin
 EditNaklRRet;
end;

procedure TfmNaklRRet.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             acEditNaklRRet.Execute;
            end;
 end;
end;

procedure TfmNaklRRet.quNaklRRetBeforePost(DataSet: TDataSet);
begin
 if quNaklRRet.State=dsEdit then
  begin
   if DateNakl_OldValue <> quNaklRRetDateNakl.NewValue then
       begin
         with dmDataModule do
           begin
             quWork.Close;
             quWork.SQL.Clear;
             quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                            ' VALUES(11, :DocNo, :Spravka,:UserNo, 6)');
             quWork.Prepare;
             quWork.ParamByName('DocNo').AsInteger := quNaklRRetNaklNo.AsInteger;
             quWork.ParamByName('Spravka').AsString := 'Изменена дата документа с '+DateToStr(DateNakl_OldValue)+
                                                       ' на '+quNaklRRetDateNakl.AsString;
             quWork.ParamByName('UserNo').AsInteger := data.UserNo;
             quWork.ExecSQL;
           end;
       end;

   UpdateNaklRRet.Apply(ukModify);
  end;
end;

procedure TfmNaklRRet.quNaklRRetBeforeDelete(DataSet: TDataSet);
begin
 UpdateNaklRRet.Apply(ukDelete);
end;

procedure TfmNaklRRet.quNaklRRetLockedChange(Sender: TField);
begin
 quNaklRRetLocked.OnChange:=nil;
 try
 dmDataModule.quGetUsers.Close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (not dmDataModule.quGetUsersEnableUnlock.AsBoolean) and
    (not quNaklRRetLocked.AsBoolean) then
  begin
   quNaklRRetLocked.AsBoolean:=True;
   dmDataModule.quGetUsers.Close;
   exit;
  end;
 dmDataModule.quGetUsers.Close;

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('select Password2,ColorLocked from Users where UserNo=:UserNo');
 quWork.ParamByName('UserNo').AsInteger:=data.UserNo;
 quWork.Open;
 if not (
    (quWork.FieldByName('Password2').AsString<>'' ) and
    (GetPasswordArhiv=quWork.FieldByName('Password2').AsString)
    ) then
  begin
   quNaklRRetLocked.AsBoolean:=not quNaklRRetLocked.AsBoolean;
   quWork.Close;
   exit;
  end;
 quNaklRRetUserNoLocked.AsInteger:=data.UserNo;
 quWork.Close;
 finally
 quNaklRRetLocked.OnChange:=quNaklRRetLockedChange;
 end;
end;

procedure TfmNaklRRet.quNaklRRetCalcFields(DataSet: TDataSet);
begin
 quNaklRRetSummaTovar.AsCurrency:=quNaklRRetSummaOut.AsCurrency-quNaklRRetSummaRetTara.AsCurrency-quNaklRRetSummaSaleTara.AsCurrency;
 quNaklRRetSummaTara.AsCurrency:=quNaklRRetSummaRetTara.AsCurrency+quNaklRRetSummaSaleTara.AsCurrency;
end;

procedure TfmNaklRRet.quNaklRRetDateNaklChange(Sender: TField);
var
 i:integer;
begin
 i:=GetInfoDay(quNaklRRetDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   quNaklRRet.RevertRecord;
  end;
end;

procedure TfmNaklRRet.acDelExecute(Sender: TObject);
var
 s:string;
 NaklNo:integer;
begin
 if (not fmNaklRRet.EnableEditNaklRRet) then
  Exit;
 if CheckExistsKorr(fmNaklRRet.quNaklRRetNaklNo.AsInteger) then
  begin
   Application.MessageBox('Удалите сначала корректировку(и)!','Информация',MB_OK);
   exit;
  end;

 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  begin
   NaklNo:=quNaklRRetNaklNo.AsInteger;
   S:='Удалена накладная № '+quNaklRRetNom.AsString+' от'+
      quNaklRRetDateNakl.AsString+' '+quNaklRRetName.AsString;
   try
   quNaklRRet.Delete;
   WriteHistoryDoc(11,NaklNo,S,4);
   except
   Application.MessageBox('Удаление накладной не удалось!','Информация',MB_OK)
   end;
  end;

end;

procedure TfmNaklRRet.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acEditNaklRRet.Enabled:=not quNaklRRet.IsEmpty;
end;

procedure TfmNaklRRet.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
var
 NaklNo:integer; 
begin
 NaklNo:=quNaklRRetNaklNo.AsInteger;
 quNaklRRet.Close;
 case ACol of
  0:quNaklRRet.MacroByName('_order').AsString:='NaklNo';
  1:quNaklRRet.MacroByName('_order').AsString:='NaklRRet.Nom,NaklRRet.DateNakl';
  2:quNaklRRet.MacroByName('_order').AsString:='NaklRRet.DateNakl,NaklRRet.Nom';
  3:quNaklRRet.MacroByName('_order').AsString:='NaklRRet.Buh,NaklRRet.Nom';
  4:quNaklRRet.MacroByName('_order').AsString:='Post.Name,NaklRRet.DateNakl,NaklRRet.Nom';
  5:quNaklRRet.MacroByName('_order').AsString:='AddressPost.Address,Post.Name,NaklRRet.DateNakl';
  6:quNaklRRet.MacroByName('_order').AsString:='NaklRRet.SummaOut,NaklRRet.DateNakl';
  8:quNaklRRet.MacroByName('_order').AsString:='NaklRRet.SummaDolg,NaklRRet.DateNakl';
  9:quNaklRRet.MacroByName('_order').AsString:='NaklRRet.Ask,NaklRRet.Nom,NaklRRet.DateNakl';
 10:quNaklRRet.MacroByName('_order').AsString:='Sotrud.SotrudName,NaklRRet.NaklNo';
 end;
 quNaklRRet.Open;
 quNaklRRet.Locate('NaklNo',NaklNo,[]);
end;

procedure TfmNaklRRet.N2Click(Sender: TObject);
begin
 EditHistoryDoc(4,quNaklRRetNaklNo.AsInteger);
end;

procedure TfmNaklRRet.quNaklRRetAfterEdit(DataSet: TDataSet);
begin
 DateNakl_OldValue:=quNaklRRetDateNakl.AsDateTime;
end;

function TfmNaklRRet.CheckExistsKorr(NaklNo: integer): Boolean;
begin
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('SELECT COUNT(*) CC FROM ReestrNalogNaklM M, ReestrNalogNaklD D WHERE D.DocNo = :NaklNo  and D.ReestrNo = M.ReestrNo and M.TipReestr = 2 and M.TipDocNo=11 ');
  quWork.Prepare;
  quWork.ParamByName('NaklNo').AsInteger := NaklNo;
  quWork.Open;
  if quWork.FieldByName('CC').AsInteger > 0 then Result := True
                                            else Result := False;
end;

function TfmNaklRRet.EnableEditNaklRRet:Boolean;
begin
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 EnableEditNaklRRet:= dmDataModule.quGetUsersEnableEditNaklRRet.AsBoolean;
 dmDataModule.quGetUsers.close;
end;




procedure TfmNaklRRet.quNaklRRetAfterScroll(DataSet: TDataSet);
begin
// acDel.Enabled:= EnableEdit and (not(GetInfoDay(fmNaklRRet.quNaklRRetDateNakl.AsDateTime)<>0));
end;

procedure TfmNaklRRet.acDelUpdate(Sender: TObject);
begin
 acDel.Enabled:= EnableEdit and (not(GetInfoDay(fmNaklRRet.quNaklRRetDateNakl.AsDateTime)<>0)) and (not quNaklRRet.IsEmpty);
end;

procedure TfmNaklRRet.PopupMenu1Popup(Sender: TObject);
begin
 N2.Enabled:=(not quNaklRRet.IsEmpty);
end;

procedure EditNaklRRetEx(NaklNo:integer);
begin
 Screen.Cursor:=crHourGlass;
 fmNaklRRet:=TfmNaklRRet.Create(Application);
 try
 fmNaklRRet.quNaklRRet.MacroByName('_where').AsString:='NaklNo=:NaklNo';
 fmNaklRRet.quNaklRRet.Prepare;
 fmNaklRRet.quNaklRRet.ParamByName('NaklNo').AsInteger:=NaklNo;

 fmNaklRRet.quNaklRRet.Open;
 Screen.Cursor:=crDefault;

 EditNaklRRet;
 finally
 Screen.Cursor:=crDefault;
 fmNaklRRet.quNaklRRet.Close;
 fmNaklRRet.Free;
 end;
end;

end.
