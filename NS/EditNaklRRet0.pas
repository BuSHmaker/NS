unit EditNaklRRet0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, RXDBCtrl, Grids, DBGrids, DBCtrls, StdCtrls,
  Mask, ExtCtrls, ActnList, DB, DBTables, Menus;

type
  TfmEditNaklRRet = class(TForm)
    Panel2: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    deNom: TDBEdit;
    deDateNakl: TDBEdit;
    deNamePost: TDBEdit;
    PageControl2: TPageControl;
    tsNaklRRetTovar: TTabSheet;
    DBGridNaklRRetTovar: TDBGrid;
    tsNaklRRetTara: TTabSheet;
    RxDBGrid3: TRxDBGrid;
    StatusBar1: TStatusBar;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    deSkladName: TDBEdit;
    deSkladNameTara: TDBEdit;
    deNameBuh: TDBEdit;
    Label1: TLabel;
    deSummaOut: TDBEdit;
    Label2: TLabel;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    quRashodRet: TQuery;
    quRashodTaraRet: TQuery;
    dsRashodRet: TDataSource;
    dsRashodTaraRet: TDataSource;
    quRashodRetNaklNo: TIntegerField;
    quRashodRetRasNo: TSmallintField;
    quRashodRetTovarNo: TSmallintField;
    quRashodRetKol: TBCDField;
    quRashodRetPartyNo: TStringField;
    quRashodRetNameTovar: TStringField;
    quRashodTaraRetNaklNo: TIntegerField;
    quRashodTaraRetRasNo: TSmallintField;
    quRashodTaraRetTaraNo: TSmallintField;
    quRashodTaraRetKol: TBCDField;
    quRashodTaraRetPrice: TBCDField;
    quRashodTaraRetNameTara: TStringField;
    quRashodTaraRetTipTara: TSmallintField;
    quRashodTaraRetNameTipTara: TStringField;
    deSpravka: TDBEdit;
    Label3: TLabel;
    acLockUnlock: TAction;
    cbLocked: TDBCheckBox;
    acPrintNakl: TAction;
    ToolButton2: TToolButton;
    quRashodRetPriceOut: TBCDField;
    deSummaTara: TDBEdit;
    deSummaTovar: TDBEdit;
    Label4: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    deUserName: TDBEdit;
    quRashodRetNom: TIntegerField;
    quRashodRetDateNakl: TDateTimeField;
    PopupMenu1: TPopupMenu;
    quNaklRPrintCorr: TQuery;
    quNaklRPrintCorrNaklNo: TIntegerField;
    quNaklRPrintCorrNom: TIntegerField;
    quNaklRPrintCorrDateNakl: TDateTimeField;
    acDelTovar: TAction;
    PopupMenu2: TPopupMenu;
    N1: TMenuItem;
    UpdateRashodRet: TUpdateSQL;
    quWork: TQuery;
    acDelTara: TAction;
    PopupMenu3: TPopupMenu;
    acDelTara1: TMenuItem;
    UpdateRashodTaraRet: TUpdateSQL;
    quRashodRetTaraNo: TSmallintField;
    quRashodRetExpDate: TDateTimeField;
    quRashodRetNameTara: TStringField;
    DBCheckBox1: TDBCheckBox;
    quRashodRetSeriesNumber: TStringField;
    quRashodRetInventoryNumber: TStringField;
    quRashodRetTipNDS: TSmallintField;
    quRashodRetNameTipNDS: TStringField;
    quRashodTaraRetTipNDS: TSmallintField;
    quRashodTaraRetNameTipNDS: TStringField;
    quNaklRPrintCorrNew: TQuery;
    quNaklRPrintCorrNewReestrNo: TIntegerField;
    quNaklRPrintCorrNewNalogNom: TStringField;
    quNaklRPrintCorrNewDateReestr: TDateTimeField;
    Label13: TLabel;
    lcSotrudName: TDBLookupComboBox;
    lcAddress: TDBLookupComboBox;
    procedure acExitExecute(Sender: TObject);
    procedure Panel2Exit(Sender: TObject);
    procedure acPrintNaklExecute(Sender: TObject);
    procedure PrintNaklRRetNDSClick(Sender: TObject);
    procedure PrintNaklRRetNDSClickNew(Sender: TObject);
    procedure acDelTovarExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure quRashodRetBeforeDelete(DataSet: TDataSet);
    procedure quRashodRetAfterPost(DataSet: TDataSet);
    procedure acDelTaraExecute(Sender: TObject);
    procedure quRashodTaraRetBeforeDelete(DataSet: TDataSet);
    procedure quRashodTaraRetAfterDelete(DataSet: TDataSet);
    procedure FormDestroy(Sender: TObject);
    procedure quRashodRetBeforePost(DataSet: TDataSet);
    procedure quRashodTaraRetBeforePost(DataSet: TDataSet);
    procedure lcSotrudNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    DayClosed:boolean;
    DTPrint:TDateTime;
    EnableEdit:boolean;
    procedure SetReadOnly(Value:boolean);
  public
    { Public declarations }
  end;

