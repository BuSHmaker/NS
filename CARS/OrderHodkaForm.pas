unit OrderHodkaForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, DBCtrls, Grids, DBGrids, RXDBCtrl, db, Mask,
  ToolEdit;

type
  TfmOrderHodka = class(TForm)
    pnButtom: TPanel;
    pnClient: TPanel;
    pnGrid: TPanel;
    RxDBGridOrders: TRxDBGrid;
    spbtnRunOrder: TSpeedButton;
    Label1: TLabel;
    rxdtOrderDateBegin: TDateEdit;
    rxdtOrderDateEnd: TDateEdit;
    chboxSetRangeOrderDate: TCheckBox;
    spbtnShowOrders: TSpeedButton;
    chboxSetCustomer: TCheckBox;
    cboxCustomer: TComboBox;
    pnButton: TPanel;
    bbtnCancel: TBitBtn;
    bbtnPrint: TBitBtn;
    procedure spbtnCloseClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGridOrdersKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGridOrdersDblClick(Sender: TObject);
    procedure RxDBGridOrdersTitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure chboxSetRangeOrderDateClick(Sender: TObject);
    procedure chboxSetCustomerClick(Sender: TObject);
    procedure spbtnShowOrdersClick(Sender: TObject);
    procedure RxDBGridOrdersGetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure spbtnRunOrderClick(Sender: TObject);
    procedure bbtnPrintClick(Sender: TObject);
  private
    { Private declarations }
    FSelectOnDate: Boolean;
    FSelectOnCustomer: Boolean;
    procedure ShowCurOrderHodka;
  public
    { Public declarations }
  end;

  TPostAddress = class
     AddressNo: Integer;
     Address: String;
     RegionName: String;
     constructor Create(iAddressNo: Integer; const iAddress, iRegionName: String);
  end;

  TCustomer = class
    PostNo: Integer;
    constructor Create(iPostNo: Integer);
  end;

  TSetOrderHodka = record
     PostNo: Integer;
     PointNo : Integer;
     DateBegin: TDateTime;
     DateEnd: TDateTime;
  end;

var
  fmOrderHodka: TfmOrderHodka;
  LastOrderNo: Integer; //последний номер заказа
  OrderNo: Integer;
  NewSetOrderHodka: TSetOrderHodka;

  procedure ShowOrderHodkaForm(const CaptionText: String; SetOrderHodka: TSetOrderHodka);

implementation

{$R *.DFM}

uses Data0, EditOrderHodkaForm, qrptOrderHodkaForm;

const
  strWhere= ' 0=0 ';

var
  TmpStr: String;
  SaveCaptionForm: String;
  SaveWhere: String;

//Отобразить текущие заказы
procedure TfmOrderHodka.ShowCurOrderHodka;
begin
  if (not chboxSetRangeOrderDate.Checked) AND (not chboxSetCustomer.Checked) then
  begin
    Caption:= SaveCaptionForm;
    with dmDataModule do
    begin
      try
        rxqryOrderHodka.Close;
        rxqryOrderHodka.ParamByName('@where').AsString:= SaveWhere;
        rxqryOrderHodka.Prepare;
        if NewSetOrderHodka.DateBegin > 0 then
        begin
          rxqryOrderHodka.ParamByName('@DateBegin').AsDate:= NewSetOrderHodka.DateBegin;
          rxqryOrderHodka.ParamByName('@DateEnd').AsDate:= NewSetOrderHodka.DateEnd;
        end;
        rxqryOrderHodka.Open;
      except
      end;
    end;
  end;
end;

