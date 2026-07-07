unit ActTovarM0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, ComCtrls, ActnList, Grids, DBGrids, RXDBCtrl, SelAct0,
  ToolWin, Menus, frxClass, frxDBSet;

type
  TfmActTovar = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    RxDBGrid1: TRxDBGrid;
    acExit: TAction;
    ToolButton1: TToolButton;
    quActTovarM: TRxQuery;
    dsActTovarM: TDataSource;
    quActTovarMActNo: TIntegerField;
    quActTovarMDateAct: TDateTimeField;
    quActTovarMTip: TSmallintField;
    quActTovarMNom: TStringField;
    quActTovarMOtdelNo: TSmallintField;
    quActTovarMSummaIn: TBCDField;
    quActTovarMSummaOut: TBCDField;
    quActTovarMSpravka: TStringField;
    quActTovarMIsAuto: TBooleanField;
    UpdateActTovarM: TUpdateSQL;
    acDel: TAction;
    acAdd: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    acDel1: TMenuItem;
    acEdit: TAction;
    acExitOK: TAction;
    quWork: TQuery;
    quActTovarMOtdelName: TStringField;
    quSklads: TQuery;
    quSkladsSkladNo: TSmallintField;
    quSkladsSkladName: TStringField;
    quActTovarMOtdelNameLC: TStringField;
    quActTovarMTaraOtdelNo: TSmallintField;
    quActTovarMTaraNameOtdel: TStringField;
    acPrintList: TAction;
    acPrintTara: TAction;
    acPrintTovar: TAction;
    frxDBActTovarM: TfrxDBDataset;
    quPrintTara: TRxQuery;
    quPrintTaraNameTara: TStringField;
    quPrintTaraKol: TBCDField;
    dsPrintTara: TDataSource;
    frxDBPrintTara: TfrxDBDataset;
    PopupMenu2: TPopupMenu;
    MenuItem1: TMenuItem;
    N2: TMenuItem;
    ToolButton2: TToolButton;
    N3: TMenuItem;
    quPrintTovar: TRxQuery;
    quPrintTovarKol: TBCDField;
    quPrintTovarNameTovar: TStringField;
    dsPrintTovar: TDataSource;
    frxDBPrintTovar: TfrxDBDataset;
    quPrintTovarSumma: TBCDField;
    quPrintTaraSumma: TBCDField;
    quPrintTovarCompanyName: TStringField;
    quPrintTovarSummaIn: TBCDField;
    frxReport1: TfrxReport;
    B1: TMenuItem;
    quActTovarMUserNo: TSmallintField;
    procedure quActTovarMNewRecord(DataSet: TDataSet);
    procedure acExitExecute(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acEditExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acExitOKExecute(Sender: TObject);
    procedure quActTovarMBeforePost(DataSet: TDataSet);
    procedure quActTovarMBeforeDelete(DataSet: TDataSet);
    procedure acDelExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure frxDBActTovarMCheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxDBActTovarMFirst(Sender: TObject);
    procedure frxDBActTovarMNext(Sender: TObject);
    procedure acPrintListExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acPrintTovarExecute(Sender: TObject);
    procedure acPrintTaraExecute(Sender: TObject);
    procedure quActTovarMDateActChange(Sender: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure B1Click(Sender: TObject);
    procedure quActTovarMAfterEdit(DataSet: TDataSet);
    procedure acDelUpdate(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
    pTip:SmallInt;
    pRow:integer;
    pSumma:Currency;
    DateNakl_OldValue: TDateTime;
    OtdelNo_OldValue, TaraOtdelNo_OldValue : Integer;
    TaraNameOtdel_OldValue, OtdelName_OldValue : String;
    EnableEdit:boolean;
  public
  lTara:Boolean;
  function EnableEditAct:Boolean;

    { Public declarations }
  end;

var
  fmActTovar: TfmActTovar;
  procedure ActTovar(Tip:SmallInt; RetSelAct:TRetSelAct);
  procedure EditActTovarEx(Tip:smallint;NaklNo:integer);

implementation

uses data, EditActTovar0 , IUtils, EditHistoryDoc0, WriteHistoryDoc0;

{$R *.DFM}
procedure ActTovar(Tip:SmallInt; RetSelAct:TRetSelAct);
var
 TmpSql:string;
begin

 if (RetSelAct.DateBegin=0) and
    (RetSelAct.OtdelNo=0) then
  begin
   RetSelAct.DateBegin:=EncodeDate(2002,01,01);
   RetSelAct.DateEnd:=Date()+10;
  end;

 fmActTovar:=TfmActTovar.Create(Application);
 fmActTovar.EnableEdit:=fmActTovar.EnableEditAct;
 fmActTovar.acAdd.Enabled:= fmActTovar.EnableEdit;

 try
 fmActTovar.pTip:=Tip;
 with fmActTovar do
  begin
   if Tip=1 then fmActTovar.Caption:='Акты оприходования излишков';
   if Tip=2 then fmActTovar.Caption:='Акты списания';


   if RetSelAct.OtdelNo>0 then
     begin
      if Length(TmpSql)>0 then TmpSql:=TmpSql+' and ';
      TmpSql:=TmpSql+'  (ActTovarM.OtdelNo='+IntToStr(RetSelAct.OtdelNo)+') and (exists(select * from ActTovarD where ActTovarM.ActNo=ActTovarD.ActNo)) ';
     end;
   if RetSelAct.TaraOtdelNo>0 then
     begin
      if Length(TmpSql)>0 then TmpSql:=TmpSql+' and ';
      TmpSql:=TmpSql+' (ActTovarM.TaraOtdelNo='+IntToStr(RetSelAct.TaraOtdelNo)+') and (exists(select * from ActTovarDTara where ActTovarM.ActNo = ActTovarDTara.ActNo)) ';
     end;
   if (RetSelAct.DateBegin>0) then
    begin
     if Length(TmpSql)>0 then TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' (DateAct>=:DateBegin) and (DateAct<=:DateEnd) ';
    end;
   if RetSelAct.ActNo>0 then
     begin
      if Length(TmpSql)>0 then TmpSql:=TmpSql+' and ';
      TmpSql:=TmpSql+' (ActTovarM.ActNo='+IntToStr(RetSelAct.ActNo)+')';
     end;
{   if RetSelAct.Tara then
    begin
     if Length(TmpSql)>0 then TmpSql:=TmpSql+' and ';
        TmpSql:=TmpSql+' (exists(select * from ActTovarD where ActTovarM.ActNo=ActTovarDTara.ActNo))';
    end
    else
    begin
      if Length(TmpSql)>0 then TmpSql:=TmpSql + ' and ';
      TmpSql:=TmpSql+' (exists(select * from ActTovarD where ActTovarM.ActNo = ActTovarD.ActNo) or (not exists(select * from ActTovarDTara where ActTovarM.ActNo=ActTovarDTara.ActNo)) )';
    end;
 }
   if Length(TmpSql)>0 then quActTovarM.MacroByName('_where').AsString:=TmpSQL;
   quActTovarM.Prepare;
   if (RetSelAct.DateBegin>0) then
    begin
     quActTovarM.ParamByName('DateBegin').AsDate:=RetSelAct.DateBegin;
     quActTovarM.ParamByName('DateEnd').AsDate:=RetSelAct.DateEnd;
    end;

   quActTovarM.ParamByName('Tip').AsInteger:=Tip;
   quActTovarM.Open;

  end;
   if RetSelAct.ActNo>0 then EditActTovar else fmActTovar.ShowModal;

 finally
 fmActTovar.quActTovarM.Close;
 fmActTovar.Free;
 end;
end;

procedure TfmActTovar.quActTovarMNewRecord(DataSet: TDataSet);
begin
 quActTovarMIsAuto.AsBoolean:=False;
 quActTovarMDateAct.AsDateTime:=Date();
 quActTovarMTip.AsInteger:=pTip;
 quActTovarMUserNo.AsInteger:=Data.UserNo;
end;

procedure TfmActTovar.acExitExecute(Sender: TObject);
begin
 fmActTovar.Close;
end;

procedure TfmActTovar.acAddExecute(Sender: TObject);
begin
 quActTovarM.Append;
 EditActTovar;
end;

procedure TfmActTovar.acEditExecute(Sender: TObject);
begin
 EditActTovar;
end;

procedure TfmActTovar.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acEdit.Enabled:=(quActTovarM.Active) and (not quActTovarM.IsEmpty);
end;

procedure TfmActTovar.acExitOKExecute(Sender: TObject);
begin
 fmEditActTovar.Close;
 fmEditActTovar.ModalResult:=mrOk;
end;

procedure TfmActTovar.quActTovarMBeforePost(DataSet: TDataSet);
begin
 quActTovarMOtdelName.AsString:=quActTovarMOtdelNameLC.AsString;
 if quActTovarM.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select MAX(ActNo) ActNo from ActTovarM');
   quWork.Open;
   quActTovarMActNo.AsInteger:=quWork.Fields[0].AsInteger+1;
   quWork.Close;
   UpdateActTovarM.Apply(ukInsert);
  end
 else
  begin
   UpdateActTovarM.Apply(ukModify);

   if DateNakl_OldValue <> quActTovarMDateAct.NewValue then
       begin
         with dmDataModule do
           begin
             quWork.Close;
             quWork.SQL.Clear;
             quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                            ' VALUES(12, :DocNo, :Spravka,:UserNo, 6)');
             quWork.Prepare;
             quWork.ParamByName('DocNo').AsInteger := quActTovarMActNo.AsInteger;
             quWork.ParamByName('Spravka').AsString := 'Изменена дата документа с '+DateToStr(DateNakl_OldValue)+
                                                       ' на '+quActTovarMDateAct.AsString;
             quWork.ParamByName('UserNo').AsInteger := data.UserNo;
             quWork.ExecSQL;
           end;
       end;

   if OtdelNo_OldValue <> quActTovarMOtdelNo.NewValue then
       begin
         with dmDataModule do
           begin
             quWork.Close;
             quWork.SQL.Clear;
             quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                            ' VALUES(12, :DocNo, :Spravka,:UserNo, 16)');
             quWork.Prepare;
             quWork.ParamByName('DocNo').AsInteger := quActTovarMActNo.AsInteger;
             quWork.ParamByName('Spravka').AsString := 'Изменен склад с '+OtdelName_OldValue+
                                                       ' на '+quActTovarMOtdelName.AsString;
             quWork.ParamByName('UserNo').AsInteger := data.UserNo;
             quWork.ExecSQL;
           end;
       end;

   if ((TaraOtdelNo_OldValue <> quActTovarMTaraOtdelNo.NewValue)  and (TaraOtdelNo_OldValue <> 0)) then
       begin
         with dmDataModule do
           begin
             quWork.Close;
             quWork.SQL.Clear;
             quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                            ' VALUES(12, :DocNo, :Spravka,:UserNo, 16)');
             quWork.Prepare;
             quWork.ParamByName('DocNo').AsInteger := quActTovarMActNo.AsInteger;
             quWork.ParamByName('Spravka').AsString := 'Изменен склад тары с '+TaraNameOtdel_OldValue+
                                                       ' на '+quActTovarMTaraNameOtdel.AsString;
             quWork.ParamByName('UserNo').AsInteger := data.UserNo;
             quWork.ExecSQL;
           end;
       end;

  end;