var
  fmEditNaklRRet: TfmEditNaklRRet;
  procedure EditNaklRRet;
implementation

uses NaklRRet0, data, PrintNakl2, qrRetNaklNds_Ras0, ObjectForRet, NaklNDS2011;

{$R *.dfm}
procedure EditNaklRRet;
var
 mi:TMenuItem;
begin
 fmEditNaklRRet:=TfmEditNaklRRet.Create(Application);
 fmEditNaklRRet.EnableEdit:=fmNaklRRet.EnableEditNaklRRet;
 try
 with fmEditNaklRRet do
  begin
   fmEditNaklRRet.DayClosed:=(GetInfoDay(fmNaklRRet.quNaklRRetDateNakl.AsDateTime)<>0);
   SetReadOnly(DayClosed or fmNaklRRet.quNaklRRetLocked.AsBoolean or (not fmEditNaklRRet.EnableEdit));
   DTPrint:=GetDateForPrintNalog;
   PopupMenu1.Items.Clear;

   if (fmNaklRRet.quNaklRRetDateNakl.AsDateTime <= DTPrint) then
    begin
    quNaklRPrintCorr.ParamByName('NaklNo').AsInteger:=fmNaklRRet.quNaklRRetNaklNo.AsInteger;
    quNaklRPrintCorr.Open;
    while not quNaklRPrintCorr.Eof do
     begin
      mi:=TMenuItem.Create(PopupMenu1);
      mi.Tag:=Integer(TPrintNaklRRetNDSNaklNo.Create(quNaklRPrintCorrNaklNo.AsInteger,fmNaklRRet.quNaklRRetNaklNo.AsInteger));
      mi.Caption:='Корректировка к накл. №'+quNaklRPrintCorrNom.AsString+' от '+quNaklRPrintCorrDateNakl.AsString;
      //mi.Tag:=quNaklRPrintCorrNaklNo.AsInteger;
      mi.OnClick:=PrintNaklRRetNDSClick;
      PopupMenu1.Items.Add(mi);
      quNaklRPrintCorr.Next;
     end;
    quNaklRPrintCorr.Close;
    end
   else
    begin
     quNaklRPrintCorrNew.ParamByName('NaklNo').AsInteger:=fmNaklRRet.quNaklRRetNaklNo.AsInteger;
     quNaklRPrintCorrNew.Open;
     while not quNaklRPrintCorrNew.Eof do
      begin
       mi:=TMenuItem.Create(PopupMenu1);
       mi.Tag:= quNaklRPrintCorrNewReestrNo.AsInteger;
       mi.Caption:='Корректировка №'+quNaklRPrintCorrNewNalogNom.AsString+' от '+quNaklRPrintCorrNewDateReestr.AsString;
       mi.OnClick:=PrintNaklRRetNDSClickNew;
       PopupMenu1.Items.Add(mi);
       quNaklRPrintCorrNew.Next;
      end;
     quNaklRPrintCorrNew.Close;
    end;

   quRashodRet.ParamByName('NaklNo').AsInteger:=fmNaklRRet.quNaklRRetNaklNo.AsInteger;
   quRashodRet.Open;
   quRashodTaraRet.ParamByName('NaklNo').AsInteger:=fmNaklRRet.quNaklRRetNaklNo.AsInteger;
   quRashodTaraRet.Open;
   fmNaklRRet.quAddressPost.Close;
   fmNaklRRet.quAddressPost.ParamByName('PostNo').AsInteger:=fmNaklRRet.quNaklRRetPostNo.AsInteger;
   fmNaklRRet.quAddressPost.Open;

   fmEditNaklRRet.ShowModal;
  end;
 finally
 fmEditNaklRRet.quRashodRet.Close;
 fmNaklRRet.quAddressPost.Close;
 fmEditNaklRRet.Free;
 end;
