unit ReportUKT0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, Grids, DBGridEh, StdCtrls, CheckLst, ComCtrls,
  ToolWin, ADODB, Mask, ToolEdit, CurrEdit;

type
  TfmReportUKT = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    GroupBox1: TGroupBox;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker2: TDateTimePicker;
    DateTimePicker1: TDateTimePicker;
    GroupBox6: TGroupBox;
    CheckListBox1: TCheckListBox;
    clbPoints: TCheckListBox;
    DBGridEh1: TDBGridEh;
    quPoint: TQuery;
    quPointPointNo: TSmallintField;
    quPointPointName: TStringField;
    quPointDataBaseName: TStringField;
    ToolButton1: TToolButton;
    spReportUKT: TADOStoredProc;
    dsReportUKT: TDataSource;
    spReportUKTCodeUKT: TStringField;
    spReportUKTKolP: TBCDField;
    spReportUKTSummaP: TBCDField;
    spReportUKTKolR: TBCDField;
    spReportUKTSummaR: TBCDField;
    spReportUKTdeltaKol: TBCDField;
    Label3: TLabel;
    CalcEdit1: TRxCalcEdit;
    spReportUKTdeltaSum: TBCDField;
    spReportUKTdeltaSumK: TBCDField;
    ToolButton4: TToolButton;
    procedure ToolButton3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure DBGridEh1GetCellParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; State: TGridDrawState);
    procedure ToolButton4Click(Sender: TObject);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ToolButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Points: string;
  end;

var
  fmReportUKT: TfmReportUKT;
  procedure ReportUKT;

implementation
uses ReportUKTTovar0, IUtils;

{$R *.dfm}
procedure ReportUKT;
begin
 try
 fmReportUKT:=TfmReportUKT.Create(Application);
 fmReportUKT.ShowModal;
 finally
 fmReportUKT.Free;
 end;

end;

procedure TfmReportUKT.ToolButton3Click(Sender: TObject);
begin
 fmReportUKT.Close;
end;

procedure TfmReportUKT.FormCreate(Sender: TObject);
var
 Year,Month,Day:word;
 i:integer;
 DataBaseName: string;
 FirstDay: TDateTime;
begin
 try
 CalcEdit1.Value:=20;
 
 DecodeDate(Date(),Year,Month,Day);
 FirstDay:=Encodedate(Year,Month,1);
 DateTimePicker1.Date:= Encodedate(2010,1,1);
 DateTimePicker2.Date:= IncMonth(FirstDay)-1;

 quPoint.Close;
 quPoint.Open;
 clbPoints.Items.Clear;
 While Not quPoint.Eof do  begin
   clbPoints.Items.AddObject(quPoint.FieldValues['PointName'],TObject(quPointPointNo.AsInteger));
   quPoint.Next;
 end;
 For i:=0 to clbPoints.Count-1 do clbPoints.Checked[i]:= true;

 quPoint.Locate('PointNo',1,[]);
 DataBaseName:= quPoint.FieldByName('DataBaseName').AsString ;
 finally
 quPoint.Close;

 end;
end;

function DataForProcedure:integer;
var  i:integer;
begin
 Result:=0;
 with fmReportUKT do
  begin
    Points:='';
    For i:=0 to clbPoints.Count-1 do
    if  clbPoints.Checked[i]=true then
     Points:=Points+','+IntToStr(Integer(clbPoints.Items.Objects[i]));

    if Points = '' then begin
    ShowMessage('Нет установленных филиалов ');
    exit;
    end;
    Delete(Points,1,1);
    Points:='('+Points+')';

    spReportUKT.Close;
    spReportUKT.Parameters.FindParam('@DateBegin').Value:= DateTimePicker1.DateTime ;
    spReportUKT.Parameters.FindParam('@DateEnd').Value:=DateTimePicker2.Date;
    spReportUKT.Parameters.FindParam('@Points').Value:=Points;
    spReportUKT.Parameters.FindParam('@Mode').Value:=0;
    spReportUKT.Parameters.FindParam('@CodeUKT').Value:='-1';
    spReportUKT.Parameters.FindParam('@Koeff').Value:=CalcEdit1.Value;
  end;
  Result:=1;

end;

procedure TfmReportUKT.ToolButton1Click(Sender: TObject);
begin
 try
  if (DataForProcedure=1) then
   begin
    Screen.Cursor:=crHourGlass;
    spreportUKT.Open;
   end; 
 finally
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmReportUKT.DBGridEh1GetCellParams(Sender: TObject;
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

procedure TfmReportUKT.ToolButton4Click(Sender: TObject);
begin
 ReportUKTTovar;
end;

procedure TfmReportUKT.DBGridEh1DblClick(Sender: TObject);
begin
 ReportUKTTovar;
end;

procedure TfmReportUKT.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN: ReportUKTTovar;
 end; 

end;

procedure TfmReportUKT.ToolButton2Click(Sender: TObject);
begin
 if not CheckExcelInstall then begin
  ShowMessage('EXCEL не установлен');
  exit;
 end;
 spReportUKT.DisableControls;
 try
 CreateAndShowExcel('Приход расход в разрезе кодов УКТВЭД','1',spReportUKT);
 finally
 spReportUKT.EnableControls;
 end;

end;

end.
