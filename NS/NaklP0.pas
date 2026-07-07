unit NaklP0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, RxQuery, ExtCtrls, Grids, DBGrids, RXDBCtrl, SelNakl0,
  StdCtrls, Buttons, data, Menus;

Const
   WidthWithTara = 806;
   WidthWithOutTara = 806;
type
  TfmNaklP_ = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    quNaklP: TRxQuery;
    dsNaklP: TDataSource;
    UpdateNaklP: TUpdateSQL;
    quNaklPNaklNo: TIntegerField;
    quNaklPNom: TIntegerField;
    quNaklPPostNo: TSmallintField;
    quNaklPTipTara: TSmallintField;
    quNaklPName: TStringField;
    bbCancel: TBitBtn;
    bbPrint: TBitBtn;
    quNaklPBuh: TSmallintField;
    quNaklPBuhName: TStringField;
    quNaklPUserNo: TSmallintField;
    quNaklPUserName: TStringField;
    quNaklPVidNaklName: TStringField;
    quNaklPVidNaklNo: TSmallintField;
    quNaklPLocked: TBooleanField;
    quNaklPUserNoLocked: TSmallintField;
    quWork: TQuery;
    quNaklPColorLocked: TIntegerField;
    quNaklPSumma: TBCDField;
    quNaklPSummaBreak: TBCDField;
    quNaklPSummaDolg: TBCDField;
    quNaklPSummaTara: TBCDField;
    quNaklPSummaDolgTara: TBCDField;
    quNaklPDateNakl: TDateTimeField;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quUsers: TQuery;
    quUsersUserNo: TSmallintField;
    quUsersUserName: TStringField;
    quVidNaklP: TQuery;
    quVidNaklPVidNaklNo: TSmallintField;
    quVidNaklPVidNaklName: TStringField;
    quNaklPAllSumma: TBCDField;
    quNaklPOtdelNoTara: TSmallintField;
    quSklads: TQuery;
    quSkladsSkladNo: TSmallintField;
    quNaklPSkladNo: TSmallintField;
    quNaklPSkladName: TStringField;
    quSkladsSkladName: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    quNaklPToArh: TBooleanField;
    quNaklPDateToArh: TDateTimeField;
    N6: TMenuItem;
    quNaklPNameOtdelTara: TStringField;
    quNaklPExpeditorNo: TSmallintField;
    quExpeditors: TQuery;
    quExpeditorsExpeditorNo: TSmallintField;
    quExpeditorsExpeditorName: TStringField;
    quExpeditorsPhone: TStringField;
    quExpeditorsDescription: TStringField;
    quNaklPlcExpeditor: TStringField;
    N7: TMenuItem;
    quDeleteDocToDoc: TQuery;
    quInsertDocToDoc: TQuery;
    quNaklPNomHodka: TIntegerField;
    quNaklPDateHodka: TDateTimeField;
    quNaklPCarName: TStringField;
    quNaklPExpeditorName: TStringField;
    quNaklPAskSpravka: TStringField;
    quNaklPAsk: TBooleanField;
    N8: TMenuItem;
    quNaklPAddressNo: TSmallintField;
    quAddressPost: TQuery;
    quAddressPostAddressNo: TSmallintField;
    quAddressPostAddress: TStringField;
    N9: TMenuItem;
    spCopyNaklPToActTovarM: TStoredProc;
    quNaklPAddressLC: TStringField;
    quNaklPAddress: TStringField;
    quNaklPNomInput: TStringField;
    quNaklPDateInput: TDateTimeField;
    N10: TMenuItem;
    quNaklPCountFoto: TIntegerField;
    N11: TMenuItem;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure quNaklPBeforeDelete(DataSet: TDataSet);
    procedure quNaklPCalcFields(DataSet: TDataSet);
    procedure quNaklPLockedChange(Sender: TField);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure quNaklPBeforePost(DataSet: TDataSet);
    procedure quNaklPDateNaklChange(Sender: TField);
    procedure N7Click(Sender: TObject);
    procedure AddDocToDoc(HodkaNo,NaklNo:Integer);
    procedure RxDBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure quNaklPAfterEdit(DataSet: TDataSet);
    procedure quNaklPAfterPost(DataSet: TDataSet);
    procedure N10Click(Sender: TObject);
    procedure quNaklPAddressNoChange(Sender: TField);
  private
    { Private declarations }
   SearchString:string;
   bmHelp:TBitmap;
   bmAttach:TBitMap;
   Locked_OldValue: boolean;
   DateNakl_OldValue: TDateTime;
   PostNo_OldValue  : integer;
   PostName_OldValue: string;
   BuhName_OldValue : string;
  public
    lTara : Boolean;
    function EnableEditNaklP: Boolean;

    { Public declarations }
  end;