end;

procedure TfmEditNaklRRet.SetReadOnly(Value:boolean);
var i : smallint;
begin
 deNom.ReadOnly:=Value;
 deDateNakl.ReadOnly:=Value;
 lcAddress.ReadOnly:=Value;
 DBGridNaklRRetTovar.ReadOnly:=Value;
 RxDBGrid3.ReadOnly:=Value;
 lcSotrudName.ReadOnly:= Value;

 for i:=0 to DBGridNaklRRetTovar.Columns.Count-1 do
  if DBGridNaklRRetTovar.Columns[i].FieldName <> 'NameTipNDS' then
    DBGridNaklRRetTovar.Columns[i].ReadOnly := true;
 if data.CodeAccess = 1 then
  DBGridNaklRRetTovar.Columns[11].ReadOnly := Value
 else
  DBGridNaklRRetTovar.Columns[11].ReadOnly := True; // Тип НДС

 for i:=0 to RxDBGrid3.Columns.Count-1 do
  if RxDBGrid3.Columns[i].FieldName <> 'NameTipNDS' then
    RxDBGrid3.Columns[i].ReadOnly := true;
 if data.CodeAccess = 1 then
  RxDBGrid3.Columns[5].ReadOnly := Value
 else
  RxDBGrid3.Columns[5].ReadOnly := True; // Тип НДС

 if (not fmEditNaklRRet.EnableEdit) then
  begin
   deSpravka.ReadOnly:= true;
   cbLocked.ReadOnly:=true;
   DBCheckBox1.ReadOnly:=true;
  end;

 end;

procedure TfmEditNaklRRet.acExitExecute(Sender: TObject);
begin
 if fmNaklRRet.quNaklRRet.State in [dsInsert,dsEdit] then
  fmNaklRRet.quNaklRRet.Post;
 fmEditNaklRRet.Close;
end;


procedure TfmEditNaklRRet.Panel2Exit(Sender: TObject);
begin
 if fmNaklRRet.quNaklRRet.State in [dsInsert,dsEdit] then
  fmNaklRRet.quNaklRRet.Post;
 SetReadOnly(DayClosed or fmNaklRRet.quNaklRRetLocked.AsBoolean or (not fmEditNaklRRet.EnableEdit));
end;

procedure TfmEditNaklRRet.acPrintNaklExecute(Sender: TObject);
begin
 PrintNaklRRet(fmNaklRRet.quNaklRRetNaklNo.AsInteger);
end;

procedure TfmEditNaklRRet.PrintNaklRRetNDSClick(Sender: TObject);
begin
 //PrintRetNaklNDSRas(TMenuItem(Sender).Tag);
 PrintNaklNDSRet(TPrintNaklRRetNDSNaklNo(TMenuItem(Sender).Tag).NaklR_NaklNo,TPrintNaklRRetNDSNaklNo(TMenuItem(Sender).Tag).NaklrRet_NaklNo);
end;

procedure TfmEditNaklRRet.PrintNaklRRetNDSClickNew(Sender: TObject);
begin
 PrintNaklRetNds2011Svod(TMenuItem(Sender).Tag);
end;

procedure TfmEditNaklRRet.acDelTovarExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  quRashodRet.Delete;
end;

procedure TfmEditNaklRRet.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acDelTovar.Enabled:=(not quRashodRet.IsEmpty) and (not fmNaklRRet.quNaklRRetLocked.AsBoolean) and (not DayClosed) and fmEditNaklRRet.EnableEdit;
 acDelTara.Enabled:=(not quRashodTaraRet.IsEmpty) and (not fmNaklRRet.quNaklRRetLocked.AsBoolean) and (not DayClosed) and fmEditNaklRRet.EnableEdit;
end;

