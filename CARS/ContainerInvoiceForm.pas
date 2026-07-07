unit ContainerInvoiceForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, ComCtrls, Buttons, Menus, ImgList, RXSplit;

type
  TfmContainerInvoice = class(TForm)
    pnContainer: TPanel;
    lbCntCaption: TLabel;
    pnCntToolBar: TPanel;
    ListViewCntInvoiceData: TListView;
    spbtnDel: TSpeedButton;
    imglistCntData: TImageList;
    PopupMenuCnt: TPopupMenu;
    pmAddItem: TMenuItem;
    N1: TMenuItem;
    pmDelItem: TMenuItem;
    sttxtOrderKol: TStaticText;
    ListViewCntOrderData: TListView;
    sttxtInvoiceKol: TStaticText;
    RxSplitter1: TRxSplitter;
    procedure spbtnAddClick(Sender: TObject);
    procedure spbtnEditClick(Sender: TObject);
    procedure spbtnDelClick(Sender: TObject);
    procedure ListViewCntInvoiceDataDragDrop(Sender, Source: TObject; X,
      Y: Integer);
    procedure ListViewCntInvoiceDataClick(Sender: TObject);
    procedure ListViewCntInvoiceDataColumnClick(Sender: TObject;
      Column: TListColumn);
    procedure ListViewCntInvoiceDataCompare(Sender: TObject; Item1,
      Item2: TListItem; Data: Integer; var Compare: Integer);
    procedure ListViewCntOrderDataCompare(Sender: TObject; Item1,
      Item2: TListItem; Data: Integer; var Compare: Integer);
    procedure ListViewCntOrderDataDragDrop(Sender, Source: TObject; X,
      Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure ListViewCntInvoiceDataEnter(Sender: TObject);
    procedure ListViewCntOrderDataEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmContainerInvoice: TfmContainerInvoice;
  CurrCntID: Integer;
  ListData: TListView;
  CurrCntInvoiceListView: TListView;
  CurrCntOrderListView: TListView;
  CurrCntInvoiceStaticText: TStaticText;
  CurrCntOrderStaticText: TStaticText;
  CurrCntForm: TForm;
  KindList: Integer; //1-накл 2-заказ

  procedure ShowListViewInvoiceCntData;
  procedure ShowListViewOrderCntData;

  procedure ShowTotalInvoiceKolCntData(Value: Integer);
  procedure ShowTotalOrderKolCntData(Value: Integer);

  procedure CntActionUpdate;

implementation

{$R *.DFM}

uses ObjTable, SysTools, MainMrmInvoiceForm, Data0, Hodka0, EditHodka0; //InputNakladForm

var
  ColIndex: Integer;

procedure ShowListViewInvoiceCntData;
var
  List: TStringList;
  NewListItem: TListItem;
  i: Integer;

begin
  CurrCntInvoiceListView.Items.BeginUpdate;
  CurrCntInvoiceListView.Items.Clear;
  List:= TStringList.Create;
  try
    dmDataModule.SelectFromContainerCarsData(List, CurrCntID);
    for i:= 0 to List.Count - 1 do
      With CurrCntInvoiceListView do
        begin
          NewListItem:= Items.Add;
          NewListItem.Caption:= List.Strings[i];
          NewListItem.SubItems.Add(TContainerCarsData(List.Objects[i]).PolName);
          NewListItem.SubItems.Add(TContainerCarsData(List.Objects[i]).Address);
          NewListItem.SubItems.Add(TContainerCarsData(List.Objects[i]).RegionName);
          NewListItem.SubItems.Add(IntToStr(TContainerCarsData(List.Objects[i]).Kol));
          NewListItem.Data:= List.Objects[i];
          NewListItem.StateIndex:= 0;
        end;
  finally
    List.Free;
    CurrCntInvoiceListView.Items.EndUpdate;
    if CurrCntInvoiceListView.Items.Count <> 0 then
      begin
        CurrCntInvoiceListView.Selected:= CurrCntInvoiceListView.Items[0];
        CurrCntInvoiceListView.Selected.Focused:= True;
      end;
    CntActionUpdate;
  end;
end;

procedure ShowListViewOrderCntData;
var
  List: TStringList;
  NewListItem: TListItem;
  i: Integer;

begin
  CurrCntOrderListView.Items.BeginUpdate;
  CurrCntOrderListView.Items.Clear;
  List:= TStringList.Create;
  try
    dmDataModule.SelectFromContainerOrderData(List, CurrCntID);
    for i:= 0 to List.Count - 1 do
      With CurrCntOrderListView do
        begin

          NewListItem:= Items.Add;
          NewListItem.Caption:= List.Strings[i];
          NewListItem.SubItems.Add(TCONTAINER_ORDER_DATA(List.Objects[i]).PostName);
          NewListItem.SubItems.Add(TCONTAINER_ORDER_DATA(List.Objects[i]).PostAddress);
          NewListItem.SubItems.Add(TCONTAINER_ORDER_DATA(List.Objects[i]).RegionName);
          NewListItem.SubItems.Add(IntToStr(TCONTAINER_ORDER_DATA(List.Objects[i]).Kol));
          NewListItem.SubItems.Add(TCONTAINER_ORDER_DATA(List.Objects[i]).TimeWork);
          NewListItem.Data:= List.Objects[i];
          NewListItem.StateIndex:= -1; //0;
        end;
  finally
    List.Free;
    CurrCntOrderListView.Items.EndUpdate;
    if CurrCntOrderListView.Items.Count <> 0 then
      begin
        CurrCntOrderListView.Selected:= CurrCntOrderListView.Items[0];
        CurrCntOrderListView.Selected.Focused:= True;
      end;
    CntActionUpdate;
  end;
end;

procedure ShowTotalInvoiceKolCntData(Value: Integer);
begin
  CurrCntInvoiceStaticText.Caption:= ' Всего ящ.: ' + IntToStr(Value);
end;

procedure ShowTotalOrderKolCntData(Value: Integer);
begin
  CurrCntOrderStaticText.Caption:= ' Всего ящ.: ' + IntToStr(Value);
end;

procedure CntActionUpdate;
begin
  with TfmContainerInvoice(CurrCntForm) do
  begin
  if (CurrCntInvoiceListView.Selected <> nil) OR (CurrCntOrderListView.Selected <> nil) then
  begin
    //spbtnEdit.Enabled:= True;
    spbtnDel.Enabled:= True;
    //pmEditItem.Enabled:= True;
    pmDelItem.Enabled:= True;
  end
    else
      begin
        //spbtnEdit.Enabled:= False;
        spbtnDel.Enabled:= False;
        //pmEditItem.Enabled:= False;
        pmDelItem.Enabled:= False;
      end;
  end;
end;

procedure TfmContainerInvoice.spbtnAddClick(Sender: TObject);
{var
  NewOrderNumber: Integer;
  NewDateOrder: TDateTime;
  NewKol: Integer;
  NewOrderNo, NewID: Integer;
  NewListItem: TListItem;
  NewRegionName, NewPostName: String;
}
begin
 { if ShowInputNakladForm('Добавить запись', CurrCntID, MainMrmInvoiceForm.SetOrderHodka, NewOrderNumber, NewDateOrder, NewRegionName, NewPostName, NewKol, NewOrderNo, NewID, etAppend) then
  begin
    NewListItem:= CurrCntListView.Items.Add;
    NewListItem.Caption:= '';
    NewListItem.SubItems.Add(IntToStr(NewOrderNumber));
    NewListItem.SubItems.Add(DateToStr(NewDateOrder));
    NewListItem.SubItems.Add(NewRegionName);
    NewListItem.SubItems.Add(NewPostName);
    NewListItem.SubItems.Add(IntToStr(NewKol));
    NewListItem.Data:= TCONTAINERDATA.Create(NewID, CurrCntID, NewOrderNo, NewDateOrder, NewRegionName, NewPostName, NewKol);
    NewListItem.StateIndex:= 0;
    NewListItem.MakeVisible(True);
    CurrCntListView.Selected:= NewListItem;
    CurrCntListView.Selected.Focused:= True;
    CntActionUpdate;
    ShowTotalKolCntData(dmDataModule.GetTotalKolFromContainerData(CurrCntID));

    fmMainMrmInvoice.ShowListViewOrders(fmMainMrmInvoice.ListViewOrders, SetOrderHodka);

  end;}
end;

procedure TfmContainerInvoice.spbtnEditClick(Sender: TObject);
{var
  NewOrderNumber: Integer;
  NewDateOrder: TDateTime;
  NewKol: Integer;
  NewOrderNo, NewID: Integer;
  NewRegionName, NewPostName: String;
 }
begin
{  with CurrCntListView do
  begin
    NewOrderNumber:= TCONTAINERDATA(Selected.Data).OrderNo;
    NewDateOrder:=   TCONTAINERDATA(Selected.Data).DateOrder;
    NewRegionName:=  TCONTAINERDATA(Selected.Data).RegionName;
    NewPostName:=    TCONTAINERDATA(Selected.Data).PostName;
    NewKol:=         TCONTAINERDATA(Selected.Data).Kol;
    NewOrderNo:=     TCONTAINERDATA(Selected.Data).OrderNo;
    NewID:=          TCONTAINERDATA(Selected.Data).CNTDATA_ID
  end;
  if ShowInputNakladForm('Изменить запись', CurrCntID, MainMrmInvoiceForm.SetOrderHodka, NewOrderNumber, NewDateOrder, NewRegionName, NewPostName, NewKol, NewOrderNo, NewID, etEdit) then
  begin
    with CurrCntListView do
    begin
      Selected.SubItems.Strings[0]:= IntToStr(NewOrderNumber);
      Selected.SubItems.Strings[1]:= DateToStr(NewDateOrder);
      Selected.SubItems.Strings[2]:= NewRegionName;
      Selected.SubItems.Strings[3]:= NewPostName;
      Selected.SubItems.Strings[4]:= IntToStr(NewKol);
      TCONTAINERDATA(Selected.Data).OrderNo:= NewOrderNumber;
      TCONTAINERDATA(Selected.Data).DateOrder:= NewDateOrder;
      TCONTAINERDATA(Selected.Data).RegionName:= NewRegionName;
      TCONTAINERDATA(Selected.Data).PostName:=   NewPostName;
      TCONTAINERDATA(Selected.Data).Kol:= NewKol;
    end;
    ShowTotalKolCntData(dmDataModule.GetTotalKolFromContainerData(CurrCntID));

    fmMainMrmInvoice.ShowListViewOrders(fmMainMrmInvoice.ListViewOrders, SetOrderHodka);

  end;}
end;

procedure TfmContainerInvoice.spbtnDelClick(Sender: TObject);
const
  n= 'Накладная будет удалена';
  z= 'Заказ будет удален';

var
  PrevIndex: Integer;
  sMsg: String;

begin
  sMsg:= 'Текущая запись будет удалена' + #13'Удалить текущую запись ?'; 
  if KindList = 1 then
    sMsg:= n + #13'Удалить накладную ?';
  if KindList = 2 then
    sMsg:= z + #13'Удалить заказ ?';

  if MessageDlg(sMsg, mtConfirmation, [mbYes, mbNo], 0) = mrYES  then
    begin
      if KindList = 1 then
        ListData:= CurrCntInvoiceListView;
      if KindList = 2 then
        ListData:= CurrCntOrderListView;

      With ListData do begin
        if Selected.Index > 0 then
          PrevIndex:= Selected.Index - 1
        else
          if (Selected.Index = 0) AND (Items.Count > 0) then
            PrevIndex:= Selected.Index
          else
            PrevIndex:= -1;

        if KindList = 1 then
        begin

          if dmDataModule.tblContainerCarsData_Delete(TCONTAINERCARSDATA(Selected.Data).CNTDATA_ID) then
            begin
              Items.Delete(Selected.Index);
              if Items.Count > 0 then
                begin
                  Selected:= Items[PrevIndex];
                  Selected.Focused:= True;
                end;
              CntActionUpdate;
              ShowTotalInvoiceKolCntData(dmDataModule.GetTotalKolFromContainerCarsData(CurrCntID));
              fmMainMrmInvoice.ShowListViewOrders(fmMainMrmInvoice.ListViewOrders, SetOrderHodka);
            end;

        end;

        if KindList = 2 then
        begin
          if dmDataModule.tblContainerOrderData_Delete(TCONTAINER_ORDER_DATA(Selected.Data).ID) then
            begin
              Items.Delete(Selected.Index);
              if Items.Count > 0 then
                begin
                  Selected:= Items[PrevIndex];
                  Selected.Focused:= True;
                end;
              CntActionUpdate;
              ShowTotalOrderKolCntData(dmDataModule.GetTotalKolFromContainerOrderData(CurrCntID));
              fmMainMrmInvoice.ShowListViewOrders(fmMainMrmInvoice.ListViewOrders, SetOrderHodka);
            end;

        end;
      end;
    end;
end;

procedure TfmContainerInvoice.ListViewCntInvoiceDataDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  i: Integer;
  KolPak: Integer;
  NaklNo, PointNo, Nom, NewID: Integer;
  NewListItem: TListItem;
  Address, RegionName, PolName: String;
  Tip: Integer;

begin
  Tip:= 0;
  try

    if fmMainMrmInvoice.FOrderListView.SelCount = 1 then
    begin
      Tip:= TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).Tip;
      if Tip = 2 then
      begin
        MessageDlg('Неверно выбранные данные. Повторите попытку', mtError, [mbOK], 0);
        Exit;
      end;

      if MessageDlg('Накладная № ' + IntToStr(TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).NaklNo) + ' будет добавлена в контейнер' +
        #13'Добавить накладную ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
        NaklNo:=      TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).NaklNo;
        Nom:=         TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).Nom;
        RegionName:=  TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).RegionName;
        Address:=     TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).Address;
        PolName:=     TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).Name;
        KolPak:=      TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).KolPak;
        PointNo:=     TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).PointNo;

        if dmDataModule.tblContainerCarsData_Insert(CurrCntID, NaklNo, PointNo, NewID) then
        begin
          NewListItem:= CurrCntInvoiceListView.Items.Add;
          NewListItem.Caption:= IntToStr(Nom);
          NewListItem.SubItems.Add(PolName);
          NewListItem.SubItems.Add(Address);
          NewListItem.SubItems.Add(RegionName);
          NewListItem.SubItems.Add(IntToStr(KolPak));
          NewListItem.Data:= TCONTAINERCARSDATA.Create(NewID, CurrCntID, Nom, PolName, Address, RegionName, KolPak);
          NewListItem.StateIndex:= 0;
          NewListItem.MakeVisible(True);
          CurrCntInvoiceListView.Selected:= NewListItem;
          CurrCntInvoiceListView.Selected.Focused:= True;
          CntActionUpdate;

          ShowTotalInvoiceKolCntData(dmDataModule.GetTotalKolFromContainerCarsData(CurrCntID));
          fmMainMrmInvoice.ShowListViewOrders(fmMainMrmInvoice.ListViewOrders, SetOrderHodka);

        end;

      end;
    end
      else
        begin
          for i:= 0 to fmMainMrmInvoice.FOrderListView.Items.Count - 1 do
          begin
            if fmMainMrmInvoice.FOrderListView.Items[i].Selected then
            begin
              Tip:= TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).Tip;
              if Tip = 2 then
                Break;
            end;
          end;
          if Tip = 2 then
          begin
            MessageDlg('Неверно выбранные данные. Повторите попытку', mtError, [mbOK], 0);
            Exit;
          end;
          if MessageDlg('Отмеченные накладные будут добавлены в контейнер' +
            #13'Добавить накладные ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
          begin
            for i:= 0 to fmMainMrmInvoice.FOrderListView.Items.Count - 1 do
            begin
              if fmMainMrmInvoice.FOrderListView.Items[i].Selected then
              begin

                NaklNo:=      TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).NaklNo;
                Nom:=         TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).Nom;
                RegionName:=  TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).RegionName;
                Address:=     TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).Address;
                PolName:=     TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).Name;
                KolPak:=      TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).KolPak;
                PointNo:=     TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).PointNo;

                if dmDataModule.tblContainerCarsData_Insert(CurrCntID, NaklNo, PointNo, NewID) then
                begin
                  NewListItem:= CurrCntInvoiceListView.Items.Add;
                  NewListItem.Caption:= IntToStr(Nom);
                  NewListItem.SubItems.Add(PolName);
                  NewListItem.SubItems.Add(Address);
                  NewListItem.SubItems.Add(RegionName);
                  NewListItem.SubItems.Add(IntToStr(KolPak));
                  NewListItem.Data:= TCONTAINERCARSDATA.Create(NewID, CurrCntID, Nom, PolName, Address, RegionName, KolPak);
                  NewListItem.StateIndex:= 0;
                  NewListItem.MakeVisible(True);
                  CurrCntInvoiceListView.Selected:= NewListItem;
                  CurrCntInvoiceListView.Selected.Focused:= True;
                  CntActionUpdate;
                end;
              end;
            end;
            ShowTotalInvoiceKolCntData(dmDataModule.GetTotalKolFromContainerCarsData(CurrCntID));
            fmMainMrmInvoice.ShowListViewOrders(fmMainMrmInvoice.ListViewOrders, SetOrderHodka);
          end;
        end;

  except
    on E: Exception do
      MessageDlg('Ошибка добавления записи в накладные' + #13'' + E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TfmContainerInvoice.ListViewCntInvoiceDataClick(Sender: TObject);
begin
  CntActionUpdate;
end;

procedure TfmContainerInvoice.ListViewCntInvoiceDataColumnClick(Sender: TObject;
  Column: TListColumn);
begin
  ColIndex:= Column.Index;
  (Sender as TCustomListView).AlphaSort;
end;

procedure TfmContainerInvoice.ListViewCntInvoiceDataCompare(Sender: TObject;
  Item1, Item2: TListItem; Data: Integer; var Compare: Integer);
begin
  case ColIndex of
    0: begin
        Compare:= CompareStr(Item1.Caption, Item2.Caption);
       end;
    1: begin
         Compare:= CompareStr(Item1.SubItems.Strings[0], Item2.SubItems.Strings[0]);
       end;
    2: begin
         Compare:= CompareStr(Item1.SubItems.Strings[1], Item2.SubItems.Strings[1]);
       end;
    3: begin
         Compare:= CompareStr(Item1.SubItems.Strings[2], Item2.SubItems.Strings[2]);
       end;
    else
      Compare:= 0;
  end;
end;

procedure TfmContainerInvoice.ListViewCntOrderDataCompare(Sender: TObject;
  Item1, Item2: TListItem; Data: Integer; var Compare: Integer);
begin
  case ColIndex of
    0: begin
        Compare:= CompareStr(Item1.Caption, Item2.Caption);
       end;
    2: begin
         Compare:= CompareStr(Item1.SubItems.Strings[1], Item2.SubItems.Strings[1]);
       end;
    3: begin
         Compare:= CompareStr(Item1.SubItems.Strings[2], Item2.SubItems.Strings[2]);
       end;
    else
      Compare:= 0;
  end;
end;

procedure TfmContainerInvoice.ListViewCntOrderDataDragDrop(Sender,
  Source: TObject; X, Y: Integer);
var
  i: Integer;
  KolPak: Integer;
  NaklNo, Nom, NewID: Integer;
  NewListItem: TListItem;
  Address, RegionName, PolName, TimeWork: String;
  Tip: Integer;

begin
  Tip:= 0;
  try

    if fmMainMrmInvoice.FOrderListView.SelCount = 1 then
    begin
      Tip:= TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).Tip;
      if Tip = 1 then
      begin
        MessageDlg('Неверно выбранные данные. Повторите попытку', mtError, [mbOK], 0);
        Exit;
      end;

      if MessageDlg('Заказ № ' + IntToStr(TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).NaklNo) + ' будет добавлена в контейнер' +
        #13'Добавить заказ ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
        NaklNo:=      TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).NaklNo;
        Nom:=         TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).Nom;
        RegionName:=  TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).RegionName;
        Address:=     TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).Address;
        PolName:=     TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).Name;
        KolPak:=      TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).KolPak;

        if dmDataModule.tblContainerOrderData_Insert(CurrCntID, NaklNo, NewID) then
        begin
          NewListItem:= CurrCntOrderListView.Items.Add;
          NewListItem.Caption:= IntToStr(Nom);
          NewListItem.SubItems.Add(PolName);
          NewListItem.SubItems.Add(Address);
          NewListItem.SubItems.Add(RegionName);
          NewListItem.SubItems.Add(IntToStr(KolPak));

          NewListItem.Data:= TCONTAINER_ORDER_DATA.Create(NewID, NaklNo, 0, RegionName, PolName, Address, TimeWork, KolPak);
          NewListItem.StateIndex:= 0;
          NewListItem.MakeVisible(True);
          CurrCntOrderListView.Selected:= NewListItem;
          CurrCntOrderListView.Selected.Focused:= True;
          CntActionUpdate;

          ShowTotalOrderKolCntData(dmDataModule.GetTotalKolFromContainerOrderData(CurrCntID));
          fmMainMrmInvoice.ShowListViewOrders(fmMainMrmInvoice.ListViewOrders, SetOrderHodka);
        end;

      end;
    end
      else
        begin
          for i:= 0 to fmMainMrmInvoice.FOrderListView.Items.Count - 1 do
          begin
            if fmMainMrmInvoice.FOrderListView.Items[i].Selected then
            begin
              Tip:= TInvoice(fmMainMrmInvoice.FOrderListView.Selected.Data).Tip;
              if Tip = 1 then
                Break;
            end;
          end;
          if Tip = 1 then
          begin
            MessageDlg('Неверно выбранные данные. Повторите попытку', mtError, [mbOK], 0);
            Exit;
          end;
          if MessageDlg('Отмеченные заказы будут добавлены в контейнер' +
            #13'Добавить заказы ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
          begin
            for i:= 0 to fmMainMrmInvoice.FOrderListView.Items.Count - 1 do
            begin
              if fmMainMrmInvoice.FOrderListView.Items[i].Selected then
              begin

                NaklNo:=      TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).NaklNo;
                Nom:=         TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).Nom;
                RegionName:=  TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).RegionName;
                Address:=     TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).Address;
                PolName:=     TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).Name;
                KolPak:=      TInvoice(fmMainMrmInvoice.FOrderListView.Items[i].Data).KolPak;

                if dmDataModule.tblContainerOrderData_Insert(CurrCntID, NaklNo, NewID) then
                begin
                  NewListItem:= CurrCntOrderListView.Items.Add;
                  NewListItem.Caption:= IntToStr(Nom);
                  NewListItem.SubItems.Add(PolName);
                  NewListItem.SubItems.Add(Address);
                  NewListItem.SubItems.Add(RegionName);
                  NewListItem.SubItems.Add(IntToStr(KolPak));
                  NewListItem.Data:= TCONTAINER_ORDER_DATA.Create(NewID, NaklNo, 0, RegionName, PolName, Address, TimeWork, KolPak);
                  NewListItem.StateIndex:= 0;
                  NewListItem.MakeVisible(True);
                  CurrCntOrderListView.Selected:= NewListItem;
                  CurrCntOrderListView.Selected.Focused:= True;
                  CntActionUpdate;
                end;
              end;
            end;
            ShowTotalOrderKolCntData(dmDataModule.GetTotalKolFromContainerOrderData(CurrCntID));
            fmMainMrmInvoice.ShowListViewOrders(fmMainMrmInvoice.ListViewOrders, SetOrderHodka);
          end;
        end;

  except
    on E: Exception do
      MessageDlg('Ошибка добавления записи в заказы' + #13'' + E.Message, mtError, [mbOK], 0);
  end;

end;

procedure TfmContainerInvoice.FormCreate(Sender: TObject);
begin
  KindList:= 0;
  ListData:= nil;
end;

procedure TfmContainerInvoice.ListViewCntInvoiceDataEnter(Sender: TObject);
begin
  KindList:= 1;
  ListViewCntOrderData.Selected:= nil;
  CntActionUpdate;
end;

procedure TfmContainerInvoice.ListViewCntOrderDataEnter(Sender: TObject);
begin
  KindList:= 2;
  ListViewCntInvoiceData.Selected:= nil;
  CntActionUpdate;
end;

end.