end;

procedure TfmActTovar.quActTovarMBeforeDelete(DataSet: TDataSet);
begin
 UpdateActTovarM.Apply(ukDelete);
end;

procedure TfmActTovar.acDelExecute(Sender: TObject);
var
 s,Tip:string;
 ActNo:integer;

begin
 if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
  begin
   ActNo:=quActTovarMActNo.AsInteger;
   if (quActTovarMTip.AsInteger = 2) then
    Tip:='списания'
   else
    Tip:='излишков';
   S:='Удален акт '+ Tip+' № '+quActTovarMNom.AsString+' от '+
      quActTovarMDateAct.AsString;
   try
   quActTovarM.Delete;
   WriteHistoryDoc(12,ActNo,S,4);
   except
   Application.MessageBox('Удаление акта не удалось!','Информация',MB_OK)
   end;
  end;

end;

procedure TfmActTovar.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
 VK_RETURN:begin
             EditActTovar;
            end;
{ VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
           end;}
 end;
 SelectRowInRxDBGridKeyDown(RxDBGrid1, Key,SearchString);
end;

procedure TfmActTovar.frxDBActTovarMCheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  EOF:=quActTovarM.Eof
 else
  begin
   EOF:=(pRow=RxDBGrid1.SelectedRows.Count);
  end;