procedure TfmEditNaklRRet.quRashodRetBeforeDelete(DataSet: TDataSet);
begin
 UpdateRashodRet.Apply(ukDelete);
 quWork.SQL.Clear;

 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (11, :NaklNo, :Spravka, :UserNo,2)')  ;
 quWork.ParamByName('NaklNo').AsInteger:=quRashodRetNaklNo.AsInteger;
 quWork.ParamByName('Spravka').AsString:='Удалена строка №'+ quRashodRetRasNo.AsString+ '  '+quRashodRetNameTovar.AsString+
                                         ' (код '+quRashodRetTovarNo.AsString+')'+'   Кол-во '+quRashodRetKol.AsString;
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.ExecSQL;
 quWork.Close;
end;

procedure TfmEditNaklRRet.quRashodRetAfterPost(DataSet: TDataSet);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT SummaOut,SummaSaleTara,SummaRetTara FROM NaklRRet WHERE NaklNo=:NaklNo');
 quWork.ParamByName('NaklNo').AsInteger:=fmNaklRRet.quNaklRRetNaklNo.AsInteger;
 quWork.Open;
 fmNaklRRet.quNaklRRet.Edit;
 fmNaklRRet.quNaklRRetSummaOut.AsCurrency:=quWork.FieldByName('SummaOut').AsCurrency;
 fmNaklRRet.quNaklRRetSummaSaleTara.AsCurrency:=quWork.FieldByName('SummaSaleTara').AsCurrency;
 fmNaklRRet.quNaklRRetSummaRetTara.AsCurrency:=quWork.FieldByName('SummaRetTara').AsCurrency;
 fmNaklRRet.quNaklRRet.Post;
 quWork.Close;
end;

procedure TfmEditNaklRRet.acDelTaraExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  quRashodTaraRet.Delete;
end;

procedure TfmEditNaklRRet.quRashodTaraRetBeforeDelete(DataSet: TDataSet);
begin
 UpdateRashodTaraRet.Apply(ukDelete);
 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (11, :NaklNo, :Spravka, :UserNo,2)')  ;
 quWork.ParamByName('NaklNo').AsInteger:=quRashodTaraRetNaklNo.AsInteger;
 quWork.ParamByName('Spravka').AsString:='Удалена строка тары №'+ quRashodTaraRetRasNo.AsString+ '  '+quRashodTaraRetNameTara.AsString+
                                         ' (код '+quRashodTaraRetTaraNo.AsString+')'+'   Кол-во '+quRashodTaraRetKol.AsString;
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.ExecSQL;
 quWork.Close;

end;

procedure TfmEditNaklRRet.quRashodTaraRetAfterDelete(DataSet: TDataSet);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT SummaOut,SummaSaleTara,SummaRetTara FROM NaklRRet WHERE NaklNo=:NaklNo');
 quWork.ParamByName('NaklNo').AsInteger:=fmNaklRRet.quNaklRRetNaklNo.AsInteger;
 quWork.Open;
 fmNaklRRet.quNaklRRet.Edit;
 fmNaklRRet.quNaklRRetSummaOut.AsCurrency:=quWork.FieldByName('SummaOut').AsCurrency;
 fmNaklRRet.quNaklRRetSummaSaleTara.AsCurrency:=quWork.FieldByName('SummaSaleTara').AsCurrency;
 fmNaklRRet.quNaklRRetSummaRetTara.AsCurrency:=quWork.FieldByName('SummaRetTara').AsCurrency;
 fmNaklRRet.quNaklRRet.Post;
 quWork.Close;
end;

procedure TfmEditNaklRRet.FormDestroy(Sender: TObject);
var
 i:integer;
begin
 if (fmNaklRRet.quNaklRRetDateNakl.AsDateTime <= DTPrint) then
  for i:=0 to PopupMenu1.Items.Count-1 do
   begin
    TPrintNaklRRetNDSNaklNo(PopupMenu1.Items[i].Tag).Free;
   end;
end;

procedure TfmEditNaklRRet.quRashodRetBeforePost(DataSet: TDataSet);
begin
   UpdateRashodRet.Apply(ukModify);
end;

procedure TfmEditNaklRRet.quRashodTaraRetBeforePost(DataSet: TDataSet);
begin
   UpdateRashodTaraRet.Apply(ukModify);
end;

procedure TfmEditNaklRRet.lcSotrudNameKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if Key = VK_DELETE then
  begin
   if not (fmNaklRRet.quNaklRRet.State in [dsInsert,dsEdit]) then
    fmNaklRRet.quNaklRRet.Edit;
    fmNaklRRet.quNaklRRetSotrudNo.Clear;
  end;

end;

end.
