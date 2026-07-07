unit Units0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, ExtCtrls, db;

type
  TfmUnits = class(TForm)
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  type
  TRetUnit=record
   UnitNo:SmallInt;
   UnitName:string;
   Order:SmallInt;
  end;

var
  fmUnits: TfmUnits;
  function Units:TRetUnit;

implementation
uses Data, EditUnit0;
{$R *.dfm}

function Units: TRetUnit;
begin
 Result.UnitNo:=0;
 fmUnits:=TfmUnits.Create(Application);
 try
 dmDataModule.quUnits.Open;
 fmUnits.RxDBGrid1.Col:=3;
 if fmUnits.ShowModal=mrOk then begin
  Result.UnitNo  :=dmDataModule.quUnitsUnitNo.AsInteger;
  Result.UnitName:=dmDataModule.quUnitsUnitName.AsString;
  Result.Order   :=dmDataModule.quUnitsUnitOrder.AsInteger;
 end;
 finally
 dmDataModule.quUnits.Close;
 fmUnits.Free;
 end;
end;

procedure TfmUnits.RxDBGrid1DblClick(Sender: TObject);
begin
 EditUnit;
end;

procedure TfmUnits.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_INSERT:begin
             Key:=0;
             dmDataModule.quUnits.Append;
             EditUnit;
            end;
  VK_RETURN:begin
             EditUnit;
            end;
  VK_DELETE:begin
              if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=IDYES then
               dmDataModule.quUnits.Delete;
            end;
 end;

end;

procedure TfmUnits.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
begin
 Screen.Cursor:=crHourGlass;
 dmDataModule.quUnits.Close;
 case ACol of
  0:dmDataModule.quUnits.MacroByName('_order').AsString:='UnitNo';
  1:dmDataModule.quUnits.MacroByName('_order').AsString:='UnitName';
  2:dmDataModule.quUnits.MacroByName('_order').AsString:='UnitOrder';
 end;
 dmDataModule.quUnits.Open;
 Screen.Cursor:=crDefault;

end;



end.