procedure ShowOrderHodkaForm(const CaptionText: String; SetOrderHodka: TSetOrderHodka);
begin
  NewSetOrderHodka:= SetOrderHodka;
  TmpStr:= strWhere;
{  if SetOrderHodka.DateBegin > 0 then
    TmpStr:= strWhere + ' AND (OH.DateOrder>=:DateBegin) AND (OH.DateOrder<=:DateEnd) ';}

  SaveWhere:= TmpStr;

  with dmDataModule do
  begin
    try
      rxqryOrderHodka.Close;
      rxqryOrderHodka.ParamByName('@where').AsString:= TmpStr;
      rxqryOrderHodka.Prepare;
      if SetOrderHodka.DateBegin > 0 then
      begin
        rxqryOrderHodka.ParamByName('@DateBegin').AsDate:= SetOrderHodka.DateBegin;
        rxqryOrderHodka.ParamByName('@DateEnd').AsDate:= SetOrderHodka.DateEnd;
      end;
      rxqryOrderHodka.Open;
    except
    end;
  end;
  fmOrderHodka:= TfmOrderHodka.Create(Application);
  with fmOrderHodka do
    try
      FSelectOnDate:= False;
      FSelectOnCustomer:= False;
      Caption:= Caption + ' | ' + CaptionText;
      SaveCaptionForm:= Caption;
      ShowModal;
    finally
      Free;
      dmDataModule.rxqryOrderHodka.Close;
    end;
end;

procedure TfmOrderHodka.spbtnCloseClick(Sender: TObject);
begin
  ModalResult:= mrCancel;
end;

procedure TfmOrderHodka.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    spbtnCloseClick(Self);
end;

