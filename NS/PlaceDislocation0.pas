unit PlaceDislocation0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, DBGrids, RXDBCtrl, ExtCtrls, db;

type
  TfmPlaceDisl = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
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
  TRetPlace=record
   PlaceNo:SmallInt;
   PlaceName:string;
  end;

var
  fmPlaceDisl: TfmPlaceDisl;
  function PlaceDislocation:TRetPlace;

implementation
uses data, EditPlaceDisl0;
{$R *.dfm}

function PlaceDislocation: TRetPlace;
begin
 Result.PlaceNo:=0;
 fmPlaceDisl:=TfmPlaceDisl.Create(Application);
 try
 dmDataModule.quPlaceDisl.Open;
 fmPlaceDisl.RxDBGrid1.Col:=2;
 if fmPlaceDisl.ShowModal=mrOk then begin
  Result.PlaceNo:=dmDataModule.quPlaceDislPlaceNo.AsInteger;
  Result.PlaceName:=dmDataModule.quPlaceDislPlaceName.AsString;
 end;
 finally
 dmDataModule.quPlaceDisl.Close;
 fmPlaceDisl.Free;
 end;
end;

procedure TfmPlaceDisl.RxDBGrid1DblClick(Sender: TObject);
begin
 EditPlaceDisl;
end;


procedure TfmPlaceDisl.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_INSERT:begin
             Key:=0;
             dmDataModule.quPlaceDisl.Append;
             EditPlaceDisl;
            end;
  VK_RETURN:begin
             EditPlaceDisl;
            end;
  VK_DELETE:begin
              if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=IDYES then
               dmDataModule.quPlaceDisl.Delete;
            end;
 end;

end;

procedure TfmPlaceDisl.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 Screen.Cursor:=crHourGlass;
 dmDataModule.quPlaceDisl.Close;
 case ACol of
  0:dmDataModule.quPlaceDisl.MacroByName('_order').AsString:='PlaceNo';
  1:dmDataModule.quPlaceDisl.MacroByName('_order').AsString:='PlaceName';
 end;
 dmDataModule.quPlaceDisl.Open;
 Screen.Cursor:=crDefault;

end;

end.
