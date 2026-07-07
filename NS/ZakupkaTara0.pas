unit ZakupkaTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, DBCtrls, Mask, Grids, DBGrids, RXDBCtrl, ExtCtrls, Db,
  DBTables, RxDBComb;

type
  TfmZakupkaTara = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    Panel2: TPanel;
    deDateNakl: TDBEdit;
    lcPost: TDBLookupComboBox;
    deSumma: TDBEdit;
    Panel3: TPanel;
    bbPrihodDel: TBitBtn;
    bbPrihodInsert: TBitBtn;
    bbOK: TBitBtn;
    bbcancel: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    deNom: TDBEdit;
    Label4: TLabel;
    quNom: TQuery;
    quNomNom: TIntegerField;
    quNaklZakTara: TQuery;
    quNaklZakTaraNaklNo: TIntegerField;
    quNaklZakTaraPostNo: TSmallintField;
    quNaklZakTaraNom: TStringField;
    quNaklZakTaraDateNakl: TDateTimeField;
    quNaklZakTaraSumma: TBCDField;
    quPost: TQuery;
    quPostPostNo: TSmallintField;
    quPostName: TStringField;
    quPostSotrudNo: TSmallintField;
    quNaklZakTaraName: TStringField;
    dsNaklZakTara: TDataSource;
    quWork: TQuery;
    UpdateNaklZakTara: TUpdateSQL;
    quZakTara: TQuery;
    quZakTaraNaklNo: TIntegerField;
    quZakTaraPrihNo: TSmallintField;
    quZakTaraTaraNo: TSmallintField;
    quZakTaraKol: TBCDField;
    quZakTaraPrice: TBCDField;
    quZakTaraNameTara: TStringField;
    dsZakTara: TDataSource;
    UpdateZakTara: TUpdateSQL;
    quNaklZakTaraOtdelNo: TSmallintField;
    cbOtdelNo: TRxDBComboBox;
    Label5: TLabel;
    quNaklZakTaraLocked: TBooleanField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Panel1Exit(Sender: TObject);
    procedure bbPrihodDelClick(Sender: TObject);
    procedure bbPrihodInsertClick(Sender: TObject);
    procedure RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNaklZakTaraBeforePost(DataSet: TDataSet);
    procedure quNaklZakTaraNewRecord(DataSet: TDataSet);
    procedure quZakTaraBeforePost(DataSet: TDataSet);
    procedure quZakTaraBeforeDelete(DataSet: TDataSet);
    procedure quZakTaraAfterPost(DataSet: TDataSet);
    procedure cbOtdelNoEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmZakupkaTara: TfmZakupkaTara;
  procedure ZakupkaTara;
implementation

uses data, TaraForPrih0;

{$R *.DFM}
procedure ZakupkaTara;
begin
 fmZakupkaTara:=TfmZakupkaTara.Create(Application);
 try
 with fmZakupkaTara do
  begin
   quPost.Open;
   quNaklZakTara.Open;
   quNaklZakTara.Insert;
  end;
 fmZakupkaTara.ShowModal;
 finally
 fmZakupkaTara.quZakTara.Close;
 fmZakupkaTara.quNaklZakTara.Close;
 fmZakupkaTara.quPost.Close;
 fmZakupkaTara.Free;
 end;
end;

procedure TfmZakupkaTara.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if quZakTara.State in [dsInsert,dsEdit] then
  quZakTara.Cancel;
 if quNaklZakTara.State in [dsInsert,dsEdit] then
  quNaklZakTara.Cancel;
end;

procedure TfmZakupkaTara.Panel1Exit(Sender: TObject);
begin
 if quNaklZakTaraPostNo.AsInteger=0 then
  begin
   fmZakupkaTara.ActiveControl:=lcPost;
   SysUtils.Beep;
   exit;
  end;
 if quNaklZakTaraNom.AsString='' then
  begin
   quNom.ParamByName('PostNo').AsInteger:=quNaklZakTaraPostNo.AsInteger;
   quNom.Open;
   if not (quNaklZakTara.State in [dsInsert,dsEdit]) then
    quNaklZakTara.Edit;
   quNaklZakTaraNom.AsInteger:=fmZakupkaTara.quNomNom.AsInteger+1;
   quNom.Close;
  end;
 if quNaklZakTara.State in [dsInsert,dsEdit] then
  quNaklZakTara.Post;
 if not quZakTara.Active then
  begin
   quZakTara.ParamByName('NaklNo').AsInteger:=quNaklZakTaraNaklNo.AsInteger;
   quZakTara.Open;
  end;
