unit Oborot361_0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, DB, DBTables, ActnList, ToolWin, cxGraphics,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCheckComboBox, cxCheckBox, cxButtonEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, frxClass, frxDBSet, DateUtils, Menus;

type
  TfrmOborot361 = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    AcExecute: TAction;
    AcPrint: TAction;
    AcExit: TAction;
    ToolButton3: TToolButton;
    spOborot361: TStoredProc;
    DateEnd: TDateTimePicker;
    chCBPoints: TcxCheckComboBox;
    qPoints: TQuery;
    qPointsPointNo: TSmallintField;
    qPointsPointName: TStringField;
    chCBBuhs: TcxCheckComboBox;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dsOborot361: TDataSource;
    frxDBOborot361: TfrxDBDataset;
    DateBegin: TDateTimePicker;
    spOborot361OKPO: TStringField;
    spOborot361NamePost: TStringField;
    spOborot361OstatokIn: TBCDField;
    spOborot361SummaRashod: TBCDField;
    spOborot361SummaPlatP: TBCDField;
    spOborot361SummaRet: TBCDField;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1OKPO: TcxGridDBColumn;
    cxGrid1DBTableView1NamePost: TcxGridDBColumn;
    cxGrid1DBTableView1OstatokIn: TcxGridDBColumn;
    cxGrid1DBTableView1SummaRashod: TcxGridDBColumn;
    cxGrid1DBTableView1SummaPlatP: TcxGridDBColumn;
    cxGrid1DBTableView1SummaRet: TcxGridDBColumn;
    spOborot361Result: TCurrencyField;
    cxGrid1DBTableView1Result: TcxGridDBColumn;
    frxReport1: TfrxReport;
    AcActSverki: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    procedure AcExecuteExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure AcExitExecute(Sender: TObject);
    procedure AcPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure chCBPointsKeyPress(Sender: TObject; var Key: Char);
    procedure spOborot361CalcFields(DataSet: TDataSet);
    procedure AcActSverkiExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOborot361: TfrmOborot361;
  procedure Oborot361;
implementation

uses Data0, Otchets0, UActSverki0;

{$R *.dfm}

procedure Oborot361;
var i:byte;
Begin
 try
  frmOborot361:=TfrmOborot361.Create(Application);
  With  frmOborot361 do
  Begin
   DateBegin.Date:=EncodeDate(YearOf(now),MonthOf(now),1);
   DateEnd.Date:=EncodeDate(YearOf(now),MonthOf(now),DaysInMonth(Now));
   qPoints.Close;
   qPoints.Open;
   chCBPoints.Properties.Items.Clear;
   While not qPoints.Eof do
   Begin
    With  chCBPoints.Properties.Items.Add do
    Begin
     Description:=qPointsPointName.AsString;
     ShortDescription:=qPointsPointName.AsString;
     Tag:=qPointsPointNo.AsInteger;
     chCBPoints.States[chCBPoints.Properties.Items.Count-1]:=cbsChecked;
    end;
    qPoints.Next;
   end;
   for i:=0 to 3 do
   chCBBuhs.States[i]:=cbsChecked;
   ShowModal;
  end;
 finally
  frmOborot361.Free;
 end;
end;

procedure TfrmOborot361.AcExecuteExecute(Sender: TObject);
Var i:integer;
    s:string;
begin
 spOborot361.Close;
 spOborot361.ParamByName('@DateBegin').AsDate:=DateBegin.Date;
 spOborot361.ParamByName('@DateEnd').AsDate:=DateEnd.Date;
 s:='(';
 for i:=0 to chCBPoints.Properties.Items.Count-1 do
  if chCBPoints.States[i]=cbsChecked  then
   s:=s+inttostr(chCBPoints.Properties.Items.Items[i].tag)+',';
 s[length(s)]:=')';
 spOborot361.ParamByName('@Points').AsString:=s;
 s:='(';
 for i:=0 to chCBBuhs.Properties.Items.Count-1 do
  if chCBBuhs.States[i]=cbsChecked  then
   s:=s+inttostr(chCBBuhs.Properties.Items.Items[i].tag)+',';
 s[length(s)]:=')';
 spOborot361.ParamByName('@Buhs').AsString:=s;
 spOborot361.Open;
end;

procedure TfrmOborot361.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
AcExecute.Enabled:=(chCBBuhs.Text<>'Не выбрано') and
                   (chCBPoints.Text<>'Не выбрано') and
                   (DateBegin.Date <= DateEnd.Date);
AcPrint.Enabled:=spOborot361.Active;
AcActSverki.Enabled:=not (spOborot361.IsEmpty);
end;

procedure TfrmOborot361.AcExitExecute(Sender: TObject);
begin
frmOborot361.Close;
end;

procedure TfrmOborot361.AcPrintExecute(Sender: TObject);
begin
//
frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'Oborot361.fr3');
frxReport1.ShowReport(true);
end;

procedure TfrmOborot361.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
if VarName='DateBegin' then
Value:= DateBegin.Date;

if VarName='DateEnd' then
Value:= DateEnd.Date;

if VarName='Points' then
Value:= chCBPoints.Text;

if VarName='Buhs' then
Value:= chCBBuhs.Text;

end;

procedure TfrmOborot361.chCBPointsKeyPress(Sender: TObject; var Key: Char);
Var i:integer;
begin
 if key='-' then
 Begin
  For i:=0 to (Sender as TcxCheckComboBox).Properties.Items.Count-1 do
  Begin
   (Sender as TcxCheckComboBox).States[i]:=cbsUnchecked;
  End;
  if (Sender as TcxCheckComboBox).DroppedDown then
  Begin
   (Sender as TcxCheckComboBox).DroppedDown:=false;
   (Sender as TcxCheckComboBox).DroppedDown:=true;
  end;
 end;

 if key='+' then
 Begin
  For i:=0 to (Sender as TcxCheckComboBox).Properties.Items.Count-1 do
  Begin
   (Sender as TcxCheckComboBox).States[i]:=cbsChecked;
  End;
  if (Sender as TcxCheckComboBox).DroppedDown then
  Begin
   (Sender as TcxCheckComboBox).DroppedDown:=false;
   (Sender as TcxCheckComboBox).DroppedDown:=true;
  end;
 end;
 //(Sender as TcxCheckComboBox).Repaint;
end;

procedure TfrmOborot361.spOborot361CalcFields(DataSet: TDataSet);
begin
 spOborot361Result.AsCurrency:=spOborot361OstatokIn.AsCurrency+
                               spOborot361SummaRashod.AsCurrency-
                               spOborot361SummaPlatP.AsCurrency-
                               spOborot361SummaRet.AsCurrency;
end;

procedure TfrmOborot361.AcActSverkiExecute(Sender: TObject);
begin
//
  ActSverkiNew(spOborot361OKPO.AsString, spOborot361NamePost.AsString);
end;

end.
