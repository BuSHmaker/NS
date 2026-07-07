unit Carriers0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, ExtCtrls, Grids, DBGrids, RXDBCtrl,
  RxQuery;

type
  TfmCarriers = class(TForm)
    quCarriers: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    dsCarriers: TDataSource;
    UpdateCarriers: TUpdateSQL;
    quCarriersCarrierNo: TSmallintField;
    quCarriersCarrierName: TStringField;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quWork: TQuery;
    quCarriersOKPO: TStringField;
    quCarriersAddress: TStringField;
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quCarriersBeforePost(DataSet: TDataSet);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure quCarriersBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;
  TRetCarrier=record
    CarrierNo:integer;
    CarrierName:string;
  end;
var
  fmCarriers: TfmCarriers;
  function Carriers(Select:boolean):TRetCarrier;
implementation

uses Data0, EditCarrier0;

{$R *.DFM}

function Carriers(Select:boolean):TRetCarrier;
begin
 Result.CarrierNo:=0;

 fmCarriers:=TfmCarriers.Create(Application);
 try
 with fmCarriers do
  begin
   RxDBGrid1.Col:=1;
   bbOk.Default:=Select;
   quCarriers.Open;
  end;
 if fmCarriers.ShowModal=mrOk then
  begin
   Result.CarrierNo:=fmCarriers.quCarriersCarrierNo.AsInteger;
   Result.CarrierName:=fmCarriers.quCarriersCarrierName.AsString;
  end;
 finally
 fmCarriers.quCarriers.Close;
 fmCarriers.Free;
 end;
end;
procedure TfmCarriers.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in Data0.SearchSet then
  begin
   SearchString:=SearchString+Key;
   if not quCarriers.Locate('CarrierName',SearchString,[loCaseInsensitive, loPartialKey]) then
    begin
     SearchString:=Copy(SearchString,1,Length(SearchString)-1);
    end;
  end;
end;

procedure TfmCarriers.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
  VK_DELETE:begin
             Key:=0;
             if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
              fmCarriers.quCarriers.Delete;
            end;
  VK_RETURN:begin
             Key:=0;
             EditCarrier;
            end;
  VK_INSERT:begin
             Key:=0;
             quCarriers.Append;
             EditCarrier;
            end;
 end;
end;

procedure TfmCarriers.quCarriersBeforePost(DataSet: TDataSet);
begin
 if quCarriers.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(CarrierNo) CarrierNo from Carriers');
   quWork.Open;
   quCarriersCarrierNo.AsInteger:=quWork.FieldByName('CarrierNo').AsInteger+1;
   quWork.Close;
   UpdateCarriers.Apply(ukInsert);
  end
 else
  UpdateCarriers.Apply(ukModify);
end;

procedure TfmCarriers.RxDBGrid1DblClick(Sender: TObject);
begin
 EditCarrier;
end;

procedure TfmCarriers.quCarriersBeforeDelete(DataSet: TDataSet);
begin
 UpdateCarriers.Apply(ukDelete);
end;

end.
