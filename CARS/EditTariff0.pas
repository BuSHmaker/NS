unit EditTariff0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,Db, Mask, ToolEdit, CurrEdit, RXDBCtrl, RxDBComb, Buttons, DBCtrls;

type
  TfmEditTariff = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxDBCalcEdit1: TRxDBCalcEdit;
    RxDBCalcEdit2: TRxDBCalcEdit;
    RxDBCalcEdit3: TRxDBCalcEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    RxDBCalcEdit4: TRxDBCalcEdit;
    Label6: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditTariff: TfmEditTariff;
procedure EditTariff;

implementation

uses Data0;

procedure EditTariff;
begin
 fmEditTariff := TfmEditTariff.Create(Application);
 try
 with fmEditTariff, dmDataModule do
    begin
      if fmEditTariff.ShowModal = mrOk then
        begin
         if quTariffs.State in [dsInsert, dsEdit] then quTariffs.Post;
        end else if quTariffs.State in [dsInsert, dsEdit] then quTariffs.Cancel;
    end;
  finally
   fmEditTariff.Free;
  end;

end;
{$R *.DFM}


end.
