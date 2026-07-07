unit NaklMTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids,
  RXDBCtrl, IniFiles, frxClass, frxDBSet, SelNaklM0, ComCtrls,
  ActnList, ToolWin, Menus;

type
  TfmNaklMTara = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quNaklMTara: TRxQuery;
    dsNaklMTara: TDataSource;
    UpdateNaklMTara: TUpdateSQL;
    quMovesTara: TRxQuery;
    dsMove: TDataSource;
    UpdateMovesTara: TUpdateSQL;
    quWork: TQuery;
    quNaklMTaraNaklNo: TIntegerField;
    quNaklMTaraNom: TIntegerField;
    quNaklMTaraSumma: TBCDField;
    quNaklMTaraDateNakl: TDateTimeField;
    quNaklMTaraOtdelNoIn: TSmallintField;
    quNaklMTaraOtdelNoOut: TSmallintField;
    quMovesTaraNaklNo: TIntegerField;
    quMovesTaraMoveNo: TSmallintField;
    quMovesTaraTaraNo: TSmallintField;
    quMovesTaraKol: TBCDField;
    quMovesTaraPrice: TBCDField;
    quMovesTaraNameTara: TStringField;
    quNaklMTaraNameOtdelIn: TStringField;
    quNaklMTaraNameOtdelOut: TStringField;
    quNaklMTaraSpravka: TStringField;
    frxDBNaklMTara: TfrxDBDataset;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acExit: TAction;
    acPrintListNakl: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    acPrintListTara: TAction;
    quPrintTara: TRxQuery;
    quPrintTaraNameTara: TStringField;
    quPrintTaraKol: TBCDField;
    quPrintTaraSumma: TBCDField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    frxDBPrintTara: TfrxDBDataset;
    dsPrintTara: TDataSource;
    frxReport1: TfrxReport;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNaklMTaraBeforeDelete(DataSet: TDataSet);
    procedure quNaklMTaraBeforePost(DataSet: TDataSet);
    procedure quMovesTaraAfterPost(DataSet: TDataSet);
    procedure quMovesTaraBeforeDelete(DataSet: TDataSet);
    procedure quMovesTaraBeforePost(DataSet: TDataSet);
    procedure quNaklMTaraDateNaklChange(Sender: TField);
    procedure quNaklMTaraNewRecord(DataSet: TDataSet);
    procedure frxDBNaklMTaraFirst(Sender: TObject);
    procedure frxDBNaklMTaraNext(Sender: TObject);
    procedure frxDBNaklMTaraCheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acExitExecute(Sender: TObject);
    procedure acPrintListNaklExecute(Sender: TObject);
    procedure acPrintListTaraExecute(Sender: TObject);
  private
    { Private declarations }
    pRow:integer;
    pSumma:Currency;
  public
    { Public declarations }
  end;

var
  fmNaklMTara: TfmNaklMTara;
  procedure NaklMTara(RetSelNaklM:TRetSelNaklM);
  procedure MoveTara;
implementation

uses EditNaklMTara0, data, GetDate0;


{$R *.DFM}
procedure NaklMTara(RetSelNaklM:TRetSelNaklM);
var
 TmpSQL:string;
begin

 Screen.Cursor:=crHourGlass;
 fmNaklMTara:=TfmNaklMTara.Create(Application);
 try
 TmpSQL:='';
 if RetSelNaklM.PostNoIn>0 then
  TmpSql:='(OtdelNoIn='+IntToStr(RetSelNaklM.PostNoIn)+')';

 if RetSelNaklM.PostNoOut>0 then
  begin
   if Length(TmpSql)>0 then
    TmpSql:=TmpSql+' and ';
   TmpSql:=TmpSql+' (OtdelNoOut='+IntToStr(RetSelNaklM.PostNoOut)+')';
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
   fmNaklMTara.quNaklMTara.MacroByName('_where').AsString:=TmpSQL;
   fmNaklMTara.quNaklMTara.Prepare;
   if (RetSelNaklM.DateBegin>0) then
    begin
     fmNaklMTara.quNaklMTara.ParamByName('DateBegin').AsDate:=RetSelNaklM.DateBegin;
     fmNaklMTara.quNaklMTara.ParamByName('DateEnd').AsDate:=RetSelNaklM.DateEnd;
    end;
  end;
 fmNaklMTara.quNaklMTara.Open;
 Screen.Cursor:=crDefault;
 fmNaklMTara.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmNaklMTara.quNaklMTara.Close;
 fmNaklMTara.Free;
 end;