var
  fmNaklP_: TfmNaklP_;
  procedure NaklP(RetSelNakl:TRetSelNakl);
  procedure NaklP2(NaklNo:Integer;fTara:boolean);
  procedure EditNaklPEx(NaklNo:integer);
  procedure NaklPEx(NaklNos:string);

implementation

uses EditNaklP0, qrNaklP0, PasswArhiv, SelectItem0, qrRetNaklNds0,
  EditHistoryDoc0, PrintNaklPList0, qrNaklPList0, InfoPlat0, PrintNakl2,
  GetDate0, Expeditors0, SelHodki0, CopyNaklPToNaklR0, PrintNaklP0,
  SelAct0, ActTovarM0, NaklNDS2011, NaklR0, WriteHistoryDoc0, ShowDocFoto0;

{$R *.DFM}
procedure NaklPEx(NaklNos:string);
begin
 Screen.Cursor:=crHourGlass;
 fmNaklP_:=TfmNaklP_.Create(Application);
 try
 if Data.CodeAccess<>1 then
  begin
   fmNaklP_.N5.Enabled:=False;
  end;
 //
 fmNaklP_.quNaklP.MacroByName('_where').AsString:=' NaklP.NaklNo IN '+NaklNos;
 fmNaklP_.quNaklP.Prepare;
 fmNaklP_.quNaklP.MacroByName('_ToArh').AsString:='0';
//   fmNaklP_.quNaklP.ParamByName('DateBegin').AsDate:=Date()-10000;
//   fmNaklP_.quNaklP.ParamByName('DateEnd').AsDate:=Date()+10000;
 fmNaklP_.quUsers.Open;
 fmNaklP_.quVidNaklP.Open;
 fmNaklP_.quSkladS.Open;
 fmNaklP_.quNaklP.Open;
 fmNaklP_.quNaklP.Last;
 Screen.Cursor:=crDefault;
 fmNaklP_.ShowModal
 finally
 Screen.Cursor:=crDefault;
 fmNaklP_.quNaklP.Close;
 fmNaklP_.quSklads.Close;
 fmNaklP_.quVidNaklP.Close;
 fmNaklP_.quUsers.Close;
 fmNaklP_.Free;
 end;
end;

