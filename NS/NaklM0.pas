unit NaklM0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids,
  RXDBCtrl, SelNaklM0, IniFiles, Menus, ActnList, ComCtrls, ToolWin,
  frxClass, frxDBSet;

type
  TfmNaklM = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quNaklM: TRxQuery;
    dsNaklM: TDataSource;
    UpdateSQL1: TUpdateSQL;
    quMoves: TRxQuery;
    quMovesNaklNo: TIntegerField;
    quMovesMoveNo: TSmallintField;
    quMovesTovarNo: TIntegerField;
    dsMove: TDataSource;
    UpdateSQL2: TUpdateSQL;
    quWork: TQuery;
    quMovesNameTovar: TStringField;
    quMovesKol: TBCDField;
    quMovesPriceOut: TBCDField;
    quNaklMNaklNo: TIntegerField;
    quNaklMNom: TStringField;
    quNaklMSummaOut: TBCDField;
    quNaklMDateNakl: TDateTimeField;
    quNaklMSkladNoReceiver: TSmallintField;
    quNaklMSkladNoSender: TSmallintField;
    quNaklMNameReceiver: TStringField;
    quNaklMNameSender: TStringField;
    quSklads: TRxQuery;
    quSkladsSkladNo: TSmallintField;
    quSkladsSkladName: TStringField;
    quNaklMNameReciverLC: TStringField;
    quNaklMNameSenderLC: TStringField;
    quNaklMSpravka: TStringField;
    quMovesPriceIn: TBCDField;
    quNaklMLocked: TBooleanField;
    quSkladsPriority: TSmallintField;
    quMovesPartyNo: TStringField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    acPrintList: TAction;
    acPrintTovar: TAction;
    PopupMenuPrint: TPopupMenu;
    acPrintList1: TMenuItem;
    acPrintTovar1: TMenuItem;
    frxDBNaklM: TfrxDBDataset;
    quPrintTovar: TRxQuery;
    quPrintTovarKol: TBCDField;
    quPrintTovarSumma: TBCDField;
    dsPrintTovar: TDataSource;
    frxDBPrintTovar: TfrxDBDataset;
    quPrintTovarNameTovar: TStringField;
    frxReport1: TfrxReport;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNaklMBeforeDelete(DataSet: TDataSet);
    procedure quNaklMBeforePost(DataSet: TDataSet);
    procedure quMovesAfterPost(DataSet: TDataSet);
    procedure quMovesBeforeDelete(DataSet: TDataSet);
    procedure quMovesBeforePost(DataSet: TDataSet);
    procedure quNaklMNewRecord(DataSet: TDataSet);
    procedure quNaklMDateNaklChange(Sender: TField);
    procedure acExitExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxDBNaklMCheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxDBNaklMFirst(Sender: TObject);
    procedure frxDBNaklMNext(Sender: TObject);
    procedure acPrintListExecute(Sender: TObject);
    procedure acPrintTovarExecute(Sender: TObject);
  private
    pRow:integer;
    pSumma:Currency;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmNaklM: TfmNaklM;
  procedure NaklM(RetSelNaklM:TRetSelNaklM);
  procedure MoveTovar;
implementation

uses EditNaklM0, data;


{$R *.DFM}
procedure NaklM(RetSelNaklM:TRetSelNaklM);
var
 TmpSQL:string;
