unit InputPlatRPred;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, DBCtrls, DB, DBTables;

type
  TfmInPlatRPred = class(TForm)
    paBottom: TPanel;
    bbCancel: TBitBtn;
    deDate: TDBEdit;
    deSumma: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    bbOk: TBitBtn;
    Bevel1: TBevel;
    Label3: TLabel;
    DBMemo1: TDBMemo;
    deNom: TDBEdit;
    Label4: TLabel;
    lcBuh: TDBLookupComboBox;
    quPlatR: TQuery;
    quPlatRPlatNo: TIntegerField;
    quPlatRNom: TIntegerField;
    quPlatRPostNo: TSmallintField;
    quPlatRDatePlat: TDateTimeField;
    quPlatRSumma: TBCDField;
    quPlatRSummaDolg: TBCDField;
    dsPlatR: TDataSource;
    quPlatRBuh: TSmallintField;
    quBuhTipPlat: TQuery;
    quBuhTipPlatTipNo: TSmallintField;
    quBuhTipPlatTipName: TStringField;
    UpdatePlatR: TUpdateSQL;
    quWork: TQuery;
    quPlatRSpravka: TStringField;
    quPlatRNameBuh: TStringField;
    quPlatRFinCentreNo: TSmallintField;
    procedure bbOkClick(Sender: TObject);
    procedure quPlatRNewRecord(DataSet: TDataSet);
    procedure quPlatRBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmInPlatRPred: TfmInPlatRPred;
  procedure RashodManyPred;

implementation

uses data ,Post;

{$R *.DFM}
procedure RashodManyPred;
var
 RetPost:TRetPost;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then Exit;
 fmInPlatRPred:=TfmInPlatRPred.Create(Application);
 try
 with fmInPlatRPred do
  begin
   quBuhTipPlat.Open;
   quPlatR.Open;
   quPlatR.Insert;
   quPlatRPostNo.AsInteger:=RetPost.PostNo;
   if (fmInPlatRPred.ShowModal=mrOk) and
    (quPlatRSumma.AsFloat > 0) then
    begin
     quPlatRSummaDolg.AsFloat:=quPlatRSumma.AsFloat;
     quPlatR.Post;
    end
   else
    if quPlatR.State in [dsInsert,dsEdit] then
     quPlatR.Cancel;
  end
 finally
 fmInPlatRPred.quPlatR.Close;
 fmInPlatRPred.quBuhTipPlat.Close;
 fmInPlatRPred.Free;
 end;
end;

procedure TfmInPlatRPred.bbOkClick(Sender: TObject);
var
 i:integer;
begin
 i:=GetInfoDay(quPlatRDatePlat.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   exit;
  end;
 fmInPlatRPred.Close;
 fmInPlatRPred.ModalResult:=mrOk;
end;

procedure TfmInPlatRPred.quPlatRNewRecord(DataSet: TDataSet);
begin
 quPlatRSumma.AsFloat:=0;
 quPlatRDatePlat.AsDateTime:=Date();
 quPlatRBuh.AsInteger:=2;
 quPlatRFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
end;

procedure TfmInPlatRPred.quPlatRBeforePost(DataSet: TDataSet);
begin
 if quPlatR.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PlatNo) PlatNo from PlatR');
   quWork.Open;
   quPlatRPlatNo.AsInteger:=quWork.FieldByName('PlatNo').AsInteger+1;
   quWork.Close;
   UpdatePlatR.Apply(ukInsert);
  end;
end;

end.
