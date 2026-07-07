unit EditNaklMTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls,
  Mask, DBCtrls, Buttons, ActnList, Menus, frxDBSet, frxClass;

type
  TfmEditNaklMTara = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    RxDBGrid1: TRxDBGrid;
    deDateMove: TDBEdit;
    deNom: TDBEdit;
    deSummaIn: TDBEdit;
    deNameIn: TDBEdit;
    deNameOut: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deSpravka: TDBEdit;
    Label4: TLabel;
    ActionList1: TActionList;
    acAdd: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    acDel: TAction;
    N2: TMenuItem;
    bbOtdelNoOut: TBitBtn;
    bbOtdelNoIn: TBitBtn;
    acChangeOtdelNoOut: TAction;
    acChangeOtdelNoIn: TAction;
    BitBtn3: TBitBtn;
    frxDBMove: TfrxDBDataset;
    frxDBMovesTara: TfrxDBDataset;
    frxDBNaklMTara: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure acChangeOtdelNoOutExecute(Sender: TObject);
    procedure acChangeOtdelNoInExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure deNameOutEnter(Sender: TObject);
    procedure deNameInEnter(Sender: TObject);
    procedure Panel1Exit(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditNaklMTara: TfmEditNaklMTara;
  procedure EditNaklMTara;
implementation

uses NaklMTara0, data, OstatokTaraForRashod0, SelectSkladTara0 ;

{$R *.DFM}
procedure EditNaklMTara;
var
 i:integer;
begin
 Screen.Cursor:=crHourGlass;
 fmEditNaklMTara:=TfmEditNaklMTara.Create(Application);
 try
 i:=GetInfoDay(fmNaklMTara.quNaklMTaraDateNakl.AsDateTime);
 fmEditNaklMTara.deDateMove.ReadOnly:=(i<>0);
 fmEditNaklMTara.acAdd.Enabled:=(i=0);
 fmEditNaklMTara.acDel.Enabled:=(i=0);

 fmNaklMTara.quMovesTara.ParamByName('NaklNo').AsInteger:=fmNaklMTara.quNaklMTaraNaklNo.AsInteger;
 fmNaklMTara.quMovesTara.Open;
 Screen.Cursor:=crDefault;
 if fmEditNaklMTara.ShowModal = mrOk then
  begin
   if fmNaklMTara.quMovesTara.State in [dsEdit] then
    fmNaklMTara.quMovesTara.Post;
   if fmNaklMTara.quNaklMTara.State in [dsEdit] then
    fmNaklMTara.quNaklMTara.Post;
  end
 else
  begin
   if fmNaklMTara.quMovesTara.State in [dsEdit] then
    fmNaklMTara.quMovesTara.Cancel;
   if fmNaklMTara.quNaklMTara.State in [dsEdit] then
    fmNaklMTara.quNaklMTara.Cancel;
  end
 finally
 Screen.Cursor:=crDefault;
 fmNaklMTara.quMovesTara.Close;
 fmEditNaklMTara.Free;
 end;
end;

procedure TfmEditNaklMTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             Key:=0;
             if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
                fmNaklMTara.quMovesTara.Delete;
            end;
 end;
end;

procedure TfmEditNaklMTara.acAddExecute(Sender: TObject);
var
 RetOstTara:TRetOstTara;
begin
 RetOstTara:=OstatokTaraForRashod(fmNaklMTara.quNaklMTaraOtdelNoOut.AsInteger);
 if (RetOstTara.TaraNo<>0) and
    (RetOstTara.Kol<>0) then
  begin
   with fmNaklMTara do
    begin
     quMovesTara.Append;
     quMovesTaraTaraNo.AsInteger:=RetOstTara.TaraNo;
     quMovesTaraNameTara.AsString:=RetOstTara.NameTara;
     quMovesTaraKol.AsCurrency:=RetOstTara.Kol;
     quMovesTaraPrice.AsCurrency:=RetOstTara.Price;
     quMovesTara.Post;
    end;
  end;
 if fmNaklMTara.quMovesTara.State=dsInsert then
  fmNaklMTara.quMovesTara.Cancel;
end;

procedure TfmEditNaklMTara.acDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  begin
   fmNaklMTara.quMovesTara.Delete;
  end;
end;

procedure TfmEditNaklMTara.acChangeOtdelNoOutExecute(Sender: TObject);
var
 RetSkladTara:TRetSkladTara;
begin
 RetSkladTara:=SelectSkladTara;
 if RetSkladTara.OtdelNo<>0 then
  begin
   fmNaklMTara.quNaklMTara.Edit;
   fmNaklMTara.quNaklMTaraOtdelNoOut.AsInteger:=RetSkladTara.OtdelNo;
  end;
end;

procedure TfmEditNaklMTara.acChangeOtdelNoInExecute(Sender: TObject);
var
 RetSkladTara:TRetSkladTara;
begin
 RetSkladTara:=SelectSkladTara;
 if RetSkladTara.OtdelNo<>0 then
  begin
   fmNaklMTara.quNaklMTara.Edit;
   fmNaklMTara.quNaklMTaraOtdelNoIn.AsInteger:=RetSkladTara.OtdelNo;
  end;
end;

procedure TfmEditNaklMTara.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acChangeOtdelNoIn.Enabled:=fmNaklMTara.quMovesTara.IsEmpty;
 acChangeOtdelNoOut.Enabled:=fmNaklMTara.quMovesTara.IsEmpty;
end;

procedure TfmEditNaklMTara.deNameOutEnter(Sender: TObject);
begin
 if fmNaklMTara.quNaklMTaraOtdelNoOut.AsInteger=0 then
  acChangeOtdelNoOut.Execute;
end;

procedure TfmEditNaklMTara.deNameInEnter(Sender: TObject);
begin
 if fmNaklMTara.quNaklMTaraOtdelNoIn.AsInteger=0 then
  acChangeOtdelNoIn.Execute;

end;

procedure TfmEditNaklMTara.Panel1Exit(Sender: TObject);
begin
 if fmNaklMTara.quNaklMTara.State in [dsEdit,dsInsert] then
  fmNaklMTara.quNaklMTara.Post;
end;

procedure TfmEditNaklMTara.BitBtn3Click(Sender: TObject);
begin
 frxReport1.LoadFromFile(PathFR3+'NaklMTara0.fr3');
 frxReport1.ShowReport;
end;

end.
