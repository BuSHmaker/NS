unit CloseReturn0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, Mask,
  ToolEdit, CurrEdit, ExtCtrls;

type
  TfmCloseReturn = class(TForm)
    quNaklP: TRxQuery;
    quNaklR: TRxQuery;
    dsNaklP: TDataSource;
    dsNaklR: TDataSource;
    quNaklPNaklNo: TIntegerField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPSumma: TBCDField;
    quNaklPSummaDolg: TBCDField;
    quNaklRNaklNo: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRSumma: TBCDField;
    quNaklRSummaDolg: TBCDField;
    UpdateSQL1: TUpdateSQL;
    UpdateSQL2: TUpdateSQL;
    quNaklPToNaklR: TQuery;
    UpdateNaklPToNaklR: TUpdateSQL;
    quNaklPToNaklRNaklP_NaklNo: TIntegerField;
    quNaklPToNaklRNaklR_NaklNo: TIntegerField;
    quNaklPToNaklRDateClose: TDateTimeField;
    quNaklPToNaklRSumma: TBCDField;
    quNaklPTipName: TStringField;
    quNaklRTipName: TStringField;
    quNaklPToNaklRUserNo: TSmallintField;
    quNaklRAddress: TStringField;
    quNaklRSotrudName: TStringField;
    quNaklPAddress: TStringField;
    GroupBox1: TGroupBox;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    GroupBox2: TGroupBox;
    RxDBGrid2: TRxDBGrid;
    procedure RxDBGrid2DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure RxDBGrid1DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure RxDBGrid1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure RxDBGrid2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure RxDBGrid2DragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure bbOkClick(Sender: TObject);
    procedure RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid2TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
  public
     SearchString:string;
    { Public declarations }
  end;

var
  fmCloseReturn: TfmCloseReturn;
  procedure CloseReturn;
implementation

uses data, SelTip, SelRetPost0, IUtils;

{$R *.DFM}

procedure CloseReturn;
var
 RetPost:TSelRetPost;
begin

 RetPost:=SelectPostForReturn;
 if RetPost.PostNo=0 then exit;

 fmCloseReturn:=TfmCloseReturn.Create(Application);
 try
 with fmCloseReturn do
  begin
   fmCloseReturn.Caption:=fmCloseReturn.Caption+' :'+RetPost.NamePost;
   quNaklP.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quNaklP.ParamByName('Buh').AsInteger:=RetPost.Buh;
   quNaklR.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   quNaklR.ParamByName('Buh').AsInteger:=RetPost.Buh;
   quNaklP.Open;
   quNaklR.Open;
   quNaklPToNaklR.Open;
   fmCloseReturn.ShowModal;
  end;
 finally
 fmCloseReturn.quNaklP.Close;
 fmCloseReturn.quNaklR.Close;
 fmCloseReturn.quNaklPToNaklR.Close;
 end;
end;

procedure TfmCloseReturn.RxDBGrid2DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
var
 ACol,ARow:Longint;
begin
 if Source=RxDBGrid1 then
  begin
   RxDBGrid2.SetFocus;
   RxDBGrid2.MouseToCell(X,Y,ACol,ARow);
   if ARow>=0 then
    begin
     RxDBGrid2.DataSource.DataSet.MoveBy(ARow-RxDBGrid2.Row);
    end;
  end;
end;

procedure TfmCloseReturn.RxDBGrid1DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
var
 ACol,ARow:Longint;
begin
 if Source=RxDBGrid2 then
  begin
   RxDBGrid1.SetFocus;
   RxDBGrid1.MouseToCell(X,Y,ACol,ARow);
   if ARow>=0 then
    begin
     RxDBGrid1.DataSource.DataSet.MoveBy(ARow-RxDBGrid1.Row);
    end;
  end;
end;

procedure TfmCloseReturn.RxDBGrid1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 if Button=mbLeft then
  RxDBGrid1.BeginDrag(False);
end;

procedure TfmCloseReturn.RxDBGrid2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 if Button=mbLeft then
  RxDBGrid2.BeginDrag(False);
end;

procedure TfmCloseReturn.RxDBGrid2DragDrop(Sender, Source: TObject; X,
  Y: Integer);
begin
 quNaklR.Edit;
 quNaklP.Edit;
 if quNaklRSummaDolg.AsCurrency>=quNaklPSummaDolg.AsCurrency then
  begin
   quNaklPToNaklR.Append;
   quNaklPToNaklRDateClose.AsDateTime:=Date();
   quNaklPToNaklRNaklP_NaklNo.AsInteger:=quNaklPNaklNo.AsInteger;
   quNaklPToNaklRNaklR_NaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
   quNaklPToNaklRUserNo.AsInteger := data.UserNo;
   quNaklPToNaklRSumma.AsCurrency:=quNaklPSummaDolg.AsCurrency;
   quNaklRSummaDolg.AsCurrency:=quNaklRSummaDolg.AsCurrency-quNaklPSummaDolg.AsCurrency;
   quNaklPSummaDolg.AsCurrency:=0;
   if quNaklPToNaklRSumma.AsCurrency>0 then
    quNaklPToNaklR.Post
   else
    quNaklPToNaklR.Cancel;
  end
 else
  begin
   quNaklPToNaklR.Append;
   quNaklPToNaklRDateClose.AsDateTime:=Date();
   quNaklPToNaklRNaklP_NaklNo.AsInteger:=quNaklPNaklNo.AsInteger;
   quNaklPToNaklRNaklR_NaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
   quNaklPToNaklRSumma.AsCurrency:=quNaklRSummaDolg.AsCurrency;
   quNaklPToNaklRUserNo.AsInteger := data.UserNo;
   quNaklPSummaDolg.AsCurrency:=quNaklPSummaDolg.AsCurrency-quNaklRSummaDolg.AsCurrency;
   quNaklRSummaDolg.AsCurrency:=0;
   if quNaklPToNaklRSumma.AsCurrency>0 then
    quNaklPToNaklR.Post
   else
    quNaklPToNaklR.Cancel;
  end;
 quNaklR.Post;
 quNaklP.Post;
end;

procedure TfmCloseReturn.bbOkClick(Sender: TObject);
begin
 dmDataModule.dbDataBase.ApplyUpdates([quNaklPToNaklR]);
end;


procedure TfmCloseReturn.RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInRxDBGridKeyDown(RxDBGrid2, Key, SearchString);
end;

procedure TfmCloseReturn.RxDBGrid2KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInRxDBGridKeyPress(RxDBGrid2, Key,  SearchString, True);
end;

procedure TfmCloseReturn.RxDBGrid2TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 IUtils.SetSortingInRxDBGrid(quNaklR,RxDBGrid2,ACol,'NaklNo',quNaklRNaklNo.AsInteger);
 quNaklP.CancelUpdates;
end;

procedure TfmCloseReturn.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 IUtils.SetSortingInRxDBGrid(quNaklP,RxDBGrid1,ACol,'NaklNo',quNaklPNaklNo.AsInteger);
 quNaklR.CancelUpdates;
end;

end.

