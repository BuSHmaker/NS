unit MainMrmForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ToolWin, ComCtrls, ExtCtrls, StdCtrls, Menus, buttons, ImgList, Mask,
  ToolEdit, OrderHodkaForm, Grids, DBGrids, RXDBCtrl;

type
  TfmMainMrm = class(TForm)
    ToolBarMain: TToolBar;
    tbtnNewCnt: TToolButton;
    imglMain: TImageList;
    StatusBarMain: TStatusBar;
    pnLeft: TPanel;
    Splitter1: TSplitter;
    mmnuMainForm: TMainMenu;
    ContainerItem: TMenuItem;
    NewCntItem: TMenuItem;
    N3: TMenuItem;
    ExitItem: TMenuItem;
    OpenCntItem: TMenuItem;
    DelCntItem: TMenuItem;
    N1: TMenuItem;
    ToolButton1: TToolButton;
    tbtnOpenCnt: TToolButton;
    tbtnEditCntCaption: TToolButton;
    EditCntCaptionItem: TMenuItem;
    N4: TMenuItem;
    pmMainForm: TPopupMenu;
    pmContainerItem: TMenuItem;
    N2: TMenuItem;
    pmOpenCntItem: TMenuItem;
    pmEditCntCaptionItem: TMenuItem;
    PageControlOrder: TPageControl;
    TabSheetOrders: TTabSheet;
    ListViewOrders: TListView;
    tbtnCloseCnt: TToolButton;
    CloseCntItem: TMenuItem;
    DocumentsItem: TMenuItem;
    DocPrelSupplyItem: TMenuItem;
    ToolButton2: TToolButton;
    tbtnDocPrelSupply: TToolButton;
    tbtnViewTableOrders: TToolButton;
    ViewTableOrdersItem: TMenuItem;
    N7: TMenuItem;
    cboxSelectOrder: TComboBox;
    pnSelectOrder: TPanel;
    edFindOrder: TEdit;
    Label1: TLabel;
    ScrollBoxCnt: TScrollBox;
    pnMainClient: TPanel;
    lbStrDate: TLabel;
    procedure tbtnNewCntClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ExitItemClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tbtnEditCntCaptionClick(Sender: TObject);
    procedure tbtnDelCntClick(Sender: TObject);
    procedure tbtnOpenCntClick(Sender: TObject);
    procedure StatusBarMainDrawPanel(StatusBar: TStatusBar;
      Panel: TStatusPanel; const Rect: TRect);
    procedure tbtnCloseCntClick(Sender: TObject);
    procedure DocPrelSupplyItemClick(Sender: TObject);
    procedure tbtnViewTableOrdersClick(Sender: TObject);
    procedure cboxSelectOrderClick(Sender: TObject);
    procedure ListViewOrdersColumnClick(Sender: TObject;
      Column: TListColumn);
    procedure ListViewOrdersCompare(Sender: TObject; Item1,
      Item2: TListItem; Data: Integer; var Compare: Integer);
    procedure edFindOrderChange(Sender: TObject);
    procedure ListViewOrdersSelectItem(Sender: TObject; Item: TListItem;
      Selected: Boolean);
  private
    { Private declarations }
    CntStartX: Integer; //Начальные координаты контейнера
    CntStartY: Integer;
    fResize: Boolean;
    StartX: Integer;
    StartY: Integer;
    Container: TPanel;
  public
    { Public declarations }
    CntID: Integer; //идентиф.контейнера
    CntName: String; //имя объекта контейнер
    CntCount: Integer; //кол-во открытых контейнеров
    OrderCount: Integer; //кол-во заказов
    SelOrderCount: Integer; //кол-во пом. зак.
    BoxCount: Integer; //кол-во выб ящиков
    ContainerList: TStringList; //список контейнеров
    ContainerFormList: TStringList; //список форм контейнеров
    ContainerPanelList: TStringList; //список панелей контейнеров
    CntListView: TListView; //список содержимого контейнера
    FOrderListView: TListView; //текущий список заказов
    procedure ActionUpdate;
    procedure ContainerCaptionMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ContainerCaptionMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ContainerCaptionMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    //
    procedure ContainerMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ContainerMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ContainerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    //procedure ContainerResize(Sender: TObject);
    //
    //procedure spbtnCloseContainerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    //procedure spbtnCloseClick(Sender: TObject);
    //
    procedure ListViewCntDataMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ToolBarCntDataMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ButtonCntDataMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    //
    procedure ListDragOver(Sender, Source: TObject; X,
      Y: Integer; State: TDragState; var Accept: Boolean);
    //
    procedure ShowListViewOrders(ListView: TListView; SetOrderHodka: TSetOrderHodka);
    //
    procedure OpenContainer(SetOrderHodka: TSetOrderHodka);
  end;

var
  fmMainMrm: TfmMainMrm;
  SetOrderHodka: TSetOrderHodka; //период отображения заказов
  
  procedure ShowMainMrmForm;

implementation

{$R *.DFM}

uses SysTools, Data0, ObjTable, ContainerForm, CreateContainerForm, EditContainerCaptionForm, OpenContainerForm,
  qrptPrelSupplyForm, TableOrdersForm, SelectOrderDateForm;

var
  fLeftRight: Integer;     // 1 - c левой стор. 2 - с правой стор.
  fHV: Integer;            // 1 - гор.разм. 2 - вертик.
  fOpenCnt: Integer;       // 0 - закр. 1 - откр контейнер
  fFindCntActive: Boolean; // определяет активный контейнер
  ColIndex: Integer;

procedure ShowMainMrmForm;
begin
  fmMainMrm:= TfmMainMrm.Create(Application);
  with fmMainMrm do
    try
      ShowModal;
    finally
      Free;
    end;
end;

procedure TfmMainMrm.ContainerCaptionMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  i, j, Idx: Integer;
  CntName, NextCntName: String;

begin
  fOpenCnt:= 1;
  if Button = mbLeft then
  begin
    TLabel(Sender).Parent.BringToFront;
    TLabel(Sender).Color:= clActiveCaption;
    CntName:= Copy(TLabel(Sender).Name, 4, Length(TLabel(Sender).Name));
    //меняем заголовки контейнеров на неактивный
    for i:= 0 to ContainerPanelList.Count - 1 do
    begin
      for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
      begin
        if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
        begin
          NextCntName:= Copy(TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Name, 4,
            Length(TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Name));
          if CntName <> NextCntName then
            TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Color:= clInActiveCaption;
        end;
      end;
    end;
    //определяем ID контейнера
    for i:= 0 to ContainerList.Count - 1 do
    begin
      if TContainer(ContainerList.Objects[i]).CNT_OBJNAME = CntName then
      begin
        CntID:= TContainer(ContainerList.Objects[i]).CNT_ID;
        CurrCntID:= CntID;
        Break;
      end;
    end;
    //определяем список контейнера
    for j:= 0 to TLabel(Sender).Parent.ControlCount - 1 do
    begin
      if (TLabel(Sender).Parent.Controls[j] is TListView) then
        begin
          CurrCntForm:= TForm(TLabel(Sender).Parent.Owner);
          CurrCntListView:= TListView(TLabel(Sender).Parent.Controls[j]);
          Break;
        end;
    end;

    //определяем строку статуса контейнера
    for j:= 0 to TLabel(Sender).Parent.ControlCount - 1 do
    begin
      if (TLabel(Sender).Parent.Controls[j] is TStaticText) then
        begin
          CurrCntStaticText:= TStaticText(TLabel(Sender).Parent.Controls[j]);
          Break;
        end;
    end;

    Idx:= ContainerList.IndexOf(Copy(TLabel(Sender).Caption, 2, Length(TLabel(Sender).Caption)));
    if Idx >= 0 then
    begin
      TContainer(ContainerList.Objects[Idx]).CNT_LEFT:= TLabel(Sender).Parent.Left;
      TContainer(ContainerList.Objects[Idx]).CNT_TOP:= TLabel(Sender).Parent.Top;
    end;
    CntStartX:= X;
    CntStartY:= Y;
  end;
