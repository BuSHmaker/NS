unit NaklI0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ActnList, ComCtrls, ToolWin, DBTables, Db, RxQuery, Grids, DBGrids,
  RXDBCtrl, SelNaklI0, Menus;

type
  TfmNaklI = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quNaklI: TRxQuery;
    dsNaklI: TDataSource;
    UpdateNaklI: TUpdateSQL;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    quNaklIPointNo: TSmallintField;
    quNaklINaklNo: TIntegerField;
    quNaklIDateNakl: TDateTimeField;
    quNaklINom: TStringField;
    quNaklIPointNoIn: TSmallintField;
    quNaklIPointNoOut: TSmallintField;
    quNaklIPointNameIn: TStringField;
    quNaklIPointNameOut: TStringField;
    quNaklISummaIn: TBCDField;
    acEdit: TAction;
    quNaklIBuhNo: TSmallintField;
    quNaklINameBuh: TStringField;
    acAddNakl: TAction;
    quNaklITip: TSmallintField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    procedure acEditExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure quNaklINewRecord(DataSet: TDataSet);
    procedure acAddNaklExecute(Sender: TObject);
  private
    { Private declarations }
    pTip:SmallInt;
  public
    { Public declarations }
  end;

var
  fmNaklI: TfmNaklI;
  procedure NaklI(SelNakl:TSelNaklI);
implementation

uses data, EditNaklI0;

{$R *.DFM}
procedure NaklI(SelNakl:TSelNaklI);
var
 TmpStr:string;
begin
 fmNaklI:=TfmNaklI.Create(Application);
 try
 with fmNaklI do
  begin
   pTip:=SelNakl.Tip;
   TmpStr:='NaklI.Tip='+IntToStr(pTip);
   quNaklI.MacroByName('_where').AsString:=TmpStr;
   quNaklI.Open;
   fmNaklI.ShowModal;
  end;
 finally
 fmNaklI.quNaklI.Close;
 fmNaklI.Free;
 end;
end;

procedure TfmNaklI.acEditExecute(Sender: TObject);
begin
 EditNaklI;
end;

procedure TfmNaklI.acExitExecute(Sender: TObject);
begin
 fmNaklI.Close;
end;

procedure TfmNaklI.quNaklINewRecord(DataSet: TDataSet);
begin
 quNaklIPointNo.AsInteger:=dmDataModule.PointNo;
 quNaklIDateNakl.AsDateTime:=Date();
 quNaklIBuhNo.AsInteger:=1;
 quNaklITip.AsInteger:=pTip;
 if quNaklITip.AsInteger=1 then
  begin
   quNaklIPointNoIn.AsInteger:=dmDataModule.PointNo;
  end;
 if quNaklITip.AsInteger=2 then
  begin
   quNaklIPointNoOut.AsInteger:=dmDataModule.PointNo;
  end;
end;

procedure TfmNaklI.acAddNaklExecute(Sender: TObject);
begin
 quNaklI.Append;
 EditNaklI;
end;

end.
