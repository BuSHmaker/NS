unit UAgentsInMatrix;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, DB, DBTables, RxQuery, StdCtrls, ToolWin,
  ComCtrls, Buttons;

type
  TfmAgentsInMatrix = class(TForm)
    DBGridEh1: TDBGridEh;
    QAgentsToDate: TRxQuery;
    DataSource1: TDataSource;
    QAgentsToDateMatrixNo: TAutoIncField;
    QAgentsToDateDatematrix: TDateTimeField;
    QAgentsToDateSotrudName: TStringField;
    QAgentsSelection: TRxQuery;
    QAgentsSelectionMatrixNo: TAutoIncField;
    QAgentsSelectionDatematrix: TDateTimeField;
    QAgentsSelectionSotrudName: TStringField;
    GroupBox1: TGroupBox;
    BitBtn1: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure DBGridEh1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public

    { Public declarations }
  end;

var
  fmAgentsInMatrix: TfmAgentsInMatrix;

implementation

uses data, UFilterMatrix, UMatrixEdit;

{$R *.dfm}

procedure TfmAgentsInMatrix.FormCreate(Sender: TObject);
begin
 If fmFilterMatrix.RadioButton1.Checked=true then
   begin
    DataSource1.DataSet:=QAgentsToDate;
    QAgentsToDate.Active:=false;
    QAgentsToDate.ParamByName('DateBegin').Value:=fmFilterMatrix.DateBegin;
    QAgentsToDate.ParamByName('DateEnd').Value:=fmFilterMatrix.DateEnd;
    QAgentsToDate.Active:=true;
  end;
 If fmFilterMatrix.RadioButton2.Checked=true then
   begin
    DataSource1.DataSet:=QAgentsSelection;
    QAgentsSelection.Active:=false;
    QAgentsSelection.ParamByName('SotrudNo').AsInteger:=fmFilterMatrix.SotrudNo;
    QAgentsSelection.Active:=true;
  end;
   DBGridEh1.Enabled:=false;
end;

procedure TfmAgentsInMatrix.DBGridEh1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
;
   
end;

procedure TfmAgentsInMatrix.BitBtn1Click(Sender: TObject);
begin
 fmAgentsInMatrix.Close;
 fmEditMatrix.Close;
end;

procedure TfmAgentsInMatrix.FormShow(Sender: TObject);
begin
 DBGridEh1.Enabled:=true;
end;

procedure TfmAgentsInMatrix.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   If (Key = VK_return)  Then
   begin
   fmEditMatrix.Filter_MatrixNo:=DBGridEh1.FieldColumns['MatrixNo'].Field.AsInteger;
   //fmAgentsInMatrix.Visible:=false;
   fmAgentsInMatrix.Close;
   fmEditMatrix.ToolButton1.Click;
   end
end;

end.
