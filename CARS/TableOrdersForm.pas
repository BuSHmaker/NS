unit TableOrdersForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, Db, DBTables,
  RxQuery, RXCtrls, OrderHodkaForm;

type
  TfmTableOrders = class(TForm)
    pnClient: TPanel;
    pnBottom: TPanel;
    RxDBGridContainer: TRxDBGrid;
    Splitter2: TSplitter;
    RxDBGridContainerData: TRxDBGrid;
    bbtnClose: TBitBtn;
    rxqryContainer: TRxQuery;
    rxqryContainerData: TRxQuery;
    dsContainer: TDataSource;
    dsContainerDate: TDataSource;
    rxqryContainerCNT_NAME: TStringField;
    rxqryContainerCNT_DATE: TDateTimeField;
    rxqryContainerDataOrderNo: TIntegerField;
    rxqryContainerDataRegionName: TStringField;
    rxqryContainerDataName: TStringField;
    rxqryContainerDataAddress: TStringField;
    rxqryContainerDataDateOrder: TDateTimeField;
    rxqryContainerDataKol: TBCDField;
    rxqryContainerDataNote: TStringField;
    rxqryContainerCNT_ID: TAutoIncField;
    RxLabel1: TRxLabel;
    rxlbOrderCount: TRxLabel;
    RxLabel2: TRxLabel;
    rxlbKolCount: TRxLabel;
    procedure RxDBGridContainerDataTitleBtnClick(Sender: TObject;
      ACol: Integer; Field: TField);
    procedure dsContainerDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTableOrders: TfmTableOrders;

  procedure ShowTableOrders(SetOrderHodka: TSetOrderHodka);

implementation

{$R *.DFM}

uses Data0;

procedure ShowTableOrders(SetOrderHodka: TSetOrderHodka);
var
  TmpStr: String;

begin
  TmpStr:= '';
  if (SetOrderHodka.DateBegin > 0) OR (SetOrderHodka.DateEnd > 0) then
  begin
    TmpStr:= TmpStr + ' WHERE ';
    if SetOrderHodka.DateBegin > 0 then
      TmpStr:= TmpStr + ' (CNT_DATE>=:DateBegin) ';
    if SetOrderHodka.DateEnd > 0 then
      TmpStr:= TmpStr + ' AND (CNT_DATE<=:DateEnd) ';
  end;

  with TfmTableOrders.Create(Application) do
    try
      rxqryContainer.Close;
      rxqryContainer.MacroByName('w').AsString:= TmpStr;
      rxqryContainer.Prepare;
      if SetOrderHodka.DateBegin > 0 then
        rxqryContainer.ParamByName('DateBegin').AsDate:= SetOrderHodka.DateBegin;
      if SetOrderHodka.DateEnd > 0 then
        rxqryContainer.ParamByName('DateEnd').AsDate:= SetOrderHodka.DateEnd;
      rxqryContainerData.Open;
      rxqryContainer.Open;
      ShowModal;
    finally
      rxqryContainer.Close;
      rxqryContainerData.Close;
      Free;
    end;
end;

procedure TfmTableOrders.RxDBGridContainerDataTitleBtnClick(
  Sender: TObject; ACol: Integer; Field: TField);
var
 OrderNo:integer;
  
begin
  Screen.Cursor:=crHourGlass;
  OrderNo:= rxqryContainerDataOrderNo.AsInteger;
  rxqryContainerData.Close;
  case ACol of
    0: rxqryContainerData.MacroByName('_order').AsString:= 'CD.OrderNo';
    2: rxqryContainerData.MacroByName('_order').AsString:= 'RegionName';
    3: rxqryContainerData.MacroByName('_order').AsString:= 'Name';
    4: rxqryContainerData.MacroByName('_order').AsString:= 'AP.Address';
  end;
  rxqryContainerData.Prepare;
  rxqryContainerData.Open;
  rxqryContainerData.Locate('OrderNo', OrderNo,[]);
  Screen.Cursor:=crDefault;
end;

procedure TfmTableOrders.dsContainerDataChange(Sender: TObject;
  Field: TField);
begin
  rxlbOrderCount.Caption:= IntToStr(rxqryContainerData.RecordCount);
  rxlbKolCount.Caption:= IntToStr(dmDataModule.GetTotalKolFromContainerData(rxqryContainerCNT_ID.AsInteger));
end;

end.
