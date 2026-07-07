unit InfoPrognozEx0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, Db;

type
  TfmInfoPrognozEx = class(TForm)
    RxDBGrid1: TRxDBGrid;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmInfoPrognozEx: TfmInfoPrognozEx;
  procedure InfoPrognozEx;
implementation

uses PrognozOplatEx0;

{$R *.DFM}
procedure InfoPrognozEx;
begin
 fmInfoPrognozEx:=TfmInfoPrognozEx.Create(Application);
 try
 fmInfoPrognozEx.Caption:=fmPrognozOplatEx.mdDolgNamePost.AsString;
 //fmPrognozOplatEx.mdPrognozOplatEx.Filter:='OKPO='''+fmPrognozOplatEx.mdDolgOKPO.AsString+'''';
 //fmPrognozOplatEx.mdPrognozOplatEx.Filter:='OKPO=''0000000000''';
 fmPrognozOplatEx.mdPrognozOplatEx.Filtered:=True;
 fmPrognozOplatEx.mdPrognozOplatEx.First;
 fmInfoPrognozEx.RxDBGrid1.Col:=4;
 fmInfoPrognozEx.ShowModal;
 finally
 fmPrognozOplatEx.mdPrognozOplatEx.Filtered:=False;
 fmInfoPrognozEx.Free;
 end;
end;
procedure TfmInfoPrognozEx.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_ESCAPE:begin
             fmInfoPrognozEx.Close;
            end;
  VK_RETURN:begin
             if fmPrognozOplatEx.mdPrognozOplatEx.State=dsEdit then
              fmPrognozOplatEx.mdPrognozOplatEx.Post;
             if ssCtrl in Shift then
              fmInfoPrognozEx.Close;
            end;
 end;
end;

procedure TfmInfoPrognozEx.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
 Summa:currency;
begin
 with fmPrognozOplatEx do
  begin
   if mdPrognozOplatEx.State=dsEdit then
    mdPrognozOplatEx.Post;
   mdPrognozOplatEx.First;
   Summa:=0;
   while not mdPrognozOplatEx.Eof do
    begin
     Summa:=Summa+mdPrognozOplatExSummaOplat.AsCurrency;
     mdPrognozOplatEx.Next;
    end;
   if Summa<>0 then
    begin
     mdDolg.Edit;
     mdDolgSummaOplat.AsCurrency:=Summa;
     mdDolg.Post;
    end
  end;

end;

end.