procedure NaklP(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 Screen.Cursor:=crHourGlass;

 fmNaklP_:=TfmNaklP_.Create(Application);
 try
 if Data.CodeAccess<>1 then
  begin
//   fmNaklP_.N1.Enabled:=False;
   fmNaklP_.N5.Enabled:=False;
   fmNaklP_.N8.Enabled:=False;
   fmNaklP_.N9.Enabled:=False;
  end;
 if RetSelNakl.PostNo>0 then
  TmpSql:='(NaklP.PostNo='+IntToStr(RetSelNakl.PostNo)+')';
 if (RetSelNakl.DateBegin>0) then
   begin
    if Length(TmpSql)>0 then
     TmpSql:=TmpSql+' and ';
    TmpSql:=TmpSql+'(NaklP.DateNakl>=:DateBegin) and (NaklP.DateNakl<=:DateEnd) ';
   end;

  if RetSelNakl.Tara then
   begin
    fmNaklP_.WindowState := wsMaximized;
    fmNaklP_.lTara := True;
    fmNaklP_.Width := WidthWithTara;
    if Length(TmpSql)>0 then
     TmpSql:=TmpSql+' and ';
    TmpSql:=TmpSql+' ((exists(SELECT *        '+
                   '   FROM PrihodTara '+
                   '   WHERE PrihodTara.NaklNo = NaklP.NaklNo)) or (not exists(SELECT * FROM Prihod WHERE Prihod.NaklNo=NaklP.NaklNo))) ';
   end
  else
   begin
    fmNaklP_.RxDBGrid1.Columns[8].Visible := False;
    fmNaklP_.RxDBGrid1.Columns[9].Visible := False;
    fmNaklP_.RxDBGrid1.Columns[10].Visible := False;
    fmNaklP_.Width := WidthWithOutTara;
    fmNaklP_.lTara := False;

    if Length(TmpSql)>0 then
     TmpSql:=TmpSql+' and ';
    TmpSql:=TmpSql+' (exists(SELECT *        '+
                   '   FROM Prihod '+
                   '   WHERE Prihod.NaklNo = NaklP.NaklNo))';
   end;

 //
 if Length(TmpSql)>0 then
  fmNaklP_.quNaklP.MacroByName('_where').AsString:=TmpSQL;
 fmNaklP_.quNaklP.Prepare;
 fmNaklP_.quNaklP.MacroByName('_ToArh').AsString:='0';
 if (RetSelNakl.DateBegin>0) then
  begin
   fmNaklP_.quNaklP.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
   fmNaklP_.quNaklP.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
  end;
 fmNaklP_.quUsers.Open;
 fmNaklP_.quVidNaklP.Open;
 fmNaklP_.quSkladS.Open;
 fmNaklP_.quNaklP.Open;
 fmNaklP_.quNaklP.Last;
 Screen.Cursor:=crDefault;
 fmNaklP_.ShowModal
 finally
 Screen.Cursor:=crDefault;
 fmNaklP_.quNaklP.Close;
 fmNaklP_.quSklads.Close;
 fmNaklP_.quVidNaklP.Close;
 fmNaklP_.quUsers.Close;
 fmNaklP_.Free;
 end;
end;

procedure EditNaklPEx(NaklNo:integer);
begin
 Screen.Cursor:=crHourGlass;

 fmNaklP_:=TfmNaklP_.Create(Application);
 try
 fmNaklP_.quNaklP.MacroByName('_where').AsString:='NaklP.NaklNo='+IntToStr(NaklNo);
 fmNaklP_.quNaklP.Prepare;
 fmNaklP_.quNaklP.MacroByName('_ToArh').AsString:='0';
 fmNaklP_.quUsers.Open;
 fmNaklP_.quVidNaklP.Open;
 fmNaklP_.quSkladS.Open;
 fmNaklP_.quNaklP.Open;
 Screen.Cursor:=crDefault;
 EditNaklP;
 finally
 Screen.Cursor:=crDefault;
 fmNaklP_.quNaklP.Close;
 fmNaklP_.quSklads.Close;
 fmNaklP_.quVidNaklP.Close;
 fmNaklP_.quUsers.Close;
 fmNaklP_.Free;
 end;
end;


procedure TfmNaklP_.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 NaklNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quNaklPNaklNo.AsInteger;
 quNaklP.Close;
 case ACol of
  0:quNaklP.MacroByName('_order').AsString:='NaklP.NaklNo';
  1:quNaklP.MacroByName('_order').AsString:='NaklP.Nom,NaklP.DateNakl';
  2:quNaklP.MacroByName('_order').AsString:='NaklP.Buh,NaklP.DateNakl,Post.Name';
  3:quNaklP.MacroByName('_order').AsString:='NaklP.DateNakl,Post.Name';
  4:quNaklP.MacroByName('_order').AsString:='Post.Name,NaklP.DateNakl';
  5:quNaklP.MacroByName('_order').AsString:='NaklP.Summa';
  6:quNaklP.MacroByName('_order').AsString:='NaklP.SummaDolg';
  7:quNaklP.MacroByName('_order').AsString:='NaklP.SummaTara';
  8:quNaklP.MacroByName('_order').AsString:='NomHodka';
  9:quNaklP.MacroByName('_order').AsString:='DateHodka';
  10:quNaklP.MacroByName('_order').AsString:='CarName';
  11:quNaklP.MacroByName('_order').AsString:='NaklP.Ask,NaklP.DateNakl';
  13:quNaklP.MacroByName('_order').AsString:='AddressPost.Address,Post.Name,NaklP.DateNakl';
  14:quNaklP.MacroByName('_order').AsString:='NomInput, NaklP.NaklNo';
  15:quNaklP.MacroByName('_order').AsString:='DateInput, NaklP.NaklNo';

 end;
 quNaklP.Open;
 quNaklP.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmNaklP_.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=quNaklP.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end;
end;

procedure TfmNaklP_.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 s:string;
 NaklNo:integer;

begin
 case Key of
  VK_RETURN:begin
             EditNaklP;
             Key:=0;
            end;
  VK_DELETE:begin
             if quNaklPCountFoto.AsInteger > 0 then begin
               Application.MessageBox('К накладной добавлены фото. Удаление невозможно!','Информация',MB_OK);
               exit;
             end;
             Key:=0;
             if (not fmNaklP_.EnableEditNaklP) then
              Exit;
             if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
              begin
               NaklNo:=quNaklPNaklNo.AsInteger;
               S:='Удалена накладная №'+quNaklPNom.AsString+' от'+
                  quNaklPDateNakl.AsString+' '+quNaklPName.AsString;

               try
               quNaklP.Delete;
               WriteHistoryDoc(1,NaklNo,S,4);
               except
                Application.MessageBox('Удаление накладной не удалось!','Информация',MB_OK)
               end;
             end;
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmNaklP_.RxDBGrid1DblClick(Sender: TObject);
begin
 EditNaklP;
end;

procedure TfmNaklP_.bbPrintClick(Sender: TObject);
var
 i:integer;
 ListNakl:TStringList;
begin
 i:=SelectItem('Печать',['Приходная','Корректировки НДС','Список товара','Список тары','Список накладных','Расходная','Расходная налоговая','Приходная оборудование']);
 case i of
  0: PrintNaklP(quNaklPNaklNo.AsInteger);//PrintNaklPNew(quNaklPNaklNo.AsInteger);
  1: PrintNaklRetNds2011Prihod(quNaklPNaklNo.AsInteger);//PrintRetNaklNDS(quNaklPNaklNo.AsInteger);
  2:begin
     ListNakl:=TStringList.Create;
     try
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       quNaklP.Bookmark:=RxDBGrid1.SelectedRows[i];
       ListNakl.Add(quNaklPNaklNo.AsString);
      end;
     PrintNaklPList(ListNakl);
     finally
     ListNakl.Free;
     end;
    end;
  3:begin
     ListNakl:=TStringList.Create;
     try
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       quNaklP.Bookmark:=RxDBGrid1.SelectedRows[i];
       ListNakl.Add(quNaklPNaklNo.AsString);
      end;
     PrintNaklPListTara(ListNakl);
     finally
     ListNakl.Free;
     end;
    end;
  4:begin
     qrNaklPList:=TqrNaklPList.Create(Application);
     try
     qrNaklPList.Preview;
     finally
     qrNaklPList.Free;
     end;
    end;
   5:PrintNaklPAsNaklRTara(quNaklPNaklNo.AsInteger);
   6:PrintNaklPAsNaklRNaklogTara(quNaklPNaklNo.AsInteger);
   7:PrintNaklPEquipment(quNaklPNaklNo.AsInteger);
 end;
end;

procedure TfmNaklP_.quNaklPBeforeDelete(DataSet: TDataSet);
begin
 UpdateNaklP.Apply(ukDelete);
end;

procedure TfmNaklP_.quNaklPCalcFields(DataSet: TDataSet);
begin
 quNaklPAllSumma.AsFloat:=quNaklPSumma.AsFloat+quNaklPSummaTara.AsFloat;
end;

procedure TfmNaklP_.quNaklPLockedChange(Sender: TField);
begin
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (not dmDataModule.quGetUsersEnableUnlock.AsBoolean) and
    (not quNaklPLocked.AsBoolean) then
  begin
   quNaklP.RevertRecord;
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
   quNaklP.RevertRecord;
   quWork.Close;
   exit;
  end;

 quNaklPUserNoLocked.AsInteger:=data.UserNo;
 quNaklPColorLocked.AsInteger:=quWork.FieldByName('ColorLocked').AsInteger;
 quWork.Close;
end;

procedure TfmNaklP_.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (not Highlight) and
    (quNaklPLocked.AsBoolean) then
  begin
    AFont.Color:=quNaklPColorLocked.AsInteger;
  end;
end;

procedure TfmNaklP_.N3Click(Sender: TObject);
begin
// PrintNaklPNew(quNaklPNaklNo.AsInteger);
 PrintNaklP(quNaklPNaklNo.AsInteger);
 end;

procedure TfmNaklP_.N4Click(Sender: TObject);
begin
 //PrintRetNaklNDS(quNaklPNaklNo.AsInteger);
 PrintNaklRetNds2011Prihod(quNaklPNaklNo.AsInteger);
end;

procedure TfmNaklP_.N1Click(Sender: TObject);
begin
 EditHistoryDoc(1,fmNaklP_.quNaklPNaklNo.AsInteger);
end;

procedure TfmNaklP_.N5Click(Sender: TObject);
begin
 quNaklP.Edit;
 quNaklPToArh.AsBoolean:=not quNaklPToArh.AsBoolean;
 if quNaklPToArh.AsBoolean then
  quNaklPDateToArh.AsDateTime:=Date();
 quNaklP.Post;
 RxDBGrid1.SelectedRows.CurrentRowSelected:=quNaklPToArh.AsBoolean;
end;

procedure TfmNaklP_.PopupMenu1Popup(Sender: TObject);
begin
 if quNaklPToArh.AsBoolean then
  N5.Caption:='Снять пометку "В архив"'
 else
  N5.Caption:='"В архив"';
end;

procedure TfmNaklP_.N6Click(Sender: TObject);
begin
 InfoPlat(2,quNaklPNaklNo.AsInteger);
end;

procedure TfmNaklP_.quNaklPBeforePost(DataSet: TDataSet);
begin
 if quNaklP.State=dsInsert then
  UpdateNaklP.Apply(ukInsert)
 else
  UpdateNaklP.Apply(ukModify);

end;

procedure TfmNaklP_.quNaklPDateNaklChange(Sender: TField);
var
 i:integer;
begin
 i:=GetInfoDay(fmNaklP_.quNaklPDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   fmNaklP_.quNaklP.RevertRecord;
  end;
end;

procedure TfmNaklP_.N7Click(Sender: TObject);
var
 Period:TPeriodDate;
 RetExpeditor : TRetExpeditor;
 HodkaNo,i : integer;
 NaklNo:integer;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 RetExpeditor := Expeditors(True);
 if RetExpeditor.ExpeditorNo = 0 then Exit;

 HodkaNo := SelectHodki(Period[1], Period[2], RetExpeditor.ExpeditorNo,RetExpeditor.ExpeditorName );
 if HodkaNo = -1 then Exit;

 if RxDBGrid1.SelectedRows.Count>0 then
     begin
      for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
       begin
         quNaklP.Bookmark:=RxDBGrid1.SelectedRows[i];
         AddDocToDoc(HodkaNo,quNaklPNaklNo.AsInteger);
       end;
     end else AddDocToDoc(HodkaNo,quNaklPNaklNo.AsInteger);
 Screen.Cursor:=crHourGlass;
 NaklNo:=quNaklPNaklNo.AsInteger;
 quNaklP.Close;
 quNaklP.Open;
 quNaklP.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;


//quInsertDocToDoc

procedure TfmNaklP_.AddDocToDoc(HodkaNo, NaklNo: Integer);
begin
  quDeleteDocToDoc.Close;
  quDeleteDocToDoc.ParamByName('NaklNo').AsInteger := NaklNo;
  quDeleteDocToDoc.ExecSQL;
  quDeleteDocToDoc.Close;
  quInsertDocToDoc.Close;
  quInsertDocToDoc.ParamByName('HodkaNo').AsInteger := HodkaNo;
  quInsertDocToDoc.ParamByName('NaklNo').AsInteger := NaklNo;
  quInsertDocToDoc.ExecSQL;
  quInsertDocToDoc.Close;
end;

procedure TfmNaklP_.RxDBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
 case DataCol of
  11: if quNaklPAsk.AsBoolean then
   begin
    RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmHelp);
   end;
  12: if (quNaklPCountFoto.AsInteger > 0) then
   begin
    RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmATTACH);      //bmATTACH
   end;
 end;