end;

procedure TfmMainMrm.ContainerCaptionMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  Idx: Integer;

begin
  if Button = mbLeft then
  begin
    Idx:= ContainerList.IndexOf(Copy(TLabel(Sender).Caption, 2, Length(TLabel(Sender).Caption)));
    if Idx >= 0 then
    begin
      TContainer(ContainerList.Objects[Idx]).CNT_LEFT:= TLabel(Sender).Parent.Left;
      TContainer(ContainerList.Objects[Idx]).CNT_TOP:=  TLabel(Sender).Parent.Top;
    end;
  end;
end;

procedure TfmMainMrm.ContainerCaptionMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  TPanel(Sender).Cursor:= crArrow;
  if Shift = [ssLeft] then
  begin
    with TPanel(Sender) do
    begin
      if (TPanel(Sender).Parent.Top + (Y - CntStartY) >= 0) AND (TPanel(Sender).Parent.Left + (X - CntStartX) >= 0)
        AND (TPanel(Sender).Parent.Left + (X - CntStartX) + TPanel(Sender).Parent.Width <= pnMainClient.ClientWidth)
        AND (TPanel(Sender).Parent.Top + (Y - CntStartY) + TPanel(Sender).Parent.Height <= pnMainClient.ClientHeight) then
      begin
        TPanel(Sender).Parent.Left:=  TPanel(Sender).Parent.Left + (X - CntStartX);
        TPanel(Sender).Parent.Top:=   TPanel(Sender).Parent.Top + (Y - CntStartY);
        pnMainClient.Repaint;
      end;
    end;
  end;
end;

procedure TfmMainMrm.ContainerMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  //если достигнута нижняя граница
  if (Y = TPanel(Sender).ClientRect.Bottom - 1) then
  begin
    fHV:= 2;
    TPanel(Sender).Cursor:= crSizeNS;
  end;
  //если достигнута правая граница
  if (X = TPanel(Sender).ClientRect.Right - 1) then
  begin
    fHV:= 1;
    fLeftRight:= 2;
    TListView(Sender).Cursor:= crSizeWE;
  end;
  //если достигнута левая граница
  if (X = TPanel(Sender).ClientRect.Left) then
  begin
    fHV:= 1;
    fLeftRight:= 1;
    TListView(Sender).Cursor:= crSizeWE;
  end;

  if fResize AND (Shift = [ssLeft]) then
  begin
    if fHV = 2 then
    begin

      if TPanel(Sender).Height > 50 then
      begin
        TPanel(Sender).Height:= TPanel(Sender).Height + (Y - StartY);
        StartY:= StartY + (Y - StartY);
      end
        else
          begin
            if (Y - StartY) > 0 then
            begin
              TPanel(Sender).Height:= TPanel(Sender).Height + (Y - StartY);
              StartY:= StartY + (Y - StartY);
            end;
          end;

    end;
    if fHV = 1 then
    begin

      if TPanel(Sender).Width > 50 then
      begin
        if fLeftRight = 2 then
        begin
          TPanel(Sender).Width:= TPanel(Sender).Width + (X - StartX);
          StartX:= StartX + (X - StartX);
        end;
        if fLeftRight = 1 then
        begin
          TPanel(Sender).Left:= TPanel(Sender).Left + (X - StartX);
          TPanel(Sender).Width:= TPanel(Sender).Width - (X - StartX);
        end;
      end
        else
          begin
            if fLeftRight = 2 then
            begin
              if (X - StartX) > 0 then
              begin
                TPanel(Sender).Width:= TPanel(Sender).Width + (X - StartX);
                StartX:= StartX + (X - StartX);
              end;
            end;
            if fLeftRight = 1 then
            begin
              if (StartX - X) > 0 then
              begin
                TPanel(Sender).Left:= TPanel(Sender).Left + (X - StartX);
                TPanel(Sender).Width:= TPanel(Sender).Width - (X - StartX);
              end;
            end;
          end;

    end;
  end;
end;

procedure TfmMainMrm.ContainerMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  fOpenCnt:= 1;
  if Button = mbLeft then
  begin
    fResize:= True;
    SetCapture(TPanel(Sender).Handle);
    StartX:= X;
    StartY:= Y;
  end;
end;

procedure TfmMainMrm.ContainerMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    fResize:= False;
    ReleaseCapture;
    TPanel(Sender).Cursor:= crArrow;
  end;
end;

{procedure TfmMainMrm.ContainerResize(Sender: TObject);
var
  idx: Integer;

begin
  //если контейнер открыт
  if fOpenCnt = 1 then
  begin
    idx:= ContainerFormList.IndexOf('fm' + Copy(TPanel(Sender).Name, 3, Length(TPanel(Sender).Name)));
    if idx >= 0 then
    begin
      if Assigned(TfmContainer(ContainerFormList.Objects[idx])) then
      begin
        with TfmContainer(ContainerFormList.Objects[idx]) do
        begin
          //spbtnClose.Left:=  TPanel(Sender).ClientRect.Right - spbtnClose.Width  - 2;
          spbtnExport.Left:= TPanel(Sender).ClientRect.Right - spbtnExport.Width - 4;
        end;
      end;
    end;
    pnMainClient.Repaint;
  end;
end;
}
{procedure TfmMainMrm.spbtnCloseContainerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  TSpeedButton(Sender).Cursor:= crArrow;
end;
}
{
procedure TfmMainMrm.spbtnCloseClick(Sender: TObject);
var
  i, j, idx1, idx2, ID: Integer;
  CntName, CntCaption: String;

begin
  ID:= 0;

  CntName:= Copy(TSpeedButton(Sender).Parent.Name, 3, Length(TSpeedButton(Sender).Parent.Name));
  //определяем ID контейнера
  for i:= 0 to ContainerList.Count - 1 do
  begin
    if TContainer(ContainerList.Objects[i]).CNT_OBJNAME = CntName then
    begin
      ID:= TContainer(ContainerList.Objects[i]).CNT_ID;
      CntCaption:= TContainer(ContainerList.Objects[i]).CNT_NAME;
      Break;
    end;
  end;

  if dmDataModule.tblContainer_Update(ID, TSpeedButton(Sender).Parent.Left, TSpeedButton(Sender).Parent.Top, CntCaption, sCloseCnt) then
  begin
    fOpenCnt:= 0;
    fFindCntActive:= False;

    idx1:= ContainerFormList.IndexOf('fm' + CntName);
    idx2:= ContainerPanelList.IndexOf('pn' + CntName);

    if idx2 >= 0 then
    begin
      //проверяем активный ли контейнер
      for j:= 0 to TPanel(ContainerPanelList.Objects[idx2]).ControlCount - 1 do
        if (TPanel(ContainerPanelList.Objects[idx2]).Controls[j] is TLabel) then
          begin
            if TLabel(TPanel(ContainerPanelList.Objects[idx2]).Controls[j]).Color = clActiveCaption then
              fFindCntActive:= True;
            Break;
          end;

      //pnMainClient.RemoveComponent(TPanel(ContainerPanelList.Objects[idx2]));

      //если контейнер активный
      if fFindCntActive then
      begin
        //делаем активным предыдущий контейнер
        if (idx2 - 1) >= 0 then
        begin
          for j:= 0 to TPanel(ContainerPanelList.Objects[idx2-1]).ControlCount - 1 do
            if (TPanel(ContainerPanelList.Objects[idx2-1]).Controls[j] is TLabel) then
            begin
              TLabel(TPanel(ContainerPanelList.Objects[idx2-1]).Controls[j]).Color:= clActiveCaption;
              Break;
            end;
        end;
      end;

      TPanel(ContainerPanelList.Objects[idx2]).Free;
      ContainerPanelList.Objects[idx2]:= nil;
      ContainerPanelList.Delete(idx2);

    end;

    if idx1 >=0 then
    begin
      ShowMessage('idx1>=0');

      TForm(ContainerFormList.Objects[idx1]).Free;
      ContainerFormList.Objects[idx1]:= nil;
      ContainerFormList.Delete(idx1);
    end;


    Dec(CntCount);
    StatusBarMain.Repaint;
    //ActionUpdate;

  end;
end;
}

