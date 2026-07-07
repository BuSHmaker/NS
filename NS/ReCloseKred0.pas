unit ReCloseKred0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, Mask,
  ToolEdit, CurrEdit;

type
  TfmReCloseKred = class(TForm)
    RxDBGrid1: TRxDBGrid;
    RxDBGrid2: TRxDBGrid;
    quNaklP: TRxQuery;
    quNaklR: TRxQuery;
    dsNaklP: TDataSource;
    dsNaklR: TDataSource;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    UpdateSQL1: TUpdateSQL;
    UpdateSQL2: TUpdateSQL;
    quNaklPToNaklR: TQuery;
    UpdateNaklPToNaklR: TUpdateSQL;
    quNaklPToNaklRNaklP_NaklNo: TIntegerField;
    quNaklPToNaklRNaklR_NaklNo: TIntegerField;
    quNaklPToNaklRDateClose: TDateTimeField;
    quNaklPToNaklRSumma: TBCDField;
    Label1: TLabel;
    Label2: TLabel;
    quNaklRDocNo: TIntegerField;
    quNaklRDateDoc: TDateTimeField;
    quNaklRSumma: TBCDField;
    quNaklRTip: TSmallintField;
    bbAllRight: TBitBtn;
    quNaklPDocNo: TIntegerField;
    quNaklPDateDoc: TDateTimeField;
    quNaklPSumma: TBCDField;
    BitBtn1: TBitBtn;
    quPlatToNakl: TQuery;
    quPlatToNaklTip: TSmallintField;
    quPlatToNaklPlatNo: TIntegerField;
    quPlatToNaklNaklNo: TIntegerField;
    quPlatToNaklSumma: TBCDField;
    UpdatePlatToNakl: TUpdateSQL;
    quWork: TQuery;
    procedure bbOkClick(Sender: TObject);
    procedure bbAllRightClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    PostNo:integer;
  public
    { Public declarations }
  end;

var
  fmReCloseKred: TfmReCloseKred;
  procedure ReCloseKred;
implementation

uses post, data;

{$R *.DFM}

procedure ReCloseKred;
var
 RetPost:TRetPost;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;

 fmReCloseKred:=TfmReCloseKred.Create(Application);
 try
 fmReCloseKred.PostNo:=RetPost.PostNo;
 with fmReCloseKred do
  begin
   fmReCloseKred.Caption:=fmReCloseKred.Caption+' :'+RetPost.NamePost;
   quNaklP.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quNaklR.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quNaklP.Open;
   quNaklR.Open;
   quNaklPToNaklR.Open;
   quPlatToNakl.Open;
   fmReCloseKred.ShowModal;
  end;
 finally
 fmReCloseKred.quNaklP.Close;
 fmReCloseKred.quNaklR.Close;
 fmReCloseKred.quNaklPToNaklR.Close;
 fmReCloseKred.quPlatToNakl.Close;
 end;
end;

procedure TfmReCloseKred.bbOkClick(Sender: TObject);
begin
 quWork.SQL.Clear;
 quWork.SQL.Add('delete from PlatToNakl where Tip=2 and NaklNo in (select NaklNo from NaklP where PostNo=:PostNo) ');
 quWork.ParamByName('PostNo').AsInteger:=PostNo;
 quWork.ExecSQL;

 quWork.SQL.Clear;
 quWork.SQL.Add('delete from NaklPToNaklR where NaklP_NaklNo in (select NaklNo from NaklP where PostNo=:PostNo) ');
 quWork.ParamByName('PostNo').AsInteger:=PostNo;
 quWork.ExecSQL;

 dmDataModule.dbDataBase.ApplyUpdates([quNaklPToNaklR,quPlatToNakl]);
end;

procedure TfmReCloseKred.bbAllRightClick(Sender: TObject);
begin
 quNaklP.First;
 quNaklR.First;
 while (not quNaklP.Eof) and (not quNaklR.Eof) do
  begin
   if quNaklPSumma.AsCurrency>quNaklRSumma.AsCurrency then
    begin

     quNaklP.Edit;
     quNaklPSumma.AsCurrency:=quNaklPSumma.AsCurrency-quNaklRSumma.AsCurrency;
     quNaklP.Post;
     case quNaklRTip.AsInteger of
      1://накладная
       begin
        quNaklPToNaklR.Append;
        quNaklPToNaklRNaklP_NaklNo.AsInteger:=quNaklPDocNo.AsInteger;
        quNaklPToNaklRNaklR_NaklNo.AsInteger:=quNaklRDocNo.AsInteger;
        quNaklPToNaklRDateClose.AsDateTime:=Date();
        quNaklPToNaklRSumma.AsCurrency:=quNaklRSumma.AsCurrency;
        quNaklPToNaklR.Post;
       end;
      2://платеж
       begin
        quPlatToNakl.Append;
        quPlatToNaklTip.AsInteger:=2;
        quPlatToNaklNaklNo.AsInteger:=quNaklPDocNo.AsInteger;
        quPlatToNaklPlatNo.AsInteger:=quNaklRDocNo.AsInteger;
        quPlatToNaklSumma.AsCurrency:=quNaklRSumma.AsCurrency;
        quPlatToNakl.Post;
       end;
     end;
     quNaklR.Edit;
     quNaklRSumma.AsCurrency:=0;
     quNaklR.Post;

    end
   else
    begin
     quNaklR.Edit;
     quNaklRSumma.AsCurrency:=quNaklRSumma.AsCurrency-quNaklPSumma.AsCurrency;
     quNaklR.Post;

     case quNaklRTip.AsInteger of
      1://накладная
       begin
        quNaklPToNaklR.Append;
        quNaklPToNaklRNaklP_NaklNo.AsInteger:=quNaklPDocNo.AsInteger;
        quNaklPToNaklRNaklR_NaklNo.AsInteger:=quNaklRDocNo.AsInteger;
        quNaklPToNaklRDateClose.AsDateTime:=Date();
        quNaklPToNaklRSumma.AsCurrency:=quNaklPSumma.AsCurrency;
        quNaklPToNaklR.Post;
       end;
      2://платеж
       begin
        quPlatToNakl.Append;
        quPlatToNaklTip.AsInteger:=2;
        quPlatToNaklNaklNo.AsInteger:=quNaklPDocNo.AsInteger;
        quPlatToNaklPlatNo.AsInteger:=quNaklRDocNo.AsInteger;
        quPlatToNaklSumma.AsCurrency:=quNaklPSumma.AsCurrency;
        quPlatToNakl.Post;
       end;
     end;

     quNaklP.Edit;
     quNaklPSumma.AsCurrency:=0;
     quNaklP.Post;
    end;
   if quNaklPSumma.AsCurrency=0 then
    quNaklP.Next;
   if quNaklRSumma.AsCurrency=0 then
    quNaklR.Next;
  end;
end;

procedure TfmReCloseKred.BitBtn1Click(Sender: TObject);
var
 Summa:Currency;
begin
 Summa:=0;
 quNaklP.First;
 while not quNaklP.Eof do
  begin
   Summa:=Summa+quNaklPSumma.AsCurrency;
   quNaklP.Next;
  end;
 ShowMessage(format('%.2n',[Summa]));
end;

end.
