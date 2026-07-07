unit PercentChancePrice0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ActnList, ComCtrls, ToolWin, cxGraphics, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCheckComboBox, DB, DBTables, Grids, DBGridEh, IUtils;

type
  TfmPercentChancePrice = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    acExit: TAction;
    acRefresh: TAction;
    acPrint: TAction;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    chCBPoints: TcxCheckComboBox;
    DBGridEh1: TDBGridEh;
    spPointToPointPercent: TStoredProc;
    dsPointToPointPercent: TDataSource;
    N1: TMenuItem;
    acPrint1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    acChoice: TAction;
    ToolButton5: TToolButton;
    procedure acExitExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure spPointToPointPercentAfterOpen(DataSet: TDataSet);
    procedure acChoiceExecute(Sender: TObject);
    procedure DBGridEh1DblClick(Sender: TObject);
  private
    { Private declarations }
     qcPoints : TDBCheckComboBox;

  public
    { Public declarations }
  end;

var
  fmPercentChancePrice: TfmPercentChancePrice;

procedure PercentChancePrice;

implementation

uses Data0, EditPointToPoint0;

{$R *.dfm}
procedure PercentChancePrice;
begin
  fmPercentChancePrice := TfmPercentChancePrice.Create(Application);
  try
    with fmPercentChancePrice do
      begin
        acRefresh.Execute;
        ShowModal;
      end;
  finally
    fmPercentChancePrice.Free;
  end;

end;
procedure TfmPercentChancePrice.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmPercentChancePrice.FormCreate(Sender: TObject);
begin
  qcPoints   := TDBCheckComboBox.Create(chCBPoints,TDataSet(dmDataModule.quPoints),'PointNo','PointName',1, True);
end;

procedure TfmPercentChancePrice.acRefreshExecute(Sender: TObject);
begin
 spPointToPointPercent.Close;
 spPointToPointPercent.ParamByName('@Points').AsString:=qcPoints.GetMarkResult;
 spPointToPointPercent.Open;
end;

procedure TfmPercentChancePrice.spPointToPointPercentAfterOpen(
  DataSet: TDataSet);
var
 i:integer;
 Col:TColumnEh;
 TypeLetter : Char;
 AddTitle : string;
begin
 DBGridEh1.FrozenCols:=0;
 DBGridEh1.Columns.Clear;
 for i := 0 to spPointToPointPercent.FieldCount-1 do
  begin
  if (spPointToPointPercent.Fields[i].FieldName ='PointNo') then Continue;
  Col:=DBGridEh1.Columns.Add;
  Col.Field := spPointToPointPercent.Fields[i];
   if Col.Field.FieldName = 'PointName' then
    begin
     Col.Width         := 100;
     Col.Title.Caption := 'Отправитель\ Получатель';
     Col.ReadOnly := True;
    end
    else
    begin
     Col.Title.Caption := GetPointName(StrToInt(Copy(Col.Field.FieldName,2,Length(Col.Field.FieldName))));
     AddTitle := Copy(Col.Field.FieldName,1,1);
     TypeLetter := AddTitle[1];
     Case TypeLetter of
      'P': begin
             AddTitle := 'Коєффициет';
             Col.Width         := 80;
           end;
      'N': begin
             AddTitle := 'Фирма';
             Col.Width         := 100;
           end;
      'A': begin
             AddTitle := 'Адрес';
             Col.Width         := 120;
           end;
     end;
     Col.Title.Caption := Col.Title.Caption + '|'+AddTitle;
     if TypeLetter = 'P' then TFloatField(Col.Field).DisplayFormat:='0.00';
    end;
  end;
  try
    DBGridEh1.FrozenCols:=1;
  except
  end;
end;

procedure TfmPercentChancePrice.acChoiceExecute(Sender: TObject);
var ToPointNo, FromPointNo, Col : integer;
begin
  Col := DBGridEh1.Col;
  ToPointNo := StrToIntDef(Copy(DBGridEh1.SelectedField.FieldName,2,Length(DBGridEh1.SelectedField.FieldName)),-999);
  FromPointNo := spPointToPointPercent.FieldByName('PointNo').AsInteger;
  if ToPointNo <> -999 then
  if EditPointToPoint(FromPointNo,ToPointNo) then
    begin
     spPointToPointPercent.Close;
     spPointToPointPercent.Open;
     spPointToPointPercent.Locate('PointNo', FromPointNo,[]);
     DBGridEh1.Col:= Col;
    end;

end;

procedure TfmPercentChancePrice.DBGridEh1DblClick(Sender: TObject);
begin
 acChoice.Execute;
end;

end.
