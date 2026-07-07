unit EditNaklRasTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ExtCtrls, StdCtrls, Buttons, Mask, DBCtrls, Grids, DBGrids,
  RXDBCtrl, Db, DBTables, RxDBComb;

type
  TfmEditNaklRasTara = class(TForm)
    paTop: TPanel;
    paBottom: TPanel;
    deNom: TDBEdit;
    deDateNakl: TDBEdit;
    deName: TDBEdit;
    deSumma: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quRasTara: TQuery;
    dsRasTara: TDataSource;
    quRasTaraNaklNo: TIntegerField;
    quRasTaraRasNo: TSmallintField;
    UpdateRasTara: TUpdateSQL;
    quRasTaraTaraNo: TSmallintField;
    lcUserName: TDBLookupComboBox;
    RxDBGrid1: TRxDBGrid;
    lcTipTara: TRxDBComboBox;
    Label5: TLabel;
    quNom: TQuery;
    quNomNom: TIntegerField;
    quRasTaraKol: TBCDField;
    quRasTaraKolBreak: TBCDField;
    quRasTaraPrice: TBCDField;
    quRasTaraNameTara: TStringField;
    cbOtdelNo: TRxDBComboBox;
    Label6: TLabel;
    bbOtchet: TBitBtn;
    cbLocked: TDBCheckBox;
    bbCopy: TBitBtn;
    spCopyNaklRasTaraToNaklP: TStoredProc;
    procedure quRashodBeforePost(DataSet: TDataSet);
    procedure quRashodNewRecord(DataSet: TDataSet);
    procedure quRashodBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quRasTaraNewRecord(DataSet: TDataSet);
    procedure quRasTaraBeforePost(DataSet: TDataSet);
    procedure quRasTaraAfterPost(DataSet: TDataSet);
    procedure quRasTaraBeforeDelete(DataSet: TDataSet);
    procedure deNameDblClick(Sender: TObject);
    procedure deNameEnter(Sender: TObject);
    procedure paTopExit(Sender: TObject);
    procedure RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbOtchetClick(Sender: TObject);
    procedure paTopEnter(Sender: TObject);
    procedure SetReadOnly(ReadOnly:boolean);
    procedure ChangePost;
    procedure cbOtdelNoEnter(Sender: TObject);
    procedure bbCopyClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditNaklRasTara: TfmEditNaklRasTara;
  procedure EditNaklRasTara;
implementation

uses  data, TaraForPrih0, NaklRasTara0, PrintNaklRasTara0,
  PostForRashod0, NaklP0, SelectItem0;
{$R *.DFM}
procedure EditNaklRasTara;
begin
 fmEditNaklRasTara:=TfmEditNaklRasTara.Create(Application);
 try
 //
 fmEditNaklRasTara.bbCopy.Enabled :=
  (GetInfoDay(fmNaklRasTara.quNaklRasTaraDateNakl.AsDateTime)=0);
 fmEditNaklRasTara.quRasTara.ParamByName('NaklNo').AsInteger:=fmNaklRasTara.quNaklRasTaraNaklNo.AsInteger;
 fmEditNaklRasTara.quRasTara.Open;
 fmEditNaklRasTara.SetReadOnly(fmNaklRasTara.quNaklRasTaraLocked.AsBoolean);
 if fmEditNaklRasTara.ShowModal=mrOk then
  begin
   if fmNaklRasTara.quNaklRasTara.State in [dsEdit] then
    fmNaklRasTara.quNaklRasTara.Post;
   if fmEditNaklRasTara.quRasTara.State in [dsEdit,dsInsert] then
    fmEditNaklRasTara.quRasTara.Post;
  end
 else
  begin
   if fmNaklRasTara.quNaklRasTara.State in [dsEdit] then
    fmNaklRasTara.quNaklRasTara.Cancel;
   if fmEditNaklRasTara.quRasTara.State in [dsEdit,dsInsert] then
    fmEditNaklRasTara.quRasTara.Cancel;
   end

 finally
 fmEditNaklRasTara.quRasTara.Close;
 fmEditNaklRasTara.Free;
 end;
end;

