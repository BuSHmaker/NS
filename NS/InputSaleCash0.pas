unit InputSaleCash0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, DB, StdCtrls, Buttons, DBTables;

type
  TfmInputSaleCash = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    quSaleCash: TQuery;
    quSaleCashSaleNo: TIntegerField;
    quSaleCashDateSale: TDateTimeField;
    quSaleCashTovarNo: TSmallintField;
    quSaleCashKol: TBCDField;
    quSaleCashPrice: TBCDField;
    quSaleCashNameTovar: TStringField;
    dsSaleCash: TDataSource;
    quSaleCashName: TStringField;
    procedure RxDBGrid1CheckButton(Sender: TObject; ACol: Integer;
      Field: TField; var Enabled: Boolean);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmInputSaleCash: TfmInputSaleCash;
  procedure InSaleCash;
implementation

uses data, GetDate0;


{$R *.DFM}
procedure InSaleCash;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 fmInputSaleCash:=TfmInputSaleCash.Create(Application);
 try
 if data.CodeAccess<>1 then
  fmInputSaleCash.RxDBGrid1.ReadOnly:=True;
 fmInputSaleCash.quSaleCash.ParamByName('DateBegin').AsDate:=Period[1];
 fmInputSaleCash.quSaleCash.ParamByName('DateEnd').AsDate:=Period[2]+1;
 fmInputSaleCash.quSaleCash.Open;
 fmInputSaleCash.ShowModal;
 finally
 fmInputSaleCash.quSaleCash.Close;
 fmInputSaleCash.Free;
 end;
end;

procedure TfmInputSaleCash.RxDBGrid1CheckButton(Sender: TObject;
  ACol: Integer; Field: TField; var Enabled: Boolean);
begin
 if ACol in [0,1] then
  Enabled:=True
 else
  Enabled:=False;
end;

procedure TfmInputSaleCash.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             Key:=0;
             if data.CodeAccess<>1 then exit;
             if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
              quSaleCash.Delete;
            end;
 end;
end;

end.