end;

procedure MoveTara;
begin
 Screen.Cursor:=crHourGlass;
 fmNaklMTara:=TfmNaklMTara.Create(Application);
 try
 fmNaklMTara.quNaklMTara.MacroByName('_where').AsString:='0=1';
 fmNaklMTara.quNaklMTara.Prepare;
 fmNaklMTara.quNaklMTara.Open;
 fmNaklMTara.quNaklMTara.Append;
 EditNaklMTara;
 finally
 Screen.Cursor:=crDefault;
 fmNaklMTara.quNaklMTara.Close;
 fmNaklMTara.Free;
 end;
end;

procedure TfmNaklMTara.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 NaklNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quNaklMTaraNaklNo.AsInteger;
 quNaklMTara.Close;
 case ACol of
  0:quNaklMTara.MacroByName('_order').AsString:='NaklNo';
  1:quNaklMTara.MacroByName('_order').AsString:='Nom,DateNakl';
  2:quNaklMTara.MacroByName('_order').AsString:='DateNakl,Nom';
  3:quNaklMTara.MacroByName('_order').AsString:='OtdelNoOut,DateNakl';
  4:quNaklMTara.MacroByName('_order').AsString:='OtdelNoIn,DateNakl';
  5:quNaklMTara.MacroByName('_order').AsString:='Summa,DateNakl';
  6:quNaklMTara.MacroByName('_order').AsString:='Spravka,DateNakl';
 end;
 quNaklMTara.Prepare;
 quNaklMTara.Open;
 quNaklMTara.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmNaklMTara.RxDBGrid1DblClick(Sender: TObject);
begin
 EditNaklMTara;
end;

procedure TfmNaklMTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditNaklMTara;
            end;
  VK_DELETE:begin
             Key:=0;
             try
             quNaklMTara.Delete;
             except
             end;
            end;
  VK_INSERT:begin
             quNaklMTara.Append;
             EditNaklMTara;
            end;
 VK_SPACE:begin
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
           end;
 end;
end;

procedure TfmNaklMTara.quNaklMTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateNaklMTara.Apply(ukDelete);
end;

procedure TfmNaklMTara.quNaklMTaraBeforePost(DataSet: TDataSet);
begin
 if quNaklMTara.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select MAX(NaklNo) NaklNo from NaklMTara ');
   quWork.Open;
   quNaklMTaraNaklNo.AsInteger:=quWork.FieldByName('NaklNo').AsInteger+1;
   quWork.Close;
   UpdateNaklMTara.Apply(ukInsert);
  end
 else
  UpdateNaklMTara.Apply(ukModify);
end;

procedure TfmNaklMTara.quMovesTaraAfterPost(DataSet: TDataSet);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('select Sum(Kol*Price) Summa '+
                'from MovesTara '+
                'where NaklNo=:NaklNo ');
 quWork.ParamByName('NaklNo').AsInteger:=fmNaklMTara.quNaklMTaraNaklNo.AsInteger;
 quWork.Open;
 quNaklMTara.Edit;
 quNaklMTaraSumma.AsFloat:=quWork.FieldByName('Summa').AsFloat;
 quNaklMTara.Post;
 quWork.Close;
end;

procedure TfmNaklMTara.quMovesTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateMovesTara.Apply(ukDelete);
end;

