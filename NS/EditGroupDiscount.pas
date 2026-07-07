unit EditGroupDiscount;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, DBCtrls,DBTables,DB, RxQuery, Grids, DBGrids,
  RXDBCtrl;

type
  TfmDiscountGroupMonth = class(TForm)
    Label2: TLabel;
    deDiscountGroupName: TDBEdit;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    quDiscountGroupSum: TRxQuery;
    quDiscountGroupSumDateBegin: TDateTimeField;
    quDiscountGroupSumDiscountGroupNo: TSmallintField;
    quDiscountGroupSumItemNo: TSmallintField;
    quDiscountGroupSumSumma: TBCDField;
    dsDiscountGroupSum: TDataSource;
    UpdateDiscountGroupSum: TUpdateSQL;
    quDiscountGroupSumDiscountPercent: TBCDField;
    procedure bbCancelClick(Sender: TObject);
    procedure quDiscountGroupSumBeforeDelete(DataSet: TDataSet);
    procedure quDiscountGroupSumBeforePost(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quDiscountGroupSumNewRecord(DataSet: TDataSet);
  private
    lInsert : Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDiscountGroupMonth: TfmDiscountGroupMonth;
  function EditGroupDiscount0:TModalResult;

implementation
uses DiscountCardsGroup;
{$R *.DFM}

function EditGroupDiscount0:TModalResult;
begin
  fmDiscountGroupMonth:= TfmDiscountGroupMonth.Create(Application);
  try
    with fmDiscountGroupMonth do
     begin
      lInsert := False;
      Caption := Caption + ' - ' + DateMonthYearToString(fmDiscountGroup.DateBegin,False);
      fmDiscountGroup.quDiscountGroupEdit.FieldByName('DateBegin').AsDateTime := fmDiscountGroup.DateBegin;
       if fmDiscountGroup.quDiscountGroupEdit.State = dsInsert then
            begin
              lInsert := True;
              fmDiscountGroup.quDiscountGroupEdit.Post;
              fmDiscountGroup.quDiscountGroupEdit.Edit;
            end;
      quDiscountGroupSum.Close;
        quDiscountGroupSum.ParamByName('DateBegin').asDate := fmDiscountGroup.DateBegin;
        quDiscountGroupSum.ParamByName('DiscountGroupNo').asInteger :=fmDiscountGroup.quDiscountGroupEditDiscountGroupNo.AsInteger;
      quDiscountGroupSum.Open;
     end;
    fmDiscountGroup.quDiscountGroupEdit.Edit;
    Result:=fmDiscountGroupMonth.ShowModal;
    if Result=mrOk then
     begin
      if fmDiscountGroup.quDiscountGroupEdit.State in [dsInsert,dsEdit] then
       fmDiscountGroup.quDiscountGroupEdit.Post;

      if fmDiscountGroupMonth.quDiscountGroupSum.State in [dsInsert,dsEdit] then
       fmDiscountGroupMonth.quDiscountGroupSum.Post;
     end
    else
     begin
      if fmDiscountGroup.quDiscountGroupEdit.State in [dsInsert,dsEdit] then
       fmDiscountGroup.quDiscountGroupEdit.Cancel;

      if fmDiscountGroupMonth.quDiscountGroupSum.State in [dsInsert,dsEdit] then
       fmDiscountGroupMonth.quDiscountGroupSum.Cancel;
     end;
  finally
    fmDiscountGroupMonth.Free;
  end;

end;
procedure TfmDiscountGroupMonth.bbCancelClick(Sender: TObject);
begin
  Close;
if lInsert then
 begin
  fmDiscountGroup.quWork.Close;
  fmDiscountGroup.quWork.SQL.Clear;
  fmDiscountGroup.quWork.SQL.Add('delete from DiscountForCardSD where DateBegin = :DateBegin and DiscountGroupNo = :DiscountGroupNo' );
  fmDiscountGroup.quWork.ParamByName('DateBegin').AsDate := fmDiscountGroup.dsDiscountGroup.DataSet.FieldByName('DateBegin').AsDateTime;
  fmDiscountGroup.quWork.ParamByName('DiscountGroupNo').AsInteger := fmDiscountGroup.dsDiscountGroup.DataSet.FieldByName('DiscountGroupNo').AsInteger;
  fmDiscountGroup.quWork.Prepare;
  fmDiscountGroup.quWork.ExecSQL;

  fmDiscountGroup.quWork.Close;
  fmDiscountGroup.quWork.SQL.Clear;
  fmDiscountGroup.quWork.SQL.Add('delete from DiscountForCardM where DateBegin = :DateBegin and DiscountGroupNo = :DiscountGroupNo' );
  fmDiscountGroup.quWork.ParamByName('DateBegin').AsDate := fmDiscountGroup.dsDiscountGroup.DataSet.FieldByName('DateBegin').AsDateTime;
  fmDiscountGroup.quWork.ParamByName('DiscountGroupNo').AsInteger := fmDiscountGroup.dsDiscountGroup.DataSet.FieldByName('DiscountGroupNo').AsInteger;
  fmDiscountGroup.quWork.Prepare;
  fmDiscountGroup.quWork.ExecSQL;
  fmDiscountGroup.quWork.Close;
 end;
end;

procedure TfmDiscountGroupMonth.quDiscountGroupSumBeforeDelete(DataSet: TDataSet);
begin
 UpdateDiscountGroupSum.Apply(ukDelete);
end;

procedure TfmDiscountGroupMonth.quDiscountGroupSumBeforePost(
  DataSet: TDataSet);
begin
 if quDiscountGroupSum.State = dsInsert then
  begin
   fmDiscountGroup.quWork.SQL.Clear;
   fmDiscountGroup.quWork.SQL.Add('select Max(ItemNo) MaxItemNo from DiscountForCardSD where DateBegin = :DateBegin and DiscountGroupNo = :DiscountGroupNo' );
   fmDiscountGroup.quWork.ParamByName('DateBegin').AsDate := fmDiscountGroup.dsDiscountGroup.DataSet.FieldByName('DateBegin').AsDateTime;
   fmDiscountGroup.quWork.ParamByName('DiscountGroupNo').AsInteger := fmDiscountGroup.dsDiscountGroup.DataSet.FieldByName('DiscountGroupNo').AsInteger;
   fmDiscountGroup.quWork.Open;
   quDiscountGroupSumItemNo.AsInteger:=fmDiscountGroup.quWork.FieldByName('MaxItemNo').AsInteger+1;
   quDiscountGroupSumDiscountGroupNo.AsInteger := fmDiscountGroup.dsDiscountGroup.DataSet.FieldByName('DiscountGroupNo').AsInteger;
   quDiscountGroupSumDateBegin.AsDateTime := fmDiscountGroup.dsDiscountGroup.DataSet.FieldByName('DateBegin').AsDateTime;
   fmDiscountGroup.quWork.Close;

   UpdateDiscountGroupSum.Apply(ukInsert);
  end
 else
  UpdateDiscountGroupSum.Apply(ukModify);
end;

procedure TfmDiscountGroupMonth.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DELETE  : quDiscountGroupSum.Delete;
 end;
end;

procedure TfmDiscountGroupMonth.quDiscountGroupSumNewRecord(
  DataSet: TDataSet);
begin
  quDiscountGroupSumDiscountPercent.AsFloat := 0;
  quDiscountGroupSumSumma.AsFloat := 0;
end;

end.
