unit ClosePredoplD0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, Db, DBTables, StdCtrls, Buttons, ExtCtrls,
  RxQuery, ActnList, ComCtrls, ToolWin;

type
  TfmClosePredoplD = class(TForm)
    quPlatR: TRxQuery;
    dsPlatR: TDataSource;
    quNaklP: TRxQuery;
    dsNaklP: TDataSource;
    quNaklPNom: TIntegerField;
    UpdatePlatR: TUpdateSQL;
    UpdateNaklP: TUpdateSQL;
    quPlatRNom: TIntegerField;
    quPlatRPlatNo: TIntegerField;
    quNaklPNaklNo: TIntegerField;
    quPlatRSpravka: TStringField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPSummaDolg: TBCDField;
    quPlatRSummaDolg: TBCDField;
    quPlatRDatePlat: TDateTimeField;
    quPlatRTipName: TStringField;
    quNaklPTipName: TStringField;
    UpdatePlatToNakl: TUpdateSQL;
    quPlatToNakl: TQuery;
    quPlatToNaklPlatNo: TIntegerField;
    quPlatToNaklNaklNo: TIntegerField;
    quPlatToNaklSumma: TBCDField;
    quPlatToNaklTip: TSmallintField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    cbBuh: TComboBox;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acOK: TAction;
    acCancel: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    StatusBar1: TStatusBar;
    paLeft: TPanel;
    paCenter: TPanel;
    paRight: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbAllRight: TBitBtn;
    bbAllLeft: TBitBtn;
    RxDBGrid2: TRxDBGrid;
    procedure RxDBGrid2DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure RxDBGrid2DragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure RxDBGrid1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure bbAllLeftClick(Sender: TObject);
    procedure bbAllRightClick(Sender: TObject);
    procedure cbBuhChange(Sender: TObject);
    procedure quPlatToNaklNewRecord(DataSet: TDataSet);
    procedure acCancelExecute(Sender: TObject);
    procedure acOKExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmClosePredoplD: TfmClosePredoplD;
  procedure CloseNashPred;
implementation

uses DolgNamMoney0, data;

{$R *.DFM}
procedure CloseNashPred;
var
 RetDolgNamMoney:TRetDolgNamMoney;
begin
 RetDolgNamMoney:=DolgNamMoney;

 if RetDolgNamMoney.PostNo=0 then Exit;
 fmClosePredoplD:=TfmClosePredoplD.Create(Application);
 try
 Screen.Cursor:=crHourGlass;
 fmClosePredoplD.quPlatR.ParamByName('PostNo').AsInteger:=RetDolgNamMoney.PostNo;
 fmClosePredoplD.quNaklP.ParamByName('PostNo').AsInteger:=RetDolgNamMoney.PostNo;
 fmClosePredoplD.quPlatToNakl.Open;
 //fmClosePredoplD.quPlatR.Open;
 //fmClosePredoplD.quNaklP.Open;
 fmClosePredoplD.cbBuh.ItemIndex:=0;
 fmClosePredoplD.cbBuhChange(nil);
 Screen.Cursor:=crDefault;
 fmClosePredoplD.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmClosePredoplD.quPlatR.Close;
 fmClosePredoplD.quNaklP.Close;
 fmClosePredoplD.quPlatToNakl.Close;
 fmClosePredoplD.Free;
 end;
end;

procedure TfmClosePredoplD.RxDBGrid2DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
var
 ACol,ARow:Longint;

begin
 if Source=RxDBGrid1 then
  begin
   fmClosePredoplD.ActiveControl:=RxDBGrid2;
   RxDBGrid2.MouseToCell(X,Y,ACol,ARow);
   RxDBGrid2.SelectedRows.CurrentRowSelected:=True;
   if ARow>=0 then
    begin
     RxDBGrid2.DataSource.DataSet.MoveBy(ARow-RxDBGrid2.Row);
     //RxDBGrid2.Row:=ARow;
    end;
  end;
end;

procedure TfmClosePredoplD.RxDBGrid2DragDrop(Sender, Source: TObject; X,
  Y: Integer);
