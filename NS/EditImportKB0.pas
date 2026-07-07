unit EditImportKB0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, DBCtrls, Mask, Db,
  DBTables, RxQuery, Buttons, ActnList, ComCtrls, ToolWin, DBGridEh,
  ImgList;

type
  TfmEditImportKB = class(TForm)
    RxDBGrid1: TDBGridEh;
    Panel1: TPanel;
    Panel2: TPanel;
    deNom: TDBEdit;
    deDatePlat: TDBEdit;
    deNamePostSelf: TDBEdit;
    deSumma: TDBEdit;
    DBMemo1: TDBMemo;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    dsDolg: TDataSource;
    quDolg: TRxQuery;
    quDolgNaklNo: TIntegerField;
    quDolgSummaDolg: TBCDField;
    quDolgNom: TIntegerField;
    quDolgSumma: TBCDField;
    quDolgDateNakl: TDateTimeField;
    quDolgSummaOpl: TBCDField;
    UpdateSQL1: TUpdateSQL;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acAutoOplat: TAction;
    quPlatToNakl: TQuery;
    ImageList1: TImageList;
    quDolgSotrudName: TStringField;
    quDolgSotrudNo: TSmallintField;
    bbChangePost: TBitBtn;
    procedure acAutoOplatExecute(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quDolgBeforePost(DataSet: TDataSet);
    procedure bbChangePostClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditImportKB: TfmEditImportKB;
  procedure EditImportKB;
implementation

uses ImportKBNew0, data, post;

{$R *.DFM}
procedure EditImportKB;
begin
 fmEditImportKB:=TfmEditImportKB.Create(Application);
 try
 with fmEditImportKB do
  begin
   if fmImportKBNew.taImportTip.AsInteger=1 then
    begin
     Label3.Caption:='Плательщик';
     quDolg.MacroByName('Nakl').AsString:='NaklR';
     quDolg.MacroByName('Sotrud').AsString:='N.SotrudNo';
     RxDBGrid1.Columns[5].Visible:=True;
     fmEditImportKB.Width:=fmEditImportKB.Width+RxDBGrid1.Columns[5].Width;
    end
   else
    begin
     Label3.Caption:='Получатель';
     quDolg.MacroByName('Nakl').AsString:='NaklP';
     quDolg.MacroByName('Sotrud').AsString:='CONVERT(SmallInt,0) ';
     RxDBGrid1.Columns[5].Visible:=False;
    end;
   quDolg.ParamByName('PostNo').AsInteger:=fmImportKBNew.taImportPostNo.AsInteger;
   quDolg.Open;
   RxDBGrid1.Col:=4;
   fmEditImportKB.ShowModal;
  end;
 finally
 fmEditImportKB.quDolg.Close;
 fmEditImportKB.Free;
 end;
end;

function OnlyDigit(s:string):string;
const
 DigitChars = ['0'..'9'];
var
 i:integer;
begin
 i:=1;
 Result:='';
 while (Length(S)>=i) and (S[i] in DigitChars) do
  begin
   Result:=Result+S[i];
   Inc(I);
  end;
end;

procedure TfmEditImportKB.acAutoOplatExecute(Sender: TObject);
var
 Summa:Currency;
begin
 quDolg.DisableControls;
 quDolg.First;
 Summa:=fmImportKBNew.taImportSumma.AsCurrency;
 while not quDolg.Eof do
  begin
   quDolg.Edit;
   if Summa>quDolgSummaDolg.AsCurrency then
    begin
     Summa:=Summa-quDolgSummaDolg.AsCurrency;
     quDolgSummaOpl.AsCurrency:=quDolgSummaDolg.AsCurrency;
    end
   else
    begin
     quDolgSummaOpl.AsCurrency:=Summa;
     Summa:=0;
    end;
   quDolg.Post;
   quDolg.Next;
  end;
 quDolg.First;
 quDolg.EnableControls;
end;

procedure TfmEditImportKB.BitBtn1Click(Sender: TObject);
var
 IsOk:boolean;
 i:integer;
begin
 i:=GetInfoDay(fmImportKBNew.taImportDatePlat.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   exit;
  end;

 IsOk:=False;
 quDolg.First;
 while not quDolg.Eof do
  begin
   if quDolgSummaOpl.AsCurrency>0 then
    begin
     IsOk:=True;
     break;
    end;
   quDolg.Next;
  end;
 if (not IsOk) and (Application.MessageBox('Платеж не привязан ни к одной накладной! Принять платеж?','Импорт данных из клиент-банка',MB_YESNO)=ID_NO) then exit;
 dmDataModule.quPlatR.MacroByName('_where').AsString:='0=1';
 dmDataModule.quPlatR.Open;
 dmDataModule.quPlatP.MacroByName('_where').AsString:='0=1';
 dmDataModule.quPlatP.Open;
 if fmImportKBNew.taImportTip.AsInteger=-1 then
  begin
   dmDataModule.quPlatR.Append;
   dmDataModule.quPlatRDatePlat.AsDateTime:=fmImportKBNew.taImportDatePlat.AsDateTime;
   dmDataModule.quPlatRSumma.AsCurrency:=fmImportKBNew.taImportSumma.AsCurrency;
   dmDataModule.quPlatRSummaDolg.AsCurrency:=fmImportKBNew.taImportSumma.AsCurrency;
   dmDataModule.quPlatRBuh.AsInteger:=2;
   dmDataModule.quPlatRSpravka.AsString:=fmImportKBNew.taImportNP.AsString;
   dmDataModule.quPlatRPostNo.AsInteger:=fmImportKBNew.taImportPostNo.AsInteger;
   dmDataModule.quPlatRNom.AsString:=OnlyDigit(fmImportKBNew.taImportNom.AsString);
   dmDataModule.quPlatR.Post;
   quPlatToNakl.ParamByName('PlatNo').AsInteger:=dmDataModule.quPlatRPlatNo.AsInteger;
   quPlatToNakl.ParamByName('Tip').AsInteger:=2
  end
 else
  begin
   dmDataModule.quPlatP.Append;
   dmDataModule.quPlatPDatePlat.AsDateTime:=fmImportKBNew.taImportDatePlat.AsDateTime;
   dmDataModule.quPlatPSumma.AsCurrency:=fmImportKBNew.taImportSumma.AsCurrency;
   dmDataModule.quPlatPSummaDolg.AsCurrency:=fmImportKBNew.taImportSumma.AsCurrency;
   dmDataModule.quPlatPBuh.AsInteger:=2;
   dmDataModule.quPlatPSpravka.AsString:=fmImportKBNew.taImportNP.AsString;
   dmDataModule.quPlatPPostNo.AsInteger:=fmImportKBNew.taImportPostNo.AsInteger;
   dmDataModule.quPlatPNom.AsString:=OnlyDigit(fmImportKBNew.taImportNom.AsString);
   dmDataModule.quPlatP.Post;
   quPlatToNakl.ParamByName('PlatNo').AsInteger:=dmDataModule.quPlatPPlatNo.AsInteger;
   quPlatToNakl.ParamByName('Tip').AsInteger:=1;
  end;
 quDolg.First;
 while not(quDolg.EOF) do
  begin
   if quDolgSummaOpl.AsFloat>0.01 then
    begin
     quPlatToNakl.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
     quPlatToNakl.ParamByName('Summa').AsFloat:=quDolgSummaOpl.AsFloat;
     quPlatToNakl.ExecSQL;
     if fmImportKBNew.taImportTip.AsInteger=-1 then
      begin
       dmDataModule.quPlatR.Edit;
       dmDataModule.quPlatRSummaDolg.AsCurrency:=dmDataModule.quPlatRSummaDolg.AsCurrency-quDolgSummaOpl.AsFloat;
       dmDataModule.quPlatR.Post;
      end
     else
      begin
       dmDataModule.quPlatP.Edit;
       dmDataModule.quPlatPSummaDolg.AsCurrency:=dmDataModule.quPlatPSummaDolg.AsCurrency-quDolgSummaOpl.AsFloat;
       dmDataModule.quPlatP.Post;
      end
    end;
   quDolg.Next;
  end;
 dmDataModule.quPlatR.Close;
 dmDataModule.quPlatP.Close;
 fmImportKBNew.taImport.Delete;
end;

procedure TfmEditImportKB.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then
  begin
   if quDolg.State=dsEdit then
    quDolg.Post;
  end;

end;

procedure TfmEditImportKB.quDolgBeforePost(DataSet: TDataSet);
begin
 if quDolgSummaOpl.AsCurrency>quDolgSummaDolg.AsCurrency then
  begin
   quDolgSummaOpl.AsCurrency:=0;
   Beep;
  end;
end;

procedure TfmEditImportKB.bbChangePostClick(Sender: TObject);
var
 RetPost:TRetPost;
begin
 RetPost:=EditPost(True,False);
 if RetPost.PostNo<>0 then
  begin
   if Application.MessageBox(PChar('Вы уверены, что хотите принять платеж на '+RetPost.NamePost),
                             PChar(fmEditImportKB.Caption),MB_YESNO)=ID_YES then
    begin
     fmImportKBNew.taImport.Edit;
     fmImportKBNew.taImportOKPO.AsString:=RetPost.OKPO;
     fmImportKBNew.taImportPostNo.AsInteger:=RetPost.PostNo;
     fmImportKBNew.taImport.Post;
     quDolg.Close;
     quDolg.ParamByName('PostNo').AsInteger:=fmImportKBNew.taImportPostNo.AsInteger;
     quDolg.Open;
    end;
  end;
end;

end.
