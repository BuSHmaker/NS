unit UEditMatrixNavukTP2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, Grids, DBGridEh, DB, DBTables, RxQuery,
  RxMemDS,cxGridDBTableView,cxGridDBBandedTableView;

type
  TfmEditmatrixNavuTP2 = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    DBGridEh1: TDBGridEh;
    qrNavuki_Mark: TRxQuery;
    qrFindMatrix: TRxQuery;
    qrSerchAgent: TRxQuery;
    mdMatrixTP2: TRxMemoryData;
    mdMatrixTP2NavukNo: TIntegerField;
    mdMatrixTP2NameNavuk: TStringField;
    dsMatrix: TDataSource;
    mdMatrixTP2MarkPlan: TFloatField;
    qrOldMatrix: TRxQuery;
    UpdateMarkNavuk: TUpdateSQL;
    qrMatrixTP2: TRxQuery;
    procedure ToolButton2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure DBGridEh1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    Insert: Boolean;
    procedure EditMatrixNavukTP2();
  end;

var
  fmEditmatrixNavuTP2: TfmEditmatrixNavuTP2;

implementation

uses data, UMatrixNavukovTP2, cxGrid, cxGridTableView,
  cxGridBandedTableView, cxGridCustomTableView;

{$R *.dfm}
procedure TfmEditmatrixNavuTP2.EditMatrixNavukTP2();
begin
  fmEditmatrixNavuTP2:=TfmEditmatrixNavuTP2.Create(Application);
  fmEditmatrixNavuTP2.ShowModal;
end;
procedure TfmEditmatrixNavuTP2.ToolButton2Click(Sender: TObject);
begin
 fmEditmatrixNavuTP2.Close;
end;

procedure TfmEditmatrixNavuTP2.FormCreate(Sender: TObject);
var
 Year,Month, Day: Word;
 YearS,MonthS: String;
 DateBegin, DateEnd: TDate;
begin
 //DecimalSeparator:='.';
 qrMatrixTP2.Close;
 qrMatrixTP2.Open;

 qrSerchAgent.Close;
 qrSerchAgent.ParamByName('SName').AsString:=fmMatrixNavukTP2.AgentName;
 qrSerchAgent.Open;

 fmEditmatrixNavuTP2.Caption:='Редактирование ТП:'+fmMatrixNavukTP2.AgentName;

 YearS:=FloatToStr(fmMatrixNavukTP2.RxSpinEdit1.Value);
 MonthS:=IntToStr(fmMatrixNavukTP2.cbMonth.ItemIndex+1);
 DateBegin:=StrToDate('01.'+MonthS+'.'+YearS);
 DecodeDate(DateBegin,Year,Month, Day);
 If  Month+1 <=12  Then
   begin
    DateEnd:=EncodeDate(Year,Month+1, Day);
   end
      else
          begin
             DateEnd:=EncodeDate(Year+1,01, 01);
          end;


 qrFindMatrix.Close;
 qrFindMatrix.ParamByName('DateBegin').AsDate:=DateBegin;
 qrFindMatrix.ParamByName('DateEnd').AsDate:=DateEnd;
 qrFindMatrix.ParamByName('AgentNo').AsInteger:=qrSerchAgent.FieldValues['SotrudNo'];
 qrFindMatrix.Open;

 If qrFindMatrix.IsEmpty Then
  begin
   qrNavuki_Mark.Close;
   qrNavuki_Mark.Open;

   mdMatrixTP2.Close;
   mdMatrixTP2.Open;

   While not qrNavuki_Mark.Eof do
        begin
         mdMatrixTP2.Append;
         mdMatrixTP2NavukNo.AsInteger:=qrNavuki_Mark.FieldValues['NavukNo'];
         mdMatrixTP2NameNavuk.AsString:=qrNavuki_Mark.FieldValues['NameNavuk'];
         mdMatrixTP2MarkPlan.AsFloat:=0.00;
         mdMatrixTP2.Post;
         qrNavuki_Mark.Next;
        end;
   Insert:=True;
  end
     else
         begin
          qrOldMatrix.Close;
          qrOldMatrix.ParamByName('DP').AsDate:=qrFindMatrix.FieldValues['DatePlan'];
          qrOldMatrix.ParamByName('SNo').AsInteger:=qrFindMatrix.FieldValues['SotrudNo'];
          qrOldMatrix.Open;

          mdMatrixTP2.Close;
          mdMatrixTP2.Open;

          While not qrOldMatrix.Eof do
            begin
             mdMatrixTP2.Append;
             mdMatrixTP2NavukNo.AsInteger:=qrOldMatrix.FieldValues['NavukNo'];
             mdMatrixTP2NameNavuk.AsString:=qrOldMatrix.FieldValues['NameNavuk'];
             mdMatrixTP2MarkPlan.AsFloat:=qrOldMatrix.FieldValues['MarkPlan'];;
             mdMatrixTP2.Post;
             qrOldMatrix.Next;
           end;
          Insert:=False; 
         end;
 //mdMatrixTP2.Edit;