begin
 Screen.Cursor:=crHourGlass;
 fmNaklM:=TfmNaklM.Create(Application);
 try
 TmpSQL:='';
 if RetSelNaklM.PostNoIn>0 then
  TmpSql:='(SkladNoReceiver='+IntToStr(RetSelNaklM.PostNoIn)+')';

 if RetSelNaklM.PostNoOut>0 then
  begin
   if Length(TmpSql)>0 then
    TmpSql:=TmpSql+' and ';
   TmpSql:=TmpSql+' (SkladNoSender='+IntToStr(RetSelNaklM.PostNoOut)+')';
  end;

 if (RetSelNaklM.DateBegin>0) then
  begin
   if Length(TmpSql)>0 then
    TmpSql:=TmpSql+' and ';
   TmpSql:=TmpSql+'(DateNakl>=:DateBegin) and (DateNakl<=:DateEnd)';
  end;
 //
 if Length(TmpSql)>0 then
  begin
   fmNaklM.quNaklM.MacroByName('_where').AsString:=TmpSQL;
   fmNaklM.quNaklM.Prepare;
   if (RetSelNaklM.DateBegin>0) then
    begin
     fmNaklM.quNaklM.ParamByName('DateBegin').AsDate:=RetSelNaklM.DateBegin;
     fmNaklM.quNaklM.ParamByName('DateEnd').AsDate:=RetSelNaklM.DateEnd;
    end;
  end;
 fmNaklM.quNaklM.Open;
 Screen.Cursor:=crDefault;
 fmNaklM.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmNaklM.quNaklM.Close;
 fmNaklM.quSklads.Close;
 fmNaklM.Free;
 end;
end;

procedure MoveTovar;
begin
 Screen.Cursor:=crHourGlass;
 fmNaklM:=TfmNaklM.Create(Application);
 try
 if Data.CodeAccess>2 then
  fmNaklM.quSklads.MacroByName('_where').AsString:='Priority<>0'
 else
  fmNaklM.quSklads.MacroByName('_where').AsString:='0=0';
 fmNaklM.quSklads.Open;
 fmNaklM.quNaklM.MacroByName('_where').AsString:='0=1';
 fmNaklM.quNaklM.Prepare;
 fmNaklM.quNaklM.Open;
 fmNaklM.quNaklM.Append;
 Screen.Cursor:=crDefault;
 EditNaklM;
 finally
 Screen.Cursor:=crDefault;
 fmNaklM.quNaklM.Close;
 fmNaklM.quSklads.Close;
 fmNaklM.Free;
 end;
end;


procedure TfmNaklM.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 NaklNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quNaklMNaklNo.AsInteger;
 quNaklM.Close;
 case ACol of
  0:quNaklM.MacroByName('_order').AsString:='NaklNo';
  1:quNaklM.MacroByName('_order').AsString:='Nom,DateNakl';
  2:quNaklM.MacroByName('_order').AsString:='DateNakl,Nom';
  3:quNaklM.MacroByName('_order').AsString:='NameSender,NameReceiver,DateNakl';
  4:quNaklM.MacroByName('_order').AsString:='NameReceiver,NameSender,DateNakl';
  5:quNaklM.MacroByName('_order').AsString:='SummaOut,DateNakl';
 end;
 quNaklM.Prepare;
 quNaklM.Open;
 quNaklM.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmNaklM.RxDBGrid1DblClick(Sender: TObject);
begin
 EditNaklM;
end;

procedure TfmNaklM.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditNaklM;
            end;
  VK_DELETE:begin
             Key:=0;
             if (Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES) then
              begin
               quNaklM.Delete;
              end;
            end;
  VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
           end;
 end;
end;

procedure TfmNaklM.quNaklMBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
end;

procedure TfmNaklM.quNaklMBeforePost(DataSet: TDataSet);
begin
 quNaklMNameReceiver.AsString:=quNaklMNameReciverLC.AsString;
 quNaklMNameSender.AsString:=quNaklMNameSenderLC.AsString;
 if quNaklM.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(NaklNo) NaklNo from NaklM');
   quWork.Open;
   quNaklMNaklNo.AsInteger:=quWork.FieldByName('NaklNo').AsInteger+1;
   quWork.Close;
   UpdateSQL1.Apply(ukInsert);
  end
 else
  UpdateSQL1.Apply(ukModify);
end;

procedure TfmNaklM.quMovesAfterPost(DataSet: TDataSet);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('select SummaOut '+
                'from NaklM '+
                'where NaklNo=:NaklNo ');
 quWork.ParamByName('NaklNo').AsInteger:=fmNaklM.quNaklMNaklNo.AsInteger;
 quWork.Open;
 quNaklM.Edit;
 quNaklMSummaOut.AsFloat:=quWork.FieldByName('SummaOut').AsFloat;
 quNaklM.Post;
 quWork.Close;
