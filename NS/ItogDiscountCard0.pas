unit ItogDiscountCard0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, frxClass, frxDBSet, Db,
  DBTables, StdCtrls, Buttons, ActnList;

type
  TfmItogDiscountCard = class(TForm)
    spItogDiscountCard: TStoredProc;
    spItogDiscountCardSummaNS: TBCDField;
    spItogDiscountCardSummaTaller: TBCDField;
    spItogDiscountCardSummaMasel: TBCDField;
    spItogDiscountCardDiscountCardName: TStringField;
    spItogDiscountCardDiscountCardNo: TStringField;
    spItogDiscountCardSumSkidka: TBCDField;
    dsItogDiscountCard: TDataSource;
    frxDBItogDiscountCard: TfrxDBDataset;
    RxDBGrid1: TRxDBGrid;
    bbPrint: TBitBtn;
    Panel1: TPanel;
    bbExit: TBitBtn;
    ActionList1: TActionList;
    Action1: TAction;
    spItogDiscountCardRealDiscountCardNo: TStringField;
    spItogDiscountCardSummaMoscow: TBCDField;
    frxReport9: TfrxReport;
    procedure frxReport9GetValue(const ParName: String;
      var ParValue: Variant);
    procedure bbPrintClick(Sender: TObject);
    procedure Action1Execute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    DateBegin,DateEnd:TDate;
  public
    { Public declarations }
  end;

var
  fmItogDiscountCard: TfmItogDiscountCard;
  procedure ItogDiscountCard;
implementation

uses GetDate0, EditItogDiscountCard0, data;

{$R *.DFM}

procedure ItogDiscountCard;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 fmItogDiscountCard:=TfmItogDiscountCard.Create(Application);
 try
 with fmItogDiscountCard do
  begin
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   spItogDiscountCard.ParamByName('@DateBegin').AsDate:=Period[1];
   spItogDiscountCard.ParamByName('@DateEnd').AsDate:=Period[2];
   spItogDiscountCard.Open;
   fmItogDiscountCard.ShowModal;
  end;
 finally
 fmItogDiscountCard.spItogDiscountCard.Close;
 fmItogDiscountCard.Free;
 end;
end;

procedure TfmItogDiscountCard.frxReport9GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:='Отпуск по дисконтным карточкам '+DateToStr(DateBegin)+' - '+DateToStr(DateEnd);
end;

procedure TfmItogDiscountCard.bbPrintClick(Sender: TObject);
begin
 spItogDiscountCard.DisableControls;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport9.LoadFromFile(PathFR3+'ItogDiscountCard0.fr3');
 frxReport9.ShowReport;
 finally
 spItogDiscountCard.EnableControls;
 end;
end;

procedure TfmItogDiscountCard.Action1Execute(Sender: TObject);
begin
 EditItogDiscountCard(spItogDiscountCardRealDiscountCardNo.AsString,
                      DateBegin,
                      DateEnd);
end;

procedure TfmItogDiscountCard.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             Action1.Execute; 
            end
 end;
end;

end.
