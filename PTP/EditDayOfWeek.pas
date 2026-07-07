unit EditDayOfWeek;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, ToolEdit, CurrEdit,
  RXDBCtrl;

type
  TfmEditDayOfWeek = class(TForm)
    DBEdit1: TDBEdit;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label3: TLabel;
    DBText1: TDBText;
    Label2: TLabel;
    RxDBCalcEdit1: TRxDBCalcEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditDayOfWeek: TfmEditDayOfWeek;
   procedure EnterEditDayOfWeek;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditDayOfWeek;
begin
 fmEditDayOfWeek:= TfmEditDayOfWeek.Create(Application);
 try
   PostWithMessage(DataProject.quDayOfWeek,fmEditDayOfWeek.ShowModal=mrOk);
 finally
   fmEditDayOfWeek.Free;
 end;
end;
end.