end;

procedure TfmNaklM.quMovesBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL2.Apply(ukDelete);
end;

procedure TfmNaklM.quMovesBeforePost(DataSet: TDataSet);
begin
 quMovesNaklNo.AsInteger:=quNaklMNaklNo.AsInteger;
 if quMoves.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(MoveNo) MoveNo from Moves where NaklNo=:NaklNo');
   quWork.ParamByName('NaklNo').AsInteger:=quNaklMNaklNo.AsInteger;
   quWork.Open;
   quMovesMoveNo.AsInteger:=quWork.FieldByName('MoveNo').AsInteger+1;
   quWork.Close;
   UpdateSQL2.Apply(ukInsert);
  end
 else
  UpdateSQL2.Apply(ukModify);
end;

procedure TfmNaklM.quNaklMNewRecord(DataSet: TDataSet);
begin
 quNaklMDateNakl.AsDateTime:=Date();
 quNaklMLocked.AsBoolean:=False;
end;

procedure TfmNaklM.quNaklMDateNaklChange(Sender: TField);
var
 i:integer;
begin
 i:=GetInfoDay(fmNaklM.quNaklMDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   fmNaklM.quNaklM.RevertRecord;
  end;
end;

procedure TfmNaklM.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmNaklM.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='Summa' then
  begin
   ParValue:=pSumma;
  end;
end;

procedure TfmNaklM.frxDBNaklMCheckEOF(Sender: TObject; var EOF: Boolean);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  EOF:=quNaklM.Eof
 else
  begin
   EOF:=(pRow=RxDBGrid1.SelectedRows.Count);
  end;
end;

procedure TfmNaklM.frxDBNaklMFirst(Sender: TObject);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   quNaklM.First
  end
 else
  begin
   pRow:=0;
   quNaklM.Bookmark:=RxDBGrid1.SelectedRows[pRow];
  end;
 pSumma:=quNaklMSummaOut.AsCurrency;
end;

procedure TfmNaklM.frxDBNaklMNext(Sender: TObject);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   //quNaklMTara.Next;
   if not quNaklM.Eof then
    pSumma:=pSumma+quNaklMSummaOut.AsCurrency;
  end
 else
  begin
   Inc(pRow);
   if pRow<RxDBGrid1.SelectedRows.Count then
    begin
     quNaklM.Bookmark:=RxDBGrid1.SelectedRows[pRow];
     pSumma:=pSumma+quNaklMSummaOut.AsCurrency;
    end
  end;
end;

procedure TfmNaklM.acPrintListExecute(Sender: TObject);
begin
 quNaklM.DisableControls;
 try
 frxReport1.LoadFromFile(PathFR3+'NaklM1.fr3');
 frxReport1.ShowReport;
 finally
 quNaklM.EnableControls;
 end;
end;

procedure TfmNaklM.acPrintTovarExecute(Sender: TObject);
var
 i:integer;
 nakls:string;
 NeedClear:Boolean;
 Rec:TBookmarkStr;
begin
 quNaklM.DisableControls;
 try
 Rec:=quNaklM.Bookmark;
 Nakls:='';
 NeedClear:=False;
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   RxDBGrid1.SelectAll;
   NeedClear:=True;
  end;
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   quNaklM.Bookmark:=RxDBGrid1.SelectedRows[i];
   Nakls:=Nakls+quNaklMNaklNo.AsString+',';
  end;

 if Length(Nakls)>0 then
  begin
   Nakls[Length(Nakls)]:=')';
   Nakls:='('+Nakls;
   quPrintTovar.MacroByName('Nakls').AsString:=Nakls;
   quPrintTovar.Open;
   frxReport1.LoadFromFile(PathFR3+'NaklM2.fr3');
   frxReport1.ShowReport;
   quPrintTovar.Close;
  end;
 if NeedClear then RxDBGrid1.SelectedRows.Clear;
 quNaklM.Bookmark:=Rec;
 finally
 quNaklM.EnableControls;
 end;
end;

end.
