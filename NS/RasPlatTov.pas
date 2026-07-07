unit RasPlatTov;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,Dialogs,
  StdCtrls, Forms, DBCtrls, DB, Mask, ExtCtrls, Buttons, DBTables, Grids,
  DBGrids, RXDBCtrl;

type
  TfmRasPlatTov = class(TForm)
    ScrollBox: TScrollBox;
    Label1: TLabel;
    Label4: TLabel;
    EditDate: TDBEdit;
    Label5: TLabel;
    EditSumma: TDBEdit;
    Label6: TLabel;
    EditSpravka: TDBEdit;
    Panel1: TPanel;
    Panel2: TPanel;
    Label2: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quDolg: TQuery;
    RxDBGrid1: TRxDBGrid;
    dsDolg: TDataSource;
    tePost: TDBEdit;
    quDolgNaklNo: TIntegerField;
    quDolgNom: TIntegerField;
    quDolgPostNo: TSmallintField;
    lcNameBuh: TDBLookupComboBox;
    edNom: TDBEdit;
    quDolgDateNakl: TDateTimeField;
    quDolgSumma: TBCDField;
    quDolgSummaDolg: TBCDField;
    quPlatR: TQuery;
    quPlatRPlatNo: TIntegerField;
    quPlatRSumma: TBCDField;
    quPlatRSummaDolg: TBCDField;
    quPlatRDatePlat: TDateTimeField;
    quPlatRBuh: TSmallintField;
    quPlatRNom: TIntegerField;
    quPlatRTipPlat: TSmallintField;
    quPlatRUserNo: TSmallintField;
    quPlatRServiceNo: TSmallintField;
    dsPlatR: TDataSource;
    quPlatRSpravka: TStringField;
    UpdatePlatR: TUpdateSQL;
    quPlatRPostNo: TSmallintField;
    quPlatRName: TStringField;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quPlatRBuhName: TStringField;
    quWork: TQuery;
    quPlatToNakl: TQuery;
    UpdateDolg: TUpdateSQL;
    quPlatRFinCentreNo: TSmallintField;
    procedure bbOkClick(Sender: TObject);
    procedure quPlatRNewRecord(DataSet: TDataSet);
    procedure quPlatRBeforePost(DataSet: TDataSet);
  private
    { private declarations }

  public
    { public declarations }
  end;

var
  fmRasPlatTov: TfmRasPlatTov;
  procedure  RashodManyTov(Buh:boolean);
implementation

uses data, EditKred, qrROrder;

{$R *.DFM}

procedure  RashodManyTov(Buh:boolean);
var PostNo:integer;
    SumPlat:double;
    SummaDolg:double;
