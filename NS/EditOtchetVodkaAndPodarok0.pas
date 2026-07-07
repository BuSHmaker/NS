unit EditOtchetVodkaAndPodarok0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, Grids, DBGrids, RXDBCtrl, DBTables,
  RxQuery;

type
  TfmEditOtchetVodkaAndPodarok = class(TForm)
    quNaklR: TRxQuery;
    dsNaklR: TDataSource;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    quNaklRNaklNo: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNom: TIntegerField;
    quNaklRSumma: TBCDField;
    quNaklRName: TStringField;
    bbExit: TBitBtn;
    procedure RxDBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditOtchetVodkaAndPodarok: TfmEditOtchetVodkaAndPodarok;
  procedure EditOtchetVodkaAndPodarok(DateBegin,DateEnd:TDate;PostNo:integer);
implementation

uses NaklR0;

{$R *.DFM}

procedure EditOtchetVodkaAndPodarok(DateBegin,DateEnd:TDate;PostNo:integer);
begin
 fmEditOtchetVodkaAndPodarok:=TfmEditOtchetVodkaAndPodarok.Create(Application);
 try
 with fmEditOtchetVodkaAndPodarok do
  begin
   quNaklR.ParamByName('DateBegin').AsDate:=DateBegin;
   quNaklR.ParamByName('DateEnd').AsDate:=DateEnd;
   quNaklR.ParamByName('PostNo').AsInteger:=PostNo;
   quNaklR.Open;
   fmEditOtchetVodkaAndPodarok.ShowModal;
  end;
 finally
 fmEditOtchetVodkaAndPodarok.quNaklR.Close;
 fmEditOtchetVodkaAndPodarok.Free;
 end;
end;
procedure TfmEditOtchetVodkaAndPodarok.RxDBGrid1DblClick(Sender: TObject);
begin
 EditNaklREx(quNaklRNaklNo.AsInteger);
end;

end.
