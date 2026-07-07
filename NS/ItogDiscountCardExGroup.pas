unit ItogDiscountCardExGroup;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ToolWin, ComCtrls, ActnList,
  frxDBSet, frxClass;


type
  TRParamForDiscountCard = record
                            CardNo : String;
                            BarCodeNo : String;
                            Name : String;
                           end;
  TfmItogDiscountCardExGroup = class(TForm)
    ToolBar1: TToolBar;
    RxDBGrid1: TRxDBGrid;
    spItogDiscountCardExGroup: TStoredProc;
    dsItogDiscountCardExGroup: TDataSource;
    spItogDiscountCardExGroupDiscountGroupName: TStringField;
    spItogDiscountCardExGroupDiscountGroupNo: TStringField;
    spItogDiscountCardExGroupG: TBCDField;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acPrint: TAction;
    acExit: TAction;
    acTovars: TAction;
    frxDBItogDiscountCardExGroupTovar: TfrxDBDataset;
    spItogDiscountCardExGroupTovar: TStoredProc;
    dsItogDiscountCardExGroupTovar: TDataSource;
    spItogDiscountCardExGroupP: TBCDField;
    frxReport1: TfrxReport;
    procedure acExitExecute(Sender: TObject);
    procedure acTovarsExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acPrintExecute(Sender: TObject);
  private
    { Private declarations }
  public
    RParam:TRParamForDiscountCard
    { Public declarations }
  end;

var
  fmItogDiscountCardExGroup: TfmItogDiscountCardExGroup;

  procedure pItogDiscountCardExGroup(RParamForDiscountCard:TRParamForDiscountCard);

implementation
uses data, ItogDiscountCardEx0, ItogDiscountCardExTovar;

{$R *.DFM}

procedure pItogDiscountCardExGroup(RParamForDiscountCard:TRParamForDiscountCard);
begin
 fmItogDiscountCardExGroup:=TfmItogDiscountCardExGroup.Create(Application);
 try
 with fmItogDiscountCardExGroup do
  begin
   with spItogDiscountCardExGroup do
      begin
       Close;
       RParam := RParamForDiscountCard;
       ParamByName('@DateBegin').AsDate:=fmItogDiscountCardEx.DateBegin;
       ParamByName('@DateEnd').AsDate:=fmItogDiscountCardEx.DateEnd;
       ParamByName('@DiscountCardNo').AsString:=RParamForDiscountCard.BarCodeNo;
       Open;
      end;
   Caption := RParamForDiscountCard.Name + ' ¹ '+ RParamForDiscountCard.CardNo;
   ShowModal;
  end;
 finally
    fmItogDiscountCardExGroup.Free;
 end;

end;

procedure TfmItogDiscountCardExGroup.acExitExecute(Sender: TObject);
begin
Close;
end;

procedure TfmItogDiscountCardExGroup.acTovarsExecute(Sender: TObject);
begin
pItogDiscountCardExTovar(RParam);

end;

procedure TfmItogDiscountCardExGroup.frxReport1GetValue(
  const ParName: String; var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=fmItogDiscountCardExGroup.Caption;
end;

procedure TfmItogDiscountCardExGroup.acPrintExecute(Sender: TObject);
begin
    with spItogDiscountCardExGroupTovar do
      begin
       Close;
       ParamByName('@DateBegin').AsDate:=fmItogDiscountCardEx.DateBegin;
       ParamByName('@DateEnd').AsDate:=fmItogDiscountCardEx.DateEnd;
       ParamByName('@DiscountCardNo').AsString:=RParam.BarCodeNo;
       Open;
       frxReport1.LoadFromFile(PathFR3+'ItogDiscountCardExGroupTovar.fr3');
       frxReport1.ShowReport;
       Close;
      end;

end;

end.
