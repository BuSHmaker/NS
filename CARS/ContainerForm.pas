unit ContainerForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, ComCtrls, Buttons, Menus, ImgList;

type
  TfmContainer = class(TForm)
    pnContainer: TPanel;
    lbCntCaption: TLabel;
    pnCntToolBar: TPanel;
    spbtnAdd: TSpeedButton;
    ListViewCntData: TListView;
    spbtnDel: TSpeedButton;
    imglistCntData: TImageList;
    spbtnEdit: TSpeedButton;
    PopupMenuCnt: TPopupMenu;
    pmAddItem: TMenuItem;
    pmEditItem: TMenuItem;
    N1: TMenuItem;
    pmDelItem: TMenuItem;
    sttxtKol: TStaticText;
    procedure spbtnAddClick(Sender: TObject);
    procedure spbtnEditClick(Sender: TObject);
    procedure spbtnDelClick(Sender: TObject);
    procedure ListViewCntDataDragDrop(Sender, Source: TObject; X,
      Y: Integer);
    procedure ListViewCntDataClick(Sender: TObject);
    procedure ListViewCntDataColumnClick(Sender: TObject;
      Column: TListColumn);
    procedure ListViewCntDataCompare(Sender: TObject; Item1,
      Item2: TListItem; Data: Integer; var Compare: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmContainer: TfmContainer;
  CurrCntID: Integer;
  CurrCntListView: TListView;
  CurrCntStaticText: TStaticText;
  CurrCntForm: TForm;

  procedure ShowListViewCntData;
  procedure ShowTotalKolCntData(Value: Integer);

  procedure CntActionUpdate;

implementation

{$R *.DFM}

uses ObjTable, SysTools, MainMrmForm, InputNakladForm, Data0;

var
  ColIndex: Integer;

procedure ShowListViewCntData;
var
  List: TStringList;
  NewListItem: TListItem;
  i: Integer;

begin
  CurrCntListView.Items.BeginUpdate;
  CurrCntListView.Items.Clear;
  List:= TStringList.Create;
  try
    dmDataModule.SelectFromContainerData(List, CurrCntID);
    for i:= 0 to List.Count - 1 do
      With CurrCntListView do
        begin
          NewListItem:= Items.Add;
          NewListItem.Caption:= List.Strings[i];
          NewListItem.SubItems.Add(DateToStr(TContainerData(List.Objects[i]).DateOrder));
          NewListItem.SubItems.Add(TContainerData(List.Objects[i]).RegionName);
          NewListItem.SubItems.Add(TContainerData(List.Objects[i]).PostName);
          NewListItem.SubItems.Add(IntToStr(TContainerData(List.Objects[i]).Kol));
          NewListItem.Data:= List.Objects[i];
          NewListItem.StateIndex:= -1; //0;
        end;
  finally
    List.Free;
    CurrCntListView.Items.EndUpdate;
    if CurrCntListView.Items.Count <> 0 then
      begin
        CurrCntListView.Selected:= CurrCntListView.Items[0];
        CurrCntListView.Selected.Focused:= True;
      end;
    CntActionUpdate;
  end;
end;

procedure ShowTotalKolCntData(Value: Integer);
begin
  CurrCntStaticText.Caption:= ' Всего ящ.: ' + IntToStr(Value);
end;

procedure CntActionUpdate;
begin
  with TfmContainer(CurrCntForm) do
  if CurrCntListView.Selected <> nil then
  begin
    spbtnEdit.Enabled:= True;
    spbtnDel.Enabled:= True;
    pmEditItem.Enabled:= True;
    pmDelItem.Enabled:= True;
  end
    else
      begin
        spbtnEdit.Enabled:= False;
        spbtnDel.Enabled:= False;
        pmEditItem.Enabled:= False;
        pmDelItem.Enabled:= False;
      end;
end;

procedure TfmContainer.spbtnAddClick(Sender: TObject);
var
  NewOrderNumber: Integer;
  NewDateOrder: TDateTime;
  NewKol: Integer;
  NewOrderNo, NewID: Integer;
  NewListItem: TListItem;
  NewRegionName, NewPostName: String;

begin
  if ShowInputNakladForm('Добавить запись', CurrCntID, MainMrmForm.SetOrderHodka, NewOrderNumber, NewDateOrder, NewRegionName, NewPostName, NewKol, NewOrderNo, NewID, etAppend) then
  begin
    NewListItem:= CurrCntListView.Items.Add;
    NewListItem.Caption:= IntToStr(NewOrderNumber);
    NewListItem.SubItems.Add(DateToStr(NewDateOrder));
    NewListItem.SubItems.Add(NewRegionName);
    NewListItem.SubItems.Add(NewPostName);
    NewListItem.SubItems.Add(IntToStr(NewKol));
    NewListItem.Data:= TCONTAINERDATA.Create(NewID, CurrCntID, NewOrderNo, NewDateOrder, NewRegionName, NewPostName, NewKol);
    NewListItem.StateIndex:= -1;
    NewListItem.MakeVisible(True);
    CurrCntListView.Selected:= NewListItem;
    CurrCntListView.Selected.Focused:= True;
    CntActionUpdate;
    ShowTotalKolCntData(dmDataModule.GetTotalKolFromContainerData(CurrCntID));

    fmMainMrm.ShowListViewOrders(fmMainMrm.ListViewOrders, SetOrderHodka);

  end;
end;

procedure TfmContainer.spbtnEditClick(Sender: TObject);
var
  NewOrderNumber: Integer;
  NewDateOrder: TDateTime;
  NewKol: Integer;
  NewOrderNo, NewID: Integer;
  NewRegionName, NewPostName: String;

begin
  with CurrCntListView do
  begin
    NewOrderNumber:= TCONTAINERDATA(Selected.Data).OrderNo;
    NewDateOrder:=   TCONTAINERDATA(Selected.Data).DateOrder;
    NewRegionName:=  TCONTAINERDATA(Selected.Data).RegionName;
    NewPostName:=    TCONTAINERDATA(Selected.Data).PostName;
    NewKol:=         TCONTAINERDATA(Selected.Data).Kol;
    NewOrderNo:=     TCONTAINERDATA(Selected.Data).OrderNo;
    NewID:=          TCONTAINERDATA(Selected.Data).CNTDATA_ID
  end;
  if ShowInputNakladForm('Изменить запись', CurrCntID, MainMrmForm.SetOrderHodka, NewOrderNumber, NewDateOrder, NewRegionName, NewPostName, NewKol, NewOrderNo, NewID, etEdit) then
  begin
    with CurrCntListView do
    begin
      Selected.Caption:= IntToStr(NewOrderNumber);
      Selected.SubItems.Strings[0]:= DateToStr(NewDateOrder);
      Selected.SubItems.Strings[1]:= NewRegionName;
      Selected.SubItems.Strings[2]:= NewPostName;
      Selected.SubItems.Strings[3]:= IntToStr(NewKol);
      TCONTAINERDATA(Selected.Data).OrderNo:= NewOrderNumber;
      TCONTAINERDATA(Selected.Data).DateOrder:= NewDateOrder;
      TCONTAINERDATA(Selected.Data).RegionName:= NewRegionName;
      TCONTAINERDATA(Selected.Data).PostName:=   NewPostName;
      TCONTAINERDATA(Selected.Data).Kol:= NewKol;
    end;
    ShowTotalKolCntData(dmDataModule.GetTotalKolFromContainerData(CurrCntID));

    fmMainMrm.ShowListViewOrders(fmMainMrm.ListViewOrders, SetOrderHodka);

  end;
end;

procedure TfmContainer.spbtnDelClick(Sender: TObject);
var
  PrevIndex: Integer;

begin
  if MessageDlg('Текущая запись будет удалена' + #13'Удалить текущую запись ?',
           mtConfirmation, [mbYes, mbNo], 0) = mrYES
    then
    begin
      With CurrCntListView do begin
        if Selected.Index > 0 then
          PrevIndex:= Selected.Index - 1
        else
          if (Selected.Index = 0) AND (Items.Count > 0) then
            PrevIndex:= Selected.Index
          else
            PrevIndex:= -1;
        if dmDataModule.tblContainerData_Delete(TCONTAINERDATA(Selected.Data).CNTDATA_ID, TCONTAINERDATA(Selected.Data).OrderNo) then
          begin
            Items.Delete(Selected.Index);
            if Items.Count > 0 then
              begin
                Selected:= Items[PrevIndex];
                Selected.Focused:= True;
              end;
            CntActionUpdate;
            ShowTotalKolCntData(dmDataModule.GetTotalKolFromContainerData(CurrCntID));

            fmMainMrm.ShowListViewOrders(fmMainMrm.ListViewOrders, SetOrderHodka);

          end;
      end;
    end;
end;

procedure TfmContainer.ListViewCntDataDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  i, OrderNumber: Integer;
  DateOrder: TDateTime;
  Kol: Integer;
  OrderNo, NewID: Integer;
  NewListItem: TListItem;
  RegionName, PostName: String;

begin
  try

    if fmMainMrm.FOrderListView.SelCount = 1 then
    begin

      if MessageDlg('Заказ № ' + IntToStr(TOrderHodka(fmMainMrm.FOrderListView.Selected.Data).OrderNo) + ' будет добавлен в контейнер' +
        #13'Добавить заказ ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
        OrderNo:=     TOrderHodka(fmMainMrm.FOrderListView.Selected.Data).OrderNo;
        OrderNumber:= TOrderHodka(fmMainMrm.FOrderListView.Selected.Data).OrderNo;
        DateOrder:=   TOrderHodka(fmMainMrm.FOrderListView.Selected.Data).DateOrder;
        RegionName:=  TOrderHodka(fmMainMrm.FOrderListView.Selected.Data).RegionName;
        PostName:=    TOrderHodka(fmMainMrm.FOrderListView.Selected.Data).PostName;
        Kol:=         TOrderHodka(fmMainMrm.FOrderListView.Selected.Data).Kol;

        if dmDataModule.tblContainerData_Insert(CurrCntID, OrderNo, NewID) then
        begin
          NewListItem:= CurrCntListView.Items.Add;
          NewListItem.Caption:= IntToStr(OrderNumber);
          NewListItem.SubItems.Add(DateToStr(DateOrder));
          NewListItem.SubItems.Add(RegionName);
          NewListItem.SubItems.Add(PostName);
          NewListItem.SubItems.Add(IntToStr(Kol));
          NewListItem.Data:= TCONTAINERDATA.Create(NewID, CurrCntID, OrderNo, DateOrder, RegionName, PostName, Kol);
          NewListItem.StateIndex:= 0;
          NewListItem.MakeVisible(True);
          CurrCntListView.Selected:= NewListItem;
          CurrCntListView.Selected.Focused:= True;
          CntActionUpdate;

          ShowTotalKolCntData(dmDataModule.GetTotalKolFromContainerData(CurrCntID));

          fmMainMrm.ShowListViewOrders(fmMainMrm.ListViewOrders, SetOrderHodka);

        end;

      end;
    end
      else
        begin
          if MessageDlg('Отмеченные заказы будут добавлены в контейнер' +
            #13'Добавить заказы ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
          begin
            for i:= 0 to fmMainMrm.FOrderListView.Items.Count - 1 do
            begin
              if fmMainMrm.FOrderListView.Items[i].Selected then
              begin
                OrderNo:=     TOrderHodka(fmMainMrm.FOrderListView.Items[i].Data).OrderNo;
                OrderNumber:= TOrderHodka(fmMainMrm.FOrderListView.Items[i].Data).OrderNo;
                DateOrder:=   TOrderHodka(fmMainMrm.FOrderListView.Items[i].Data).DateOrder;
                RegionName:=  TOrderHodka(fmMainMrm.FOrderListView.Items[i].Data).RegionName;
                PostName:=    TOrderHodka(fmMainMrm.FOrderListView.Items[i].Data).PostName;
                Kol:=         TOrderHodka(fmMainMrm.FOrderListView.Items[i].Data).Kol;
                if dmDataModule.tblContainerData_Insert(CurrCntID, OrderNo, NewID) then
                begin
                  NewListItem:= CurrCntListView.Items.Add;
                  NewListItem.Caption:= IntToStr(OrderNumber);
                  NewListItem.SubItems.Add(DateToStr(DateOrder));
                  NewListItem.SubItems.Add(RegionName);
                  NewListItem.SubItems.Add(PostName);
                  NewListItem.SubItems.Add(IntToStr(Kol));
                  NewListItem.Data:= TCONTAINERDATA.Create(NewID, CurrCntID, OrderNo, DateOrder, RegionName, PostName, Kol);
                  NewListItem.StateIndex:= 0;
                  NewListItem.MakeVisible(True);
                  CurrCntListView.Selected:= NewListItem;
                  CurrCntListView.Selected.Focused:= True;
                  CntActionUpdate;
                end;
              end;
            end;
            ShowTotalKolCntData(dmDataModule.GetTotalKolFromContainerData(CurrCntID));
            fmMainMrm.ShowListViewOrders(fmMainMrm.ListViewOrders, SetOrderHodka);
          end;
        end;
  except
    on E: Exception do
      MessageDlg('Ошибка добавления записи ' + #13'' + E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TfmContainer.ListViewCntDataClick(Sender: TObject);
begin
  CntActionUpdate;
end;

procedure TfmContainer.ListViewCntDataColumnClick(Sender: TObject;
  Column: TListColumn);
begin
  ColIndex:= Column.Index;
  (Sender as TCustomListView).AlphaSort;
end;

procedure TfmContainer.ListViewCntDataCompare(Sender: TObject; Item1,
  Item2: TListItem; Data: Integer; var Compare: Integer);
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

end.
