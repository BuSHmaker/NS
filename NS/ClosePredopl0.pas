unit ClosePredopl0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, Db, DBTables, StdCtrls, Buttons, ExtCtrls,
  ComCtrls, ActnList, ToolWin, RxQuery;

type
  TfmClosePredopl = class(TForm)
    quPlatP: TRxQuery;
    dsPlat: TDataSource;
    quNaklR: TRxQuery;
    dsNakl: TDataSource;
    quNaklRNom: TIntegerField;
    UpdatePlatP: TUpdateSQL;
    UpdateNaklR: TUpdateSQL;
    quPlatPNom: TIntegerField;
    quPlatPPlatNo: TIntegerField;
    quNaklRNaklNo: TIntegerField;
    quPlatPSpravka: TStringField;
    quPlatPSummaDolg: TBCDField;
    quPlatPDatePlat: TDateTimeField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRSummaDolg: TBCDField;
    quPlatToNakl: TQuery;
    UpdatePlatToNakl: TUpdateSQL;
    quPlatToNaklPlatNo: TIntegerField;
    quPlatToNaklNaklNo: TIntegerField;
    quPlatToNaklSumma: TBCDField;
    quNaklRNameBuh: TStringField;
    quPlatPNameBuh: TStringField;
    quPlatPSotrudNo: TSmallintField;
    quNaklRSotrudNo: TSmallintField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    paLeft: TPanel;
    RxDBGrid1: TRxDBGrid;
    paCenter: TPanel;
    bbAllLeft: TBitBtn;
    bbAllRight: TBitBtn;
    paRight: TPanel;
    RxDBGrid2: TRxDBGrid;
    ActionList1: TActionList;
    acOK: TAction;
    acCancel: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    cbBuh: TComboBox;
    quPlatToNaklTip: TSmallintField;
    StatusBar1: TStatusBar;
    procedure RxDBGrid2DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure RxDBGrid2DragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure RxDBGrid1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure bbAllLeftClick(Sender: TObject);
    procedure bbAllRightClick(Sender: TObject);
    procedure acOKExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cbBuhChange(Sender: TObject);
    procedure quPlatToNaklNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmClosePredopl: TfmClosePredopl;
  procedure ClosePredopl;
implementation

uses data, DolgNashMoney0;

{$R *.DFM}
procedure ClosePredopl;
var
 RetDolgNashMoney:TRetDolgNashMoney;
begin
 RetDolgNashMoney:=DolgNashMoney;

 if RetDolgNashMoney.PostNo=0 then Exit;
 fmClosePredopl:=TfmClosePredopl.Create(Application);
 try
 Screen.Cursor:=crHourGlass;
 fmClosePredopl.quPlatP.ParamByName('PostNo').AsInteger:=RetDolgNashMoney.PostNo;
 fmClosePredopl.quNaklR.ParamByName('PostNo').AsInteger:=RetDolgNashMoney.PostNo;
 //fmClosePredopl.quPlatP.Open;
 //fmClosePredopl.quNaklR.Open;
 fmClosePredopl.cbBuh.ItemIndex:=0;
 fmClosePredopl.cbBuhChange(nil);

 fmClosePredopl.quPlatToNakl.Open;
 Screen.Cursor:=crDefault;
 fmClosePredopl.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmClosePredopl.quPlatP.Close;
 fmClosePredopl.quNaklR.Close;
 fmClosePredopl.quPlatToNakl.Close;
 fmClosePredopl.Free;
 end;
end;

procedure TfmClosePredopl.RxDBGrid2DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
var
 ACol,ARow:Longint;

begin
 if Source=RxDBGrid1 then
  begin
   fmClosePredopl.ActiveControl:=RxDBGrid2;
   RxDBGrid2.MouseToCell(X,Y,ACol,ARow);
   RxDBGrid2.SelectedRows.CurrentRowSelected:=True;
   if ARow>=0 then
    begin
     RxDBGrid2.DataSource.DataSet.MoveBy(ARow-RxDBGrid2.Row);
     //RxDBGrid2.Row:=ARow;
    end;
  end;
end;

procedure TfmClosePredopl.RxDBGrid2DragDrop(Sender, Source: TObject; X,
  Y: Integer);