end;

procedure TfmEditmatrixNavuTP2.ToolButton1Click(Sender: TObject);
var
 i:Integer;
 Year,Month, Day: string;
 DateIns: TDateTime;
begin
 If Insert = True Then
   begin
    UpdateMarkNavuk.SetParams(ukInsert);
    mdMatrixTP2.First;
    Month:=IntToStr(fmMatrixNavukTP2.cbMonth.ItemIndex+1);
    Year:=FloatToStr(fmMatrixNavukTP2.RxSpinEdit1.Value);
    DateIns:=StrToDate('01.'+Month+'.'+Year);
    While not mdMatrixTP2.Eof do
      begin
       UpdateMarkNavuk.Query[ukInsert].ParamByName('DatePlan').AsDate:=DateIns;
       UpdateMarkNavuk.Query[ukInsert].ParamByName('SotrudNo').AsInteger:=qrSerchAgent.FieldValues['SotrudNo'] ;
       UpdateMarkNavuk.Query[ukInsert].ParamByName('NavukNo').AsInteger:=mdMatrixTP2NavukNo.AsInteger ;
       UpdateMarkNavuk.Query[ukInsert].ParamByName('MarkPlan').AsFMTBCD:=mdMatrixTP2MarkPlan.AsBCD;
       UpdateMarkNavuk.Query[ukInsert].ExecSQL;
       mdMatrixTP2.Next;
      end;
    fmEditmatrixNavuTP2.Close;
    fmMatrixNavukTP2.ToolButton2.Click
   end
      else
          begin
            UpdateMarkNavuk.SetParams(ukModify);
            mdMatrixTP2.First;

            While not mdMatrixTP2.Eof do
             begin
              UpdateMarkNavuk.Query[ukModify].ParamByName('DatePlan').AsDate:=qrFindMatrix.FieldValues['DatePlan'];
              UpdateMarkNavuk.Query[ukModify].ParamByName('SotrudNo').AsInteger:=qrSerchAgent.FieldValues['SotrudNo'] ;
              UpdateMarkNavuk.Query[ukModify].ParamByName('NavukNo').AsInteger:=mdMatrixTP2NavukNo.AsInteger ;
              UpdateMarkNavuk.Query[ukModify].ParamByName('MarkPlan').AsFMTBCD:=mdMatrixTP2MarkPlan.AsBCD;
              UpdateMarkNavuk.Query[ukModify].ExecSQL;
              mdMatrixTP2.Next;
            end;

           fmEditmatrixNavuTP2.Close;
           fmMatrixNavukTP2.ToolButton2.Click;




   end;
end;

procedure TfmEditmatrixNavuTP2.DBGridEh1KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
  var
B: byte;
begin

If (Key <> VK_Tab) and (Key <> VK_Left) and (Key <> VK_UP) and (Key <> VK_Right) and (Key <> VK_Down) and (Key <>VK_Escape) Then
 begin
   for B := 0 to DBGridEh1.ControlCount - 1 do
     if DBGridEh1.Controls[B] is TInPlaceEdit then
       begin
          with DBGridEh1.Controls[B] as TInPlaceEdit do
             begin
                 If Text <> '' Then
                   begin
                      If  (StrToFloat(Text) > 4.00 ) or (StrToFloat(Text) < 0.00) Then
                        begin
                           DBGridEh1.Fields[DBGridEh1.SelectedIndex].AsFloat:=0;
                           DBGridEh1.SelectedField.Index:=DBGridEh1.SelectedIndex;
                         end;
                   end;
               end;
         end;
   end;
end;

end.
