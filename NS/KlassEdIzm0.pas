unit KlassEdIzm0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, ExtCtrls,db,
  DBGridEh;

type
  TfmKlassEdIzm = class(TForm)
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    DBGridEh1: TDBGridEh;
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  type
  TRetKlassEdIzm=record
   KlassNo:SmallInt;
   KlassName:string;
   SymbolUkr:string;
   SymbolWord:string;
  end;

var
  fmKlassEdIzm: TfmKlassEdIzm;
  function KlassEdIzm:TRetKlassEdIzm;


implementation
uses Data,EditKlassEdIzm0;
{$R *.dfm}

function KlassEdIzm: TRetKlassEdIzm;
begin
 Result.KlassNo:=-1;
 fmKlassEdIzm:=TfmKlassEdIzm.Create(Application);
 try
 dmDataModule.quKlassEdIzm.Open;
// fmUnits.RxDBGrid1.Col:=4;
 if fmKlassEdIzm.ShowModal=mrOk then begin
  Result.KlassNo  :=dmDataModule.quKlassEdIzmKlassNo.AsInteger;
  Result.KlassName:=dmDataModule.quKlassEdIzmKlassName.AsString;
  Result.SymbolUkr   :=dmDataModule.quKlassEdIzmSymbolUkr.AsString;
  Result.SymbolWord   :=dmDataModule.quKlassEdIzmSymbolWord.AsString;

 end;
 finally
 dmDataModule.quKlassEdIzm.Close;
 fmKlassEdIzm.Free;
 end;
end;

procedure TfmKlassEdIzm.DBGridEh1DblClick(Sender: TObject);
begin
 EditKlassEdIzm;
end;

procedure TfmKlassEdIzm.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_INSERT:begin
             Key:=0;
             dmDataModule.quKlassEdIzm.Append;
             EditKlassEdIzm;
            end;
  VK_RETURN:begin
             EditKlassEdIzm;
            end;
  VK_DELETE:begin
              if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=IDYES then
               dmDataModule.quKlassEdIzm.Delete;
            end;
 end;

end;

procedure TfmKlassEdIzm.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
 Screen.Cursor:=crHourGlass;
 dmDataModule.quKlassEdIzm.Close;
 case ACol of
  0:dmDataModule.quKlassEdIzm.MacroByName('_order').AsString:='KlassNo';
  1:dmDataModule.quKlassEdIzm.MacroByName('_order').AsString:='KlassName';
//  2:dmDataModule.quKlassEdIzm.MacroByName('_order').AsString:='UnitOrder';
 end;
 dmDataModule.quKlassEdIzm.Open;
 Screen.Cursor:=crDefault;

end;

end.
