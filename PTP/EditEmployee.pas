unit EditEmployee;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup;

type
  TfmEditEmployee = class(TForm)
    DBEdit1: TDBEdit;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxDBLookupCombo1: TRxDBLookupCombo;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    DBEdit3: TDBEdit;
    Label5: TLabel;
    DBEdit4: TDBEdit;
    Label6: TLabel;
    RxDBLookupCombo2: TRxDBLookupCombo;
    DBCheckBox1: TDBCheckBox;
    DBText1: TDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditEmployee: TfmEditEmployee;
   procedure EnterEditEmployee;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditEmployee;
begin
 fmEditEmployee:= TfmEditEmployee.Create(Application);
 try
  DataProject.quGroupEmployee.Open;
  DataProject.quJobTitle.Open;
  PostWithMessage(DataProject.quEmployee,fmEditEmployee.ShowModal=mrOk);
 finally
  DataProject.quGroupEmployee.Close;
  DataProject.quJobTitle.Close;
  fmEditEmployee.Free;
 end;
end;
end.
