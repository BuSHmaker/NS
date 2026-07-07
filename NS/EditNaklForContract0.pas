unit EditNaklForContract0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, Db, DBTables, StdCtrls, Buttons,
  Menus, ActnList, ComCtrls, ToolWin;

type
  TfmEditNaklForContract = class(TForm)
    dsEditNaklForContract: TDataSource;
    RxDBGrid1: TRxDBGrid;
    quNaklForContract: TQuery;
    quNaklForContractNaklNo: TIntegerField;
    quNaklForContractNom: TIntegerField;
    quNaklForContractDateNakl: TDateTimeField;
    quNaklForContractSumma: TBCDField;
    quNaklForContractName: TStringField;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    acNakl: TAction;
    PopupMenu1: TPopupMenu;
    N2: TMenuItem;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acExitExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditNaklForContract: TfmEditNaklForContract;
  procedure EditNaklForContract(PostNo:integer;DateBegin,DateEnd:TDate);
implementation

uses NaklR0, data;

{$R *.DFM}
procedure EditNaklForContract(PostNo:integer;DateBegin,DateEnd:TDate);
begin
 fmEditNaklForContract:=TfmEditNaklForContract.Create(Application);
 try
 with fmEditNaklForContract do
  begin
   quNaklForContract.ParamByName('PostNo').AsInteger:=PostNo;
   quNaklForContract.ParamByName('DateBegin').AsDate:=DateBegin;
   quNaklForContract.ParamByName('DateEnd').AsDate:=DateEnd;
   quNaklForContract.Open;
   Caption := Caption + ' с '+DateToStr(DateBegin)+ ' по '+DateToStr(DateEnd);
   fmEditNaklForContract.ShowModal;
  end
 finally
 fmEditNaklForContract.quNaklForContract.Close;
 fmEditNaklForContract.Free;
 end;
end;

procedure TfmEditNaklForContract.RxDBGrid1DblClick(Sender: TObject);
begin
  EditNaklREx(quNaklForContractNaklNo.AsInteger);
end;

procedure TfmEditNaklForContract.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             RxDBGrid1DblClick(nil);
            end;
 end;
end;

procedure TfmEditNaklForContract.acExitExecute(Sender: TObject);
begin
Close;
end;

end.