procedure TfmMainMrm.ListViewCntDataMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  i, j: Integer;
  CntName, NextCntName: String;

begin
  fOpenCnt:= 1;
  if Button = mbLeft then
  begin
    TListView(Sender).Parent.BringToFront;
    TListView(Sender).SetFocus;
    for i:= 0 to TListView(Sender).Parent.ControlCount -1 do
      if (TListView(Sender).Parent.Controls[i] is TLabel) then
      begin
        TLabel(TListView(Sender).Parent.Controls[i]).Color:= clActiveCaption;
        CntName:= Copy(TLabel(TListView(Sender).Parent.Controls[i]).Name, 4, Length(TLabel(TListView(Sender).Parent.Controls[i]).Name));
        Break;
      end;
    //определяем ID контейнера
    for i:= 0 to ContainerList.Count - 1 do
    begin
      if TContainer(ContainerList.Objects[i]).CNT_OBJNAME = CntName then
      begin
        CntID:= TContainer(ContainerList.Objects[i]).CNT_ID;
        CurrCntID:= CntID;
        Break;
      end;
    end;
    //определяем список контейнера
    CurrCntForm:= TForm(TListView(Sender).Parent.Owner);
    CurrCntListView:= TListView(Sender);

    //определяем строку статуса контейнера
    for j:= 0 to TListView(Sender).Parent.ControlCount - 1 do
    begin
      if (TListView(Sender).Parent.Controls[j] is TStaticText) then
        begin
          CurrCntStaticText:= TStaticText(TListView(Sender).Parent.Controls[j]);
          Break;
        end;
    end;

    for i:= 0 to ContainerPanelList.Count - 1 do
    begin
      for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
        if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
        begin
          NextCntName:= Copy(TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Name, 4,
            Length(TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Name));
          if CntName <> NextCntName then
            TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Color:= clInActiveCaption;
        end;
    end;
  end;
  if Button = mbRight then
  begin
    CntActionUpdate;
  end;
end;

procedure TfmMainMrm.ToolBarCntDataMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  i, j: Integer;
  CntName, NextCntName: String;

begin
  fOpenCnt:= 1;
  if Button = mbLeft then
  begin
    TPanel(Sender).Parent.BringToFront;
    for i:= 0 to TPanel(Sender).Parent.ControlCount -1 do
      if (TPanel(Sender).Parent.Controls[i] is TLabel) then
      begin
        TLabel(TPanel(Sender).Parent.Controls[i]).Color:= clActiveCaption;
        CntName:= Copy(TLabel(TPanel(Sender).Parent.Controls[i]).Name, 4, Length(TLabel(TPanel(Sender).Parent.Controls[i]).Name));
        Break;
      end;
    //определяем ID контейнера
    for i:= 0 to ContainerList.Count - 1 do
    begin
      if TContainer(ContainerList.Objects[i]).CNT_OBJNAME = CntName then
      begin
        CntID:= TContainer(ContainerList.Objects[i]).CNT_ID;
        CurrCntID:= CntID;
        Break;
      end;
    end;
    CurrCntForm:= TForm(TPanel(Sender).Parent.Owner);
    //определяем список контейнера
    for j:= 0 to TPanel(Sender).Parent.ControlCount - 1 do
    begin
      if (TPanel(Sender).Parent.Controls[j] is TListView) then
        begin
          CurrCntListView:= TListView(TPanel(Sender).Parent.Controls[j]);
          Break;
        end;
    end;

    //определяем строку статуса контейнера
    for j:= 0 to TPanel(Sender).Parent.ControlCount - 1 do
    begin
      if (TPanel(Sender).Parent.Controls[j] is TStaticText) then
        begin
          CurrCntStaticText:= TStaticText(TPanel(Sender).Parent.Controls[j]);
          Break;
        end;
    end;

    for i:= 0 to ContainerPanelList.Count - 1 do
    begin
      for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
        if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
        begin
          NextCntName:= Copy(TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Name, 4,
            Length(TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Name));
          if CntName <> NextCntName then
            TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Color:= clInActiveCaption;
        end;
    end;
  end;
end;

procedure TfmMainMrm.ButtonCntDataMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  i, j: Integer;
  CntName, NextCntName: String;

begin
  fOpenCnt:= 1;
  if Button = mbLeft then
  begin
    TSpeedButton(Sender).Parent.Parent.BringToFront;
    for i:= 0 to TSpeedButton(Sender).Parent.Parent.ControlCount -1 do
      if (TSpeedButton(Sender).Parent.Parent.Controls[i] is TLabel) then
      begin
        TLabel(TSpeedButton(Sender).Parent.Parent.Controls[i]).Color:= clActiveCaption;
        CntName:= Copy(TLabel(TSpeedButton(Sender).Parent.Parent.Controls[i]).Name, 4, Length(TLabel(TSpeedButton(Sender).Parent.Parent.Controls[i]).Name));
        Break;
      end;
    //определяем ID контейнера
    for i:= 0 to ContainerList.Count - 1 do
    begin
      if TContainer(ContainerList.Objects[i]).CNT_OBJNAME = CntName then
      begin
        CntID:= TContainer(ContainerList.Objects[i]).CNT_ID;
        CurrCntID:= CntID;
        Break;
      end;
    end;
    CurrCntForm:= TForm(TSpeedButton(Sender).Parent.Parent.Owner);
    //определяем список контейнера
    for j:= 0 to TSpeedButton(Sender).Parent.Parent.ControlCount - 1 do
    begin
      if (TSpeedButton(Sender).Parent.Parent.Controls[j] is TListView) then
        begin
          CurrCntListView:= TListView(TSpeedButton(Sender).Parent.Parent.Controls[j]);
          Break;
        end;
    end;

    //определяем строку статуса контейнера
    for j:= 0 to TSpeedButton(Sender).Parent.ControlCount - 1 do
    begin
      if (TSpeedButton(Sender).Parent.Controls[j] is TStaticText) then
        begin
          CurrCntStaticText:= TStaticText(TSpeedButton(Sender).Parent.Controls[j]);
          Break;
        end;
    end;

    for i:= 0 to ContainerPanelList.Count - 1 do
    begin
      for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
        if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
        begin
          NextCntName:= Copy(TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Name, 4,
            Length(TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Name));
          if CntName <> NextCntName then
            TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Color:= clInActiveCaption;
        end;
    end;
  end;
