unit CloseNaklRRet0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, Db, DBTables, StdCtrls, Buttons, ExtCtrls,
  RxQuery, ActnList, ComCtrls, ToolWin;

type
  TfmCloseNaklRRet = class(TForm)
    quNaklRRet: TRxQuery;
    dsNaklRRet: TDataSource;
    quNaklR: TRxQuery;
    dsNaklR: TDataSource;
    quNaklRNom: TIntegerField;
    UpdateNaklRet: TUpdateSQL;
    UpdateNaklR: TUpdateSQL;
    quNaklRNaklNo: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRSummaDolg: TBCDField;
    quNaklRTipName: TStringField;
    UpdateNaklRToNaklRRet: TUpdateSQL;
    quNaklRToNaklRRet: TQuery;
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
    quNaklRRetNaklNo: TIntegerField;
    quNaklRRetNom: TStringField;
    quNaklRRetSummaOut: TBCDField;
    quNaklRRetSummaDolg: TBCDField;
    quNaklRRetTipName: TStringField;
    quNaklRRetDateNakl: TDateTimeField;
    quNaklRToNaklRRetNaklR_NaklNo: TIntegerField;
    quNaklRToNaklRRetNaklRRet_NaklNo: TIntegerField;
    quNaklRToNaklRRetSumma: TBCDField;
    quNaklRToNaklRRetDateClose: TDateTimeField;
    quNaklRToNaklRRetUserNo: TSmallintField;
    quNaklRSotrudName: TStringField;
    procedure RxDBGrid2DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure RxDBGrid2DragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure RxDBGrid1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure bbAllLeftClick(Sender: TObject);
    procedure bbAllRightClick(Sender: TObject);
    procedure cbBuhChange(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acOKExecute(Sender: TObject);
    procedure quNaklRToNaklRRetNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmCloseNaklRRet: TfmCloseNaklRRet;
  procedure CloseNaklRet;
implementation

uses data, Post, SelectPostForCloseNaklRRet0;

{$R *.DFM}
procedure CloseNaklRet;
var
 RetPost:TRetPost;
begin
 RetPost:=SelectPostForCloseNaklRRet;

 if RetPost.PostNo=0 then Exit;

 Screen.Cursor:=crHourGlass;
 fmCloseNaklRRet:=TfmCloseNaklRRet.Create(Application);
 try
 with fmCloseNaklRRet do
  begin
   quNaklRRet.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quNaklR.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quNaklRToNaklRRet.Open;
   cbBuh.ItemIndex:=0;
   cbBuhChange(nil);
   Screen.Cursor:=crDefault;
   fmCloseNaklRRet.ShowModal;
  end
 finally
 Screen.Cursor:=crDefault;
 fmCloseNaklRRet.quNaklRRet.Close;
 fmCloseNaklRRet.quNaklR.Close;
 fmCloseNaklRRet.quNaklRToNaklRRet.Close;
 fmCloseNaklRRet.Free;
 end;
end;

procedure TfmCloseNaklRRet.RxDBGrid2DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
var
 ACol,ARow:Longint;

begin
 if Source=RxDBGrid1 then
  begin
   fmCloseNaklRRet.ActiveControl:=RxDBGrid2;
   RxDBGrid2.MouseToCell(X,Y,ACol,ARow);
   RxDBGrid2.SelectedRows.CurrentRowSelected:=True;
   if ARow>=0 then
    begin
     RxDBGrid2.DataSource.DataSet.MoveBy(ARow-RxDBGrid2.Row);
     //RxDBGrid2.Row:=ARow;
    end;
  end;
end;

procedure TfmCloseNaklRRet.RxDBGrid2DragDrop(Sender, Source: TObject; X,
  Y: Integer);
begin
 quNaklRRet.Edit;
 quNaklR.Edit;
 quNaklRToNaklRRet.Insert;
 if quNaklRRetSummaDolg.AsFloat>quNaklRSummaDolg.AsFloat then
  begin
   quNaklRToNaklRRetNaklRRet_NaklNo.AsInteger:=quNaklRRetNaklNo.AsInteger;
   quNaklRToNaklRRetNaklR_NaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
   quNaklRToNaklRRetSumma.AsFloat:=quNaklRSummaDolg.AsFloat;
   quNaklRRetSummaDolg.AsFloat:=quNaklRRetSummaDolg.AsFloat-quNaklRSummaDolg.AsFloat;
   quNaklRSummaDolg.AsFloat:=0
  end
 else
  begin
   quNaklRToNaklRRetNaklRRet_NaklNo.AsInteger:=quNaklRRetNaklNo.AsInteger;
   quNaklRToNaklRRetNaklR_NaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
   quNaklRToNaklRRetSumma.AsFloat:=quNaklRRetSummaDolg.AsCurrency;
   quNaklRSummaDolg.AsFloat:=quNaklRSummaDolg.AsFloat-quNaklRRetSummaDolg.AsFloat;
   quNaklRRetSummaDolg.AsFloat:=0;
  end;
 quNaklRRet.Post;
 quNaklR.Post;
 quNaklRToNaklRRet.Post;
end;

procedure TfmCloseNaklRRet.RxDBGrid1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 if Button=mbLeft then
  begin
   RxDBGrid1.BeginDrag(True);
  end;
end;

procedure TfmCloseNaklRRet.bbAllLeftClick(Sender: TObject);
begin
 quNaklRRet.CancelUpdates;
 quNaklR.CancelUpdates;
 quNaklRToNaklRRet.CancelUpdates;
end;

procedure TfmCloseNaklRRet.bbAllRightClick(Sender: TObject);
begin
 quNaklRRet.First;
 quNaklR.First;
 while not quNaklRRet.EOF do
  begin
   while (not quNaklR.EOF)do
    begin
     quNaklRRet.Edit;
     quNaklR.Edit;
     quNaklRToNaklRRet.Append;
     quNaklRToNaklRRetNaklRRet_NaklNo.AsInteger:=quNaklRRetNaklNo.AsInteger;
     quNaklRToNaklRRetNaklR_NaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
     if quNaklRRetSummaDolg.AsFloat>quNaklRSummaDolg.AsFloat then
      begin
       quNaklRToNaklRRetSumma.AsFloat:=quNaklRSummaDolg.AsFloat;
       quNaklRRetSummaDolg.AsFloat:=quNaklRRetSummaDolg.AsFloat-quNaklRSummaDolg.AsFloat;
       quNaklRSummaDolg.AsFloat:=0
      end
     else
      begin
       quNaklRToNaklRRetSumma.AsFloat:=quNaklRRetSummaDolg.AsCurrency;
       quNaklRSummaDolg.AsFloat:=quNaklRSummaDolg.AsFloat-quNaklRRetSummaDolg.AsFloat;
       quNaklRRetSummaDolg.AsFloat:=0;
      end;
     quNaklRRet.Post;
     quNaklR.Post;
     quNaklRToNaklRRet.Post;
     if (quNaklRSummaDolg.AsFloat>0) then break;
     quNaklR.Next;
    end;
   quNaklRRet.Next;
  end;
end;

procedure TfmCloseNaklRRet.cbBuhChange(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 try
 quNaklR.Close;
 quNaklRRet.Close;
 quNaklRToNaklRRet.Close;
 case cbBuh.ItemIndex of
  0:begin
     quNaklR.MacroByName('_Buh').AsString:='(1,2,4)';
     quNaklRRet.MacroByName('_Buh').AsString:='(1,2,4)';
    end;
  1:begin
     quNaklR.MacroByName('_Buh').AsString:='(3)';
     quNaklRRet.MacroByName('_Buh').AsString:='(3)';
    end;
 end;
 quNaklR.Open;
 quNaklRRet.Open;;
 quNaklRToNaklRRet.Open;
 finally
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmCloseNaklRRet.acCancelExecute(Sender: TObject);
begin
 fmCloseNaklRRet.Close;
end;

procedure TfmCloseNaklRRet.acOKExecute(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 dmDataModule.dbDatabase.ApplyUpdates([quNaklRToNaklRRet]);
 Screen.Cursor:=crDefault;
 fmCloseNaklRRet.Close;
end;

procedure TfmCloseNaklRRet.quNaklRToNaklRRetNewRecord(DataSet: TDataSet);
begin
 quNaklRToNaklRRetDateClose.AsDateTime:=Date();
 quNaklRToNaklRRetUserNo.AsInteger:=data.UserNo;
end;

end.
