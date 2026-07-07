unit SaleVidTov0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, cxGraphics, StdCtrls, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCheckComboBox, CheckLst, DB, DBTables, RxQuery, IUtils, ADODB;

type
  TfmSaleVidTov = class(TForm)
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
    GroupBox12: TGroupBox;
    cxChCBVidNaklR: TcxCheckComboBox;
    GroupBox5: TGroupBox;
    cbBigKassa: TCheckBox;
    cbKassa: TCheckBox;
    cbBank: TCheckBox;
    quPoint: TQuery;
    quPointPointNo: TSmallintField;
    quPointPointName: TStringField;
    quPointDataBaseName: TStringField;
    cbBuh: TCheckBox;
    quVidNaklR: TRxQuery;
    spSaleVidTov: TADOStoredProc;
    SaveDialogForExcel: TSaveDialog;
    procedure ToolButton3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
  private
     qcVidNaklR : TDBCheckComboBox;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSaleVidTov: TfmSaleVidTov;
  procedure SaleVidTov;

implementation

{$R *.dfm}
procedure SaleVidTov;
begin
 try
 fmSaleVidTov:=TfmSaleVidTov.Create(Application);
 fmSaleVidTov.ShowModal;
 finally
 fmSaleVidTov.Free; 
 end;

end;

procedure TfmSaleVidTov.ToolButton3Click(Sender: TObject);
begin
 fmSaleVidTov.Close;
end;

procedure TfmSaleVidTov.FormCreate(Sender: TObject);
var
 Year,Month,Day:word;
 i:integer;
 DataBaseName: string;
begin
 try
 DecodeDate(Date(),Year,Month,Day);
 DateTimePicker1.Date:= Date-Day+1;
 DateTimePicker2.Date:= Date;

 cbKassa.Checked:=false;
 cbBank.Checked:=true;
 cbBigKassa.Checked:=false;
 cbBuh.Checked:=false;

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

 quVidNaklR.Close;
 quVidNaklR.MacroByName('_From').AsString:= DataBaseName+'.dbo.VidNaklR'  ;
 quVidNaklR.Open;
 qcVidNaklR := TDBCheckComboBox.Create(cxChCBVidNaklR,TDataSet(quVidNaklR),'VidNaklNo','VidNaklName',1, False);
 qcVidNaklR.SetDefaultCheck('(1,6)');


 finally
 quPoint.Close;
 quVidNaklR.Close;
 end;

end;

function DataForProcedure:integer;
var Points, Buhs, VidNaklR: string;
    i:integer;
begin
 Result:=0;
 with fmSaleVidTov do
  begin
    Buhs:='';
    if cbKassa.Checked=true    then Buhs:=Buhs+',1';
    if cbBank.Checked =true    then Buhs:=Buhs+',2';
    if cbBigKassa.Checked=true then Buhs:=Buhs+',3';
    if cbBuh.Checked=true      then Buhs:=Buhs+',4';
    if buhs = '' then begin
     ShowMessage('Нет установленных типов накладных ');
     exit;
    end;
    Delete(Buhs,1,1);
    Buhs:='('+Buhs+')';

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

    vidNaklR :='';
    vidNaklR:=qcVidNaklR.GetMarkResult;
    if vidNaklR = '' then begin
    ShowMessage('Нет установленных видов накладных ');
    exit;
    end;

    spSaleVidTov.Close;

    spSaleVidTov.Parameters.FindParam('@DateBegin').Value:= DateTimePicker1.DateTime ;
    spSaleVidTov.Parameters.FindParam('@DateEnd').Value:=DateTimePicker2.Date;
    spSaleVidTov.Parameters.FindParam('@Points').Value:=Points;
    spSaleVidTov.Parameters.FindParam('@Buh').Value:=Buhs;
    spSaleVidTov.Parameters.FindParam('@VidNaklR').Value:=vidNaklR;
  end;
  Result:=1;

end;

procedure TfmSaleVidTov.ToolButton2Click(Sender: TObject);
begin
 try
  if (DataForProcedure=1) then
   begin
    if not CheckExcelInstall then begin
     ShowMessage('EXCEL не установлен');
     exit;
    end;
   Screen.Cursor:=crHourGlass;
   spSaleVidTov.Open;
   CreateAndShowExcel('Продажи по видам товаров','1',spSaleVidTov);
  end;

 finally
 spSaleVidTov.Close;
 Screen.Cursor:=crDefault;
 end;
end;


end.
