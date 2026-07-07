unit ObjTable;

interface

const

  //признаки для контейнера
  sOpenCnt=   1;
  sCloseCnt=  0;
  sExportCnt= 2;

type

  TDocuments = (tdInvoice, tdOrder);

  TOrderHodka = class
     OrderNo: Integer;
     DateOrder: TDateTime;
     RegionName: String;
     PostName: String;
     Kol: Integer;
     Marked: Boolean;
     constructor Create(ID: Integer; iDateOrder: TDateTime; const iRegionName, iPostName: String; iKol: Integer; iMarked: Boolean);
  end;

  TContainer = class
    CNT_ID: Integer;
    CNT_LEFT: Integer;
    CNT_TOP: Integer;
    CNT_NAME: String;
    CNT_SIGN: Integer;
    CNT_OBJNAME: String;
    CNT_KOL: Integer;
    constructor Create(ID, Left, Top: Integer; const Name: String; Sign: Integer; const ObjName: String; Kol: Integer);
  end;

  TCONTAINERDATA = class
    CNTDATA_ID: Integer;
    CNT_ID: Integer;
    OrderNo: Integer;
    DateOrder: TDateTime;
    RegionName: String;
    PostName: String;
    Kol: Integer;
    constructor Create(ID, CntID, iOrderNo: Integer; iDateOrder: TDateTime; const iRegionName, iPostName: String; iKol: Integer);
  end;

  //маршрутизатор накладных

  TInvoice = class
    NaklNo: Integer;
    Nom: Integer;
    Name: String;
    Address: String;
    RegionName: String;
    TipPost : String;
    ShortName: String;
    KolPak: Integer;
    Tip: Integer;
    PostNo: Integer;
    AddressNo: Integer;
    Mark: Integer;
    PointNo : Integer;
    constructor Create(ID, iNom: Integer; const iName, iAddress, iRegionName, iTipPost,iShortName : String; iKolPak, iTip, iPostNo, iAddressNo, iMark, iPointNo : Integer);
  end;

  TContainerCars = class
    CNT_ID: Integer;
    CNT_LEFT: Integer;
    CNT_TOP: Integer;
    CNT_NAME: String;
    CNT_SIGN: Integer;
    CNT_OBJNAME: String;
    CNT_KOL: Integer;
    constructor Create(ID, Left, Top: Integer; const Name: String; Sign: Integer; const ObjName: String; Kol: Integer);
  end;

  TCONTAINERCarsDATA = class
    CNTDATA_ID: Integer;
    CNT_ID: Integer;
    NaklNo: Integer;
    PolName: String;
    Address: String;
    RegionName: String;
    Kol: Integer;
    constructor Create(ID, CntID, iNaklNo: Integer; const iPolName, iAddress, iRegionName: String; iKol: Integer);
  end;

  TCONTAINER_ORDER_DATA = class
    ID: Integer;
    OrderNo: Integer;
    DateOrder: TDateTime;
    RegionName: String;
    PostName: String;
    PostAddress: String;
    Kol: Integer;
    TimeWork:string;
    constructor Create(iID, iOrderNo: Integer; iDateOrder: TDateTime; const iRegionName, iPostName, iPostAddress, iTimeWork: String; iKol: Integer);
  end;

var
  Root: String;
  vOrder: Integer; //вид заказа 1- за сегодня 2- за вчера 3 - за завтра 4 - по выбору

implementation

constructor TContainer.Create(ID, Left, Top: Integer; const Name: String; Sign: Integer; const ObjName: String; Kol: Integer);
begin
  inherited Create;
  CNT_ID:= ID;
  CNT_LEFT:= Left;
  CNT_TOP:= Top;
  CNT_NAME:= Name;
  CNT_SIGN:= Sign;
  CNT_OBJNAME:= ObjName;
  CNT_KOL:= Kol;
end;

constructor TCONTAINERDATA.Create(ID, CntID, iOrderNo: Integer; iDateOrder: TDateTime; const iRegionName, iPostName: String; iKol: Integer);
begin
  inherited Create;
  CNTDATA_ID:= ID;
  CNT_ID:= CntID;
  OrderNo:= iOrderNo;
  DateOrder:= iDateOrder;
  RegionName:= iRegionName;
  PostName:= iPostName;
  Kol:= iKol;
end;

{ TOrderHodka }

constructor TOrderHodka.Create(ID: Integer; iDateOrder: TDateTime;
  const iRegionName, iPostName: String; iKol: Integer; iMarked: Boolean);
begin
  inherited Create;
  OrderNo:= ID;
  DateOrder:= iDateOrder;
  RegionName:= iRegionName;
  PostName:= iPostName;
  Kol:= iKol;
  Marked:= iMarked;
end;

{ TInvoice }

constructor TInvoice.Create(ID, iNom: Integer; const iName, iAddress,
  iRegionName,iTipPost, iShortName: String; iKolPak, iTip, iPostNo, iAddressNo, iMark, iPointNo: Integer);
begin
  inherited Create;
  NaklNo:= ID;
  Nom:= iNom;
  Name:= iName;
  Address:= iAddress;
  RegionName:= iRegionName;
  ShortName:= iShortName;
  KolPak:= iKolPak;
  Tip:= iTip;
  PostNo:= iPostNo;
  AddressNo:= iAddressNo;
  TipPost := iTipPost;
  Mark := iMark;
  PointNo := iPointNo;
end;

{ TContainerCars }

constructor TContainerCars.Create(ID, Left, Top: Integer;
  const Name: String; Sign: Integer; const ObjName: String; Kol: Integer);
begin
  inherited Create;
  CNT_ID:= ID;
  CNT_LEFT:= Left;
  CNT_TOP:= Top;
  CNT_NAME:= Name;
  CNT_SIGN:= Sign;
  CNT_OBJNAME:= ObjName;
  CNT_KOL:= Kol;
end;

{ TCONTAINERCarsDATA }

constructor TCONTAINERCarsDATA.Create(ID, CntID, iNaklNo: Integer;
  const iPolName, iAddress, iRegionName: String; iKol: Integer);
begin
  inherited Create;
  CNTDATA_ID:= ID;
  CNT_ID:= CntID;
  NaklNo:= iNaklNo;
  PolName:= iPolName;
  Address:= iAddress;
  RegionName:= iRegionName;
  Kol:= iKol;
end;

{ TCONTAINER_ORDER_DATA }

constructor TCONTAINER_ORDER_DATA.Create(iID, iOrderNo: Integer;
  iDateOrder: TDateTime; const iRegionName, iPostName, iPostAddress, iTimeWork: String;
  iKol: Integer);
begin
  inherited Create;
  ID:= iID;
  OrderNo:= iOrderNo;
  DateOrder:= iDateOrder;
  RegionName:= iRegionName;
  PostName:= iPostName;
  PostAddress:= iPostAddress;
  Kol:= iKol;
  TimeWork:=iTimeWork;
end;

end.