procedure TfmEditNaklRasTara.quRashodNewRecord(DataSet: TDataSet);
begin
 quRasTaraNaklNo.AsInteger:=fmNaklRasTara.quNaklRasTaraNaklNo.AsInteger;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select Max(RasNo) RasNo from RasTara  where NaklNo=:NaklNo');
 dmDataModule.quWork.ParamByName('NaklNo').AsInteger:=fmNaklRasTara.quNaklRasTaraNaklNo.AsInteger;
 dmDataModule.quWork.Open;
 quRasTaraRasNo.AsInteger:=dmDataModule.quWork.FieldByName('RasNo').AsInteger+1;
 dmDataModule.quWork.Close;
 quRasTaraKolBreak.AsFloat:=0;
end;

procedure TfmEditNaklRasTara.quRashodBeforePost(DataSet: TDataSet);
begin
 if quRasTara.State in [dsInsert] then
  UpdateRasTara.Apply(ukInsert)
 else
  UpdateRasTara.Apply(ukModify);
end;

procedure TfmEditNaklRasTara.quRashodBeforeDelete(DataSet: TDataSet);
begin
 UpdateRasTara.Apply(ukDelete);
end;

procedure TfmEditNaklRasTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:if not (quRasTara.State in [dsEdit,dsInsert]) then
             begin
              Key:=0;
              if fmNaklRasTara.quNaklRasTaraLocked.AsBoolean then exit;
              if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
               quRasTara.Delete;
             end;
 end;
end;

procedure TfmEditNaklRasTara.quRasTaraNewRecord(DataSet: TDataSet);
begin
 quRasTaraNaklNo.AsInteger:=fmNaklRasTara.quNaklRasTaraNaklNo.AsInteger;
 quRasTaraKolBreak.AsFloat:=0;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select Max(RasNo) RasNo from RasTara where NaklNo=:NaklNo');
 dmDataModule.quWork.ParamByName('NaklNo').AsInteger:=fmNaklRasTara.quNaklRasTaraNaklNo.AsInteger;
 dmDataModule.quWork.Open;
 quRasTaraRasNo.AsInteger:=dmDataModule.quWork.FieldByName('RasNo').AsInteger+1;
 dmDataModule.quWork.Close;
end;

procedure TfmEditNaklRasTara.quRasTaraBeforePost(DataSet: TDataSet);
begin
 if quRasTara.State in [dsInsert] then
  UpdateRasTara.Apply(ukInsert)
 else
  UpdateRasTara.Apply(ukModify);
end;

procedure TfmEditNaklRasTara.quRasTaraAfterPost(DataSet: TDataSet);
begin
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select Sum((Kol-KolBreak)*Price) SummaTara '+
                             'from RasTara        '+
                             'where NaklNo=:NaklNo');
 dmDataModule.quWork.ParamByName('NaklNo').AsInteger:=fmNaklRasTara.quNaklRasTaraNaklNo.AsInteger;
 dmDataModule.quWork.Open;
 fmNaklRasTara.quNaklRasTara.Edit;
 fmNaklRasTara.quNaklRasTaraSumma.AsFloat:=dmDataModule.quWork.FieldByName('SummaTara').AsFloat;
 fmNaklRasTara.quNaklRasTara.Post;
 dmDataModule.quWork.Close;
end;

procedure TfmEditNaklRasTara.quRasTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateRasTara.Apply(ukDelete);
end;

procedure TfmEditNaklRasTara.deNameDblClick(Sender: TObject);
begin
 ChangePost;
end;

procedure TfmEditNaklRasTara.deNameEnter(Sender: TObject);
begin
 if fmNaklRasTara.quNaklRasTaraPostNo.AsInteger=0 then
  begin
   ChangePost;
  end;
end;

