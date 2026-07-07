unit Drivers0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl, ActnList, Menus;

type
  TfmDrivers = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    ActionList1: TActionList;
    acAdd: TAction;
    acDel: TAction;
    acEdit: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure acEditExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

  end;

type
  TRetDriver=record
    DriverNo:integer;
    DriverName:string;
  end;


var
  fmDrivers: TfmDrivers;
  function Drivers(Select:boolean=False):TRetDriver;
implementation

uses Data0, EditDriver0;

{$R *.DFM}
function Drivers(Select:boolean=False):TRetDriver;
begin
 Result.DriverNo:=0;
 fmDrivers:=TfmDrivers.Create(Application);
 try
 dmDataModule.quDrivers.Open;
 fmDrivers.RxDBGrid1.Col:=2;
 fmDrivers.bbOk.Default:=Select;
 if fmDrivers.ShowModal = mrOk  then
  begin
   Result.DriverNo:=dmDataModule.quDriversDriverNo.AsInteger;
   Result.DriverName:=dmDataModule.quDriversDriverName.AsString;
  end;
 finally
 dmDataModule.quDrivers.Close;
 fmDrivers.Free;
 end;
end;

procedure TfmDrivers.acAddExecute(Sender: TObject);
begin
 dmDataModule.quDrivers.Append;
 EditDriver;
end;

procedure TfmDrivers.acDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
  dmDataModule.quDrivers.Delete;
end;

procedure TfmDrivers.acEditExecute(Sender: TObject);
begin
 EditDriver;
end;

procedure TfmDrivers.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             acEdit.Execute;
            end;
 end;
end;

procedure TfmDrivers.RxDBGrid1DblClick(Sender: TObject);
begin
 acEdit.Execute;
end;

end.
