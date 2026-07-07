unit DiscountCards0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl,
  RxQuery,ItogDiscountCardExGroup;

type
  TfmDiscountCards = class(TForm)
    quDiscountCards: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    dsDiscountCards: TDataSource;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quDiscountCardsDiscountCardNo: TStringField;
    quDiscountCardsDiscountCardName: TStringField;
    UpdateDiscountCards: TUpdateSQL;
    quDiscountCardsNameFirm: TStringField;
    quDiscountCardsAddress: TStringField;
    quDiscountCardsDateCard: TDateTimeField;
    quDiscountCardsDescription: TStringField;
    quDiscountCardsLocked: TBooleanField;
    procedure quDiscountCardsBeforePost(DataSet: TDataSet);
    procedure quDiscountCardsBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure quDiscountCardsNewRecord(DataSet: TDataSet);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure bbOkClick(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
    lEdit : Boolean;
  public
    RParamForDiscountCard:TRParamForDiscountCard;
    { Public declarations }
  end;

var
  fmDiscountCards: TfmDiscountCards;
  procedure DiscountCards;
  function GetDiscountCards:TRParamForDiscountCard;
implementation

uses EditDiscountCard0, data, IUtils;

{$R *.DFM}
function GetDiscountCards:TRParamForDiscountCard;
begin
 fmDiscountCards:=TfmDiscountCards.Create(Application);
 try
 fmDiscountCards.quDiscountCards.Open;
 fmDiscountCards.lEdit := False;
 if fmDiscountCards.ShowModal = mrOk then Result := fmDiscountCards.RParamForDiscountCard
                                     else Result.CardNo := '';
 finally
 fmDiscountCards.quDiscountCards.Close;
 fmDiscountCards.Free;
 end;
end;
procedure DiscountCards;
begin
 fmDiscountCards:=TfmDiscountCards.Create(Application);
 try
 fmDiscountCards.quDiscountCards.Open;
 fmDiscountCards.lEdit := True;
 fmDiscountCards.ShowModal;
 finally
 fmDiscountCards.quDiscountCards.Close;
 fmDiscountCards.Free;
 end;
end;

procedure TfmDiscountCards.quDiscountCardsBeforePost(DataSet: TDataSet);
begin
 if quDiscountCards.State=dsInsert then
  UpdateDiscountCards.Apply(ukInsert)
 else
  UpdateDiscountCards.Apply(ukModify);
end;

procedure TfmDiscountCards.quDiscountCardsBeforeDelete(DataSet: TDataSet);
begin
 UpdateDiscountCards.Apply(ukDelete);
end;

procedure TfmDiscountCards.RxDBGrid1DblClick(Sender: TObject);
begin
if lEdit then  EditDiscountCard else bbOkClick(Sender);
end;

procedure TfmDiscountCards.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
  VK_INSERT:begin
             Key:=0;
             quDiscountCards.Append;
             EditDiscountCard;
            end;
  VK_RETURN:begin
             Key:=0;
             if lEdit then EditDiscountCard else bbOkClick(Sender);
            end;
  VK_DELETE:begin
             Key:=0;
             if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
              quDiscountCards.Delete;
            end;
 end;
end;

procedure TfmDiscountCards.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 DiscountCardNo:string;
begin
 Screen.Cursor:=crHourGlass;
 DiscountCardNo:=quDiscountCardsDiscountCardNo.AsString;
 quDiscountCards.Close;
 case ACol of
  0:quDiscountCards.MacroByName('_order').AsString:='DiscountCardNo';
  1:quDiscountCards.MacroByName('_order').AsString:='DiscountCardName,DiscountCardNo';
 end;
 quDiscountCards.Open;
 quDiscountCards.Locate('DiscountCardNo',DiscountCardNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmDiscountCards.quDiscountCardsNewRecord(DataSet: TDataSet);
begin
 quDiscountCardsDateCard.AsDateTime:=Date();
 quDiscountCardsLocked.AsBoolean:=False; 
end;

procedure TfmDiscountCards.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (not Highlight) and
    (quDiscountCardsLocked.AsBoolean) then
  AFont.Color:=clRed;   
end;

procedure TfmDiscountCards.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmDiscountCards.bbOkClick(Sender: TObject);
begin
  RParamForDiscountCard.CardNo := quDiscountCardsDiscountCardNo.AsString;
  RParamForDiscountCard.Name := quDiscountCardsDiscountCardName.AsString;
  RParamForDiscountCard.BarCodeNo := '2372410'+quDiscountCardsDiscountCardNo.AsString+
  CheckSumEAN13('2372410'+quDiscountCardsDiscountCardNo.AsString+'0');
  fmDiscountCards.ModalResult := mrOk;
end;

end.