end;

procedure TfmMainMrm.ListDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
var
  i: Integer;

begin
  Accept:= True;
  //если элемент уже есть в списке или контейнер не активный то отвергаем его
  try
    if (Sender as TListView).Name = 'ListViewCntData' then
    begin
      for i:= 0 to (Sender as TListView).Parent.ControlCount - 1 do
      begin
        if ((Sender as TListView).Parent.Controls[i] is TLabel) then
        begin
          if TLabel((Sender as TListView).Parent.Controls[i]).Color = clInactiveCaption then
            Accept:= False;
          Break;
        end;
      end;
    end
      else
        Accept:= False;

    if not Accept then
      Exit;

    for i:= 0 to (Sender as TListView).Items.Count - 1 do
    begin
      if (Sender as TListView).Items[i].Caption = (Source as TListView).Selected.Caption then
      begin
        Accept:= False;
        Break;
      end;
    end
  except
    Accept:= False;
  end;
end;

procedure TfmMainMrm.ActionUpdate;
begin
  if CntCount > 0 then
  begin
    tbtnEditCntCaption.Enabled:= True;
    EditCntCaptionItem.Enabled:= True;
    pmEditCntCaptionItem.Enabled:= True;
    //tbtnDelCnt.Enabled:= True;
    DelCntItem.Enabled:= True;
    tbtnCloseCnt.Enabled:= True;
    CloseCntItem.Enabled:= True;
  end
    else
      begin
        tbtnEditCntCaption.Enabled:= False;
        EditCntCaptionItem.Enabled:= False;
        pmEditCntCaptionItem.Enabled:= False;
        //tbtnDelCnt.Enabled:= False;
        DelCntItem.Enabled:= False;
        tbtnCloseCnt.Enabled:= False;
        CloseCntItem.Enabled:= False;
      end;
end;

procedure TfmMainMrm.FormCreate(Sender: TObject);
begin
  CntID:= 0;
  CntName:= '';
  CntCount:= 0;
  OrderCount:= 0;
  SelOrderCount:= 0;
  BoxCount:= 0;
  CntStartX:= 0;
  CntStartY:= 0;
  StartX:= 0;
  StartY:= 0;
  fResize:= False;
  fLeftRight:= 0;
  fHV:= 0;
  fOpenCnt:= 0;
  ColIndex:= 0;
  ContainerList:=      TStringList.Create;
  ContainerFormList:=  TStringList.Create;
  ContainerPanelList:= TStringList.Create;
  FOrderListView:= nil;
  ListViewOrders.OnDragOver:= ListDragOver;
end;

procedure TfmMainMrm.FormClose(Sender: TObject; var Action: TCloseAction);
var
  i: Integer;

begin
  //сохраняем позиции открытых контейнеров
  for i:= 0 to ContainerList.Count - 1 do
  begin
    if not dmDataModule.tblContainer_SavePos(TContainer(ContainerList.Objects[i]).CNT_ID,
      TPanel(ContainerPanelList.Objects[i]).Left, TPanel(ContainerPanelList.Objects[i]).Top) then
        Break;
  end;

  ContainerList.Free;
  for i:= 0 to ContainerPanelList.Count -1 do
    TPanel(ContainerPanelList.Objects[i]).Free;
  ContainerPanelList.Free;
  for i:= 0 to ContainerFormList.Count -1 do
    TForm(ContainerFormList.Objects[i]).Free;
  ContainerFormList.Free;
end;

//Создать контейнер
procedure TfmMainMrm.tbtnNewCntClick(Sender: TObject);
var
  NewCntName, NewObjName: String;
  i, j, NewID, NewObjID: Integer;
  FirstLeft, FirstTop: Integer;

