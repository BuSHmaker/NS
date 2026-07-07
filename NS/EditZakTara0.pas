unit EditZakTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, Db, DBTables, StdCtrls, Mask,
  DBCtrls, Buttons, frxDBSet, frxClass, RxDBComb;

type
  TfmEditZakTara = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deDate: TDBEdit;
    deNamePost: TDBEdit;
    deSumma: TDBEdit;
    quZakTara: TQuery;
    quZakTaraNaklNo: TIntegerField;
    quZakTaraPrihNo: TSmallintField;
    quZakTaraTaraNo: TSmallintField;
    dsZakTara: TDataSource;
    UpdateSQL1: TUpdateSQL;
    bbPrint: TBitBtn;
    frxDBZakTara2: TfrxDBDataset;
    deNom: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    quZakTaraKol: TBCDField;
    quZakTaraPrice: TBCDField;
    quZakTaraNameTara: TStringField;
    cbOtdelNo: TRxDBComboBox;
    Label5: TLabel;
    cbLocked: TDBCheckBox;
    frxDBNaklZakTara2: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure quZakTaraAfterPost(DataSet: TDataSet);
    procedure quZakTaraBeforeDelete(DataSet: TDataSet);
    procedure quZakTaraBeforePost(DataSet: TDataSet);
    procedure quZakTaraNewRecord(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbPrintClick(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure SetReadOnly(ReadOnly:boolean);
    procedure Panel1Enter(Sender: TObject);
    procedure Panel1Exit(Sender: TObject);
    procedure cbOtdelNoEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditZakTara: TfmEditZakTara;
  procedure EditZakTara;
implementation

uses NaklZakTara0, data, TaraForPrih0, Utils;

{$R *.DFM}
procedure EditZakTara;
begin
 fmEditZakTara:=TfmEditZakTara.Create(Application);
 try
 fmEditZakTara.quZakTara.ParamByName('NaklNo').AsInteger:=fmNaklZakTara.quNaklZakTaraNaklNo.AsInteger;
 fmEditZakTara.quZakTara.Open;
 fmEditZakTara.SetReadOnly(fmNaklZakTara.quNaklZakTaraLocked.AsBoolean);
 if fmEditZakTara.ShowModal=mrOk then
  begin
   if fmNaklZakTara.quNaklZakTara.State in [dsEdit,dsInsert] then
    fmNaklZakTara.quNaklZakTara.Post;
   if fmEditZakTara.quZakTara.State in [dsEdit,dsInsert] then
    fmEditZakTara.quZakTara.Post;
  end
 else
  begin
   if fmNaklZakTara.quNaklZakTara.State in [dsEdit,dsInsert] then
    fmNaklZakTara.quNaklZakTara.Cancel;
   if fmEditZakTara.quZakTara.State in [dsEdit,dsInsert] then
    fmEditZakTara.quZakTara.Cancel;
  end;
 finally
 fmEditZakTara.quZakTara.Close;
 fmEditZakTara.Free;
 end;
end;

procedure TfmEditZakTara.quZakTaraAfterPost(DataSet: TDataSet);
begin
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select Sum(Kol*Price) Summa '+
                             'from ZakTara where NaklNo=:NaklNo');
 dmDataModule.quWork.ParamByName('NaklNo').AsInteger:=fmNaklZakTara.quNaklZakTaraNaklNo.AsInteger;
 dmDataModule.quWork.Open;
 fmNaklZakTara.quNaklZakTara.Edit;
 fmNaklZakTara.quNaklZakTaraSumma.AsFloat:=dmDataModule.quWork.FieldByName('Summa').AsFloat;
 fmNaklZakTara.quNaklZakTara.Post;
 dmDataModule.quWork.Close;
end;

procedure TfmEditZakTara.quZakTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
end;

procedure TfmEditZakTara.quZakTaraBeforePost(DataSet: TDataSet);
begin
 if quZakTara.State in [dsInsert] then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select max(PrihNo) PrihNo from ZakTara where NaklNo=:NaklNo');
   dmDataModule.quWork.ParamByName('NaklNo').AsInteger:=fmNaklZakTara.quNaklZakTaraNaklNo.AsInteger;
   dmDataModule.quWork.Open;
   quZakTaraPrihNo.AsInteger:=dmDataModule.quWork.FieldByName('PrihNo').AsInteger+1;
   dmDataModule.quWork.Close;
   UpdateSQL1.Apply(ukInsert);
  end
 else
   UpdateSQL1.Apply(ukModify);
end;

procedure TfmEditZakTara.quZakTaraNewRecord(DataSet: TDataSet);
begin
 quZakTaraNaklNo.AsInteger:=fmNaklZakTara.quNaklZakTaraNaklNo.AsInteger;
end;

procedure TfmEditZakTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
 var
 PrihTara:TPrihTara;
begin
 case Key of
  VK_INSERT:begin
             if fmNaklZakTara.quNaklZakTaraLocked.AsBoolean then exit;
             Key:=0;
             PrihTara:=PrihodTara(3);
             if PrihTara.TaraNo>0 then
              begin
               quZakTara.Append;
               quZakTaraTaraNo.AsInteger:=PrihTara.TaraNo;
               quZakTaraKol.AsFloat:=PrihTara.Kol;
               quZakTaraPrice.AsFloat:=PrihTara.PriceIn;
               quZakTara.Post;
               Key:=0;
              end;
            end;
  VK_DELETE:begin
             if not(quZakTara.State in [dsInsert,dsEdit]) then
              begin
               Key:=0;
               if fmNaklZakTara.quNaklZakTaraLocked.AsBoolean then exit;
               quZakTara.Delete;
              end;
            end;
 end;
end;

procedure TfmEditZakTara.bbPrintClick(Sender: TObject);
begin
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'NaklZakTara0.fr3');
 frxReport1.ShowReport;
end;

procedure TfmEditZakTara.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='SummaStr' then
  ParValue:=IntToString(Trunc(fmNaklZakTara.quNaklZakTaraSumma.AsFloat))+
            format('грв. %.2d коп.',[Round(Frac(fmNaklZakTara.quNaklZakTaraSumma.AsFloat)*100)]);
end;


procedure TfmEditZakTara.SetReadOnly(ReadOnly:boolean);
begin
 deNom.ReadOnly:=ReadOnly;
 deDate.ReadOnly:=ReadOnly;
 RxDBGrid1.ReadOnly:=ReadOnly;
end;

procedure TfmEditZakTara.Panel1Enter(Sender: TObject);
begin
 cbOtdelNo.ReadOnly:=not quZakTara.IsEmpty;
end;

procedure TfmEditZakTara.Panel1Exit(Sender: TObject);
begin
 SetReadOnly(fmNaklZakTara.quNaklZakTaraLocked.AsBoolean);
end;

procedure TfmEditZakTara.cbOtdelNoEnter(Sender: TObject);
begin
 cbOtdelNo.ReadOnly:=not quZakTara.IsEmpty;
end;

end.
