unit NewOstatokPoKlientu2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, RxMemDS, ComCtrls, Grids, DBGridEh,
  DBTables, Mask, ToolEdit, ActnList;

type
  TfmNewOstatkiPoKlientu2 = class(TForm)
    Panel1: TPanel;
    lPost: TLabel;
    lAddress: TLabel;
    Panel2: TPanel;
    Panel3: TPanel;
    DBGridEh1: TDBGridEh;
    dtDateOst: TDateTimePicker;
    dtTimeOst: TDateTimePicker;
    mdNewOst: TRxMemoryData;
    mdNewOstTovarNo: TIntegerField;
    mdNewOstPriceOut: TCurrencyField;
    mdNewOstKol: TCurrencyField;
    DataSource1: TDataSource;
    mdNewOstNameTovar: TStringField;
    Button1: TButton;
    Button2: TButton;
    qSaveNewOst: TQuery;
    ceSotrud: TComboEdit;
    ActionList1: TActionList;
    Label1: TLabel;
    procedure ceSotrudButtonClick(Sender: TObject);
    procedure ceSotrudKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmNewOstatkiPoKlientu2: TfmNewOstatkiPoKlientu2;
  Procedure NewOstatkiPoKlientu(PostNo,AddressNo:Integer; APost,AAddress:String);
implementation

uses OstatkiPoKlientu2, data, Math, Sotrud, Tovar0;

{$R *.dfm}
Procedure NewOstatkiPoKlientu(PostNo,AddressNo:Integer;  APost,AAddress:String);
Begin
//
try
 fmNewOstatkiPoKlientu2:=TfmNewOstatkiPoKlientu2.Create(Application);
 With fmNewOstatkiPoKlientu2 do
 Begin
  dtDateOst.Date:=now;
  dtTimeOst.Time:=now;
  lPost.Caption:=APost;
  lAddress.Caption:=AAddress;
  mdNewOst.Close;
  mdNewOst.Open;
  try
   frmOstatkiPoKlientu2.RxMemoryData1.DisableControls;
   frmOstatkiPoKlientu2.RxMemoryData1.First;
   while not frmOstatkiPoKlientu2.RxMemoryData1.Eof do
   Begin
    mdNewOst.Append;
    mdNewOstTovarNo.AsInteger:=frmOstatkiPoKlientu2.RxMemoryData1.fieldByName('TovarNo').AsInteger;
    mdNewOstNameTovar.AsString:=frmOstatkiPoKlientu2.RxMemoryData1.fieldByName('NameTovar').AsString;
    mdNewOstPriceOut.AsCurrency:=frmOstatkiPoKlientu2.RxMemoryData1.fieldByName('PriceOut').AsCurrency;
    mdNewOst.post;
    frmOstatkiPoKlientu2.RxMemoryData1.Next;
   end;
  finally
   frmOstatkiPoKlientu2.RxMemoryData1.EnableControls;
  end;
  ShowModal;
  if ModalResult=mrOk then
  Begin
   dtDateOst.Time:=dtTimeOst.Time;
   mdNewOst.First;
   while not mdNewOst.Eof do
   Begin
    If not(mdNewOstKol.IsNull) Then
    Begin
     qSaveNewOst.ParamByName('PostNo').AsInteger:=PostNo;
     qSaveNewOst.ParamByName('AddressNo').AsInteger:=AddressNo;
     qSaveNewOst.ParamByName('TovarNo').AsInteger:=mdNewOstTovarNo.AsInteger;
     qSaveNewOst.ParamByName('DateOst').AsDateTime:=dtDateOst.DateTime;
     qSaveNewOst.ParamByName('Kol').AsCurrency:=mdNewOstKol.AsCurrency;
     qSaveNewOst.ParamByName('SotrudNo').AsInteger:=ceSotrud.Tag;
     qSaveNewOst.ParamByName('PriceOut').AsCurrency:=mdNewOstPriceOut.AsCurrency;
     qSaveNewOst.ExecSQL;
    end;
    mdNewOst.Next;
   end;
  end;
 end;
finally
 fmNewOstatkiPoKlientu2.Free;
end;
end;

procedure TfmNewOstatkiPoKlientu2.ceSotrudButtonClick(Sender: TObject);
Var Sotr:TRetSotrud;
begin
 Sotr:=EditSotrud(true);
 if sotr.SotrudNo=-1 then exit;
 ceSotrud.Tag:=Sotr.SotrudNo;
 ceSotrud.Text:=Sotr.SotrudName;
end;

procedure TfmNewOstatkiPoKlientu2.ceSotrudKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
case key of
     VK_ESCAPE: Begin
                 ceSotrud.Text:='';
                 ceSotrud.Tag:=0;
                end;
end;
end;

procedure TfmNewOstatkiPoKlientu2.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
Button1.Enabled:=ceSotrud.Tag<>0;
end;

procedure TfmNewOstatkiPoKlientu2.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
Var Tov:TRetTovar;
begin
case key of
    107:Begin
               Tov:=Tovar(true);
               if (tov.TovarNo<>0) and (not(mdNewOst.Locate('TovarNo',Tov.TovarNo,[]))) then
               Begin
                mdNewOst.Append;
                mdNewOstTovarNo.AsInteger:=tov.TovarNo;
                mdNewOstNameTovar.AsString:=tov.NameTovar;
                mdNewOst.Post;
                DBGridEh1.Refresh;
                DBGridEh1.Col:=4;
               end;
              end;

end;
end;

procedure TfmNewOstatkiPoKlientu2.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
case key  of
    '+': key:=#0;
end;
end;

procedure TfmNewOstatkiPoKlientu2.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
 mdNewOst.SortOnFields(column.FieldName);
end;

end.


