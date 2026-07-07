unit EditKolForRashod0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolEdit, CurrEdit, StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls;

type
  TfmEditKolForRashod = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Label1: TLabel;
    ceKol: TCurrencyEdit;
    Label2: TLabel;
    teNameTovar: TEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditKolForRashod: TfmEditKolForRashod;

implementation

{$R *.dfm}

end.