begin
 PostNo:=EditKreditors(Buh);
 if PostNo=0 then exit;

 fmRasPlatTov:=TfmRasPlatTov.Create(Application);
 try
 with fmRasPlatTov do
  begin
   quDolg.ParamByName('PostNo').AsInteger:=PostNo;
   if Buh then
    begin
     quDolg.ParamByName('BuhB').AsInteger:=2;
     quDolg.ParamByName('BuhE').AsInteger:=3;
    end
   else
    begin
     quDolg.ParamByName('BuhB').AsInteger:=1;
     quDolg.ParamByName('BuhE').AsInteger:=1;
    end;
   quDolg.Open;
   SummaDolg:=0;
   while not(quDolg.EOF) do
    begin
     SummaDolg:=SummaDolg+quDolgSummaDolg.AsFloat;
     quDolg.Next;
    end;
   quTipNakl.Open;
   quPlatR.Open;
   quPlatR.Insert;
   if Buh then
    quPlatRBuh.AsInteger:=2
   else
    quPlatRBuh.AsInteger:=1;
   quPlatRPostNo.AsInteger:=PostNo;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Name from Post where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=PostNo;
   quWork.Open;
   quPlatRName.AsString:=quWork.FieldByName('Name').AsString;
   quWork.Close;
  end;
 fmRasPlatTov.ActiveControl:=fmRasPlatTov.EditSumma;
 fmRasPlatTov.Caption:='Сумма долга '+format('%2f',[SummaDolg]);
 if (fmRasPlatTov.ShowModal = mrOK) and
    (fmRasPlatTov.quPlatRSumma.AsFloat > 0)then
  begin
   dmDataModule.dbDatabase.StartTransaction;
   try
   fmRasPlatTov.quPlatR.Post;
   SumPlat:=fmRasPlatTov.quPlatRSumma.AsFloat;
   fmRasPlatTov.quDolg.First;
   while not(fmRasPlatTov.quDolg.EOF) and (SumPlat>0) do
    begin
     if fmRasPlatTov.quDolgSummaDolg.AsFloat>=SumPlat then
      begin
       fmRasPlatTov.quPlatToNakl.ParamByName('PlatNo').AsInteger:=fmRasPlatTov.quPlatRPlatNo.AsInteger;
       fmRasPlatTov.quPlatToNakl.ParamByName('NaklNo').AsInteger:=fmRasPlatTov.quDolgNaklNo.AsInteger;
       fmRasPlatTov.quPlatToNakl.ParamByName('Summa').AsCurrency:=SumPlat;
       fmRasPlatTov.quPlatToNakl.ExecSQL;
       fmRasPlatTov.quDolg.Edit;
       fmRasPlatTov.quDolgSummaDolg.AsFloat:=fmRasPlatTov.quDolgSummaDolg.AsFloat-SumPlat;
       fmRasPlatTov.quDolg.Post;
       SumPlat:=0;
      end
     else
      begin
       fmRasPlatTov.quPlatToNakl.ParamByName('PlatNo').AsInteger:=fmRasPlatTov.quPlatRPlatNo.AsInteger;
       fmRasPlatTov.quPlatToNakl.ParamByName('NaklNo').AsInteger:=fmRasPlatTov.quDolgNaklNo.AsInteger;
       fmRasPlatTov.quPlatToNakl.ParamByName('Summa').AsCurrency:=fmRasPlatTov.quDolgSummaDolg.AsFloat;
       fmRasPlatTov.quPlatToNakl.ExecSQL;
       fmRasPlatTov.quDolg.Edit;
       SumPlat:=SumPlat-fmRasPlatTov.quDolgSummaDolg.AsFloat;
       fmRasPlatTov.quDolgSummaDolg.AsFloat:=0;
       fmRasPlatTov.quDolg.Post;
      end;
     fmRasPlatTov.quDolg.Next;
    end;
   except
    dmDataModule.dbDatabase.Rollback;
    raise
   end;
   dmDataModule.dbDatabase.Commit;
   if fmRasPlatTov.quPlatRBuh.AsInteger=1 then
    PrintRashOrder(fmRasPlatTov.quPlatRPlatNo.AsInteger);
  end
 finally
 fmRasPlatTov.quPlatR.Close;
 fmRasPlatTov.quTipNakl.Close;
 fmRasPlatTov.quDolg.Close;
 fmRasPlatTov.Free;
 end;
end;

procedure TfmRasPlatTov.bbOkClick(Sender: TObject);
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
 fmRasPlatTov.Close;
 fmRasPlatTov.ModalResult:=mrOk;
end;

procedure TfmRasPlatTov.quPlatRNewRecord(DataSet: TDataSet);
begin
 quPlatRDatePlat.AsDateTime:=Date();
 quPlatRSumma.AsFloat:=0;
 quPlatRFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
 quPlatRUserNo.AsInteger:=Data.UserNo;
end;

procedure TfmRasPlatTov.quPlatRBeforePost(DataSet: TDataSet);
begin
 if quPlatR.State=dsInsert then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select Max(PlatNo) PlatNo from PlatR');
   dmDataModule.quWork.Open;
   quPlatRPlatNo.AsInteger:=dmDataModule.quWork.FieldByName('PlatNo').AsInteger+1;
   dmDataModule.quWork.Close;
   UpdatePlatR.Apply(ukInsert)
  end
 else
  UpdatePlatR.Apply(ukModify);
end;

end.