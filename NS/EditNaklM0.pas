unit EditNaklM0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls,
  Mask, DBCtrls, Buttons, ActnList, Menus;

type
  TfmEditNaklM = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    RxDBGrid1: TRxDBGrid;
    deDateMove: TDBEdit;
    deNom: TDBEdit;
    deSummaOut: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    bbPrint: TBitBtn;
    ActionList1: TActionList;
    acAdd: TAction;
    lcNameSender: TDBLookupComboBox;
    lcNameReciver: TDBLookupComboBox;
    Label3: TLabel;
    deSpravka: TDBEdit;
    Label7: TLabel;
    cbLocked: TDBCheckBox;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    procedure acAddExecute(Sender: TObject);
    procedure RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Panel1Exit(Sender: TObject);
    procedure Panel1Enter(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure cbLockedClick(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
  private
    DayClosed : Boolean;
    { Private declarations }
    procedure SetReadOnly(ReadOnly:boolean);
  public
    { Public declarations }
  end;

var
  fmEditNaklM: TfmEditNaklM;
  procedure EditNaklM;
implementation

uses NaklM0, data, Ostatok, Otchets0;

{$R *.DFM}
procedure EditNaklM;
begin
 Screen.Cursor:=crHourGlass;
 fmEditNaklM:=TfmEditNaklM.Create(Application);
 try
 fmEditNaklM.DayClosed:=(GetInfoDay(fmNaklM.quNaklMDateNakl.AsDateTime)<>0);
 fmEditNaklM.SetReadOnly(fmNaklM.quNaklMLocked.AsBoolean or fmEditNaklM.DayClosed);
 fmNaklM.quMoves.ParamByName('NaklNo').AsInteger:=fmNaklM.quNaklMNaklNo.AsInteger;
 fmNaklM.quMoves.Open;
 Screen.Cursor:=crDefault;
 if fmEditNaklM.ShowModal = mrOk then
  begin
   if fmNaklM.quMoves.State in [dsEdit,dsInsert] then
    fmNaklM.quMoves.Post;
   if fmNaklM.quNaklM.State in [dsEdit,dsInsert] then
    fmNaklM.quNaklM.Post;
  end
 else
  begin
   if fmNaklM.quMoves.State in [dsEdit,dsInsert] then
    fmNaklM.quMoves.Cancel;
   if fmNaklM.quNaklM.State in [dsEdit,dsInsert] then
    fmNaklM.quNaklM.Cancel;
  end
 finally
 Screen.Cursor:=crDefault;
 fmNaklM.quMoves.Close;
 fmEditNaklM.Free;
 end;
end;


procedure TfmEditNaklM.acAddExecute(Sender: TObject);
var
 Ost:TOstRet;
 ListTovar:TList;
 i:integer;
begin
 if fmNaklM.quNaklMLocked.AsBoolean then exit;
 ListTovar:=TList.Create;
 try
 GetOstatok(0,//quNaklRColnPrice.Asinteger,
            2,//  quNaklRServiceNo.AsInteger,
            fmNaklM.quNaklMSkladNoSender.AsInteger,
            3,
            0,
            False,
            2,
            ListTovar);
 for i:=0 to ListTovar.Count-1 do
  begin
   Ost:=POstRet(ListTovar[i])^;
   if (Ost.TovarNo<>0) and (Ost.Kol > 0) then
    begin
     fmNaklM.quMoves.Append;
     fmNaklM.quMovesTovarNo.AsInteger:=Ost.TovarNo;
     fmNaklM.quMovesNameTovar.AsString:=Ost.NameTovar;
     fmNaklM.quMovesKol.AsFloat:=Ost.Kol;
     fmNaklM.quMovesPriceOut.AsFloat:=Ost.Price;
     fmNaklM.quMovesPriceIn.AsFloat:=Ost.AvgPriceIn;
     fmNaklM.quMovesPartyNo.AsString:=Ost.PartyNo;
     fmNaklM.quMoves.Post;
    end;
   if fmNaklM.quMoves.State=dsInsert then
    fmNaklM.quMoves.Cancel;
  end;
 finally
 for i:=0 to ListTovar.Count-1 do
  FreeMem(POstRet(ListTovar[i]));
 ListTovar.Free;
 end;
end;

procedure TfmEditNaklM.RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if ((Key= VK_DOWN) or (Key = VK_INSERT)) and (RxDBGrid1.DataSource.DataSet.State in [dsInsert]) then
  acAddExecute(Sender);

end;

procedure TfmEditNaklM.Panel1Exit(Sender: TObject);
begin
 if fmNaklM.quNaklM.State in [dsInsert,dsEdit] then
  fmNaklM.quNaklM.Post;
  SetReadOnly(fmNaklM.quNaklMLocked.AsBoolean or DayClosed);
end;

procedure TfmEditNaklM.Panel1Enter(Sender: TObject);
begin
 lcNameReciver.ReadOnly:=not fmNaklM.quMoves.IsEmpty;
 lcNameSender.ReadOnly:=not fmNaklM.quMoves.IsEmpty;
end;

procedure TfmEditNaklM.bbPrintClick(Sender: TObject);
begin
 PrintNaklM(fmNaklM.quNaklMNaklNo.AsInteger);
end;

procedure TfmEditNaklM.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 MoveNo:SmallInt;
begin
 MoveNo:=fmNaklM.quMovesMoveNo.AsInteger;
 fmNaklM.quMoves.Close;
 case ACol of
  0:fmNaklM.quMoves.MacroByName('_order').AsString:='MoveNo';
  1:fmNaklM.quMoves.MacroByName('_order').AsString:='NameTovar';
  2:fmNaklM.quMoves.MacroByName('_order').AsString:='Kol,NameTovar';
  3:fmNaklM.quMoves.MacroByName('_order').AsString:='PriceOut,NameTovar';
 end;
 fmNaklM.quMoves.Prepare;
 fmNaklM.quMoves.Open;
 fmNaklM.quMoves.Locate('MoveNo',MoveNo,[]);
end;

procedure TfmEditNaklM.SetReadOnly(ReadOnly:boolean);
begin
 deDateMove.ReadOnly:=ReadOnly;
 deNom.ReadOnly:=ReadOnly;
 lcNameReciver.ReadOnly:=ReadOnly;
 lcNameSender.ReadOnly:=ReadOnly;
 deSpravka.ReadOnly:=ReadOnly;
 RxDBGrid1.ReadOnly:=ReadOnly;
end;

procedure TfmEditNaklM.cbLockedClick(Sender: TObject);
var
 OldValue:boolean;
begin
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 OldValue:=fmNaklm.quNaklMLocked.AsBoolean;
 if (OldValue) and (not dmDataModule.quGetUsersEnableUnlock.AsBoolean) then
  begin
   if not (fmNaklm.quNaklM.State in [dsInsert,dsEdit]) then
    fmNaklm.quNaklM.Edit;
   fmNaklm.quNaklMLocked.AsBoolean:=OldValue;
  end;
end;

procedure TfmEditNaklM.acDelExecute(Sender: TObject);
begin
 if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
  fmNaklM.quMoves.Delete;
end;

procedure TfmEditNaklM.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acDel.Enabled:=(fmNaklM.quMoves.Active) and (not fmNaklM.quMoves.IsEmpty) and (not fmNaklM.quNaklMLocked.AsBoolean);
 acAdd.Enabled:=(not fmNaklM.quNaklMLocked.AsBoolean);
end;

end.