end;

procedure TfmActTovar.frxDBActTovarMFirst(Sender: TObject);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   quActTovarM.First
  end
 else
  begin
   pRow:=0;
   quActTovarM.Bookmark:=RxDBGrid1.SelectedRows[pRow];
  end;
 pSumma:=quActTovarMSummaOut.AsCurrency;
end;

procedure TfmActTovar.frxDBActTovarMNext(Sender: TObject);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   if not quActTovarM.Eof then
    pSumma:=pSumma+quActTovarMSummaOut.AsCurrency;
  end
 else
  begin
   Inc(pRow);
   if pRow<RxDBGrid1.SelectedRows.Count then
    begin
     quActTovarM.Bookmark:=RxDBGrid1.SelectedRows[pRow];
     pSumma:=pSumma + quActTovarMSummaOut.AsCurrency;
    end
  end;
end;

procedure TfmActTovar.acPrintListExecute(Sender: TObject);
begin
 quActTovarM.DisableControls;
 try
 frxReport1.LoadFromFile(PathFR3+'ActTovarM0.fr3');
 frxReport1.ShowReport;
 finally
 quActTovarM.EnableControls;
 end;
end;

procedure TfmActTovar.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
   if ParName='Title' then ParValue:=Caption;
   if ParName='Summa' then ParValue:=pSumma;
end;

procedure TfmActTovar.acPrintTovarExecute(Sender: TObject);
var
 i:integer;
 Acts:string;
 NeedClear:Boolean;
 Rec:TBookmarkStr;
