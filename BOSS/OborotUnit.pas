unit OborotUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, CheckLst, ToolEdit, ComCtrls, Mask,
  ToolWin, ActnList, Grids, DBGrids, RxMemDS, frxClass, frxDBSet, DBGridEh;

type
  TfrmOborot = class(TForm)
    spOborot: TStoredProc;
    ToolBar1: TToolBar;
    deDateBegin: TDateEdit;
    ToolButton5: TToolButton;
    ComboEdit1: TComboEdit;
    ToolButton2: TToolButton;
    ToolButton1: TToolButton;
    ToolButton6: TToolButton;
    ToolButton4: TToolButton;
    clbPoints: TCheckListBox;
    ActionList1: TActionList;
    AcExec: TAction;
    DataSource1: TDataSource;
    spOborotNamePost: TStringField;
    spOborotOKPO: TStringField;
    spOborotSummaK: TBCDField;
    spOborotSummaD: TBCDField;
    AcExport: TAction;
    frDBOborot: TfrxDBDataset;
    AcPrint: TAction;
    DBGridEh1: TDBGridEh;
    frxReport1: TfrxReport;
    ToolButton3: TToolButton;
    AcExit: TAction;
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure clbPointsExit(Sender: TObject);
    procedure clbPointsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure AcExecExecute(Sender: TObject);
    procedure AcExportExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure AcPrintExecute(Sender: TObject);
    procedure AcExitExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
  private
  Points:string;
  Buhs:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOborot: TfrmOborot;
  Procedure Oborot;

implementation

uses Data0, StdConvs, SelTip, DBGridExportToExcel;

{$R *.dfm}
Procedure Oborot;
var
 i:integer;
begin
 frmOborot:=TfrmOborot.Create(Application);
 try
  with frmOborot do
  begin
   dmDataModule.quPoints.Open;
   dmDataModule.quPoints.First;
   clbPoints.Items.Clear;
   while not dmDataModule.quPoints.Eof do
   begin
    i:=clbPoints.Items.AddObject(dmDataModule.quPointsPointName.AsString,TObject(dmDataModule.quPointsPointNo.AsInteger));
    clbPoints.Checked[i]:=True;
    dmDataModule.quPoints.Next;
   end;
   dmDataModule.quPoints.Close;
   ComboEdit1.Text:='';
   clbPointsExit(nil);
   deDateBegin.Date:=Date();
   ShowModal;
  end;
 finally
  frmOborot.Free;
 end;
end;

procedure TfrmOborot.ComboEdit1ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbPoints.Width:=ComboEdit1.Width;
 clbPoints.Height:=225;
 P.x:=0;
 P.y:=ComboEdit1.Height;
 clbPoints.Left:=frmOborot.ScreenToClient(ComboEdit1.ClientToScreen(P)).x;
 clbPoints.Top:=frmOborot.ScreenToClient(ComboEdit1.ClientToScreen(P)).y;
 clbPoints.Ctl3D:=False;
 clbPoints.Show;
 clbPoints.SetFocus;
end;

procedure TfrmOborot.clbPointsExit(Sender: TObject);
var
 i:integer;
begin
 clbPoints.Visible:=False;
 Points:='';
 ComboEdit1.Text:='';
 for i:=0 to clbPoints.Items.Count-1 do
  begin
   if clbPoints.Checked[i] then
    begin
     Points:=Points+IntToStr(Integer(clbPoints.Items.Objects[i]))+',';
     ComboEdit1.Text:=ComboEdit1.Text+clbPoints.Items[i]+',';
    end
  end;
 if Length(Points)>0 then
  begin
   Points:='('+Points;
   Points[Length(Points)]:=')';
  end;
end;

procedure TfrmOborot.clbPointsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbPoints.Items.Count-1 do
                clbPoints.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbPoints.Items.Count-1 do
                clbPoints.Checked[i]:=True;
              end;
  VK_RETURN:frmOborot.SelectNext(clbPoints,True,True); //потеря фокуса
 end;
end;

procedure TfrmOborot.AcExecExecute(Sender: TObject);
begin
//
 if clbPoints.Visible then
  clbPointsExit(nil);
 Buhs:=SelectTip;
 if Buhs='' then exit;
 spOborot.ParamByName('@DateEnd').AsDate:=deDateBegin.Date;
 spOborot.ParamByName('@Points').AsString:=Points;
 spOborot.ParamByName('@Buhs').AsString:=Buhs;
 spOborot.Open;
end; 
procedure TfrmOborot.AcExportExecute(Sender: TObject);
begin
 SendtoExcel(nil,DBGridEh1,nil);
end;

procedure TfrmOborot.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
if varName='Dat'
then Value:=deDateBegin.Date;

if VarName='SD'
then Value:=DBGridEh1.Columns[2].Footer.SumValue;

if VarName='SK'
then Value:=DBGridEh1.Columns[3].Footer.SumValue;

end;

procedure TfrmOborot.AcPrintExecute(Sender: TObject);
begin
 frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'Oborot.fr3');
 frxreport1.ShowReport(true);
end;

procedure TfrmOborot.AcExitExecute(Sender: TObject);
begin
frmOborot.Close;
end;

procedure TfrmOborot.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
AcPrint.Enabled:=not(spOborot.IsEmpty);
AcExport.Enabled:=not(spOborot.IsEmpty);
end;

end.
