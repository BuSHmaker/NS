unit EditMasterNaklRetRashod0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, ComCtrls,
  ActnList, ToolWin, DBGridEh, Menus, RxMemDS;

type
  TfmEditMasterNaklRetRashod = class(TForm)
    quRashod: TRxQuery;
    dsRashod: TDataSource;
    quRashodDateNakl: TDateTimeField;
    quRashodNom: TIntegerField;
    quRashodKol: TBCDField;
    quRashodKolToRet: TBCDField;
    quRashodPartyNo: TStringField;
    quRashodKolRet: TBCDField;
    quRashodPriceOut: TBCDField;
    DBGridEh1: TDBGridEh;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acOk: TAction;
    acCancel: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    quRashodIsOpl: TBooleanField;
    quRashodNaklNo: TIntegerField;
    quRashodRasNo: TSmallintField;
    acShowNaklR: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    quRashodTovarNo: TSmallintField;
    quRashodAddress: TStringField;
    mdRashod: TRxMemoryData;
    mdRashodNaklNo: TIntegerField;
    mdRashodRasNo: TSmallintField;
    mdRashodDateNakl: TDateField;
    mdRashodNom: TIntegerField;
    mdRashodKol: TBCDField;
    mdRashodKolToRet: TBCDField;
    mdRashodPartyNo: TStringField;
    mdRashodKolRet: TBCDField;
    mdRashodPriceOut: TBCDField;
    mdRashodIsOpl: TBooleanField;
    mdRashodTovarNo: TSmallintField;
    mdRashodAddress: TStringField;
    quRashodSeriesNumber: TStringField;
    quRashodInventoryNumber: TStringField;
    mdRashodInventoryNumber: TStringField;
    mdRashodSeriesNumber: TStringField;
    quRashodTipNDS: TSmallintField;
    mdRashodTipNDS: TSmallintField;
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acOkExecute(Sender: TObject);
    procedure acShowNaklRExecute(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure mdRashodKolRetChange(Sender: TField);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditMasterNaklRetRashod: TfmEditMasterNaklRetRashod;
implementation

uses NaklR0;

{$R *.dfm}
procedure TfmEditMasterNaklRetRashod.acCancelExecute(Sender: TObject);
begin
 fmEditMasterNaklRetRashod.Close;
 fmEditMasterNaklRetRashod.ModalResult:=mrCancel;
end;

procedure TfmEditMasterNaklRetRashod.FormShow(Sender: TObject);
begin
 DBGridEh1.Col:=6;
end;

procedure TfmEditMasterNaklRetRashod.acOkExecute(Sender: TObject);
begin
 fmEditMasterNaklRetRashod.Close;
 fmEditMasterNaklRetRashod.ModalResult:=mrOk;
end;

procedure TfmEditMasterNaklRetRashod.acShowNaklRExecute(Sender: TObject);
begin
 EditNaklREx(mdRashodNaklNo.AsInteger);
end;

procedure TfmEditMasterNaklRetRashod.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_RETURN:if mdRashod.State=dsEdit then
             begin
              mdRashod.Post;
             end;
 end;
end;

procedure TfmEditMasterNaklRetRashod.mdRashodKolRetChange(Sender: TField);
begin
 if mdRashodKolRet.AsCurrency>mdRashodKolToRet.AsCurrency then
  begin
   ShowMessage(format('Можно вернуть только %.3n!',[mdRashodKolToRet.AsCurrency]));
   mdRashodKolRet.AsCurrency:=0;
  end;
end;

procedure TfmEditMasterNaklRetRashod.DBGridEh1TitleBtnClick(
  Sender: TObject; ACol: Integer; Column: TColumnEh);
begin
 case ACol of
  0:mdRashod.SortOnFields('DateNakl',True,True);
  8:mdRashod.SortOnFields('Address;DateNakl',True);
 end; 
end;

end.