end;

procedure TfmNaklP_.FormCreate(Sender: TObject);
begin
 bmHelp:=TBitmap.Create;
 bmHelp.LoadFromResourceName(HInstance,'BM_HELP');
 bmATTACH:=TBitmap.Create;
 bmATTACH.LoadFromResourceName(HInstance,'BM_ATTACH');
end;

procedure TfmNaklP_.FormDestroy(Sender: TObject);
begin
 bmHelp.Free;
 bmATTACH.Free;
end;

procedure TfmNaklP_.N8Click(Sender: TObject);
var i : integer;
    RetSelNakl:TRetSelNakl;
begin
 if Application.MessageBox('Вы уверены, копировать?','Копирование в расходную накалдную', MB_YESNO ) = IDYES then
 begin
 i:=GetInfoDay(fmNaklP_.quNaklPDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('Копирование невозможно! День не открыт!')
   else
    ShowMessage('Копирование невозможно! День закрыт!');
  end
 else
  begin
   CopyNaklPToNaklR(quNaklPNaklNo.AsInteger);
   RetSelNakl.Tara:=False; 
   RetSelNakl.DateBegin:=Date();
   RetSelNakl.DateEnd:=Date();
   RetSelNakl.TipTaraNo := 0;
   RetSelNakl.TipQueryNo := 0;
   RetSelNakl.PostNo:=0;
   NaklR(RetSelNakl);

  end;
 end;
end;

procedure TfmNaklP_.N9Click(Sender: TObject);
var RetSelAct : TRetSelAct;
    i: integer;
begin
 if Application.MessageBox('Вы уверены, копировать?','Копировать в акт списания', MB_YESNO ) = IDYES then
 begin
 i:=GetInfoDay(fmNaklP_.quNaklPDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('Копирование невозможно! День не открыт!')
   else
    ShowMessage('Копирование невозможно! День закрыт!');
  end
 else
  begin
    spCopyNaklPToActTovarM.Close;
    spCopyNaklPToActTovarM.ParamByName('@NaklNo').AsInteger := quNaklPNaklNo.AsInteger;
    spCopyNaklPToActTovarM.ParamByName('@Tip').AsInteger := 2; // Акт списания
    spCopyNaklPToActTovarM.ExecProc;
    RetSelAct.DateBegin:=0;
    RetSelAct.DateEnd:=0;
    RetSelAct.OtdelNo:=0;
    RetSelAct.TaraOtdelNo:=0;
    RetSelAct.ActNo :=  spCopyNaklPToActTovarM.ParamByName('Result').AsInteger;
    ActTovar(2, RetSelAct);
  end;
 end;
end;


procedure TfmNaklP_.quNaklPAfterEdit(DataSet: TDataSet);
begin
 Locked_OldValue  := quNaklPLocked.AsBoolean;
 DateNakl_OldValue:= quNaklPDateNakl.AsDateTime;
 PostNo_OldValue  := quNaklPPostNo.AsInteger;
 PostName_OldValue:= quNaklPName.AsString;
 BuhName_OldValue := quNaklPBuhName.AsString;
end;

procedure TfmNaklP_.quNaklPAfterPost(DataSet: TDataSet);
begin
  if (Locked_OldValue <> quNaklPLocked.NewValue) and (quNaklPLocked.NewValue = false) then
      begin
        with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                           ' VALUES(1, :DocNo, :Spravka,:UserNo, :TipChange)');
            quWork.Prepare;
            quWork.ParamByName('DocNo').AsInteger := quNaklPNaklNo.AsInteger;
            quWork.ParamByName('Spravka').AsString := 'Разблокирована ' ;
            quWork.ParamByName('TipChange').AsInteger := 8;;
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
          end;
      end;

  if DateNakl_OldValue <> quNaklPDateNakl.NewValue then
      begin
        with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                           ' VALUES(1, :DocNo, :Spravka,:UserNo, 6)');
            quWork.Prepare;
            quWork.ParamByName('DocNo').AsInteger := quNaklPNaklNo.AsInteger;
            quWork.ParamByName('Spravka').AsString := 'Изменена дата документа с '+DateToStr(DateNakl_OldValue)+
                                                      ' на '+quNaklPDateNakl.AsString;
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
          end;
      end;

  if PostNo_OldValue <> quNaklPPostNo.NewValue then
      begin
        with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                           ' VALUES(1, :DocNo, :Spravka,:UserNo, 9)');
            quWork.Prepare;
            quWork.ParamByName('DocNo').AsInteger := quNaklPNaklNo.AsInteger;
            quWork.ParamByName('Spravka').AsString := 'Изменен поставщик с <'+ PostName_OldValue+'> (код '+IntToStr(PostNo_OldValue)+') '+
                                                      ' на <'+quNaklPName.AsString+'> (код '+quNaklPPostNo.AsString+')';
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
          end;
      end;

  if BuhName_OldValue <> quNaklPBuhName.AsString then
      begin
        with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                           ' VALUES(1, :DocNo, :Spravka,:UserNo, 10)');
            quWork.Prepare;
            quWork.ParamByName('DocNo').AsInteger := quNaklPNaklNo.AsInteger;
            quWork.ParamByName('Spravka').AsString := 'Изменен тип документа с '+ BuhName_OldValue+
                                                      ' на '+quNaklPBuhName.AsString;
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
          end;
      end;

  if (Locked_OldValue <> quNaklPLocked.NewValue) and (quNaklPLocked.NewValue = true) then
      begin
        with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo, TipChange) '+
                           ' VALUES(1, :DocNo, :Spravka,:UserNo, :TipChange)');
            quWork.Prepare;
            quWork.ParamByName('DocNo').AsInteger := quNaklPNaklNo.AsInteger;
            quWork.ParamByName('Spravka').AsString := 'Заблокирована ' ;
            quWork.ParamByName('TipChange').AsInteger := 8;;
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
          end;
      end;