begin
 quPlatR.Edit;
 quNaklP.Edit;
 quPlatToNakl.Insert;
 if quPlatRSummaDolg.AsFloat>quNaklPSummaDolg.AsFloat then
  begin
   quPlatToNaklPlatNo.AsInteger:=quPlatRPlatNo.AsInteger;
   quPlatToNaklNaklNo.AsInteger:=quNaklPNaklNo.AsInteger;
   quPlatToNaklSumma.AsFloat:=quNaklPSummaDolg.AsFloat;
   quPlatRSummaDolg.AsFloat:=quPlatRSummaDolg.AsFloat-quNaklPSummaDolg.AsFloat;
   quNaklPSummaDolg.AsFloat:=0
  end
 else
  begin
   quPlatToNaklPlatNo.AsInteger:=quPlatRPlatNo.AsInteger;
   quPlatToNaklNaklNo.AsInteger:=quNaklPNaklNo.AsInteger;
   quPlatToNaklSumma.AsFloat:=quPlatRSummaDolg.AsCurrency;
   quNaklPSummaDolg.AsFloat:=quNaklPSummaDolg.AsFloat-quPlatRSummaDolg.AsFloat;
   quPlatRSummaDolg.AsFloat:=0;
  end;
 quPlatR.Post;
 quNaklP.Post;
 quPlatToNakl.Post;
end;

procedure TfmClosePredoplD.RxDBGrid1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 if Button=mbLeft then
  begin
   RxDBGrid1.BeginDrag(True);
  end;
end;

procedure TfmClosePredoplD.bbAllLeftClick(Sender: TObject);
begin
 quNaklP.CancelUpdates;
 quPlatR.CancelUpdates;
 quPlatToNakl.CancelUpdates;
end;

procedure TfmClosePredoplD.bbAllRightClick(Sender: TObject);
begin
 quPlatR.First;
 quNaklP.First;
 while not quPlatR.EOF do
  begin
   while (not quNaklP.EOF)do
    begin
     quPlatR.Edit;
     quNaklP.Edit;
     quPlatToNakl.Append;
     if quPlatRSummaDolg.AsFloat>quNaklPSummaDolg.AsFloat then
      begin
       quPlatToNaklPlatNo.AsInteger:=quPlatRPlatNo.AsInteger;
       quPlatToNaklNaklNo.AsInteger:=quNaklPNaklNo.AsInteger;
       quPlatToNaklSumma.AsFloat:=quNaklPSummaDolg.AsFloat;
       quPlatRSummaDolg.AsFloat:=quPlatRSummaDolg.AsFloat-quNaklPSummaDolg.AsFloat;
       quNaklPSummaDolg.AsFloat:=0
      end
     else
      begin
       quPlatToNaklPlatNo.AsInteger:=quPlatRPlatNo.AsInteger;
       quPlatToNaklNaklNo.AsInteger:=quNaklPNaklNo.AsInteger;
       quPlatToNaklSumma.AsFloat:=quPlatRSummaDolg.AsCurrency;
       quNaklPSummaDolg.AsFloat:=quNaklPSummaDolg.AsFloat-quPlatRSummaDolg.AsFloat;
       quPlatRSummaDolg.AsFloat:=0;
      end;
     quPlatR.Post;
     quNaklP.Post;
     quPlatToNakl.Post;
     if (quNaklPSummaDolg.AsFloat>0) then break;
     quNaklP.Next;
    end;
   quPlatR.Next;
  end;
end;

procedure TfmClosePredoplD.cbBuhChange(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 try
 quNaklP.Close;
 quPlatR.Close;
 case cbBuh.ItemIndex of
  0:begin
     quNaklP.MacroByName('_Buh').AsString:='(1,2,4)';
     quPlatR.MacroByName('_Buh').AsString:='(1,2,4)';
    end;
  1:begin
     quNaklP.MacroByName('_Buh').AsString:='(3)';
     quPlatR.MacroByName('_Buh').AsString:='(3)';
    end;
 end;
 quNaklP.Open;
 quPlatR.Open;;
 finally
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmClosePredoplD.quPlatToNaklNewRecord(DataSet: TDataSet);
begin
 quPlatToNaklTip.AsInteger:=2;
end;

procedure TfmClosePredoplD.acCancelExecute(Sender: TObject);
begin
 fmClosePredoplD.Close;
end;

procedure TfmClosePredoplD.acOKExecute(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 dmDataModule.dbDatabase.ApplyUpdates([quPlatR,quNaklP,quPlatToNakl]);
 Screen.Cursor:=crDefault;
 fmClosePredoplD.Close;
end;

end.
