unit OtchetVodkaAndPodarok0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, ExtCtrls, Grids, DBGrids, RXDBCtrl,
  frxDBSet, frxClass, Menus;

type
  TfmOtchetVodkaAndPodarok = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    spOtchetVodkaAndPodarok: TStoredProc;
    dsOtchetVodkaAndPodarok: TDataSource;
    spOtchetVodkaAndPodarokPostNo: TSmallintField;
    spOtchetVodkaAndPodarokName: TStringField;
    spOtchetVodkaAndPodarokSummaNakl: TBCDField;
    spOtchetVodkaAndPodarokSummaVodka: TBCDField;
    spOtchetVodkaAndPodarokSummaPodarok: TBCDField;
    bbExit: TBitBtn;
    bbPrint: TBitBtn;
    frxDBOtchetVodkaAndPodarok: TfrxDBDataset;
    spOtchetVodkaAndPodarokSummaPodarokCalc: TBCDField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    frxReport1: TfrxReport;
    procedure bbPrintClick(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure spOtchetVodkaAndPodarokCalcFields(DataSet: TDataSet);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
  private
    { Private declarations }
    DateBegin,DateEnd:TDate;
  public
    { Public declarations }
  end;

var
  fmOtchetVodkaAndPodarok: TfmOtchetVodkaAndPodarok;
  procedure OtchetVodkaAndPodarok;
implementation

uses GetDate0, EditOtchetVodkaAndPodarok0, EditOtchetPodarok0, data;

{$R *.DFM}

procedure OtchetVodkaAndPodarok;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchetVodkaAndPodarok:=TfmOtchetVodkaAndPodarok.Create(Application);
 try
 with fmOtchetVodkaAndPodarok do
  begin
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   fmOtchetVodkaAndPodarok.Caption:='Водка и подарки за '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   spOtchetVodkaAndPodarok.ParamByName('@DateBegin').AsDate:=Period[1];
   spOtchetVodkaAndPodarok.ParamByName('@DateEnd').AsDate:=Period[2];
   spOtchetVodkaAndPodarok.Open;
   Screen.Cursor:=crDefault;
   fmOtchetVodkaAndPodarok.ShowModal;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchetVodkaAndPodarok.spOtchetVodkaAndPodarok.Close;
 fmOtchetVodkaAndPodarok.Free;
 end;
end;

procedure TfmOtchetVodkaAndPodarok.bbPrintClick(Sender: TObject);
begin
 spOtchetVodkaAndPodarok.DisableControls;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'OtchetVodkaAndPodarok0.fr3');
 frxReport1.ShowReport;
 finally
 spOtchetVodkaAndPodarok.EnableControls;
 end;
end;

procedure TfmOtchetVodkaAndPodarok.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=fmOtchetVodkaAndPodarok.Caption;
end;

procedure TfmOtchetVodkaAndPodarok.RxDBGrid1DblClick(Sender: TObject);
begin
 if RxDBGrid1.Col=5 then
  EditOtchetPodarok(DateBegin,DateEnd,spOtchetVodkaAndPodarokPostNo.AsInteger)
 else
  EditOtchetVodkaAndPodarok(DateBegin,DateEnd,spOtchetVodkaAndPodarokPostNo.AsInteger);
end;

procedure TfmOtchetVodkaAndPodarok.spOtchetVodkaAndPodarokCalcFields(
  DataSet: TDataSet);
begin
 spOtchetVodkaAndPodarokSummaPodarokCalc.AsCurrency:=
        spOtchetVodkaAndPodarokSummaNakl.AsCurrency-
        spOtchetVodkaAndPodarokSummaVodka.AsCurrency;
end;

procedure TfmOtchetVodkaAndPodarok.N1Click(Sender: TObject);
begin
 EditOtchetVodkaAndPodarok(DateBegin,DateEnd,spOtchetVodkaAndPodarokPostNo.AsInteger);
end;

procedure TfmOtchetVodkaAndPodarok.N2Click(Sender: TObject);
begin
 EditOtchetPodarok(DateBegin,DateEnd,spOtchetVodkaAndPodarokPostNo.AsInteger)
end;

end.
