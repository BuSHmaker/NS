unit InfoSotrudOnPost0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, Grids, DBGrids, RXDBCtrl;

type
  TfmInfoSotrudOnPost = class(TForm)
    RxDBGrid1: TRxDBGrid;
    dsAddressPostToSotrud: TDataSource;
    quAddressPostToSotrud: TQuery;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmInfoSotrudOnPost: TfmInfoSotrudOnPost;
  procedure InfoSotrudOnPost(PostNo:SmallInt);
implementation

{$R *.dfm}
procedure InfoSotrudOnPost(PostNo:SmallInt);
begin
 fmInfoSotrudOnPost:=TfmInfoSotrudOnPost.Create(Application);
 try
 with fmInfoSotrudOnPost do
  begin
   quAddressPostToSotrud.ParamByName('PostNo').AsInteger:=PostNo;
   quAddressPostToSotrud.Open;
   fmInfoSotrudOnPost.ShowModal;
  end;
 finally
 fmInfoSotrudOnPost.quAddressPostToSotrud.Close;
 fmInfoSotrudOnPost.Free;
 end
end;
procedure TfmInfoSotrudOnPost.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_ESCAPE then
  fmInfoSotrudOnPost.Close;
end;

end.