begin
 quActTovarM.DisableControls;
 try
 Rec:=quActTovarM.Bookmark;
 Acts:='';
 NeedClear:=False;
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   RxDBGrid1.SelectAll;
   NeedClear:=True;
  end;
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   quActTovarM.Bookmark:=RxDBGrid1.SelectedRows[i];
   Acts:=Acts+quActTovarMActNo.AsString+',';
  end;

 if Length(Acts)>0 then
  begin
   Acts[Length(Acts)]:=')';
   Acts:='('+Acts;
   quPrintTovar.MacroByName('Acts').AsString:=Acts;
   quPrintTovar.Open;
   frxReport1.LoadFromFile(PathFR3+'ActTovarM1.fr3');
   frxReport1.ShowReport;
   quPrintTovar.Close;
  end;
 if NeedClear then RxDBGrid1.SelectedRows.Clear;
 quActTovarM.Bookmark:=Rec;
 finally
 quActTovarM.EnableControls;
 end;
end;

procedure TfmActTovar.acPrintTaraExecute(Sender: TObject);
var
 i:integer;
 Acts:string;
 NeedClear:Boolean;
 Rec:TBookmarkStr;
begin
 quActTovarM.DisableControls;
 try
 Rec:=quActTovarM.Bookmark;
 Acts:='';
 NeedClear:=False;
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   RxDBGrid1.SelectAll;
   NeedClear:=True;
  end;
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   quActTovarM.Bookmark:=RxDBGrid1.SelectedRows[i];
   Acts:=Acts+quActTovarMActNo.AsString+',';
  end;

 if Length(Acts)>0 then
  begin
   Acts[Length(Acts)]:=')';
   Acts:='('+Acts;
   quPrintTara.MacroByName('Acts').AsString:=Acts;
   quPrintTara.Open;
   frxReport1.LoadFromFile(PathFR3+'ActTovarM2.fr3');
   frxReport1.ShowReport;
   quPrintTara.Close;
  end;
 if NeedClear then RxDBGrid1.SelectedRows.Clear;
 quActTovarM.Bookmark:=Rec;
 finally
 quActTovarM.EnableControls;
 end;
end;

procedure TfmActTovar.quActTovarMDateActChange(Sender: TField);
var
 i:integer;
begin
 i:=GetInfoDay(quActTovarMDateAct.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   quActTovarM.RevertRecord;
  end;
 end;

procedure TfmActTovar.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInRxDBGridKeyPress(RxDBGrid1,Key, SearchString, True );
end;

procedure TfmActTovar.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
  SetSortingInRxDBGrid(quActTovarM, RxDBGrid1, ACol, 'ActNo', quActTovarMActNo.AsInteger);
end;

procedure TfmActTovar.B1Click(Sender: TObject);
begin
 EditHistoryDoc(3,fmActTovar.quActTovarMActNo.AsInteger);
end;

procedure TfmActTovar.quActTovarMAfterEdit(DataSet: TDataSet);
begin
 DateNakl_OldValue     :=quActTovarMDateAct.asDateTime;
 OtdelNo_OldValue      :=quActTovarMOtdelNo.asInteger;
 TaraOtdelNo_OldValue  :=quActTovarMTaraOtdelNo.asInteger;
 TaraNameOtdel_OldValue:=quActTovarMTaraNameOtdel.asString;
 OtdelName_OldValue    :=quActTovarMOtdelName.asString;
end;

function TfmActTovar.EnableEditAct:Boolean;
begin
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 EnableEditAct:= dmDataModule.quGetUsersEnableEditAct.AsBoolean;
 dmDataModule.quGetUsers.close;
end;


procedure TfmActTovar.acDelUpdate(Sender: TObject);
begin
 acDel.Enabled:= EnableEdit and (not(GetInfoDay(fmActTovar.quActTovarMDateAct.AsDateTime)<>0))and (not quActTovarM.IsEmpty);
end;

procedure TfmActTovar.PopupMenu1Popup(Sender: TObject);
begin
 B1.Enabled:=(not quActTovarM.IsEmpty);
end;

procedure EditActTovarEx(Tip:smallint;NaklNo:integer);
begin
 Screen.Cursor:=crHourGlass;
 fmActTovar:=TfmActTovar.Create(Application);
 try
 fmActTovar.quActTovarM.MacroByName('_where').AsString:='ActNo=:ActNo';
 fmActTovar.quActTovarM.Prepare;
 fmActTovar.quActTovarM.ParamByName('ActNo').AsInteger:=NaklNo;
 fmActTovar.quActTovarM.ParamByName('Tip').AsInteger:=Tip;

 fmActTovar.quActTovarM.Open;
 Screen.Cursor:=crDefault;

 EditActTovar;
 finally
 Screen.Cursor:=crDefault;
 fmActTovar.quActTovarM.Close;
 fmActTovar.Free;
 end;
end;

end.
