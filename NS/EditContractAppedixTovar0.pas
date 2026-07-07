unit EditContractAppedixTovar0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, Db, DBTables, variants;

type
  TfmEditContractAppedixTovar = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deTovarNo: TDBEdit;
    deNameTovar: TDBEdit;
    dePriceOut0: TDBEdit;
    dePriceOut1: TDBEdit;
    dePriceOut2: TDBEdit;
    dePriceOut3: TDBEdit;
    dePriceOut4: TDBEdit;
    dePriceOut5: TDBEdit;
    dePriceOut6: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dePriceIn: TDBEdit;
    Label9: TLabel;
    Label10: TLabel;
    dePriceOut7: TDBEdit;
    dePriceOut8: TDBEdit;
    Label11: TLabel;
    Label12: TLabel;
    dePercent0: TDBEdit;
    dePercent1: TDBEdit;
    dePercent2: TDBEdit;
    dePercent3: TDBEdit;
    dePercent4: TDBEdit;
    dePercent5: TDBEdit;
    dePercent6: TDBEdit;
    dePercent7: TDBEdit;
    dePercent8: TDBEdit;
    Label13: TLabel;
    Label14: TLabel;
    BitBtn1: TBitBtn;
    spCountPriceContractAppendixTovar: TStoredProc;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditContractAppedixTovar: TfmEditContractAppedixTovar;
  procedure EditContractAppedixTovar;
implementation

uses EditContractAppendix0, data;

{$R *.DFM}

procedure EditContractAppedixTovar;
begin
 fmEditContractAppedixTovar:=TfmEditContractAppedixTovar.Create(Application);
 try
 with fmEditContractAppedixTovar do
  begin
   dmDataModule.quColnPrice.Open;
   if dmDataModule.quColnPrice.Locate('ColnPriceNo',0,[]) then
    Label4.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;

   if dmDataModule.quColnPrice.Locate('ColnPriceNo',1,[]) then
    Label5.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;

   if dmDataModule.quColnPrice.Locate('ColnPriceNo',2,[]) then
    Label6.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;

   if dmDataModule.quColnPrice.Locate('ColnPriceNo',3,[]) then
    Label7.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;

   if dmDataModule.quColnPrice.Locate('ColnPriceNo',4,[]) then
    Label8.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;

   if dmDataModule.quColnPrice.Locate('ColnPriceNo',5,[]) then
    Label9.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;

   if dmDataModule.quColnPrice.Locate('ColnPriceNo',6,[]) then
    Label10.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;

   if dmDataModule.quColnPrice.Locate('ColnPriceNo',7,[]) then
    Label11.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;

   if dmDataModule.quColnPrice.Locate('ColnPriceNo',8,[]) then
    Label12.Caption:=dmDataModule.quColnPriceColnPriceName.AsString;

   if fmEditContractAppedixTovar.ShowModal=mrOk then
    begin
     if fmEditContractAppendix.quContractAppendixTovar.State in [dsInsert,dsEdit] then
      fmEditContractAppendix.quContractAppendixTovar.Post;
    end
   else
    begin
     if fmEditContractAppendix.quContractAppendixTovar.State in [dsInsert,dsEdit] then
      fmEditContractAppendix.quContractAppendixTovar.Cancel;
    end;
  end;
 finally
 fmEditContractAppedixTovar.Free;
 end;
end;
procedure TfmEditContractAppedixTovar.BitBtn1Click(Sender: TObject);
var ContractNo, AppendixNo, TovarNo : integer;
begin
 with fmEditContractAppendix do
  begin
      if quContractAppendixTovar.State in [dsInsert,dsEdit] then
      quContractAppendixTovar.Post;
      spCountPriceContractAppendixTovar.ParamByName('@TovarNo').AsInteger :=quContractAppendixTovarTovarNo.AsInteger;
      spCountPriceContractAppendixTovar.Prepare;
      spCountPriceContractAppendixTovar.ExecProc;
      ContractNo := quContractAppendixTovarContractNo.AsInteger;
      AppendixNo := quContractAppendixTovarAppendixNo.AsInteger;
      TovarNo :=  quContractAppendixTovarTovarNo.AsInteger;
      quContractAppendixTovar.Close;
      quContractAppendixTovar.Open;
      quContractAppendixTovar.Locate('ContractNo;AppendixNo;TovarNo', VarArrayOf([ContractNo,AppendixNo,TovarNo]),[]);
  end;
end;

end.
