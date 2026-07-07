unit EditAnalyzCriteria0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, RXDBCtrl, Menus;

type
  TfmEditAnalyzCriteria = class(TForm)
    RxDBGrid1: TRxDBGrid;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    procedure RxDBGrid1EditButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditAnalyzCriteria: TfmEditAnalyzCriteria;

implementation

uses AnalyzSale0, EditAnalyzSaleDetail0;

{$R *.dfm}

procedure TfmEditAnalyzCriteria.RxDBGrid1EditButtonClick(Sender: TObject);
begin
 EditAnalyzSaleDetail;
end;

end.
