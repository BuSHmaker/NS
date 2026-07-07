unit EditAnalyzSaleDetail0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl;

type
  TfmEditAnalyzSaleDetail = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditAnalyzSaleDetail: TfmEditAnalyzSaleDetail;
  procedure EditAnalyzSaleDetail;
implementation

uses AnalyzSale0;

{$R *.dfm}
procedure EditAnalyzSaleDetail;
begin
 fmEditAnalyzSaleDetail:=TfmEditAnalyzSaleDetail.Create(Application);
 try
 fmAnalyzSale.mdCriteriaDetail.First;
 fmAnalyzSale.mdCriteriaDetail.Filtered:=True;
 fmEditAnalyzSaleDetail.ShowModal;
 finally
 fmAnalyzSale.mdCriteriaDetail.Filtered:=False;
 fmEditAnalyzSaleDetail.Free;
 end;
end;

end.
