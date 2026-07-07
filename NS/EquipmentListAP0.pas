unit EquipmentListAP0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, ToolWin, ActnList, Grids, DBGridEh,
  DB, RxMemDS, Menus;

type
  TfmEquipmentListAP = class(TForm)
    ActionList1: TActionList;
    acExit: TAction;
    acRefresh: TAction;
    acPrint: TAction;
    ToolBar1: TToolBar;
    ToolButton3: TToolButton;
    ToolButton2: TToolButton;
    ToolButton1: TToolButton;
    Panel1: TPanel;
    Edit1: TEdit;
    Edit2: TEdit;
    DBGridEh1: TDBGridEh;
    mdTovar: TRxMemoryData;
    mdTovarIsPrint: TBooleanField;
    mdTovarTovarNo: TIntegerField;
    mdTovarNameTovar: TStringField;
    mdTovarKol: TBCDField;
    mdTovarSeriesNumber: TStringField;
    mdTovarInventoryNumber: TStringField;
    mdTovarPartyNo: TStringField;
    dsTovar: TDataSource;
    acSelect: TAction;
    acUnSelect: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    mdTovarPriceIn: TBCDField;
    procedure acExitExecute(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acSelectExecute(Sender: TObject);
    procedure acUnSelectExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEquipmentListAP: TfmEquipmentListAP;
  procedure EquipmentListAddressPost;

implementation
uses EquipmentList0, PrintNaklR;
{$R *.dfm}

procedure EquipmentListAddressPost;
begin
 fmEquipmentListAP:=TfmEquipmentListAP.Create(Application);
 with fmEquipmentListAP do
  begin
   try
   Edit1.Text:= fmEquipmentList.quAddressPostPostName.AsString;
   Edit2.Text:= fmEquipmentList.quAddressPostAddress.AsString;

 //  fmEquipmentList.spLocationEquipment.Open;
   fmEquipmentList.spLocationEquipment.First;
   mdTovar.Open;
   while not fmEquipmentList.spLocationEquipment.Eof do
    begin
     if (fmEquipmentList.spLocationEquipmentPostNo.AsInteger = fmEquipmentList.quAddressPostPostNo.AsInteger) and
        (fmEquipmentList.spLocationEquipmentAddressNo.AsInteger = fmEquipmentList.quAddressPostAddressNo.AsInteger) then
        begin
          mdTovar.Append;
          if (fmEquipmentList.spLocationEquipmentKol.AsCurrency > 0) then
           mdTovarIsPrint.AsBoolean      := True
          else
           mdTovarIsPrint.AsBoolean      := False;
          mdTovarTovarNo.AsInteger       := fmEquipmentList.spLocationEquipmentTovarNo.AsInteger;
          mdTovarNameTovar.AsString      := fmEquipmentList.spLocationEquipmentNameTovar.AsString;
          mdTovarKol.AsCurrency          := fmEquipmentList.spLocationEquipmentKol.AsCurrency;
          mdTovarSeriesNumber.AsString   := fmEquipmentList.spLocationEquipmentSeriesNumber.AsString;
          mdTovarInventoryNumber.AsString:= fmEquipmentList.spLocationEquipmentInventoryNumber.AsString;
          mdTovarPartyNo.AsString        := fmEquipmentList.spLocationEquipmentPartyNo.AsString;
          mdTovarPriceIn.AsBCD           := fmEquipmentList.spLocationEquipmentPriceIn.AsBCD;
          mdTovar.Post;
        end ;
     fmEquipmentList.spLocationEquipment.Next;
    end;
   mdTovar.SortOnFields('NameTovar',True,False);
   ShowModal;
   finally
   mdTovar.Close;
   Free;
   end;
  end;

end;

procedure TfmEquipmentListAP.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmEquipmentListAP.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_ADD: begin acSelect.Execute; end;
  VK_SUBTRACT: begin acUnSelect.Execute; end;
 end;

end;

procedure TfmEquipmentListAP.acSelectExecute(Sender: TObject);
var Rec:string  ;
begin
  Rec:=mdTovar.Bookmark;
  mdTovar.DisableControls;
  mdTovar.First;
  while not mdTovar.Eof do
    begin
     mdTovar.Edit;
     mdTovarIsPrint.AsBoolean:= True;
     mdTovar.Post;
     mdTovar.Next;
    end;
  mdTovar.Bookmark:=Rec;
  mdTovar.EnableControls;

end;

procedure TfmEquipmentListAP.acUnSelectExecute(Sender: TObject);
var Rec:string  ;
begin
 Rec:=mdTovar.Bookmark;
 mdTovar.DisableControls;
 mdTovar.First;
 while not mdTovar.Eof do
  begin
   mdTovar.Edit;
   mdTovarIsPrint.AsBoolean:= False;
   mdTovar.Post;
   mdTovar.Next;
 end;
 mdTovar.Bookmark:=Rec;
 mdTovar.EnableControls;
end;

procedure TfmEquipmentListAP.acPrintExecute(Sender: TObject);
begin
 PrintNaklRAsActCarlsbergForAddressPost(fmEquipmentList.quAddressPostPostNo.AsInteger, fmEquipmentList.quAddressPostAddressNo.AsInteger );
end;

end.