end;

procedure TfmZakupkaTara.bbPrihodDelClick(Sender: TObject);
begin
 if not (quZakTara.State in [dsInsert,dsEdit]) and
        (not quZakTara.IsEmpty) then
  quZakTara.Delete;
end;

procedure TfmZakupkaTara.bbPrihodInsertClick(Sender: TObject);
var
 PrihTara:TPrihTara;
begin
 PrihTara:=PrihodTara(3);
 if PrihTara.TaraNo>0 then
  begin
   quZakTara.Append;
   quZakTaraTaraNo.AsInteger:=PrihTara.TaraNo;
   quZakTaraKol.AsFloat:=PrihTara.Kol;
   quZakTaraNameTara.AsString:=PrihTara.NameTara;
   quZakTaraPrice.AsFloat:=PrihTara.PriceIn;
   quZakTara.Post;
  end;
end;

procedure TfmZakupkaTara.RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if ((Key= VK_DOWN) or (Key = VK_INSERT)) and (quZakTara.State in [dsInsert]) then
  bbPrihodInsert.Click;
end;

procedure TfmZakupkaTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_DELETE then bbPrihodDel.Click;
end;

procedure TfmZakupkaTara.quNaklZakTaraBeforePost(DataSet: TDataSet);
begin
 if quNaklZakTara.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(NaklNo) NaklNo from NaklZakTara');
   quWork.Open;
   quNaklZakTaraNaklNo.AsInteger:=quWork.FieldByName('NaklNo').AsInteger+1;
   quWork.Close;
   UpdateNaklZakTara.Apply(ukInsert);
  end
 else
  UpdateNaklZakTara.Apply(ukModify);
end;

procedure TfmZakupkaTara.quNaklZakTaraNewRecord(DataSet: TDataSet);
begin
 quNaklZakTaraDateNakl.AsDateTime:=Date();
 quNaklZakTaraSumma.AsCurrency:=0;
 quNaklZakTaraOtdelNo.AsInteger:=2;
 quNaklZakTaraLocked.AsBoolean:=False;
end;

procedure TfmZakupkaTara.quZakTaraBeforePost(DataSet: TDataSet);
begin
 if quZakTara.State in [dsInsert] then
  begin
   quZakTaraNaklNo.AsInteger:=quNaklZakTaraNaklNo.AsInteger;
   quWork.SQL.Clear;
   quWork.SQL.Add('select max(PrihNo) PrihNo from ZakTara where NaklNo=:NaklNo');
   quWork.ParamByName('NaklNo').AsInteger:=quNaklZakTaraNaklNo.AsInteger;
   quWork.Open;
   quZakTaraPrihNo.AsInteger:=quWork.FieldByName('PrihNo').AsInteger+1;
   quWork.Close;
   UpdateZakTara.Apply(ukInsert);
  end
 else
 UpdateZakTara.Apply(ukModify);
end;

procedure TfmZakupkaTara.quZakTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateZakTara.Apply(ukDelete);
end;

procedure TfmZakupkaTara.quZakTaraAfterPost(DataSet: TDataSet);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('select Sum(Kol*Price) Summa '+
                'from ZakTara where NaklNo=:NaklNo');
 quWork.ParamByName('NaklNo').AsInteger:=quNaklZakTaraNaklNo.AsInteger;
 quWork.Open;
 quNaklZakTara.Edit;
 quNaklZakTaraSumma.AsFloat:=quWork.FieldByName('Summa').AsFloat;
 quNaklZakTara.Post;
 quWork.Close;
end;

procedure TfmZakupkaTara.cbOtdelNoEnter(Sender: TObject);
begin
 cbOtdelNo.ReadOnly:=not quZakTara.IsEmpty;
end;

end.
