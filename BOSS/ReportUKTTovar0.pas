unit ReportUKTTovar0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, ComCtrls, ToolWin, DB, ADODB;

type
  TfmReportUKTTovar = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    DBGridEh1: TDBGridEh;
    spReportUKT: TADOStoredProc;
    dsReportUKTTovar: TDataSource;
    spReportUKTTovarNo: TSmallintField;
    spReportUKTNameTovar: TStringField;
    spReportUKTCompanyName: TStringField;
    spReportUKTKolP: TBCDField;
    spReportUKTSummaP: TBCDField;
    spReportUKTKolR: TBCDField;
    spReportUKTSummaR: TBCDField;
    spReportUKTdeltaKol: TBCDField;
    spReportUKTdeltaSum: TBCDField;
    spReportUKTdeltaSumK: TBCDField;
    procedure ToolButton3Click(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1GetCellParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; State: TGridDrawState);
    procedure ToolButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmReportUKTTovar: TfmReportUKTTovar;
  procedure ReportUKTTovar;

implementation
uses ReportUKT0, IUtils;

{$R *.dfm}
procedure ReportUKTTovar;
begin
 try
 fmReportUKTTovar:=TfmReportUKTTovar.Create(Application);
 with fmReportUKTTovar do
  begin
   fmReportUKTTovar.Caption:= fmReportUKTTovar.Caption + ' ('+fmReportUKT.spReportUKTCodeUKT.AsString+')';
   spReportUKT.Close;
   spReportUKT.Parameters.FindParam('@DateBegin').Value:= fmReportUKT.DateTimePicker1.DateTime ;
   spReportUKT.Parameters.FindParam('@DateEnd').Value:=fmReportUKT.DateTimePicker2.Date;
   spReportUKT.Parameters.FindParam('@Points').Value:=fmReportUKT.Points;
   spReportUKT.Parameters.FindParam('@Mode').Value:=1;
   spReportUKT.Parameters.FindParam('@CodeUKT').Value:= fmReportUKT.spReportUKTCodeUKT.AsString;
   spReportUKT.Parameters.FindParam('@Koeff').Value:=fmReportUKT.CalcEdit1.Value;
   Screen.Cursor:=crHourGlass;
   spReportUKT.Open;
  end;

 fmReportUKTTovar.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmReportUKTTovar.spReportUKT.Close;
 fmReportUKTTovar.Free;
 end;
end;


procedure TfmReportUKTTovar.ToolButton3Click(Sender: TObject);
begin
 fmReportUKTTovar.Close;
end;

procedure TfmReportUKTTovar.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_ESCAPE: fmReportUKTTovar.Close;
 end;

end;

procedure TfmReportUKTTovar.DBGridEh1GetCellParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  State: TGridDrawState);
begin
if (spReportUKT.FieldByName('deltaSum').AsFloat < 0) and (Column.FieldName = 'deltaSum' ) then
   AFont.Color:=clRed;
if (spReportUKT.FieldByName('deltaSumK').AsFloat < 0) and (Column.FieldName = 'deltaSumK' ) then
   AFont.Color:=clRed;
if (spReportUKT.FieldByName('deltaKol').AsFloat < 0) and (Column.FieldName = 'deltaKol' ) then
   AFont.Color:=clRed;

end;

procedure TfmReportUKTTovar.ToolButton2Click(Sender: TObject);
begin
 if not CheckExcelInstall then begin
  ShowMessage('EXCEL не установлен');
  exit;
 end;
 spReportUKT.DisableControls;
 try
 CreateAndShowExcel('Приход расход по товарам по коду УКТВЭД ('+fmReportUKT.spReportUKTCodeUKT.AsString+')',IIf(fmReportUKT.spReportUKTCodeUKT.AsString<>'',fmReportUKT.spReportUKTCodeUKT.AsString,'пусто'),spReportUKT);
 finally
 spReportUKT.EnableControls;
 end;

end;

end.
