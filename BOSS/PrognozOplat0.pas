unit PrognozOplat0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEh, ExtCtrls, DBTables, Db, StdCtrls, Mask, ToolEdit,
  ComCtrls, Buttons, RxMemDS;

type
  TfmPrognozOplat = class(TForm)
    dsPrognozOplat: TDataSource;
    Panel1: TPanel;
    DBGridEh1: TDBGridEh;
    Panel2: TPanel;
    DateEdit1: TDateEdit;
    Label1: TLabel;
    quSummaDo: TQuery;
    quSummaDoSumma: TBCDField;
    ProgressBar1: TProgressBar;
    bbExit: TBitBtn;
    bbAct: TBitBtn;
    bbCountOplat: TBitBtn;
    spPrognozOplat: TStoredProc;
    spPrognozOplatSummaDolg: TBCDField;
    spPrognozOplatNamePost: TStringField;
    spPrognozOplatTovarKredit: TBCDField;
    spPrognozOplatDayDelay: TSmallintField;
    spPrognozOplatKOplat: TBCDField;
    cbFilter: TCheckBox;
    bbPrint: TBitBtn;
    spPrognozOplatKOplatReal: TBCDField;
    spPrognozOplatOKPO: TStringField;
    mdPrognozOplat: TRxMemoryData;
    mdPrognozOplatNamePost: TStringField;
    mdPrognozOplatTovarKredit: TBCDField;
    mdPrognozOplatDayDelay: TSmallintField;
    mdPrognozOplatKOplat: TBCDField;
    mdPrognozOplatKOplatReal: TBCDField;
    mdPrognozOplatOKPO: TStringField;
    mdPrognozOplatSummaDolg: TBCDField;
    procedure DateEdit1Exit(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure bbActClick(Sender: TObject);
    procedure bbCountOplatClick(Sender: TObject);
    procedure cbFilterClick(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure mdPrognozOplatFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmPrognozOplat: TfmPrognozOplat;
  procedure PrognozOplat;
implementation

uses Data0, Otchets0, CountOplat0, qrPrognozOplat0, UActSverki0;

{$R *.DFM}
procedure PrognozOplat;
begin
 fmPrognozOplat:=TfmPrognozOplat.Create(Application);
 try
 with fmPrognozOplat do
  begin
   DateEdit1.Date:=Date();
   fmPrognozOplat.ShowModal;
  end
 finally
 fmPrognozOplat.spPrognozOplat.Close;
 fmPrognozOplat.Free;
 end;
end;

procedure TfmPrognozOplat.DateEdit1Exit(Sender: TObject);
var
 DatePlat:TDate;
 i:integer;
begin
 DatePlat:=DateEdit1.Date;
 spPrognozOplat.Close;
 spPrognozOplat.Open;
 spPrognozOplat.DisableControls;
 spPrognozOplat.Filtered:=False;
 ProgressBar1.Position:=0;
 ProgressBar1.Max:=spPrognozOplat.RecordCount;
 cbFilter.Visible:=False;
 ProgressBar1.Visible:=True;
 mdPrognozOplat.DisableControls;
 mdPrognozOplat.Close;
 mdPrognozOplat.Open;
 i:=1;
 while not spPrognozOplat.Eof do
  begin
   ProgressBar1.Position:=i;
   mdPrognozOplat.Append;
   mdPrognozOplatDayDelay.AsInteger:=spPrognozOplatDayDelay.AsInteger;
   mdPrognozOplatKOplatReal.AsCurrency:=spPrognozOplatKOplatReal.AsCurrency;
   mdPrognozOplatNamePost.AsString:=spPrognozOplatNamePost.AsString;
   mdPrognozOplatOKPO.AsString:=spPrognozOplatOKPO.AsString;
   mdPrognozOplatSummaDolg.AsCurrency:=spPrognozOplatSummaDolg.AsCurrency;
   mdPrognozOplatTovarKredit.asString:=spPrognozOplatTovarKredit.asString;

   quSummaDo.Close;
   quSummaDo.ParamByName('OKPO').AsString:=spPrognozOplatOKPO.AsString;
   quSummaDo.ParamByName('DateToPlat').AsDate:=DatePlat-spPrognozOplatDayDelay.AsInteger;
   quSummaDo.Open;

   mdPrognozOplatKOplat.AsCurrency:=spPrognozOplatSummaDolg.AsCurrency-spPrognozOplatTovarKredit.AsCurrency-quSummaDoSumma.AsCurrency;
   if mdPrognozOplatKOplat.AsCurrency<0 then
    mdPrognozOplatKOplat.AsCurrency:=0;
   {spPrognozOplat.Edit;
   spPrognozOplatKOplat.AsCurrency:=spPrognozOplatSummaDolg.AsCurrency-spPrognozOplatTovarKredit.AsCurrency-quSummaDoSumma.AsCurrency;
   if spPrognozOplatKOplat.AsCurrency<0 then
    spPrognozOplatKOplat.AsCurrency:=0;
   spPrognozOplat.Post;}

   quSummaDo.Close;
   mdPrognozOplat.Post;
   Inc(i);
   spPrognozOplat.Next;
  end;
 spPrognozOplat.First;
 spPrognozOplat.Filtered:=cbFilter.Checked;
 spPrognozOplat.EnableControls;
 mdPrognozOplat.Filtered:=cbFilter.Checked;
 mdPrognozOplat.EnableControls;
 ProgressBar1.Visible:=False;
 cbFilter.Visible:=True;

 spPrognozOplat.Close;
 ProgressBar1.Position:=0;
end;

procedure TfmPrognozOplat.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmPrognozOplat.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if (Key in Data0.SearchSet) and
    (DBGridEh1.Columns[DBGridEh1.Col-1].ReadOnly) then
  begin
   SearchString:=SearchString+Key;
   if not mdPrognozOplat.Locate('NamePost',SearchString,[loCaseInsensitive, loPartialKey]) then
    SearchString:=Copy(SearchString,Length(SearchString)-1,1);
  end;
end;

procedure TfmPrognozOplat.bbActClick(Sender: TObject);
begin
 ActSverkiNew(mdPrognozOplatOKPO.AsString, mdPrognozOplatNamePost.AsString);
end;

procedure TfmPrognozOplat.bbCountOplatClick(Sender: TObject);
begin
 CountOplat(mdPrognozOplatOKPO.AsString,DateEdit1.Date);
end;

procedure TfmPrognozOplat.cbFilterClick(Sender: TObject);
begin
 mdPrognozOplat.Filtered:=cbFilter.Checked;
end;

procedure TfmPrognozOplat.bbPrintClick(Sender: TObject);
begin
 qrPrognozOplat:=TqrPrognozOplat.Create(Application);
 try
 qrPrognozOplat.QRLabel10.Caption:=DateToStr(DateEdit1.Date);
 qrPrognozOplat.Preview;
 finally
 qrPrognozOplat.Free;
 end;
end;

procedure TfmPrognozOplat.DBGridEh1DblClick(Sender: TObject);
begin
 CountOplat(mdPrognozOplatOKPO.AsString,DateEdit1.Date);
end;

procedure TfmPrognozOplat.mdPrognozOplatFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=(not mdPrognozOplatTovarKredit.IsNull);
 // and (mdPrognozOplatTovarKredit.AsCurrency<>0);
end;

end.
