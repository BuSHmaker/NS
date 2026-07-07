unit SaleChannel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ActnList, Grids, DBGridEh, ComCtrls, ToolWin;

type
  TfmSaleChannel = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    aAdd: TAction;
    aEdit: TAction;
    aDel: TAction;
    aExit: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure aAddExecute(Sender: TObject);
    procedure aEditExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
  private
     SearchString:string;
    { Private declarations }
  public
      SelectMode : boolean;
    { Public declarations }
  end;
type
  TRetSaleChannel=record
   SaleChannelNo:integer;
   SaleChannelName:string
end;

var
  fmSaleChannel: TfmSaleChannel;
  function EnterSaleChannel(Select:boolean):TRetSaleChannel;

implementation
uses  data_tp,iutils,editSaleChannel;

{$R *.dfm}
function EnterSaleChannel(Select:boolean):TRetSaleChannel;
begin
 Result.SaleChannelNo:=0;
 fmSaleChannel:=TfmSaleChannel.Create(Application);
 try
 //fmCompany.bbOk.Default:=Select;
 //fmTypeTradePoint.DBGridEh1.Col:=2;
 DataProject.quSaleChannel.Open;
// DataProject.SaveLog(1,12);
 fmSaleChannel.SelectMode := Select;
 if fmSaleChannel.SelectMode then
   begin
     fmSaleChannel.aEdit.ShortCut := VK_F4;
     fmSaleChannel.aEdit.Enabled  := False;
     fmSaleChannel.aDel.Enabled   := False;
     fmSaleChannel.aAdd.Enabled   := False;
   end;
 if fmSaleChannel.ShowModal=mrOk then
  begin
   Result.SaleChannelNo:=DataProject.quSaleChannelSaleChannelNo.AsInteger;
   Result.SaleChannelName:=DataProject.quSaleChannelSaleChannelName.AsString;
  end;
 finally
 DataProject.quSaleChannel.Close;
// DataProject.SaveLog(2,12);
 fmSaleChannel.Free;
 end;
end;


procedure TfmSaleChannel.DBGridEh1DblClick(Sender: TObject);
begin
  if not SelectMode then EnterEditSaleChannel else ModalResult := mrOk;
end;

procedure TfmSaleChannel.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  if (Key  = VK_RETURN) and SelectMode then ModalResult := mrOk;

end;

procedure TfmSaleChannel.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmSaleChannel.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SetSortingInDBGridEh(DataProject.quSaleChannel, DBGridEh1, ACol, 'SaleChannelNo', DataProject.quSaleChannelSaleChannelNo.AsInteger);
end;

procedure TfmSaleChannel.aAddExecute(Sender: TObject);
begin
 DataProject.quSaleChannel.Append;
 EnterEditSaleChannel;

end;

procedure TfmSaleChannel.aEditExecute(Sender: TObject);
begin
   EnterEditSaleChannel;
end;

procedure TfmSaleChannel.aDelExecute(Sender: TObject);
begin
  DeleteWithMessage('канад сбыта',DataProject.quSaleChannel);
end;

procedure TfmSaleChannel.aExitExecute(Sender: TObject);
begin
 Close;
end;

end.
