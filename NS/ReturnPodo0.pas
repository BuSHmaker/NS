unit ReturnPodo0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons,
  Mask, DBCtrls;

type
  TfmReturnPodo = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    Panel2: TPanel;
    quPlatDolg: TQuery;
    quPlatDolgPlatNo: TIntegerField;
    quPlatDolgNom: TIntegerField;
    dsPlatDolg: TDataSource;
    edNom: TDBEdit;
    edSumma: TDBEdit;
    edDate: TDBEdit;
    edSpravka: TDBEdit;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    UpdateSQL1: TUpdateSQL;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    quPlatP: TQuery;
    quPlatPPlatNo: TIntegerField;
    quPlatPPostNo: TSmallintField;
    quPlatPNom: TIntegerField;
    quPlatPSumma: TBCDField;
    quPlatPSummaDolg: TBCDField;
    quPlatPDatePlat: TDateTimeField;
    quPlatPBuh: TSmallintField;
    quPlatPTipPlat: TSmallintField;
    quPlatPUserNo: TSmallintField;
    quPlatPSpravka: TStringField;
    dsPlatP: TDataSource;
    UpdatePlatP: TUpdateSQL;
    quPlatDolgSumma: TBCDField;
    quPlatDolgSummaDolg: TBCDField;
    quPlatDolgDatePlat: TDateTimeField;
    quPlatDolgSummaOplata: TBCDField;
    quWork: TQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbOkClick(Sender: TObject);
    procedure quPlatDolgSummaOplataChange(Sender: TField);
    procedure quPlatDolgAfterPost(DataSet: TDataSet);
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure quPlatDolgAfterInsert(DataSet: TDataSet);
    procedure quPlatPBeforePost(DataSet: TDataSet);
    procedure quPlatPNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmReturnPodo: TfmReturnPodo;
  procedure ReturnPodo;

implementation

uses data, EditDolgPodo;

{$R *.DFM}
procedure ReturnPodo;
var
 Post:integer;
begin
 Post:=EditDebetPodo;
 if Post=0 then exit;

 fmReturnPodo:=TfmReturnPodo.Create(Application);
 try
 Screen.Cursor:=crHourGlass;
 fmReturnPodo.quPlatDolg.ParamByName('PostNo').AsInteger:=Post;
 fmReturnPodo.quPlatDolg.Open;
 fmReturnPodo.RxDBGrid1.Col:=5;
 fmReturnPodo.quPlatP.Open;
 fmReturnPodo.quPlatP.Insert;
 fmReturnPodo.quPlatPPostNo.AsInteger:=Post;
 fmReturnPodo.quPlatPTipPlat.AsInteger:=3;//Возврат подотчета
 Screen.Cursor:=crDefault;
 fmReturnPodo.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmReturnPodo.quPlatDolg.Close;
 fmReturnPodo.Free;
 end;
end;

procedure TfmReturnPodo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if quPlatP.State in [dsInsert,dsEdit] then
  quPlatP.Cancel;
end;

procedure TfmReturnPodo.bbOkClick(Sender: TObject);
begin
   quPlatP.Post;
   quPlatDolg.AfterPost:=nil;
   fmReturnPodo.quPlatDolg.DisableControls;
   fmReturnPodo.quPlatDolg.First;
   while not fmReturnPodo.quPlatDolg.EOF do
    begin
     if quPlatDolgSummaOplata.AsCurrency>0 then
      begin
       quPlatDolg.Edit;
       quPlatDolgSummaDolg.AsCurrency:=quPlatDolgSummaDolg.AsCurrency-quPlatDolgSummaOplata.AsCurrency;
       UpdateSQL1.Apply(ukModify);
       quPlatDolg.Post;
      end;
     fmReturnPodo.quPlatDolg.Next;
    end;
   fmReturnPodo.quPlatDolg.EnableControls;
end;

procedure TfmReturnPodo.quPlatDolgSummaOplataChange(Sender: TField);
begin
 if (quPlatDolgSummaOplata.AsFloat-quPlatDolgSummaDolg.AsFloat)>0.01 then
  begin
   SysUtils.Beep;
   quPlatDolgSummaOplata.AsFloat:=0;
  end;
end;

procedure TfmReturnPodo.quPlatDolgAfterPost(DataSet: TDataSet);
var
 Rec:TBookmarkStr;
 Summa:double;
begin
 Rec:=quPlatDolg.Bookmark;
 quPlatDolg.DisableControls;
 quPlatDolg.First;
 Summa:=0;
 while not quPlatDolg.EOF do
  begin
   Summa:=Summa+quPlatDolgSummaOplata.AsFloat;
   quPlatDolg.Next;
  end;
 quPlatPSumma.AsFloat:=Summa;
 quPlatDolg.Bookmark:=Rec;
 quPlatDolg.EnableControls;
end;

procedure TfmReturnPodo.RxDBGrid1Exit(Sender: TObject);
begin
 if RxDBGrid1.DataSource.DataSet.State in [dsEdit] then
  RxDBGrid1.DataSource.DataSet.Post;
end;

procedure TfmReturnPodo.quPlatDolgAfterInsert(DataSet: TDataSet);
begin
 quPlatDolg.Cancel;
end;

procedure TfmReturnPodo.quPlatPBeforePost(DataSet: TDataSet);
begin
 if quPlatP.State=dsInsert then
  begin
   dmDataModule.spGetPlatNoPlatP.Open;
   quPlatPPlatNo.AsInteger:=dmDataModule.spGetPlatNoPlatPPlatNo.AsInteger;
   dmDataModule.spGetPlatNoPlatP.Close;
   UpdatePlatP.Apply(ukInsert)
  end
 else
  UpdatePlatP.Apply(ukModify);

end;

procedure TfmReturnPodo.quPlatPNewRecord(DataSet: TDataSet);
begin
 quPlatPDatePlat.AsDateTime:=Date();
 quPlatPSumma.AsCurrency:=0;
 quPlatPUserNo.AsInteger:=UserNo;
 quPlatPBuh.AsInteger:=1;
end;

end.
