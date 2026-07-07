unit EditActTovar0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBCtrls, StdCtrls, Mask, ExtCtrls, Db, DBTables, RxQuery, ActnList,
  Grids, DBGrids, RXDBCtrl, ComCtrls, ToolWin, Menus, frxDBSet,
  frxClass;

type
  TfmEditActTovar = class(TForm)
    ActionList1: TActionList;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    acExit: TAction;
    quActTovarD: TRxQuery;
    dsActTovarD: TDataSource;
    Panel1: TPanel;
    deNom: TDBEdit;
    deDateAct: TDBEdit;
    deSpravka: TDBEdit;
    deSummaIn: TDBEdit;
    deSummaOut: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lcOtdelName: TDBLookupComboBox;
    quActTovarDActNo: TIntegerField;
    quActTovarDDetailNo: TSmallintField;
    quActTovarDTovarNo: TSmallintField;
    quActTovarDKol: TBCDField;
    quActTovarDPriceIn: TBCDField;
    quActTovarDPriceOut: TBCDField;
    quActTovarDNameTovar: TStringField;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    ToolButton1: TToolButton;
    acExitOK: TAction;
    ToolButton2: TToolButton;
    UpdateActTovarD: TUpdateSQL;
    acAddTovar: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    acDelTovar: TAction;
    N2: TMenuItem;
    quActTovarDPartyNo: TStringField;
    quWork: TQuery;
    acPrint: TAction;
    ToolButton3: TToolButton;
    quActTovarDPriceInWithoutNDS: TFloatField;
    lAuto: TLabel;
    PageControl1: TPageControl;
    tsTovar: TTabSheet;
    tsTara: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    RxDBGrid2: TRxDBGrid;
    quActTovarDTara: TRxQuery;
    dsActTovarDTara: TDataSource;
    UpdateActTovarDTara: TUpdateSQL;
    quActTovarDTaraActNo: TIntegerField;
    quActTovarDTaraDetailNo: TSmallintField;
    quActTovarDTaraKol: TBCDField;
    quActTovarDTaraTaraNo: TSmallintField;
    quActTovarDTaraPriceIn: TBCDField;
    quActTovarDTaraPriceOut: TBCDField;
    quActTovarDTaraNameTara: TStringField;
    acAddTara: TAction;
    Panel2: TPanel;
    lcTaraOtdelName: TDBLookupComboBox;
    Label7: TLabel;
    PopupMenu2: TPopupMenu;
    N3: TMenuItem;
    acDelTara: TAction;
    N4: TMenuItem;
    Label8: TLabel;
    deActNo: TDBEdit;
    quActTovarDTipNDS: TSmallintField;
    quActTovarDNameTipNDS: TStringField;
    quActTovarDTaraTipNDS: TSmallintField;
    quActTovarDTaraNameTipNDS: TStringField;
    procedure SetReadOnly(ReadOnly:boolean);
    procedure acExitExecute(Sender: TObject);
    procedure acExitOKExecute(Sender: TObject);
    procedure Panel1Enter(Sender: TObject);
    procedure quActTovarDBeforePost(DataSet: TDataSet);
    procedure acAddTovarExecute(Sender: TObject);
    procedure quActTovarDBeforeDelete(DataSet: TDataSet);
    procedure acDelTovarExecute(Sender: TObject);
    procedure quActTovarDAfterPost(DataSet: TDataSet);
    procedure acPrintExecute(Sender: TObject);
    procedure quActTovarDPriceInChange(Sender: TField);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure acAddTaraExecute(Sender: TObject);
    procedure quActTovarDTaraNewRecord(DataSet: TDataSet);
    procedure quActTovarDTaraBeforePost(DataSet: TDataSet);
    procedure quActTovarDTaraAfterPost(DataSet: TDataSet);
    procedure acDelTaraExecute(Sender: TObject);
    procedure Panel2Enter(Sender: TObject);
    procedure Panel2Exit(Sender: TObject);
    procedure quActTovarDTaraBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcOtdelNameEnter(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure quActTovarDAfterEdit(DataSet: TDataSet);
    procedure quActTovarDTaraAfterEdit(DataSet: TDataSet);
  private
    DayClosed : Boolean;
    Act_OldValue, ActTara_OldValue : currency;
    EnableEdit:boolean;

    { Private declarations }
  public

    { Public declarations }
  end;

var
  fmEditActTovar: TfmEditActTovar;
  procedure EditActTovar;
implementation

uses data, ActTovarM0, Ostatok, PrintAct0, OstatokTaraForRashod0;

{$R *.DFM}
procedure EditActTovar;
begin
 fmEditActTovar:=TfmEditActTovar.Create(Application);
 fmEditActTovar.EnableEdit:=fmActTovar.EnableEditAct;

 try
 fmEditActTovar.quActTovarD.ParamByName('ActNo').AsInteger:=fmActTovar.quActTovarMActNo.AsInteger;
 fmEditActTovar.quActTovarD.Open;
 fmEditActTovar.quActTovarDTara.ParamByName('ActNo').AsInteger:=fmActTovar.quActTovarMActNo.AsInteger;
 fmEditActTovar.quActTovarDTara.Open;
 if fmActTovar.quActTovarMTip.AsInteger=1 then fmEditActTovar.Caption:='Акт оприходования излишков';
 if fmActTovar.quActTovarMTip.AsInteger=2 then fmEditActTovar.Caption:='Акт списания';

 fmEditActTovar.DayClosed :=GetInfoDay(fmActTovar.quActTovarMDateAct.AsDateTime)<>0;
 fmEditActTovar.SetReadOnly(fmEditActTovar.DayClosed or (not fmEditActTovar.EnableEdit));

 with fmEditActTovar do
  begin
    if fmActTovar.quActTovarMIsAuto.AsBoolean then
       begin

         lAuto.Caption := 'Сформирована автоматически';
         deNom.ReadOnly := True;
         deDateAct.ReadOnly := True;
         deSpravka.ReadOnly := True;
         lcOtdelName.ReadOnly := True;
         RxDBGrid1.ReadOnly := True  and (Data.CodeAccess<>1) or fmEditActTovar.DayClosed;
  //       acAddTovar.Enabled := False ;
  //       acDelTovar.Enabled := False ;
  //       acAddTara.Enabled := False;
  //       acDelTara.Enabled := False;
       end;
   RxDBGrid1.Columns[5].ReadOnly:=(Data.CodeAccess<>1);       //Номер партии
  end;
 // Проверка заркыт ли день и блокировка
// fmEditActTovar.DayClosed:=(GetInfoDay(fmActTovar.quActTovarMDateAct.AsDateTime)<>0);


 if fmEditActTovar.ShowModal=mrOk then
  begin
   if fmActTovar.quActTovarM.State in [dsInsert,dsEdit] then
    fmActTovar.quActTovarM.Post;
   if fmEditActTovar.quActTovarD.State in [dsInsert,dsEdit] then
    fmEditActTovar.quActTovarD.Post;
   if fmEditActTovar.quActTovarDTara.State in [dsInsert,dsEdit] then
    fmEditActTovar.quActTovarDTara.Post;
  end
 else
  begin
   if fmEditActTovar.quActTovarD.State in [dsInsert,dsEdit] then
    fmEditActTovar.quActTovarD.Cancel;
   if fmActTovar.quActTovarM.State in [dsInsert,dsEdit] then
    fmActTovar.quActTovarM.Cancel;
   if fmEditActTovar.quActTovarDTara.State in [dsInsert,dsEdit] then
    fmEditActTovar.quActTovarDTara.Cancel;
  end;
 finally
 fmEditActTovar.quActTovarD.Close;
 fmEditActTovar.quActTovarDTara.Close;
 fmEditActTovar.Free;
 end;
end;

procedure TfmEditActTovar.acExitExecute(Sender: TObject);
begin
 fmEditActTovar.Close;
end;

procedure TfmEditActTovar.acExitOKExecute(Sender: TObject);
begin
 fmEditActTovar.Close;
 fmEditActTovar.ModalResult:=mrOk;
end;

procedure TfmEditActTovar.Panel1Enter(Sender: TObject);
begin
// lcOtdelName.ReadOnly:=not quActTovarD.IsEmpty;
end;

procedure TfmEditActTovar.quActTovarDBeforePost(DataSet: TDataSet);
begin
 quActTovarDActNo.AsInteger:=fmActTovar.quActTovarMActNo.AsInteger;
 if quActTovarD.State=dsInsert then
  begin
   if fmActTovar.quActTovarM.State in [dsInsert,dsEdit] then
      fmActTovar.quActTovarM.Post;
   fmActTovar.quWork.Close;
   fmActTovar.quWork.SQL.Clear;
   fmActTovar.quWork.SQL.Add('select MAX(DetailNo) from ActTovarD where ActNo=:ActNo');
   fmActTovar.quWork.ParamByName('ActNo').AsInteger:=fmActTovar.quActTovarMActNo.AsInteger;
   fmActTovar.quWork.Open;
   quActTovarDDetailNo.AsInteger:=fmActTovar.quWork.Fields[0].AsInteger+1;
   fmActTovar.quWork.Close;
   UpdateActTovarD.Apply(ukInsert);

   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (12, :NaklNo, :Spravka, :UserNo,1)')  ;
   quWork.ParamByName('NaklNo').AsInteger:=quActTovarDActNo.AsInteger;
   quWork.ParamByName('Spravka').AsString:='Добавлена строка №'+ quActTovarDDetailNo.AsString+ '  '+quActTovarDNameTovar.AsString+
                                           ' (код '+quActTovarDTovarNo.AsString+')'+ '   Кол-во '+quActTovarDKol.AsString;
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.ExecSQL;
   quWork.Close;

  end
 else
  begin
   UpdateActTovarD.Apply(ukModify);

   if (Act_OldValue <> quActTovarDKol.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (12, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quActTovarDActNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка №'+ quActTovarDDetailNo.AsString+ '  '+quActTovarDNameTovar.AsString+
                                             ' (код '+quActTovarDTovarNo.AsString+')'+
                                             '   Кол-во c '+ FloatToStr(Act_OldValue)+ ' на '+quActTovarDKol.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end

  end;
end;

procedure TfmEditActTovar.acAddTovarExecute(Sender: TObject);
var
 ListTovar:TList;
 i, TipDoc:integer;
 Ost:TOstRet;
begin
if not DayClosed then
begin
 if fmActTovar.quActTovarM.State in [dsInsert,dsEdit] then
  fmActTovar.quActTovarM.Post;
 ListTovar:=TList.Create;
 try
 if (fmActTovar.quActTovarMTip.AsInteger = 1) then
  TipDoc := 3
 else
  TipDoc := 4;
 GetOstatok(0,//quNaklRColnPrice.Asinteger,
            2,//  quNaklRServiceNo.AsInteger,
            fmActTovar.quActTovarMOtdelNo.AsInteger,
            1,
            0,
            False,
            TipDoc,
            ListTovar);
 for i:=0 to ListTovar.Count-1 do
  begin
   Ost:=POstRet(ListTovar[i])^;
   if (Ost.TovarNo<>0) and (Ost.Kol > 0) then
    begin
     quActTovarD.Append;
     quActTovarDTovarNo.AsInteger:=Ost.TovarNo;
     quActTovarDTipNDS.AsInteger:=Ost.TipNDS;
     quActTovarDNameTovar.AsString:=Ost.NameTovar;
     quActTovarDKol.AsFloat:=Ost.Kol;
     quActTovarDPriceOut.AsFloat:=Ost.Price;
     quActTovarDPriceIn.AsFloat:=Ost.AvgPriceIn;
//     quActTovarDPriceInWithoutNDS.AsFloat:= Ost.AvgPriceIn/ (100+Ost.TipNDSValue)*100;
     quActTovarDPartyNo.AsString:=Ost.PartyNo;
     quActTovarD.Post;
    end;
  end;
 finally
 for i:=0 to ListTovar.Count-1 do
  FreeMem(POstRet(ListTovar[i]));
 ListTovar.Free;
 end
end;
end;

procedure TfmEditActTovar.quActTovarDBeforeDelete(DataSet: TDataSet);
begin
 UpdateActTovarD.Apply(ukDelete);

 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (12, :NaklNo, :Spravka, :UserNo,2)')  ;
 quWork.ParamByName('NaklNo').AsInteger:=quActTovarDActNo.AsInteger;
 quWork.ParamByName('Spravka').AsString:='Удалена строка №'+ quActTovarDDetailNo.AsString+ '  '+quActTovarDNameTovar.AsString+
                                         ' (код '+quActTovarDTovarNo.AsString+')'+'   Кол-во '+quActTovarDKol.AsString;
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.ExecSQL;
 quWork.Close;

end;

procedure TfmEditActTovar.acDelTovarExecute(Sender: TObject);
begin
if not DayClosed then
 if Application.MessageBox('Вы уверены?','Удаление?',MB_YESNO)=ID_YES then
  quActTovarD.Delete;
end;

procedure TfmEditActTovar.quActTovarDAfterPost(DataSet: TDataSet);
begin
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT SummaOut,SummaIn '+
                'FROM ActTovarM '+
                'WHERE ActNo=:ActNo');
 quWork.ParamByName('ActNo').AsInteger:=quActTovarDActNo.AsInteger;
 quWork.Open;
 fmActTovar.quActTovarM.Edit;
 fmActTovar.quActTovarMSummaIn.AsCurrency:=quWork.FieldByName('SummaIn').AsCurrency;
 fmActTovar.quActTovarMSummaOut.AsCurrency:=quWork.FieldByName('SummaOut').AsCurrency;
 fmActTovar.quActTovarM.Post;
 quWork.Close;
end;

procedure TfmEditActTovar.acPrintExecute(Sender: TObject);
begin
 PrintActTovar(fmActTovar.quActTovarMActNo.AsInteger);
end;

procedure TfmEditActTovar.quActTovarDPriceInChange(Sender: TField);
begin
// quActTovarDPriceInWithoutNDS.AsCurrency:=quActTovarDPriceIn.AsCurrency/(100+quActTovarDTipNDSValue.AsCurrency)*100;
end;

procedure TfmEditActTovar.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 DetailNo:SmallInt;
begin
 DetailNo:=quActTovarDDetailNo.AsInteger;
 quActTovarD.Close;
 case ACol of
  0:quActTovarD.MacroByName('_order').AsString:='DetailNo';
  1:quActTovarD.MacroByName('_order').AsString:='NameTovar';
  2:quActTovarD.MacroByName('_order').AsString:='Kol';
  3:quActTovarD.MacroByName('_order').AsString:='PriceOut';
  4:quActTovarD.MacroByName('_order').AsString:='PriceIn';
  5:quActTovarD.MacroByName('_order').AsString:='PriceInWithOutNDS';
  6:quActTovarD.MacroByName('_order').AsString:='PartyNo,NameTovar';
 end;
 quActTovarD.Open;
 quActTovarD.Locate('DetailNo',DetailNo,[]);
end;

procedure TfmEditActTovar.acAddTaraExecute(Sender: TObject);
var
 RetOstTara:TRetOstTara;
begin
if not DayClosed then
begin
 if fmActTovar.quActTovarMTaraOtdelNo.AsInteger=0 then
  begin
   ShowMessage('Укажите тарный склад!');
   exit;
  end;
 RetOstTara:=OstatokTaraForRashod(fmActTovar.quActTovarMTaraOtdelNo.AsInteger);
 if (RetOstTara.TaraNo<>0) and
    (RetOstTara.Kol<>0) then
  begin
   quActTovarDTara.Append;
   quActTovarDTaraTaraNo.AsInteger:=RetOstTara.TaraNo;
   quActTovarDTaraKol.AsCurrency:=RetOstTara.Kol;
   quActTovarDTaraNameTara.AsString:=RetOstTara.NameTara;
   quActTovarDTaraPriceIn.AsCurrency:=RetOstTara.Price;
   quActTovarDTaraPriceOut.AsCurrency:=RetOstTara.Price;
   quActTovarDTaraTipNDS.AsInteger:=RetOstTara.TipNDS;
   quActTovarDTara.Post;
  end;
end;
end;

procedure TfmEditActTovar.quActTovarDTaraNewRecord(DataSet: TDataSet);
begin
 quActTovarDTaraActNo.AsInteger:=fmActTovar.quActTovarMActNo.AsInteger;
end;

procedure TfmEditActTovar.quActTovarDTaraBeforePost(DataSet: TDataSet);
begin
 if quActTovarDTara.State=dsInsert then
  begin
   fmActTovar.quWork.Close;
   fmActTovar.quWork.SQL.Clear;
   fmActTovar.quWork.SQL.Add('select MAX(DetailNo) from ActTovarDTara where ActNo=:ActNo');
   fmActTovar.quWork.ParamByName('ActNo').AsInteger:=fmActTovar.quActTovarMActNo.AsInteger;
   fmActTovar.quWork.Open;
   quActTovarDTaraDetailNo.AsInteger:=fmActTovar.quWork.Fields[0].AsInteger+1;
   fmActTovar.quWork.Close;
   UpdateActTovarDTara.Apply(ukInsert);

   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (12, :NaklNo, :Spravka, :UserNo,1)')  ;
   quWork.ParamByName('NaklNo').AsInteger:=quActTovarDTaraActNo.AsInteger;
   quWork.ParamByName('Spravka').AsString:='Добавлена строка тары №'+ quActTovarDTaraDetailNo.AsString+ '  '+quActTovarDTaraNameTara.AsString+
                                           ' (код '+quActTovarDTaraTaraNo.AsString+')'+ '   Кол-во '+quActTovarDTaraKol.AsString;
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.ExecSQL;
   quWork.Close;

  end
 else
  begin
   UpdateActTovarDTara.Apply(ukModify);
   if (ActTara_OldValue <> quActTovarDTaraKol.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (12, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quActTovarDTaraActNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка тары №'+ quActTovarDTaraDetailNo.AsString+ '  '+quActTovarDTaraNameTara.AsString+
                                             ' (код '+quActTovarDTaraTaraNo.AsString+')'+
                                             '   Кол-во c '+ FloatToStr(ActTara_OldValue)+ ' на '+quActTovarDTaraKol.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end

  end;
end;

procedure TfmEditActTovar.quActTovarDTaraAfterPost(DataSet: TDataSet);
begin
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT SummaOut,SummaIn '+
                'FROM ActTovarM '+
                'WHERE ActNo=:ActNo');
 quWork.ParamByName('ActNo').AsInteger:=fmActTovar.quActTovarMActNo.AsInteger;
 quWork.Open;
 fmActTovar.quActTovarM.Edit;
 fmActTovar.quActTovarMSummaIn.AsCurrency:=quWork.FieldByName('SummaIn').AsCurrency;
 fmActTovar.quActTovarMSummaOut.AsCurrency:=quWork.FieldByName('SummaOut').AsCurrency;
 fmActTovar.quActTovarM.Post;
 quWork.Close;
end;

procedure TfmEditActTovar.acDelTaraExecute(Sender: TObject);
begin
 if not DayClosed then
 if Application.MessageBox('Вы уверены?','Удаление?',MB_YESNO)=ID_YES then
  quActTovarDTara.Delete;
end;

procedure TfmEditActTovar.Panel2Enter(Sender: TObject);
begin
 lcTaraOtdelName.ReadOnly:=not quActTovarDTara.IsEmpty;
end;

procedure TfmEditActTovar.Panel2Exit(Sender: TObject);
begin
 if fmActTovar.quActTovarM.State in [dsInsert,dsEdit] then
  fmActTovar.quActTovarM.Post;
 DayClosed :=GetInfoDay(fmActTovar.quActTovarMDateAct.AsDateTime)<>0;
 SetReadOnly(DayClosed or (not fmEditActTovar.EnableEdit));
end;

procedure TfmEditActTovar.quActTovarDTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateActTovarDTara.Apply(ukDelete);
 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (12, :NaklNo, :Spravka, :UserNo,2)')  ;
 quWork.ParamByName('NaklNo').AsInteger:=quActTovarDTaraActNo.AsInteger;
 quWork.ParamByName('Spravka').AsString:='Удалена строка тары №'+ quActTovarDTaraDetailNo.AsString+ '  '+quActTovarDTaraNameTara.AsString+
                                         ' (код '+quActTovarDTaraTaraNo.AsString+')'+'   Кол-во '+quActTovarDTaraKol.AsString;
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.ExecSQL;
 quWork.Close;

end;

procedure TfmEditActTovar.RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if not DayClosed then
 if ((Key= VK_DOWN) or (Key = VK_INSERT)) and
    (quActTovarD.State in [dsInsert]) then
  begin
   acAddTovar.Execute;
   if quActTovarD.State=dsInsert then quActTovarD.Cancel;
  end;
end;
procedure TfmEditActTovar.SetReadOnly(ReadOnly:boolean);
begin
 deNom.ReadOnly := ReadOnly;
 RxDBGrid1.ReadOnly := ReadOnly;
 RxDBGrid2.ReadOnly := ReadOnly;
 deDateAct.ReadOnly := ReadOnly;
 deSpravka.ReadOnly := ReadOnly;
 deSummaIn.ReadOnly := ReadOnly;
 deSummaOut.ReadOnly := ReadOnly;
 lcOtdelName.ReadOnly := ReadOnly;
 lcTaraOtdelName.ReadOnly := ReadOnly;
 if data.CodeAccess = 1 then
  begin
   RxDBGrid1.Columns[6].ReadOnly := ReadOnly ;
   RxDBGrid2.Columns[5].ReadOnly := ReadOnly
  end
 else
  begin
   RxDBGrid1.Columns[6].ReadOnly := True; // Тип НДС
   RxDBGrid2.Columns[5].ReadOnly := True; // Тип НДС
  end;
 if (not fmEditActTovar.EnableEdit) then
  begin
   deNom.ReadOnly:=true;
   deDateAct.ReadOnly:=true;
   lcOtdelName.ReadOnly:=true;
   deSpravka.ReadOnly:=true;
   lcTaraOtdelName.ReadOnly:=true;
  end;

end;


procedure TfmEditActTovar.lcOtdelNameEnter(Sender: TObject);
begin
 lcOtdelName.ReadOnly := not quActTovarD.IsEmpty;
end;

procedure TfmEditActTovar.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acAddTovar.Enabled := (not DayClosed) and (not fmActTovar.quActTovarMIsAuto.AsBoolean) and EnableEdit;
 acDelTovar.Enabled := (not quActTovarD.IsEmpty) and (not DayClosed) and (not fmActTovar.quActTovarMIsAuto.AsBoolean)  and EnableEdit;
 acAddTara.Enabled  := (not DayClosed) and (not fmActTovar.quActTovarMIsAuto.AsBoolean)  and EnableEdit;
 acDelTara.Enabled  := (not quActTovarDTara.IsEmpty) and (not DayClosed) and (not fmActTovar.quActTovarMIsAuto.AsBoolean)  and EnableEdit;

end;

procedure TfmEditActTovar.quActTovarDAfterEdit(DataSet: TDataSet);
begin
  Act_OldValue :=  quActTovarDKol.AsCurrency;
end;

procedure TfmEditActTovar.quActTovarDTaraAfterEdit(DataSet: TDataSet);
begin
  ActTara_OldValue :=  quActTovarDTaraKol.AsCurrency;
end;

end.