procedure TfmEditNaklRasTara.paTopExit(Sender: TObject);
begin
 if fmNaklRasTara.quNaklRasTaraNom.AsString='' then
  begin
   quNom.Open;
   if not (fmNaklRasTara.quNaklRasTara.State in [dsInsert,dsEdit]) then
    fmNaklRasTara.quNaklRasTara.Edit;
   fmNaklRasTara.quNaklRasTaraNom.AsInteger:=quNomNom.AsInteger+1;
   quNom.Close;
  end;
 if fmNaklRasTara.quNaklRasTara.State in [dsInsert,dsEdit] then
  fmNaklRasTara.quNaklRasTara.Post;
 fmEditNaklRasTara.SetReadOnly(fmNaklRasTara.quNaklRasTaraLocked.AsBoolean);
end;

procedure TfmEditNaklRasTara.RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 PrihTara:TPrihTara;
begin
 if ((Key= VK_DOWN) or (Key = VK_INSERT)) and
   (quRasTara.State in [dsInsert]) then
  begin
   Key:=0;
   if fmNaklRasTara.quNaklRasTaraLocked.AsBoolean then exit;
   PrihTara:=PrihodTara(fmNaklRasTara.quNaklRasTaraTipTara.AsInteger);
   if PrihTara.TaraNo>0 then
    begin
     quRasTara.Append;
     quRasTaraTaraNo.AsInteger:=PrihTara.TaraNo;
     quRasTaraKol.AsFloat:=PrihTara.Kol;
     quRasTaraPrice.AsFloat:=PrihTara.PriceIn;
     quRasTaraNameTara.AsString:=PrihTara.NameTara;
     quRasTara.Post;
    end;
  end;
end;

procedure TfmEditNaklRasTara.bbOtchetClick(Sender: TObject);
begin
 PrintNaklRasTara(fmNaklRasTara.quNaklRasTaraNaklNo.AsInteger);
end;

procedure TfmEditNaklRasTara.paTopEnter(Sender: TObject);
begin
 cbOtdelNo.ReadOnly:=not quRasTara.IsEmpty;
end;

procedure TfmEditNaklRasTara.SetReadOnly(ReadOnly:boolean);
begin
 deNom.ReadOnly:=ReadOnly;
 deDateNakl.ReadOnly:=ReadOnly;
 RxDBGrid1.ReadOnly:=ReadOnly;
 lcTipTara.ReadOnly:=ReadOnly;
end;

procedure TfmEditNaklRasTara.ChangePost;
var
 RetPostForRashod:TRetPostForRashod;
begin
 if fmNaklRasTara.quNaklRasTaraLocked.AsBoolean then exit;
 RetPostForRashod:=PostForRashod(0);
 if RetPostForRashod.PostNo>0 then
  begin
   if not (fmNaklRasTara.quNaklRasTara.State in [dsInsert,dsEdit]) then
    fmNaklRasTara.quNaklRasTara.Edit;
   fmNaklRasTara.quNaklRasTaraPostNo.AsInteger:=RetPostForRashod.PostNo;
   fmNaklRasTara.quNaklRasTaraAddressNo.AsInteger:=RetPostForRashod.AddressNo;
   fmNaklRasTara.quNaklRasTaraName.AsString:=RetPostForRashod.NamePost;
  end;
end;

procedure TfmEditNaklRasTara.cbOtdelNoEnter(Sender: TObject);
begin
 cbOtdelNo.ReadOnly:=not quRasTara.IsEmpty;
end;

procedure TfmEditNaklRasTara.bbCopyClick(Sender: TObject);
var
 i:integer;
begin
 if Application.MessageBox('Копировать расходную накладную в приходную?','Копирование',MB_YESNO)=IDYES then
  begin
   SkladsTara;
   i := SelectItem('Выберите склад',data.TaraSklads);
   if i=-1 then exit;
   spCopyNaklRasTaraToNaklP.ParamByName('@NaklNo').AsInteger:=fmNaklRasTara.quNaklRasTaraNaklNo.AsInteger;
   spCopyNaklRasTaraToNaklP.ParamByName('@OtdelNoTara').AsInteger:=i+1;;
   spCopyNaklRasTaraToNaklP.ParamByName('@UserNo').AsInteger:=Data.UserNo;
   spCopyNaklRasTaraToNaklP.ExecProc;
   EditNaklPEx(spCopyNaklRasTaraToNaklP.ParamByName('Result').AsInteger);
  end;
end;

end.
