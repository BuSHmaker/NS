unit SelectOtdel0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, Grids, DBGrids, RXDBCtrl, DBTables,
  RxQuery;

type
  TfmOtdels = class(TForm)
    quSklads: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    dsSkalds: TDataSource;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    UpdateSklads: TUpdateSQL;
    quMaxSkladNo: TQuery;
    quSkladsSkladNo: TSmallintField;
    quSkladsSkladName: TStringField;
    quMaxSkladNoSkladNo: TSmallintField;
    procedure quSkladsBeforePost(DataSet: TDataSet);
    procedure quSkladsBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOtdels: TfmOtdels;
  function SelectOtdel(Select:boolean):integer;
implementation

uses EditOtdels0;

{$R *.DFM}
function SelectOtdel(Select:boolean):integer;
begin
 Result:=0;
 fmOtdels:=TfmOtdels.Create(Application);
 try
 with fmOtdels do
  begin
   bbOk.Default:=Select;
   RxDBGrid1.Col:=2;
   quSklads.Open;
  end;
 if fmOtdels.ShowModal=mrOk then
  begin
   if fmOtdels.quSklads.State in [dsInsert,dsEdit] then
    fmOtdels.quSklads.Post;
   Result:= fmOtdels.quSkladsSkladNo.AsInteger;
  end
 else
  begin
   if fmOtdels.quSklads.State in [dsInsert,dsEdit] then
    fmOtdels.quSklads.Cancel;
  end;
 finally
 fmOtdels.quSklads.Close;
 fmOtdels.Free;
 end;
end;

procedure TfmOtdels.quSkladsBeforePost(DataSet: TDataSet);
begin
 if quSklads.State=dsInsert then
  begin
   quMaxSkladNo.Open;
   quSkladsSkladNo.AsInteger:=quMaxSkladNoSkladNo.AsInteger+1;
   UpdateSklads.Apply(ukInsert);
   quMaxSkladNo.Close;
  end
 else
  UpdateSklads.Apply(ukModify);
end;

procedure TfmOtdels.quSkladsBeforeDelete(DataSet: TDataSet);
begin
 UpdateSklads.Apply(ukDelete);
end;

procedure TfmOtdels.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             if not (quSklads.State in [dsInsert,dsEdit]) then
              if (Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES) then
               quSklads.Delete;
            end;
  VK_RETURN:bbOk.Click;
 end;
end;

procedure TfmOtdels.RxDBGrid1DblClick(Sender: TObject);
begin
 EditOtdel;
end;

end.
