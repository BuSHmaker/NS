unit CountOplat0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ExtCtrls, Grids, DBGrids, RXDBCtrl, DBTables, StdCtrls, Buttons,
  DBGridEh, RxMemDS;

type
  TfmCountOplat = class(TForm)
    quNaklP: TQuery;
    RxDBGrid1: TDBGridEh;
    Panel1: TPanel;
    dsNaklR: TDataSource;
    quNaklPNom: TIntegerField;
    quNaklPSummaIn: TBCDField;
    quNaklPSummaDolg: TBCDField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPSummaKOplat: TBCDField;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    quWork: TQuery;
    bbExit: TBitBtn;
    UpdateSQL1: TUpdateSQL;
    spGetSaldoPost: TStoredProc;
    spGetSaldoPostSumma: TBCDField;
    quSummaDo: TQuery;
    quSummaDoSumma: TBCDField;
    quNaklPPointName: TStringField;
    RxDBGrid2: TRxDBGrid;
    mdFooter: TRxMemoryData;
    dsFooter: TDataSource;
    mdFooterPointName: TStringField;
    mdFooterSummaKOplat: TBCDField;
  private
    { Private declarations }
    TovarKredit:Currency;
    DayDelay:integer;
  public
    { Public declarations }
  end;

var
  fmCountOplat: TfmCountOplat;
  procedure CountOplat(OKPO:string;DateCount:TDate);
implementation

uses SelectPost0, Data0;

{$R *.DFM}

procedure CountOplat(OKPO:string;DateCount:TDate);
var
 RetPost:TRetPost;
 Summa:Currency;
begin
 if OKPO='' then
  begin
   RetPost:=SelectPost;
  end
 else
  begin
   RetPost.OKPO:=OKPO;
   dmDataModule.quGetPost.ParamByName('OKPO').AsString:=OKPO;
   dmDataModule.quGetPost.Open;
   RetPost.NamePost:=dmDataModule.quGetPost.FieldByName('NamePost').AsString;
   dmDataModule.quGetPost.Close;
  end;
 if RetPost.OKPO='' then exit;

 Screen.Cursor:=crHourGlass;
 fmCountOplat:=TfmCountOplat.Create(Application);
 try
 with fmCountOplat do
  begin
   Label3.Caption:=RetPost.NamePost+' Œ œŒ:'+OKPO;
   quWork.SQL.Clear;
   quWork.SQL.Add('select DayDelay,TovarKredit from PostGroup where OKPO=:OKPO');
   quWork.ParamByName('OKPO').AsString:=RetPost.OKPO;
   quWork.Open;
   DayDelay:=quWork.FieldByName('DayDelay').AsInteger;
   Label4.Caption:=format('%d',[DayDelay]);
   TovarKredit:=quWork.FieldByName('TovarKredit').AsCurrency;
   Label5.Caption:=format('%.2n',[TovarKredit]);
   quWork.Close;

   spGetSaldoPost.ParamByName('@OKPO').AsString:=RetPost.OKPO;
   spGetSaldoPost.ParamByName('@DateSaldo').AsDate:=DateCount+1;
   spGetSaldoPost.ParamByName('@Points').AsString:='(select PointNo from Points)';
   spGetSaldoPost.ParamByName('@Buhs').AsString:='(1,2,3)';
   spGetSaldoPost.Open;
   Label5.Caption:=Label5.Caption+format(':   %.2n',[-spGetSaldoPostSumma.AsFloat]);

   Summa:=(-spGetSaldoPostSumma.AsFloat);//-TovarKredit;
   spGetSaldoPost.Close;

   quSummaDo.Close;
   quSummaDo.ParamByName('OKPO').AsString:=RetPost.OKPO;
   quSummaDo.ParamByName('DateToPlat').AsDate:=DateCount-DayDelay;
   quSummaDo.Open;

   Summa:=Summa-TovarKredit-quSummaDoSumma.AsCurrency;
   quSummaDo.Close;
   if Summa<0 then Summa:=0;

   quNaklP.ParamByName('OKPO').AsString:=RetPost.OKPO;
   quNaklP.Open;
   quNaklP.Last;
   while (not quNaklP.Bof) and (quNaklPDateNakl.AsDateTime>=(DateCount-DayDelay)) do
    begin
     quNaklP.Prior;
    end;

   while (not quNaklP.Bof) do
    begin
     quNaklP.Edit;
     if Summa>quNaklPSummaIn.AsCurrency then
      begin
       Summa:=Summa-quNaklPSummaIn.AsCurrency;
       quNaklPSummaKOplat.AsCurrency:=quNaklPSummaIn.AsCurrency;
      end
     else
      begin
       quNaklPSummaKOplat.AsCurrency:=Summa;
       Summa:=0;
      end;
     quNaklP.Post;
     quNaklP.Prior;
    end;

   quNaklP.First;
   mdFooter.Open;
   while not quNaklP.Eof do
    begin
     if mdFooter.Locate('PointName',quNaklPPointName.AsString,[]) then
      mdFooter.Edit
     else
      mdFooter.Append;

     mdFooterPointName.AsString:=quNaklPPointName.AsString;
     mdFooterSummaKOplat.AsCurrency:=mdFooterSummaKOplat.AsCurrency +quNaklPSummaKOplat.AsCurrency;
     mdFooter.Post;
     quNaklP.Next;
    end;

   quNaklP.Last;

   Screen.Cursor:=crDefault;
   fmCountOplat.ShowModal;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmCountOplat.quNaklP.Close;
 fmCountOplat.Free;
 end;
end;
end.