begin
  FirstLeft:= 5;
  FirstTop:=  5;
  if cboxSelectOrder.ItemIndex > 2 then
  begin
    MessageDlg('На дату: "по выбору" ,контейнеры не создаются' + #13'Задайте конкретную дату', mtInformation, [mbOK], 0);
    Exit;
  end;
  if ShowCreateContainerForm(FirstLeft, FirstTop, SetOrderHodka, NewCntName, NewObjName, NewObjID, NewID) then
  begin

    //делаем неактивными открытые контейнеры
    for i:= 0 to ContainerPanelList.Count - 1 do
    begin
      for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
        if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
        begin
          TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Color:= clInActiveCaption;
        end;
    end;
    CntID:= NewID;
    CurrCntID:= CntID;
    CntName:= NewObjName + IntToStr(NewObjID);
    Container:= TPanel.Create(nil);
    fmContainer:= TfmContainer.Create(nil);
    CurrCntForm:= fmContainer;
    ContainerFormList.AddObject('fm' + CntName, fmContainer);
    Container:= fmContainer.pnContainer;
    with Container do
    begin
      Parent:= pnMainClient;
      ParentColor:= False;
      Left:= FirstLeft;
      Top:= FirstTop;
      //Height:= 265;
      //Width:= 235;
      Name:= 'pn' + CntName;
      FullRepaint:= False;
      Caption:= '';
      OnMouseDown:= ContainerMouseDown;
      OnMouseUp:= ContainerMouseUp;
      OnMouseMove:= ContainerMouseMove;
      //OnResize:= ContainerResize;
    end;
    ContainerPanelList.AddObject('pn' + CntName, Container);
    with fmContainer.lbCntCaption do
    begin
      Name:= 'Cap' + CntName;
      Caption:= ' ' + NewCntName;
      OnMouseDown:= ContainerCaptionMouseDown;
      OnMouseUp:= ContainerCaptionMouseUp;
      OnMouseMove:= ContainerCaptionMouseMove;
    end;

    //fmContainer.spbtnClose.OnMouseMove:= spbtnCloseContainerMouseMove;
    //fmContainer.spbtnClose.OnClick:= spbtnCloseClick;

    fmContainer.ListViewCntData.OnMouseDown:= ListViewCntDataMouseDown;
    fmContainer.ListViewCntData.OnDragOver:= ListDragOver;
    fmContainer.pnCntToolBar.OnMouseDown:= ToolBarCntDataMouseDown;
    fmContainer.spbtnAdd.OnMouseDown:= ButtonCntDataMouseDown;
    fmContainer.spbtnEdit.OnMouseDown:= ButtonCntDataMouseDown;
    fmContainer.spbtnDel.OnMouseDown:= ButtonCntDataMouseDown;

    //сохраняем параметры контейнера в списке
    ContainerList.AddObject(NewCntName, TContainer.Create(CntID, Container.Left, Container.Top, NewCntName, sOpenCnt, CntName, 0));
    //определяем список контейнера
    for j:= 0 to Container.ControlCount - 1 do
    begin
      if (Container.Controls[j] is TListView) then
      begin
        CurrCntListView:= TListView(Container.Controls[j]);
        Break;
      end;
    end;
    //определяем строку вывода количества в контейнере
    for j:= 0 to Container.ControlCount - 1 do
    begin
      if (Container.Controls[j] is TStaticText) then
      begin
        CurrCntStaticText:= TStaticText(Container.Controls[j]);
        Break;
      end;
    end;

    fOpenCnt:= 1;
    Inc(CntCount);
    StatusBarMain.Repaint;
    ActionUpdate;
    ShowTotalKolCntData(dmDataModule.GetTotalKolFromContainerData(CntID));
    CurrCntListView.Columns.Items[0].Width:= 51;
    CurrCntListView.Columns.Items[0].Width:= 50;
    CntActionUpdate;
  end;
end;

procedure TfmMainMrm.ExitItemClick(Sender: TObject);
begin
  ModalResult:= mrCancel;
end;

procedure TfmMainMrm.ShowListViewOrders(ListView: TListView; SetOrderHodka: TSetOrderHodka);
var
  List: TStringList;
  NewListItem: TListItem;
  i: Integer;

begin
  OrderCount:= 0;
  ListView.Items.BeginUpdate;
  ListView.Items.Clear;
  List:= TStringList.Create;
  try
    dmDataModule.SelectFromOrderHodka(List, SetOrderHodka, etAppend);
    for i:= 0 to List.Count - 1 do
      With ListView do
        begin
          NewListItem:= Items.Add;
          NewListItem.Caption:= List.Strings[i];
          NewListItem.SubItems.Add(DateToStr(TOrderHodka(List.Objects[i]).DateOrder));
          NewListItem.SubItems.Add(TOrderHodka(List.Objects[i]).RegionName);
          NewListItem.SubItems.Add(TOrderHodka(List.Objects[i]).PostName);
          NewListItem.SubItems.Add(IntToStr(TOrderHodka(List.Objects[i]).Kol));
          NewListItem.Data:= List.Objects[i];
          NewListItem.StateIndex:= -1; //5;
          Inc(OrderCount);
        end;
  finally
    ListView.Items.EndUpdate;
    List.Free;
    if ListView.Items.Count <> 0 then
      begin
        ListView.Selected:= ListView.Items[0];
        ListView.Selected.Focused:= True;
        SelOrderCount:= 1;
      end;
    ActionUpdate;
  end;
end;

procedure TfmMainMrm.FormShow(Sender: TObject);
begin
  cboxSelectOrder.ItemIndex:= 0;
  FOrderListView:= ListViewOrders;
  cboxSelectOrderClick(Self);
  ListViewOrders.SetFocus;
end;

//Изменить название контейнера
procedure TfmMainMrm.tbtnEditCntCaptionClick(Sender: TObject);
var
  OldCntCaption, NewCntCaption: String;
  i, j, idx, CntLeft, CntTop: Integer;

begin
  CntLeft:= 5;
  CntTop:= 5;
  fFindCntActive:= False;
  //определяем активный контейнер
  for i:= 0 to ContainerPanelList.Count - 1 do
  begin
    for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
    begin
      if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
      begin
        if TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Color = clActiveCaption then
        begin
          OldCntCaption:= TrimLeft(TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Caption);
          CntLeft:= TPanel(ContainerPanelList.Objects[i]).Left;
          CntTop:= TPanel(ContainerPanelList.Objects[i]).Top;
          fFindCntActive:= True;
          Break;
        end;
      end;
    end;
    if fFindCntActive then
      Break;
  end;
  if ShowEditContainerCaptionForm(CntID, CntLeft, CntTop, OldCntCaption, NewCntCaption) then
  begin
    //изменяем название активного контейнера
    fFindCntActive:= False;
    for i:= 0 to ContainerPanelList.Count - 1 do
    begin
      for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
        if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
        begin
          if TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Color = clActiveCaption then
          begin
            TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Caption:= ' ' + NewCntCaption;
            fFindCntActive:= True;
            Break;
          end;
        end;
      if fFindCntActive then
        Break;
    end;
    //изменяем название контейнера в списке
    idx:= ContainerList.IndexOf(OldCntCaption);
    if idx >= 0 then
    begin
      ContainerList.Strings[idx]:= NewCntCaption;
      TContainer(ContainerList.Objects[idx]).CNT_NAME:= NewCntCaption;
    end;
  end;
end;

//Удалить контейнер
procedure TfmMainMrm.tbtnDelCntClick(Sender: TObject);
var
  i, j, idxCnt, idx1, idx2: Integer;
  CntName, CntCaption: String;

begin

  if MessageDlg('Текущий контейнер будет удален' + #13'Удалить контейнер ?',
    mtConfirmation, [mbYes,mbNo], 0) = mrYes then
  begin
    if dmDataModule.tblContainer_Delete(CurrCntID) then
    begin
      //определяем имя объекта контейнера
      idxCnt:= -1;
      for i:= 0 to ContainerList.Count - 1 do
      begin
        if TContainer(ContainerList.Objects[i]).CNT_ID = CurrCntID then
        begin
          idxCnt:= i;
          CntName:= TContainer(ContainerList.Objects[i]).CNT_OBJNAME;
          CntCaption:= TContainer(ContainerList.Objects[i]).CNT_NAME;
          Break;
        end;
      end;
      fOpenCnt:= 0;
      idx1:= ContainerFormList.IndexOf('fm' + CntName);
      idx2:= ContainerPanelList.IndexOf('pn' + CntName);
      if idx2 >= 0 then
      begin
        TPanel(ContainerPanelList.Objects[idx2]).Free;
        ContainerPanelList.Objects[idx2]:= nil;
        //делаем активным предыдущий контейнер
        if (idx2 - 1) >= 0 then
        begin
          for j:= 0 to TPanel(ContainerPanelList.Objects[idx2-1]).ControlCount - 1 do
            if (TPanel(ContainerPanelList.Objects[idx2-1]).Controls[j] is TLabel) then
            begin
              TLabel(TPanel(ContainerPanelList.Objects[idx2-1]).Controls[j]).Color:= clActiveCaption;
              CntID:= TContainer(ContainerList.Objects[idx2-1]).CNT_ID;
              CurrCntID:= CntID;
              Break;
            end;
        end
          else
            begin
              //делаем активным следующий контейнер
              if CntCount > 1 then
                for j:= 0 to TPanel(ContainerPanelList.Objects[idx2+1]).ControlCount - 1 do
                  if (TPanel(ContainerPanelList.Objects[idx2+1]).Controls[j] is TLabel) then
                  begin
                    TLabel(TPanel(ContainerPanelList.Objects[idx2+1]).Controls[j]).Color:= clActiveCaption;
                    CntID:= TContainer(ContainerList.Objects[idx2+1]).CNT_ID;
                    CurrCntID:= CntID;
                    Break;
                  end;
            end;
        ContainerPanelList.Delete(idx2);
        //удаляем контейнер из списка контейнеров
        ContainerList.Delete(idxCnt);
      end;
      if idx1 >=0 then
      begin
        TForm(ContainerFormList.Objects[idx1]).Free;
        ContainerFormList.Objects[idx1]:= nil;
        ContainerFormList.Delete(idx1);
      end;
      Dec(CntCount);
      StatusBarMain.Repaint;
      ActionUpdate;
    end;
  end;
end;

//Открыть контейнер
procedure TfmMainMrm.tbtnOpenCntClick(Sender: TObject);
var
  CntCaption, CntObjName: String;
  i, j, NewLeft, NewTop: Integer;
  fCntOpen: Boolean;

begin
  if ShowOpenContainerForm(CntID, NewLeft, NewTop, CntCaption, CntObjName) then
  begin
    CurrCntID:= CntID;
    fCntOpen:= False;
    //находим контейнер
    for i:= 0 to ContainerPanelList.Count - 1 do
    begin
      for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
        if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
        begin
          if TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Caption = ' ' + CntCaption then
          begin
            fCntOpen:= True;
            Break;
          end;
        end;
      if fCntOpen then
        Break;
    end;
    //если данный контейнер открыт
    if fCntOpen then
      MessageDlg('Контейнер: ' + CntCaption + #13' уже открыт', mtInformation, [mbOK], 0)
    else
      begin
        //открываем контейнер
        //делаем неактивными открытые контейнеры
        for i:= 0 to ContainerPanelList.Count - 1 do
        begin
          for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
            if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
            begin
              TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Color:= clInActiveCaption;
            end;
        end;

        Container:= TPanel.Create(nil);
        fmContainer:= TfmContainer.Create(nil);
        CurrCntForm:= fmContainer;
        ContainerFormList.AddObject('fm' + CntObjName, fmContainer);
        Container:= fmContainer.pnContainer;
        with Container do
        begin
          Parent:= pnMainClient;
          ParentColor:= False;
          Left:= NewLeft;
          Top:= NewTop;
          //Height:= 265;
          //Width:= 235;
          Name:= 'pn' + CntObjName;
          FullRepaint:= False;
          Caption:= '';
          OnMouseDown:= ContainerMouseDown;
          OnMouseUp:= ContainerMouseUp;
          OnMouseMove:= ContainerMouseMove;
          //OnResize:= ContainerResize;
        end;
        ContainerPanelList.AddObject('pn' + CntObjName, Container);
        with fmContainer.lbCntCaption do
        begin
          Name:= 'Cap' + CntObjName;
          Caption:= ' ' + CntCaption;
          OnMouseDown:= ContainerCaptionMouseDown;
          OnMouseUp:= ContainerCaptionMouseUp;
          OnMouseMove:= ContainerCaptionMouseMove;
        end;

        //fmContainer.spbtnClose.OnMouseMove:= spbtnCloseContainerMouseMove;
        //fmContainer.spbtnClose.OnClick:= spbtnCloseClick;

        fmContainer.ListViewCntData.OnMouseDown:= ListViewCntDataMouseDown;
        fmContainer.ListViewCntData.OnDragOver:= ListDragOver;
        fmContainer.pnCntToolBar.OnMouseDown:= ToolBarCntDataMouseDown;
        fmContainer.spbtnAdd.OnMouseDown:= ButtonCntDataMouseDown;
        fmContainer.spbtnEdit.OnMouseDown:= ButtonCntDataMouseDown;
        fmContainer.spbtnDel.OnMouseDown:= ButtonCntDataMouseDown;

        //сохраняем параметры контейнера в списке
        ContainerList.AddObject(CntCaption, TContainer.Create(CntID, Container.Left, Container.Top, CntCaption, sOpenCnt, CntObjName,
          dmDataModule.GetTotalKolFromContainerData(CntID)));
        //определяем список контейнера
        for j:= 0 to Container.ControlCount - 1 do
        begin
          if (Container.Controls[j] is TListView) then
          begin
            CurrCntListView:= TListView(Container.Controls[j]);
            Break;
          end;
        end;
        //определяем строку вывода количества в контейнере
        for j:= 0 to Container.ControlCount - 1 do
        begin
          if (Container.Controls[j] is TStaticText) then
          begin
            CurrCntStaticText:= TStaticText(Container.Controls[j]);
            Break;
          end;
        end;

        fOpenCnt:= 1;
        Inc(CntCount);
        StatusBarMain.Repaint;
        ActionUpdate;
        ShowListViewCntData;
        ShowTotalKolCntData(dmDataModule.GetTotalKolFromContainerData(CntID));

        CurrCntListView.Columns.Items[0].Width:= 51;
        CurrCntListView.Columns.Items[0].Width:= 50;
      end;
  end;
end;

//Вывести количество контейнеров
procedure TfmMainMrm.StatusBarMainDrawPanel(StatusBar: TStatusBar;
  Panel: TStatusPanel; const Rect: TRect);
begin
  with StatusBarMain.Canvas do
  begin
    FillRect(Rect);
    Font.Color := clBlack;
    Font.Style:= [fsBold];

    //кол. выб. ящиков
    if Panel.Index = 1 then
    begin
      imglMain.Draw(StatusBarMain.Canvas, Rect.Left, Rect.Top + 3, 10);
      TextOut(Rect.left + 18, Rect.top + 4, 'Ящ: ' + IntToStr(BoxCount));
    end;

    //кол. зак.
    if Panel.Index = 2 then
    begin
      imglMain.Draw(StatusBarMain.Canvas, Rect.Left, Rect.Top + 3, 5);
      TextOut(Rect.left + 18, Rect.top + 4, 'Зак: ' + IntToStr(OrderCount));
    end;

    //кол. отм. зак.
    if Panel.Index = 3 then
    begin
      imglMain.Draw(StatusBarMain.Canvas, Rect.Left, Rect.Top + 3, 9);
      TextOut(Rect.left + 18, Rect.top + 4, 'Пом.зак: ' + IntToStr(SelOrderCount));
    end;

    //кол. отк. конт.
    if Panel.Index = 4 then
    begin
      imglMain.Draw(StatusBarMain.Canvas, Rect.Left, Rect.Top + 3, 6);
      TextOut(Rect.left + 18, Rect.top + 4, 'Конт: ' + IntToStr(CntCount));
    end;
  end;
end;

//Закрыть контейнер
procedure TfmMainMrm.tbtnCloseCntClick(Sender: TObject);
var
  i, j, idx1, idx2, ID, cntLeft, cntTop: Integer;
  CntName, CntCaption: String;
  OpenDate: TDateTime;

begin
  cntLeft:= 5;
  cntTop:= 5;
  ID:= 0;
  fFindCntActive:= False;
  OpenDate:= Now;

  for i:= 0 to ContainerPanelList.Count -1 do
  begin
    for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
    begin
      if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
      begin
        if TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Color = clActiveCaption then
        begin
          fFindCntActive:= True;
          Break;
        end;
      end;
    end;
    if fFindCntActive then
    begin
      CntName:= Copy(TPanel(ContainerPanelList.Objects[i]).Name, 3, Length(TPanel(ContainerPanelList.Objects[i]).Name));
      cntLeft:= TPanel(ContainerPanelList.Objects[i]).Left;
      cntTop:=  TPanel(ContainerPanelList.Objects[i]).Top;
      Break;
    end;
  end;

  //определяем ID контейнера
  for i:= 0 to ContainerList.Count - 1 do
  begin
    if TContainer(ContainerList.Objects[i]).CNT_OBJNAME = CntName then
    begin
      ID:= TContainer(ContainerList.Objects[i]).CNT_ID;
      CntCaption:= TContainer(ContainerList.Objects[i]).CNT_NAME;
      Break;
    end;
  end;

  if MessageDlg('Текущий контейнер будет закрыт' + #13'Закрыть контейнер ?',
    mtConfirmation, [mbYes,mbNo], 0) = mrYes then
  begin

  if dmDataModule.tblContainer_Update(ID, cntLeft, cntTop, CntCaption, OpenDate, sCloseCnt) then
  begin
    fOpenCnt:= 0;
    fFindCntActive:= False;


    idx1:= ContainerFormList.IndexOf('fm' + CntName);
    idx2:= ContainerPanelList.IndexOf('pn' + CntName);

    if idx2 >= 0 then
    begin

      //проверяем активный ли контейнер

      for j:= 0 to TPanel(ContainerPanelList.Objects[idx2]).ControlCount - 1 do
      begin
        if (TPanel(ContainerPanelList.Objects[idx2]).Controls[j] is TLabel) then
          begin
            if TLabel(TPanel(ContainerPanelList.Objects[idx2]).Controls[j]).Color = clActiveCaption then
              fFindCntActive:= True;
          end;
        if fFindCntActive then
          Break;
      end;

      //если контейнер активный
      if fFindCntActive then
      begin

        //делаем активным предыдущий контейнер иначе следующий
        if (idx2 - 1) >= 0 then
        begin
            for j:= 0 to TPanel(ContainerPanelList.Objects[idx2-1]).ControlCount - 1 do
              if (TPanel(ContainerPanelList.Objects[idx2-1]).Controls[j] is TLabel) then
              begin
                TLabel(TPanel(ContainerPanelList.Objects[idx2-1]).Controls[j]).Color:= clActiveCaption;
                Break;
              end;
        end
          else
            begin
              if (idx2 = 0) AND (ContainerPanelList.Count > 1) then
                for j:= 0 to TPanel(ContainerPanelList.Objects[idx2+1]).ControlCount - 1 do
                  if (TPanel(ContainerPanelList.Objects[idx2+1]).Controls[j] is TLabel) then
                  begin
                    TLabel(TPanel(ContainerPanelList.Objects[idx2+1]).Controls[j]).Color:= clActiveCaption;
                    Break;
                  end;
            end;

      end;

      TPanel(ContainerPanelList.Objects[idx2]).Free;
      ContainerPanelList.Objects[idx2]:= nil;
      ContainerPanelList.Delete(idx2);
      TContainer(ContainerList.Objects[idx2]).Free;
      ContainerList.Delete(idx2);
    end;

    if idx1 >=0 then
    begin
      TForm(ContainerFormList.Objects[idx1]).Free;
      ContainerFormList.Objects[idx1]:= nil;
      ContainerFormList.Delete(idx1);
    end;

    Dec(CntCount);
    StatusBarMain.Repaint;
    ActionUpdate;
  end;

  end;

end;

//Печать предварительных поставок
procedure TfmMainMrm.DocPrelSupplyItemClick(Sender: TObject);
begin
  ShowQrptDocPrelSupply(SetOrderHodka);
end;

//Таблица заказов
procedure TfmMainMrm.tbtnViewTableOrdersClick(Sender: TObject);
begin
  ShowTableOrders(SetOrderHodka);
end;

//Открыть не закрытые контейнеры
procedure TfmMainMrm.OpenContainer(SetOrderHodka: TSetOrderHodka);
var
  CntCaption, CntObjName: String;
  i, j, iL, idx1, idx2, NewLeft, NewTop: Integer;
  fCntOpen: Boolean;
  NewList: TStringList;

begin
  CntCount:= 0;

  //закрыть все открытые контейнера
  for idx2:= 0 to ContainerPanelList.Count -1 do
  begin
    TPanel(ContainerPanelList.Objects[idx2]).Free;
    ContainerPanelList.Objects[idx2]:= nil;
  end;
  for idx1:= 0 to ContainerFormList.Count -1 do
  begin
    TForm(ContainerFormList.Objects[idx1]).Free;
    ContainerFormList.Objects[idx1]:= nil;
  end;

  ContainerPanelList.Clear;
  ContainerFormList.Clear;
  ContainerList.Clear;

  NewList:= TStringList.Create;
  try

  dmDataModule.SelectFromContainerWidthDate(NewList, SetOrderHodka);
  for iL:= 0 to NewList.Count - 1 do
  begin
    CntID:=      TContainer(NewList.Objects[iL]).CNT_ID;
    NewLeft:=    TContainer(NewList.Objects[iL]).CNT_LEFT;
    NewTop:=     TContainer(NewList.Objects[iL]).CNT_TOP;
    CntCaption:= TContainer(NewList.Objects[iL]).CNT_NAME;
    CntObjName:= TContainer(NewList.Objects[iL]).CNT_OBJNAME;

    CurrCntID:= CntID;
    fCntOpen:= False;

    //находим контейнер
    for i:= 0 to ContainerPanelList.Count - 1 do
    begin
      for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
        if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
        begin
          if TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Caption = ' ' + CntCaption then
          begin
            fCntOpen:= True;
            Break;
          end;
        end;
      if fCntOpen then
        Break;
    end;

    //если данный контейнер открыт
    if fCntOpen then
      MessageDlg('Контейнер: ' + CntCaption + #13' уже открыт', mtInformation, [mbOK], 0)
    else
      begin
        //открываем контейнер
        //делаем неактивными открытые контейнеры
        for i:= 0 to ContainerPanelList.Count - 1 do
        begin
          for j:= 0 to TPanel(ContainerPanelList.Objects[i]).ControlCount - 1 do
            if (TPanel(ContainerPanelList.Objects[i]).Controls[j] is TLabel) then
            begin
              TLabel(TPanel(ContainerPanelList.Objects[i]).Controls[j]).Color:= clInActiveCaption;
            end;
        end;

        Container:= TPanel.Create(nil);
        fmContainer:= TfmContainer.Create(nil);
        CurrCntForm:= fmContainer;
        ContainerFormList.AddObject('fm' + CntObjName, fmContainer);
        Container:= fmContainer.pnContainer;
        with Container do
        begin
          Parent:= pnMainClient;
          ParentColor:= False;
          Left:= NewLeft;
          Top:= NewTop;
          //Height:= 265;
          //Width:= 235;
          Name:= 'pn' + CntObjName;
          FullRepaint:= False;
          Caption:= '';
          OnMouseDown:= ContainerMouseDown;
          OnMouseUp:= ContainerMouseUp;
          OnMouseMove:= ContainerMouseMove;
          //OnResize:= ContainerResize;
        end;
        ContainerPanelList.AddObject('pn' + CntObjName, Container);
        with fmContainer.lbCntCaption do
        begin
          Name:= 'Cap' + CntObjName;
          Caption:= ' ' + CntCaption;
          OnMouseDown:= ContainerCaptionMouseDown;
          OnMouseUp:= ContainerCaptionMouseUp;
          OnMouseMove:= ContainerCaptionMouseMove;
        end;

        //fmContainer.spbtnClose.OnMouseMove:= spbtnCloseContainerMouseMove;
        //fmContainer.spbtnClose.OnClick:= spbtnCloseClick;

        fmContainer.ListViewCntData.OnMouseDown:= ListViewCntDataMouseDown;
        fmContainer.ListViewCntData.OnDragOver:= ListDragOver;
        fmContainer.pnCntToolBar.OnMouseDown:= ToolBarCntDataMouseDown;
        fmContainer.spbtnAdd.OnMouseDown:= ButtonCntDataMouseDown;
        fmContainer.spbtnEdit.OnMouseDown:= ButtonCntDataMouseDown;
        fmContainer.spbtnDel.OnMouseDown:= ButtonCntDataMouseDown;

        //сохраняем параметры контейнера в списке
        ContainerList.AddObject(CntCaption, TContainer.Create(CntID, Container.Left, Container.Top, CntCaption, sOpenCnt, CntObjName,
          dmDataModule.GetTotalKolFromContainerData(CntID)));
        //определяем список контейнера
        for j:= 0 to Container.ControlCount - 1 do
        begin
          if (Container.Controls[j] is TListView) then
          begin
            CurrCntListView:= TListView(Container.Controls[j]);
            Break;
          end;
        end;
        //определяем строку вывода количества в контейнере
        for j:= 0 to Container.ControlCount - 1 do
        begin
          if (Container.Controls[j] is TStaticText) then
          begin
            CurrCntStaticText:= TStaticText(Container.Controls[j]);
            Break;
          end;
        end;

        fOpenCnt:= 1;
        Inc(CntCount);

        ShowListViewCntData;
        ShowTotalKolCntData(dmDataModule.GetTotalKolFromContainerData(CntID));

        CurrCntListView.Columns.Items[0].Width:= 51;
        CurrCntListView.Columns.Items[0].Width:= 50;
      end;

  end;

  finally
  
  StatusBarMain.Repaint;
  ActionUpdate;
  NewList.Free;

  end;

end;

//Отобразить заказы по выбору списка
procedure TfmMainMrm.cboxSelectOrderClick(Sender: TObject);
var
  i, posLeft, posTop, SaveItemIndex: Integer;
  NewDate1, NewDate2: TDateTime;
  scrRect, clnRect: TPoint;

begin
  if ContainerPanelList.Count > 0 then
    //сохраняем позиции открытых контейнеров
    for i:= 0 to ContainerList.Count - 1 do
    begin
      if not dmDataModule.tblContainer_SavePos(TContainer(ContainerList.Objects[i]).CNT_ID,
        TPanel(ContainerPanelList.Objects[i]).Left, TPanel(ContainerPanelList.Objects[i]).Top) then
          Break;
    end;

  SaveItemIndex:= cboxSelectOrder.ItemIndex;
  case cboxSelectOrder.ItemIndex of
    0: begin
         //за сегодня
         lbStrDate.Caption:= 'НА ' + DateToStr(Date());
         with SetOrderHodka do
         begin
           PostNo:= -1;
           DateBegin:= Date();
           DateEnd:= Date();
         end;
         ShowListViewOrders(ListViewOrders, SetOrderHodka);
         OpenContainer(SetOrderHodka);
       end;
    1: begin
         //за вчера
         lbStrDate.Caption:= 'НА ' + DateToStr(Date() - 1);
         with SetOrderHodka do
         begin
           PostNo:= -1;
           DateBegin:= Date() -1;
           DateEnd:= Date() - 1;
         end;
         ShowListViewOrders(ListViewOrders, SetOrderHodka);
         OpenContainer(SetOrderHodka);
       end;
    2: begin
         //за завтра
         lbStrDate.Caption:= 'НА ' + DateToStr(Date() + 1);
         with SetOrderHodka do
         begin
           PostNo:= -1;
           DateBegin:= Date() + 1;
           DateEnd:= Date() + 1;
         end;
         ShowListViewOrders(ListViewOrders, SetOrderHodka);
         OpenContainer(SetOrderHodka);
       end;
    3: begin
         //по выбору
         clnRect.X:= cboxSelectOrder.Left + 3;
         clnRect.Y:= cboxSelectOrder.Top;
         scrRect:= pnSelectOrder.ClientToScreen(clnRect);
         posLeft:= scrRect.X - 4;
         posTop:=  scrRect.Y + cboxSelectOrder.Height;
         if ShowSelectOrderDateForm(posLeft, posTop, NewDate1, NewDate2) then
         begin
           if (NewDate1 = NewDate2) AND (NewDate1 > 0) then
             lbStrDate.Caption:= 'НА ' + DateToStr(NewDate1)
           else
             begin
               if (NewDate1 > 0) AND (NewDate2 > 0) AND (NewDate1 <> NewDate2) then
                 lbStrDate.Caption:= 'С ' + DateToStr(NewDate1) + ' ПО ' + DateToStr(NewDate2)
               else
                 if (NewDate1 > 0) AND (NewDate2 = 0) then
                   lbStrDate.Caption:= 'С ' + DateToStr(NewDate1)
                 else
                   lbStrDate.Caption:= 'ВСЕ ';
             end;
           with SetOrderHodka do
           begin
             PostNo:= -1;
             DateBegin:= NewDate1;
             DateEnd:=   NewDate2;
           end;
           ShowListViewOrders(ListViewOrders, SetOrderHodka);
           OpenContainer(SetOrderHodka);
         end
           else
             begin
               cboxSelectOrder.ItemIndex:= SaveItemIndex;
               lbStrDate.Caption:= 'Выбор не сделан';
             end;
       end;
  end;
end;

procedure TfmMainMrm.ListViewOrdersColumnClick(Sender: TObject;
  Column: TListColumn);
begin
  ColIndex:= Column.Index;
  (Sender as TCustomListView).AlphaSort;
end;

procedure TfmMainMrm.ListViewOrdersCompare(Sender: TObject; Item1,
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

procedure TfmMainMrm.edFindOrderChange(Sender: TObject);
var
  i: Integer;
  fsch: Boolean;

begin
  fsch:= False;
  if edFindOrder.Text <> '' then
  begin
    for i:= 0 to ListViewOrders.Items.Count - 1 do
    begin
      if edFindOrder.Text = ListViewOrders.Items[i].Caption then
      begin
        fsch:= True;
        Break;
      end;
    end;
    if fsch then
    begin
      ListViewOrders.Selected:= nil;
      ListViewOrders.Selected:= ListViewOrders.Items[i];
      ListViewOrders.Selected.MakeVisible(True);
      ListViewOrders.Selected.Focused:= True;
    end;
  end;
end;

procedure TfmMainMrm.ListViewOrdersSelectItem(Sender: TObject;
  Item: TListItem; Selected: Boolean);
begin
  if Selected then
  begin
    Inc(SelOrderCount);
    BoxCount:= BoxCount + TOrderHodka(Item.Data).Kol;
    StatusBarMain.Repaint;
  end
    else
      begin
        Dec(SelOrderCount);
        BoxCount:= BoxCount - TOrderHodka(Item.Data).Kol;
        StatusBarMain.Repaint;
      end;
end;

end.
