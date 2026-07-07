unit EditPointToPoint0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, ToolEdit, CurrEdit, RXDBCtrl, ActnList, Menus,
  ComCtrls, ToolWin, Grids, DBGridEh, DB, DBTables, RxQuery;

type
  TfmEditPointToPoint = class(TForm)
    quFirm: TRxQuery;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    PopupMenu1: TPopupMenu;
    ToolButton3: TToolButton;
    acExitWithOutSave: TAction;
    acExitWithSave: TAction;
    RxDBCalcEdit1: TRxDBCalcEdit;
    Label1: TLabel;
    quPointToPoint: TQuery;
    dsPointToPoint: TDataSource;
    upPointToPoint: TUpdateSQL;
    quPointToPointFromPointNo: TSmallintField;
    quPointToPointToPointNo: TSmallintField;
    quPointToPointPercentPrice: TBCDField;
    quPointToPointPostNo: TIntegerField;
    quPointToPointAddressNo: TSmallintField;
    quFirmName: TStringField;
    quFirmNameLong: TStringField;
    quFirmAddress: TStringField;
    quFirmOKPO: TStringField;
    quFirmPostNo: TSmallintField;
    quFirmAddressNo: TSmallintField;
    dsFirm: TDataSource;
    ToolButton4: TToolButton;
    N1: TMenuItem;
    N2: TMenuItem;
    procedure quPointToPointNewRecord(DataSet: TDataSet);
    procedure quPointToPointBeforePost(DataSet: TDataSet);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure acExitWithOutSaveExecute(Sender: TObject);
    procedure acExitWithSaveExecute(Sender: TObject);
  private
    { Private declarations }
    procedure OpenListPost;
  public
   FromPointNo, ToPointNo : integer;
   SearchString:string;
    { Public declarations }

  end;

var
  fmEditPointToPoint: TfmEditPointToPoint;

function EditPointToPoint(_FromPointNo, _ToPointNo : integer) : Boolean ;
implementation

uses Data0, IUtils;

{$R *.dfm}
function EditPointToPoint(_FromPointNo, _ToPointNo : integer) : Boolean;
begin
 fmEditPointToPoint := TfmEditPointToPoint.Create(Application);
 try
   with fmEditPointToPoint do
    begin
      FromPointNo := _FromPointNo;
      ToPointNo   := _ToPointNo;
      Caption := Caption + ' из '+GetPointName(FromPointNo)+' в '+GetPointName(ToPointNo);
      OpenListPost;
      if ShowModal  = mrOk then
        begin
          if quPointToPoint.State IN [dsInsert, dsEdit] then quPointToPoint.Post;
          Result := True;
        end
       else
        begin
          if quPointToPoint.State IN [dsInsert, dsEdit] then quPointToPoint.Cancel;
          Result := False;
        end;
    end;
 finally
   fmEditPointToPoint.quPointToPoint.Close;
   fmEditPointToPoint.quFirm.Close;
   fmEditPointToPoint.Free;
 end;

end;
procedure TfmEditPointToPoint.quPointToPointNewRecord(DataSet: TDataSet);
begin
  quPointToPointFromPointNo.AsInteger := FromPointNo;
  quPointToPointToPointNo.AsInteger := ToPointNo;
  quPointToPointPercentPrice.AsCurrency := 2.00;
end;

procedure TfmEditPointToPoint.quPointToPointBeforePost(DataSet: TDataSet);
begin
   if quPointToPoint.State = dsInsert then
     begin
       upPointToPoint.Apply(ukInsert);
     end
     else
     begin
      upPointToPoint.Apply(ukModify);
     end;
end;

procedure TfmEditPointToPoint.OpenListPost;
begin
  quFirm.Close;
  quFirm.MacroByName('Base').AsString := GetPointBase(FromPointNo);
  quFirm.MacroByName('_OrderBy').AsString := 'Post.Name, AddressPost.Address';
  quFirm.Open;
  quPointToPoint.Close;
  quPointToPoint.ParamByName('FromPointNo').AsInteger := FromPointNo;
  quPointToPoint.ParamByName('ToPointNo').AsInteger := ToPointNo;
  quPointToPoint.Open;
  if quPointToPoint.RecordCount > 0
       then
        begin
          quFirm.Locate('PostNo;AddressNo',VarArrayOf([quPointToPointPostNo.AsInteger,quPointToPointAddressNo.AsInteger]),[]);
          quPointToPoint.Edit;
        end
         else quPointToPoint.Append;
end;

procedure TfmEditPointToPoint.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SetSortingInDBGridEh(quFirm, DBGridEh1, ACol, 'PostNo;AddressNo', VarArrayOf([quFirmPostNo.AsInteger,quFirmAddressNo.AsInteger]));
end;

procedure TfmEditPointToPoint.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1,Key,SearchString);
end;

procedure TfmEditPointToPoint.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmEditPointToPoint.DBGridEh1DblClick(Sender: TObject);
begin
  acExitWithSave.Execute;
end;

procedure TfmEditPointToPoint.acExitWithOutSaveExecute(Sender: TObject);
begin
   ModalResult := mrCancel;
end;

procedure TfmEditPointToPoint.acExitWithSaveExecute(Sender: TObject);
begin
   quPointToPointPostNo.AsInteger    := quFirmPostNo.AsInteger;
   quPointToPointAddressNo.AsInteger := quFirmAddressNo.AsInteger;
   ModalResult := mrOk;
end;

end.