end;

function TfmNaklP_.EnableEditNaklP:Boolean;
begin
 dmDataModule.quGetUsers.close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 EnableEditNaklP:= dmDataModule.quGetUsersEnableEditNaklP.AsBoolean;
 dmDataModule.quGetUsers.close;
end;

procedure TfmNaklP_.N10Click(Sender: TObject);
begin
 ShowDocFoto(1,quNaklPNaklNo.AsInteger,'', (GetInfoDay(fmNaklP_.quNaklPDateNakl.AsDateTime)=0) and fmNaklP_.EnableEditNaklP);

end;

procedure TfmNaklP_.quNaklPAddressNoChange(Sender: TField);
begin
 quNaklPAddress.AsString:= quAddressPostAddress.AsString;
end;

procedure NaklP2(NaklNo:Integer;fTara:boolean);
var
 TmpSql:string;
begin
 Screen.Cursor:=crHourGlass;

 fmNaklP_:=TfmNaklP_.Create(Application);
 try
 if Data.CodeAccess<>1 then
  begin
//   fmNaklP_.N1.Enabled:=False;
   fmNaklP_.N5.Enabled:=False;
   fmNaklP_.N8.Enabled:=False;
   fmNaklP_.N9.Enabled:=False;
  end;

 TmpSql:='(NaklP.NaklNo='+IntToStr(NaklNo)+')';

 fmNaklP_.lTara := fTara;
 fmNaklP_.Width := WidthWithTara;
 fmNaklP_.WindowState := wsNormal;

 if Length(TmpSql)>0 then
  fmNaklP_.quNaklP.MacroByName('_where').AsString:=TmpSQL;
 fmNaklP_.quNaklP.Prepare;
 fmNaklP_.quNaklP.MacroByName('_ToArh').AsString:='0';

 fmNaklP_.quUsers.Open;
 fmNaklP_.quVidNaklP.Open;
 fmNaklP_.quSkladS.Open;
 fmNaklP_.quNaklP.Open;
 fmNaklP_.quNaklP.Last;
 Screen.Cursor:=crDefault;
 fmNaklP_.ShowModal
 finally
 Screen.Cursor:=crDefault;
 fmNaklP_.quNaklP.Close;
 fmNaklP_.quSklads.Close;
 fmNaklP_.quVidNaklP.Close;
 fmNaklP_.quUsers.Close;
 fmNaklP_.Free;
 end;
end;

end.