procedure TfmNaklMTara.quMovesTaraBeforePost(DataSet: TDataSet);
begin
 if quMovesTara.State=dsInsert then
  begin
   quMovesTaraNaklNo.AsInteger:=quNaklMTaraNaklNo.AsInteger;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(MoveNo) MoveNo from MovesTara where NaklNo=:NaklNo');
   quWork.ParamByName('NaklNo').AsInteger:=quMovesTaraNaklNo.AsInteger;
   quWork.Open;
   quMovesTaraMoveNo.AsInteger:=quWork.FieldByName('MoveNo').AsInteger+1;
   quWork.Close;
   UpdateMovesTara.Apply(ukInsert);
  end
 else
  UpdateMovesTara.Apply(ukModify);
end;

procedure TfmNaklMTara.quNaklMTaraDateNaklChange(Sender: TField);
var
 i:integer;
begin
 i:=GetInfoDay(quNaklMTaraDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   quNaklMTara.RevertRecord;
  end;
end;

procedure TfmNaklMTara.quNaklMTaraNewRecord(DataSet: TDataSet);
begin
 quNaklMTaraDateNakl.AsDateTime:=Date();
end;

procedure TfmNaklMTara.frxDBNaklMTaraFirst(Sender: TObject);
begin
 //pSumma:=0;
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   quNaklMTara.First
  end
 else
  begin
   pRow:=0;
   quNaklMTara.Bookmark:=RxDBGrid1.SelectedRows[pRow];
  end;
 pSumma:=quNaklMTaraSumma.AsCurrency;
end;

procedure TfmNaklMTara.frxDBNaklMTaraNext(Sender: TObject);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   //quNaklMTara.Next;
   if not quNaklMTara.Eof then
    pSumma:=pSumma+quNaklMTaraSumma.AsCurrency;
  end
 else
  begin
   Inc(pRow);
   if pRow<RxDBGrid1.SelectedRows.Count then
    begin
     quNaklMTara.Bookmark:=RxDBGrid1.SelectedRows[pRow];
     pSumma:=pSumma+quNaklMTaraSumma.AsCurrency;
    end
  end;
end;

procedure TfmNaklMTara.frxDBNaklMTaraCheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 if RxDBGrid1.SelectedRows.Count=0 then
  EOF:=quNaklMTara.Eof
 else
  begin
   EOF:=(pRow=RxDBGrid1.SelectedRows.Count);
  end;
end;

procedure TfmNaklMTara.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='Summa' then
  begin
   ParValue:=pSumma;
  end;
end;

procedure TfmNaklMTara.acExitExecute(Sender: TObject);
begin
 fmNaklMTara.Close;
end;

procedure TfmNaklMTara.acPrintListNaklExecute(Sender: TObject);
begin
 quNaklMTara.DisableControls;
 try
 frxReport1.LoadFromFile(PathFR3+'NaklMTara1.fr3');
 frxReport1.ShowReport;
 finally
 quNaklMTara.EnableControls;
 end;
end;

procedure TfmNaklMTara.acPrintListTaraExecute(Sender: TObject);
var
 i:integer;
 nakls:string;
 NeedClear:Boolean;
 Rec:TBookmarkStr;
begin
 quNaklMTara.DisableControls;
 try
 Rec:=quNaklMTara.Bookmark;
 Nakls:='';
 NeedClear:=False;
 if RxDBGrid1.SelectedRows.Count=0 then
  begin
   RxDBGrid1.SelectAll;
   NeedClear:=True;
  end;
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   quNaklMTara.Bookmark:=RxDBGrid1.SelectedRows[i];
   Nakls:=Nakls+quNaklMTaraNaklNo.AsString+',';
  end;

 if Length(Nakls)>0 then
  begin
   Nakls[Length(Nakls)]:=')';
   Nakls:='('+Nakls;
   quPrintTara.MacroByName('Nakls').AsString:=Nakls;
   quPrintTara.Open;
   frxReport1.LoadFromFile(PathFR3+'NaklMTara2.fr3');
   frxReport1.ShowReport;
   quPrintTara.Close;
  end;
 if NeedClear then RxDBGrid1.SelectedRows.Clear;
 quNaklMTara.Bookmark:=Rec;
 finally
 quNaklMTara.EnableControls;
 end;
end;

end.
