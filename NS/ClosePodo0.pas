unit ClosePodo0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons,
  Mask, DBCtrls;

type
  TfmClosePodo = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel2: TPanel;
    quPlatDolg: TQuery;
    quPlatDolgPlatNo: TIntegerField;
    quPlatDolgNom: TIntegerField;
    dsPlatDolg: TDataSource;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    UpdateSQL1: TUpdateSQL;
    Panel1: TPanel;
    edDateClose: TDBEdit;
    edSpravka: TDBEdit;
    quPlatDolgSpravka: TStringField;
    Label1: TLabel;
    Label2: TLabel;
    edSumma: TDBEdit;
    Label3: TLabel;
    quPlatR: TQuery;
    quPlatRPlatNo: TIntegerField;
    quPlatDolgPostNo: TSmallintField;
    quPlatDolgSumma: TBCDField;
    quPlatDolgSummaDolg: TBCDField;
    quPlatDolgDatePlat: TDateTimeField;
    quPlatDolgDateClose: TDateTimeField;
    quPlatDolgSummaClose: TFloatField;
    quPlatRSummaDolg: TBCDField;
    quOtchets: TQuery;
    procedure bbOkClick(Sender: TObject);
    procedure quPlatDolgSummaOplataChange(Sender: TField);
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure quPlatDolgAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmClosePodo: TfmClosePodo;
  procedure ClosePodo;

implementation

uses data, EditDolgPodo;

{$R *.DFM}
procedure ClosePodo;
var
 Post:integer;
begin
 Post:=EditDebetPodo;
 if Post=0 then exit;
 fmClosePodo:=TfmClosePodo.Create(Application);
 try
 Screen.Cursor:=crHourGlass;
 fmClosePodo.quPlatDolg.ParamByName('PostNo').AsInteger:=Post;
 fmClosePodo.quPlatDolg.Open;
 while not fmClosePodo.quPlatDolg.EOF do
  begin
   fmClosePodo.quPlatDolg.Edit;
   fmClosePodo.quPlatDolgSpravka.AsString:='';
   fmClosePodo.quPlatDolgDateClose.AsDateTime:=Date;
   fmClosePodo.quPlatDolg.Post;
   fmClosePodo.quPlatDolg.Next;
  end;
 fmClosePodo.quPlatDolg.First;
 fmClosePodo.RxDBGrid1.Col:=5;
 Screen.Cursor:=crDefault;
 fmClosePodo.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmClosePodo.quPlatDolg.Close;
 fmClosePodo.Free;
 end;
end;

procedure TfmClosePodo.bbOkClick(Sender: TObject);
begin
 fmClosePodo.quPlatDolg.DisableControls;
 fmClosePodo.quPlatDolg.First;
 while not fmClosePodo.quPlatDolg.EOF do
  begin
   if quPlatDolgSummaClose.AsFloat>0 then
    begin
     quPlatR.ParamByName('PlatNo').AsInteger:=quPlatDolgPlatNo.AsInteger;
     quPlatR.Open;
     quPlatR.Edit;
     quPlatRSummaDolg.AsFloat:=quPlatRSummaDolg.AsFloat-quPlatDolgSummaClose.AsFloat;
     quPlatR.Post;

     quOtchets.ParamByName('PlatNo').AsInteger    :=quPlatDolgPlatNo.AsInteger;
     quOtchets.ParamByName('Nom').AsInteger       :=quPlatDolgNom.AsInteger;
     quOtchets.ParamByName('PostNo').AsInteger    :=quPlatDolgPostNo.AsInteger;
     quOtchets.ParamByName('SummaClose').AsCurrency:=quPlatDolgSummaClose.AsCurrency;
     quOtchets.ParamByName('DateClose').AsDateTime:=quPlatDolgDateClose.AsDateTime;
     quOtchets.ParamByName('Spravka').AsString    :=quPlatDolgSpravka.AsString;
     quOtchets.ExecSQL;

     quPlatR.Close;
    end; 
   fmClosePodo.quPlatDolg.Next;
  end;
 fmClosePodo.quPlatDolg.EnableControls;
end;

procedure TfmClosePodo.quPlatDolgSummaOplataChange(Sender: TField);
begin
 if (quPlatDolgSummaClose.AsFloat-quPlatDolgSummaDolg.AsFloat)>0.01 then
  begin
   SysUtils.Beep;
   quPlatDolgSummaClose.AsFloat:=0;
  end;
end;

procedure TfmClosePodo.RxDBGrid1Exit(Sender: TObject);
begin
 if RxDBGrid1.DataSource.DataSet.State in [dsEdit] then
  RxDBGrid1.DataSource.DataSet.Post;
end;

procedure TfmClosePodo.quPlatDolgAfterInsert(DataSet: TDataSet);
begin
 quPlatDolg.Cancel;
end;

end.
