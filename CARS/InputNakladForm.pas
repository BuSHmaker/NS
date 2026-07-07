unit InputNakladForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, checklst, ComCtrls, ExtCtrls, SysTools, ImgList, OrderHodkaForm;

type
  TfmInputNaklad = class(TForm)
    Label1: TLabel;
    ListViewOrders: TListView;
    pnBottom: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    imglistNaklad: TImageList;
    edFindNakl: TEdit;
    procedure btnOKClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edFindNaklChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ListViewOrdersClick(Sender: TObject);
    procedure ListViewOrdersColumnClick(Sender: TObject;
      Column: TListColumn);
    procedure ListViewOrdersCompare(Sender: TObject; Item1,
      Item2: TListItem; Data: Integer; var Compare: Integer);
  private
    { Private declarations }
    procedure ActionUpdate;
  public
    { Public declarations }
  end;

var
  fmInputNaklad: TfmInputNaklad;

  function ShowInputNakladForm(const CaptionText: String; CntID: Integer; SetOrderHodka: TSetOrderHodka;
    var OrderNumber: Integer; var DateOrder: TDateTime; var RegionName, PostName: String; var Kol: Integer; var OrderNo, ID: Integer; EditType: TEditType): Boolean;

implementation

{$R *.DFM}

uses Data0, ObjTable, MainMrmForm;

var
  NewID, NewCntID: Integer;
  NewEditType: TEditType;
  NewSetOrderHodka: TSetOrderHodka;
  ColIndex: Integer;

function ShowInputNakladForm(const CaptionText: String; CntID: Integer; SetOrderHodka: TSetOrderHodka;
  var OrderNumber: Integer; var DateOrder: TDateTime; var RegionName, PostName: String; var Kol: Integer; var OrderNo, ID: Integer; EditType: TEditType): Boolean;
var
  i: Integer;

begin
  Result:= False;
  NewCntID:= CntID;
  NewEditType:= EditType;
  NewID:= ID;
  NewSetOrderHodka:= SetOrderHodka;
  
  with TfmInputNaklad.Create(Application) do
    try
      Caption:= CaptionText;
      if NewEditType = etEdit then
      begin
        with ListViewOrders do
        begin
          for i:= 0 to Items.Count - 1 do
            if Items[i].SubItems.Strings[0] = IntToStr(OrderNumber) then
            begin
              Items[i].StateIndex:= 1;
              Items[i].MakeVisible(True);
              Selected:= Items[i];
              Selected.Focused:= True;
            end;
        end;
      end;
      if ShowModal= mrOK then
      begin
        OrderNo:=     TOrderHodka(ListViewOrders.Selected.Data).OrderNo;
        OrderNumber:= TOrderHodka(ListViewOrders.Selected.Data).OrderNo;
        DateOrder:=   TOrderHodka(ListViewOrders.Selected.Data).DateOrder;
        RegionName:=  TOrderHodka(ListViewOrders.Selected.Data).RegionName;
        PostName:=    TOrderHodka(ListViewOrders.Selected.Data).PostName;
        Kol:=         TOrderHodka(ListViewOrders.Selected.Data).Kol;
        ID:= NewID;
        Result:= True;
      end;
    finally
      Free;
    end;
end;


procedure TfmInputNaklad.FormCreate(Sender: TObject);
var
  List: TStringList;
  NewListItem: TListItem;
  i: Integer;

begin
  ListViewOrders.Items.BeginUpdate;
  ListViewOrders.Items.Clear;
  List:= TStringList.Create;
  try

  {  with SetOrderHodka do
    begin
      PostNo:= -1;
      DateBegin:= Date();
      DateEnd:= Date();
    end;
   }
    dmDataModule.SelectFromOrderHodka(List, NewSetOrderHodka, NewEditType);
    for i:= 0 to List.Count - 1 do
      With ListViewOrders do
        begin
          NewListItem:= Items.Add;
          NewListItem.Caption:= '';
          NewListItem.SubItems.Add(List.Strings[i]);
          NewListItem.SubItems.Add(DateToStr(TOrderHodka(List.Objects[i]).DateOrder));
          NewListItem.SubItems.Add(TOrderHodka(List.Objects[i]).RegionName);
          NewListItem.SubItems.Add(TOrderHodka(List.Objects[i]).PostName);
          NewListItem.SubItems.Add(IntToStr(TOrderHodka(List.Objects[i]).Kol));
          NewListItem.Data:= List.Objects[i];
          NewListItem.StateIndex:= 0;
        end;
  finally
    ListViewOrders.Items.EndUpdate;
    List.Free;
    if ListViewOrders.Items.Count <> 0 then
      begin
        ListViewOrders.Selected:= ListViewOrders.Items[0];
        ListViewOrders.Selected.Focused:= True;
      end;
  end;
end;

procedure TfmInputNaklad.btnOKClick(Sender: TObject);
var
  OrderNo: Integer;

begin
  OrderNo:= 0;
  if ListViewOrders.Selected <> nil then
    OrderNo:= TOrderHodka(ListViewOrders.Selected.Data).OrderNo;
  if NewEditType = etAppend then
  begin
    if dmDataModule.tblContainerData_Insert(NewCntID, OrderNo, NewID) then
      ModalResult:= mrOK;
  end;
  if NewEditType = etEdit then
  begin
    if dmDataModule.tblContainerData_Update(NewID, NewCntID, OrderNo) then
      ModalResult:= mrOK;
  end;
end;

procedure TfmInputNaklad.edFindNaklChange(Sender: TObject);
var
  i: Integer;

begin
  for i:= 0 to ListViewOrders.Items.Count - 1 do
  begin
    if ListViewOrders.Items[i].SubItems.Strings[0] = edFindNakl.Text then
    begin
       ListViewOrders.Selected:= nil;
       ListViewOrders.Items[i].MakeVisible(True);
       ListViewOrders.Selected:= ListViewOrders.Items[i];
       ListViewOrders.Selected.Focused:= True;
       Break;
    end;
  end;
end;

procedure TfmInputNaklad.ActionUpdate;
begin
  if ListViewOrders.Selected <> nil then
  begin
    btnOK.Enabled:= True;
  end
    else
      begin
        btnOK.Enabled:= False;
      end;
end;

procedure TfmInputNaklad.FormShow(Sender: TObject);
begin
  ActionUpdate;
end;

procedure TfmInputNaklad.ListViewOrdersClick(Sender: TObject);
begin
  ActionUpdate;
end;

procedure TfmInputNaklad.ListViewOrdersColumnClick(Sender: TObject;
  Column: TListColumn);
begin
  ColIndex:= Column.Index;
  (Sender as TCustomListView).AlphaSort;
end;

procedure TfmInputNaklad.ListViewOrdersCompare(Sender: TObject; Item1,
  Item2: TListItem; Data: Integer; var Compare: Integer);
begin
  case ColIndex of
    1: begin
        Compare:= CompareStr(Item1.SubItems.Strings[0], Item2.SubItems.Strings[0]);
       end;
    3: begin
         Compare:= CompareStr(Item1.SubItems.Strings[2], Item2.SubItems.Strings[2]);
       end;
    4: begin
         Compare:= CompareStr(Item1.SubItems.Strings[3], Item2.SubItems.Strings[3]);
       end;
    else
      Compare:= 0;
  end;
end;

end.
