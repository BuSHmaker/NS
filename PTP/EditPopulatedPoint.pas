unit EditPopulatedPoint;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup;

type
  TfmEditPopulatedPoint = class(TForm)
    DBEdit1: TDBEdit;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxDBLookupCombo1: TRxDBLookupCombo;
    Label2: TLabel;
    DBText1: TDBText;
    Label3: TLabel;
    RxDBLookupCombo2: TRxDBLookupCombo;
    Label4: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPopulatedPoint: TfmEditPopulatedPoint;
   procedure EnterEditPopulatedPoint;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditPopulatedPoint;
begin
 fmEditPopulatedPoint:= TfmEditPopulatedPoint.Create(Application);
 try
  DataProject.quTypePopulatedPoint.Close;
  DataProject.quTypePopulatedPoint.Open;
  DataProject.quRegion.Close;
  DataProject.quRegion.Open;
  PostWithMessage(DataProject.quPopulatedPoint,fmEditPopulatedPoint.ShowModal=mrOk);
 finally
 DataProject.quTypePopulatedPoint.Close;
 DataProject.quRegion.Close;
 fmEditPopulatedPoint.Free;
 end;
end;
end.
