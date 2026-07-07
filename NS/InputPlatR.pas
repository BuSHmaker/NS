unit InputPlatR;


interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, DBCtrls, DB, DBTables;

type
  TfmInPlatR = class(TForm)
    paBottom: TPanel;
    bbCancel: TBitBtn;
    deDate: TDBEdit;
    deSumma: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    bbOk: TBitBtn;
    deSpravka: TDBEdit;
    Bevel1: TBevel;
    Label3: TLabel;
    Label4: TLabel;
    edTipPlat: TDBEdit;
    lcNameBuh: TDBLookupComboBox;
    quPlatR: TQuery;
    quPlatRPlatNo: TIntegerField;
    quPlatRNom: TIntegerField;
    quPlatRDatePlat: TDateTimeField;
    quPlatRSpravka: TStringField;
    quPlatRPostNo: TSmallintField;
    quPlatRBuh: TSmallintField;
    quPlatRNameBuh: TStringField;
    quPlatRName: TStringField;
    dsPlatR: TDataSource;
    UpdatePlatR: TUpdateSQL;
    quBuhTipPlat: TQuery;
    quBuhTipPlatTipNo: TSmallintField;
    quBuhTipPlatTipName: TStringField;
    quWork: TQuery;
    quPlatRTipPlat: TSmallintField;
    quTipPlat: TQuery;
    quTipPlatTipNo: TSmallintField;
    quTipPlatTipName: TStringField;
    quPlatRTipPlatName: TStringField;
    quPlatRSumma: TBCDField;
    quPlatRSummaDolg: TBCDField;
    quPlatRFinCentreNo: TSmallintField;
    procedure bbOkClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure quPlatRBeforePost(DataSet: TDataSet);
    procedure quPlatRNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmInPlatR: TfmInPlatR;
  procedure RashodMany(TipPlat:integer);

implementation

uses qrROrder, EditPostVnutr, data;

{$R *.DFM}
procedure RashodMany(TipPlat:integer);
var
 RetPost:TRetPostVn;
begin
 RetPost:=EditPostVn;
 if RetPost.PostNo=0 then Exit;

 fmInPlatR:=TfmInPlatR.Create(Application);
 try
 with fmInPlatR do
  begin
   quBuhTipPlat.Open;
   quTipPlat.Open;
   quPlatR.Open;
   quPlatR.Insert;
   quPlatRTipPlat.AsInteger:=TipPlat;
   quPlatRPostNo.AsInteger:=RetPost.PostNo;
   quPlatRName.AsString:=RetPost.NamePost;
  end;
 fmInPlatR.ShowModal;
 finally
 fmInPlatR.quPlatR.Close;
 fmInPlatR.quBuhTipPlat.Close;
 fmInPlatR.quTipPlat.Close;
 fmInPlatR.Free;
 end;
end;

procedure TfmInPlatR.bbOkClick(Sender: TObject);
begin
 if quPlatR.State in [dsInsert,dsEdit] then
  if quPlatRSumma.AsFloat > 0 then
   begin                                     //Подотчет
    if quPlatRTipPlat.AsInteger=2 then
     quPlatRSummaDolg.AsFloat:=quPlatRSumma.AsFloat;
    quPlatR.Post;
   end
  else
   quPlatR.Cancel;
 PrintRashOrder(quPlatRPlatNo.AsInteger);
end;

procedure TfmInPlatR.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 if quPlatR.State in [dsInsert,dsEdit] then
  quPlatR.Cancel;
end;

procedure TfmInPlatR.FormShow(Sender: TObject);
begin
 fmInPlatR.ActiveControl:=deDate;
end;

procedure TfmInPlatR.quPlatRBeforePost(DataSet: TDataSet);
begin
 if quPlatR.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PlatNo) PlatNo from PlatR');
   quWork.Open;
   quPlatRPlatNo.AsInteger:=quWork.FieldByName('PlatNo').AsInteger+1;
   quWork.Close;
   UpdatePlatR.Apply(ukInsert);
  end
 else
  UpdatePlatR.Apply(ukModify);
end;

procedure TfmInPlatR.quPlatRNewRecord(DataSet: TDataSet);
begin
 quPlatRDatePlat.AsDateTime:=Date();
 quPlatRSumma.AsFloat:=0;
 quPlatRBuh.AsInteger:=1;
 quPlatRFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
end;

end.
