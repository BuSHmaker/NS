unit GetParamForOtchetKassa0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, ToolEdit, Buttons, ExtCtrls;

type
  TfmGetParamForOtchetKassa = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deDateBegin: TDateEdit;
    deDateEnd: TDateEdit;
    cbFinCentre: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  TParamForOtchetKassa=record
    DateBegin,DateEnd:TDate;
    FinCentreNo:Smallint;
  end;  
var
  fmGetParamForOtchetKassa: TfmGetParamForOtchetKassa;
  function GetParamForOtchetKassa:TParamForOtchetKassa;
implementation

uses data;

{$R *.dfm}
function GetParamForOtchetKassa:TParamForOtchetKassa;
begin
 Result.DateBegin:=0;
 Result.DateEnd:=0;
 fmGetParamForOtchetKassa:=TfmGetParamForOtchetKassa.Create(Application);
 try
 with fmGetParamForOtchetKassa do
  begin
   deDateBegin.Date:=Date();
   deDateEnd.Date:=Date();
   dmDataModule.quFinCentre.Open;
   dmDataModule.quFinCentre.First;
   if dmDataModule.FinCentreNo=0 then
    cbFinCentre.AddItem('All',TObject(0));
   while not dmDataModule.quFinCentre.Eof do
    begin
     if (dmDataModule.quFinCentreFinCentreNo.Asinteger=dmDataModule.FinCentreNo) or
        (dmDataModule.FinCentreNo=0) then
      cbFinCentre.AddItem(dmDataModule.quFinCentreFinCentreName.AsString,TObject(dmDataModule.quFinCentreFinCentreNo.Asinteger));
     dmDataModule.quFinCentre.Next;
    end;
   dmDataModule.quFinCentre.Close;
   cbFinCentre.ItemIndex:=0;
   if fmGetParamForOtchetKassa.ShowModal=mrOk then
    begin
     Result.DateBegin:=deDateBegin.Date;
     Result.DateEnd:=deDateEnd.Date;
     Result.FinCentreNo:=Integer(cbFinCentre.Items.Objects[cbFinCentre.ItemIndex]);
    end;
  end;
 finally
 fmGetParamForOtchetKassa.Free;
 end;
end;
end.
