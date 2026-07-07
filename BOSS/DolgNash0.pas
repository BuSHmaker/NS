unit DolgNash0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ExtCtrls, Grids, DBGrids, RXDBCtrl, DBTables, StdCtrls, Buttons,
  ComCtrls;

type
  TfmDolgNash = class(TForm)
    quDolg: TQuery;
    quDolgSummaDolg: TBCDField;
    quDolgNamePost: TStringField;
    Panel1: TPanel;
    dsDolg: TDataSource;
    quDolgDateNeedOplat: TDateTimeField;
    bbExit: TBitBtn;
    PageControl1: TPageControl;
    tsDolg: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    tsNakl: TTabSheet;
    RxDBGrid2: TRxDBGrid;
    quNaklP: TQuery;
    dsNaklP: TDataSource;
    quNaklPDateNakl: TDateTimeField;
    quNaklPNom: TIntegerField;
    quNaklPSummaIn: TBCDField;
    quNaklPSummaDolg: TBCDField;
    quNaklPPointName: TStringField;
    quDolgPostNo: TSmallintField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure PageControl1Change(Sender: TObject);
    procedure RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
   SearchString:string; 
  public
    { Public declarations }
  end;

var
  fmDolgNash: TfmDolgNash;
  procedure DolgNash;
implementation

uses Data0;

{$R *.DFM}

procedure DolgNash;
begin
 Screen.Cursor:=crHourGlass;
 fmDolgNash:=TfmDolgNash.Create(Application);
 try
 fmDolgNash.quDolg.Open;
 Screen.Cursor:=crDefault;
 fmDolgNash.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmDolgNash.quDolg.Close;
 fmDolgNash.Free;
 end;
end;

procedure TfmDolgNash.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
  VK_RETURN:PageControl1.SelectNextPage(True);
 end;
end;

procedure TfmDolgNash.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in data0.SearchSet then
  begin
   SearchString:=SearchString+Key;
   if not RxDBGrid1.DataSource.DataSet.Locate('NamePost',SearchString,[loCaseInsensitive,loPartialKey]) then
    SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end;
end;

procedure TfmDolgNash.PageControl1Change(Sender: TObject);
begin
 if PageControl1.ActivePage=tsNakl then
  begin
   quNaklP.Close;
   quNaklP.ParamByName('PostNo').AsInteger:=quDolgPostNo.AsInteger;
   quNaklP.Open;
  end
 else
  quNaklP.Close;
end;

procedure TfmDolgNash.RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_ESCAPE:PageControl1.SelectNextPage(True);
 end;
end;

end.