procedure TfmOrderHodka.RxDBGridOrdersKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             OrderNo:= dmDataModule.rxqryOrderHodkaOrderNo.Value;
             dmDataModule.rxqryOrderHodka.Edit;
             EditOrderHodka('Изменить запись', 0);
            end;
  VK_INSERT:begin
             Key:=0;
             OrderNo:= dmDataModule.rxqryOrderHodkaOrderNo.Value;
             dmDataModule.rxqryOrderHodka.Append;
             EditOrderHodka('Создать запись', NewSetOrderHodka.DateBegin);
            end;
  VK_DELETE:begin
              Key:=0;
              if not dmDataModule.rxqryOrderHodka.IsEmpty then
              begin
                if MessageDlg('Заказ № ' + IntToStr(dmDataModule.rxqryOrderHodkaOrderNo.Value) + ' бдет удален' +
                  #13'Удалить заказ ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
                begin
                  try
                    dmDataModule.rxqryOrderHodka.Delete;
                  except

                  end;
                end;
              end;
            end;
 end;
end;

{ TPostAddress }

constructor TPostAddress.Create(iAddressNo: Integer; const iAddress, iRegionName: String);
begin
  inherited Create;
  AddressNo:= iAddressNo;
  Address:= iAddress;
  RegionName:= iRegionName;
end;

procedure TfmOrderHodka.RxDBGridOrdersDblClick(Sender: TObject);
begin
  if not dmDataModule.rxqryOrderHodka.IsEmpty then
  begin
    OrderNo:= dmDataModule.rxqryOrderHodkaOrderNo.Value;
    dmDataModule.rxqryOrderHodka.Edit;
    EditOrderHodka('Изменить запись', 0);
  end;
end;

procedure TfmOrderHodka.RxDBGridOrdersTitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 OrderNo:integer;

begin
 Screen.Cursor:=crHourGlass;
 OrderNo:= dmDataModule.rxqryOrderHodkaOrderNo.AsInteger;
 dmDataModule.rxqryOrderHodka.Close;
 case ACol of
  0: dmDataModule.rxqryOrderHodka.ParamByName('@order').AsString:='OrderNo';
  1: dmDataModule.rxqryOrderHodka.ParamByName('@order').AsString:='RegionName';
  2: dmDataModule.rxqryOrderHodka.ParamByName('@order').AsString:='Name';
 end;
 dmDataModule.rxqryOrderHodka.Prepare;
 dmDataModule.rxqryOrderHodka.Open;
 dmDataModule.rxqryOrderHodka.Locate('OrderNo', OrderNo,[]);
 Screen.Cursor:=crDefault;
end;

//Задать период
procedure TfmOrderHodka.chboxSetRangeOrderDateClick(Sender: TObject);
begin
  if chboxSetRangeOrderDate.Checked then
  begin
    Caption:= 'Заказы';
    FSelectOnDate:= True;
    rxdtOrderDateBegin.Enabled:= True;
    rxdtOrderDateEnd.Enabled:= True;
    spbtnShowOrders.Enabled:= True;
    rxdtOrderDateBegin.Color:= clWindow;
    rxdtOrderDateEnd.Color:= clWindow;
  end
    else
      begin
        FSelectOnDate:= False;
        rxdtOrderDateBegin.Enabled:= False;
        rxdtOrderDateEnd.Enabled:= False;
        spbtnShowOrders.Enabled:= False;
        rxdtOrderDateBegin.Color:= clBtnFace;
        rxdtOrderDateEnd.Color:= clBtnFace;
        ShowCurOrderHodka;
      end;
end;

//Задать заказчика
procedure TfmOrderHodka.chboxSetCustomerClick(Sender: TObject);
var
  NewList: TStringList;

begin
  if chboxSetCustomer.Checked then
  begin
    Caption:= 'Заказы';
    FSelectOnCustomer:= True;
    cboxCustomer.Enabled:= True;
    cboxCustomer.Color:= clWindow;
    spbtnShowOrders.Enabled:= True;
    //
    NewList:= TStringList.Create;
    try
      SelectFromCustomer(NewList);
      cboxCustomer.Items.Assign(NewList);
    finally
      NewList.Free;
    end;
  end
    else
      begin
        FSelectOnCustomer:= False;
        cboxCustomer.Enabled:= False;
        cboxCustomer.Color:= clBtnFace;
        spbtnShowOrders.Enabled:= False;
        ShowCurOrderHodka;
      end;
end;

//Отобразить заказы
procedure TfmOrderHodka.spbtnShowOrdersClick(Sender: TObject);
begin
  TmpStr:= strWhere;
  //если задана дата
  if FSelectOnDate then
  begin
 {   if rxdtOrderDateBegin.Date > 0 then
      TmpStr:= TmpStr + ' AND (OH.DateOrder>=:DateBegin)';
    if rxdtOrderDateEnd.Date > 0 then
      TmpStr:= TmpStr + ' AND (OH.DateOrder<=:DateEnd) ';}
  end;
  //если задан заказчик
  if FSelectOnCustomer then
  begin
    if cboxCustomer.ItemIndex >= 0 then
      TmpStr:= TmpStr + ' AND OrderHodka.PostNo=' + IntToStr(TCustomer(cboxCustomer.Items.Objects[cboxCustomer.ItemIndex]).PostNo)
    else
      TmpStr:= TmpStr + ' AND OrderHodka.PostNo= -1'
  end;

  with dmDataModule do
  begin
    try
      rxqryOrderHodka.Close;
      rxqryOrderHodka.ParamByName('@where').AsString:= TmpStr;
      rxqryOrderHodka.Prepare;
      if FSelectOnDate then
      begin
        if rxdtOrderDateBegin.Date > 0 then
          rxqryOrderHodka.ParamByName('@DateBegin').AsDate:= rxdtOrderDateBegin.Date
        else
          rxqryOrderHodka.ParamByName('@DateBegin').AsDate:= -1;
        if rxdtOrderDateEnd.Date > 0 then
          rxqryOrderHodka.ParamByName('@DateEnd').AsDate:= rxdtOrderDateEnd.Date;
      end;
      rxqryOrderHodka.Open;
    except
    end;
  end;

end;

{ TCustomer }

constructor TCustomer.Create(iPostNo: Integer);
begin
  inherited Create;
  PostNo:= iPostNo;
end;

procedure TfmOrderHodka.RxDBGridOrdersGetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
  with dmDataModule do
  begin
    if rxqryOrderHodkaMarked.Value then
    begin
      AFont.Color:= clBtnShadow;
      //AFont.Style:= [fsBold];
      if Highlight then
        AFont.Color:= clWindow;
    end;
  end;
end;

procedure TfmOrderHodka.spbtnRunOrderClick(Sender: TObject);
begin
  dmDataModule.rxqryOrderHodka.Edit;
  if dmDataModule.rxqryOrderHodkaMarked.Value then
    dmDataModule.rxqryOrderHodkaMarked.Value:= False
  else
    dmDataModule.rxqryOrderHodkaMarked.Value:= True;
  dmDataModule.rxqryOrderHodka.Post;
  dmDataModule.UpdateSQLOrderHodka.Apply(ukModify);
end;

//Печать
procedure TfmOrderHodka.bbtnPrintClick(Sender: TObject);
begin
  with TfmqrptOrderHodka.Create(Application) do
    try
      DateBegin:= NewSetOrderHodka.DateBegin;
      DateEnd  := NewSetOrderHodka.DateEnd;
      Preview;
    finally
      Free;
    end;
end;

end.