begin
 quPlatP.Edit;
 quNaklR.Edit;
 quPlatToNakl.Insert;
 if quPlatPSummaDolg.AsFloat>quNaklRSummaDolg.AsFloat then
  begin
   quPlatToNaklPlatNo.AsInteger:=quPlatPPlatNo.AsInteger;
   quPlatToNaklNaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
   quPlatToNaklSumma.AsFloat:=quNaklRSummaDolg.AsFloat;
   quPlatPSummaDolg.AsFloat:=quPlatPSummaDolg.AsFloat-quNaklRSummaDolg.AsFloat;
   quPlatPSotrudNo.AsInteger:=quNaklRSotrudNo.AsInteger;
   quNaklRSummaDolg.AsFloat:=0
  end
 else
  begin
   quPlatToNaklPlatNo.AsInteger:=quPlatPPlatNo.AsInteger;
   quPlatToNaklNaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
   quPlatToNaklSumma.AsFloat:=quPlatPSummaDolg.AsFloat;
   quNaklRSummaDolg.AsFloat:=quNaklRSummaDolg.AsFloat-quPlatPSummaDolg.AsFloat;
   quPlatPSummaDolg.AsFloat:=0;
   quPlatPSotrudNo.AsInteger:=quNaklRSotrudNo.AsInteger;
  end;
 quPlatP.Post;
 quNaklR.Post;
 quPlatToNakl.Post;
end;

procedure TfmClosePredopl.RxDBGrid1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 if Button=mbLeft then
  begin
   RxDBGrid1.BeginDrag(True);
  end;
end;

procedure TfmClosePredopl.bbAllLeftClick(Sender: TObject);
begin
 quNaklR.CancelUpdates;
 quPlatP.CancelUpdates;
 quPlatToNakl.CancelUpdates;
end;

procedure TfmClosePredopl.bbAllRightClick(Sender: TObject);
begin
 quPlatP.First;
 quNaklR.First;
 while not quPlatP.EOF do
  begin
   while (not quNaklR.EOF)do
    begin
     quPlatP.Edit;
     quNaklR.Edit;
     quPlatToNakl.Insert;
     if quPlatPSummaDolg.AsFloat>quNaklRSummaDolg.AsFloat then
      begin
       quPlatToNaklPlatNo.AsInteger:=quPlatPPlatNo.AsInteger;
       quPlatToNaklNaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
       quPlatToNaklSumma.AsFloat:=quNaklRSummaDolg.AsFloat;
       quPlatPSummaDolg.AsFloat:=quPlatPSummaDolg.AsFloat-quNaklRSummaDolg.AsFloat;
       quNaklRSummaDolg.AsFloat:=0;
       quPlatPSotrudNo.AsInteger:=quNaklRSotrudNo.AsInteger;
      end
     else
      begin
       quPlatToNaklPlatNo.AsInteger:=quPlatPPlatNo.AsInteger;
       quPlatToNaklNaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
       quPlatToNaklSumma.AsFloat:=quPlatPSummaDolg.AsFloat;
       quNaklRSummaDolg.AsFloat:=quNaklRSummaDolg.AsFloat-quPlatPSummaDolg.AsFloat;
       quPlatPSummaDolg.AsFloat:=0;
       quPlatPSotrudNo.AsInteger:=quNaklRSotrudNo.AsInteger;
      end;
     quPlatP.Post;
     quNaklR.Post;
     quPlatToNakl.Post;
     if (quNaklRSummaDolg.AsFloat>0) then break;
     quNaklR.Next;
    end;
   quPlatP.Next;
  end;
end;

procedure TfmClosePredopl.acOKExecute(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 dmDataModule.dbDatabase.ApplyUpdates([quPlatToNakl,quPlatP]);
 Screen.Cursor:=crDefault;
 fmClosePredopl.Close;
end;

procedure TfmClosePredopl.acCancelExecute(Sender: TObject);
begin
 fmClosePredopl.Close;
end;

procedure TfmClosePredopl.cbBuhChange(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 try
 quNaklR.Close;
 quPlatP.Close;
 case cbBuh.ItemIndex of
  0:begin
     quNaklR.MacroByName('_Buh').AsString:='(1,2,4)';
     quPlatP.MacroByName('_Buh').AsString:='(1,2,4)';
    end;
  1:begin
     quNaklR.MacroByName('_Buh').AsString:='(3)';
     quPlatP.MacroByName('_Buh').AsString:='(3)';
    end;
 end;
 quNaklR.Open;
 quPlatP.Open;;
 finally
 Screen.Cursor:=crDefault;
 end;

end;

procedure TfmClosePredopl.quPlatToNaklNewRecord(DataSet: TDataSet);
begin
 quPlatToNaklTip.AsInteger:=1;
end;

end.
