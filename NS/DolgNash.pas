unit DolgNash;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, DBCtrls, Db, DBTables, StdCtrls,
  Buttons;

type
  TfmDolgNash = class(TForm)
    grDolg: TRxDBGrid;
    grNaklR: TRxDBGrid;
    grPlat: TRxDBGrid;
    dsDolg: TDataSource;
    quDolg: TQuery;
    dsNaklP: TDataSource;
    quNaklP: TQuery;
    quDolgPostNo: TSmallintField;
    quNaklPNaklNo: TIntegerField;
    dsPrihod: TDataSource;
    GroupBox1: TGroupBox;
    BitBtn1: TBitBtn;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    quPrihod: TQuery;
    quPrihodPrihNo: TSmallintField;
    quNaklPNom: TIntegerField;
    bbPrint: TBitBtn;
    quDolgDolg: TBCDField;
    quDolgName: TStringField;
    quNaklPSummaDolg: TBCDField;
    quNaklPSumma: TBCDField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPBuhName: TStringField;
    quPrihodKol: TBCDField;
    quPrihodPrice: TBCDField;
    quPrihodNameTovar: TStringField;
    procedure FormShow(Sender: TObject);
    procedure grDolgKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grDolgKeyPress(Sender: TObject; var Key: Char);
    procedure bbPrintClick(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmDolgNash: TfmDolgNash;
  procedure ShowDolgNash;

implementation

uses data, qrDolgNash0;

{$R *.DFM}
procedure ShowDolgNash;
begin
 Screen.Cursor:=crHourGlass;
 fmDolgNash:=TfmDolgNash.Create(Application);
 try
 fmDolgNash.quDolg.Open;
 fmDolgNash.quNaklP.Open;
 fmDolgNash.quPrihod.Open;
 Screen.Cursor:=crDefault;
 fmDolgNash.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmDolgNash.quPrihod.Close;
 fmDolgNash.quNaklP.Close;
 fmDolgNash.quDolg.Close;
 fmDolgNash.Free;
 end;
end;
procedure TfmDolgNash.FormShow(Sender: TObject);
begin
 fmDolgNash.SearchString:='';
 fmDolgNash.ActiveControl:=grDolg;
end;

procedure TfmDolgNash.grDolgKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:fmDolgNash.SearchString:='';
 end;
end;

procedure TfmDolgNash.grDolgKeyPress(Sender: TObject; var Key: Char);
begin
 if Key in ['A'..'Z','a'..'z','à'..'ÿ','À'..'ß','0'..'9'] then
  begin
   fmDolgNash.SearchString:=SearchString+Key;
   if not quDolg.Locate('Name',fmDolgNash.SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     SysUtils.Beep;
     fmDolgNash.SearchString:=Copy(fmDolgNash.SearchString,1,length(Trim(fmDolgNash.SearchString))-1);
    end
  end
 else
  fmDolgNash.SearchString:='';
end;

procedure TfmDolgNash.bbPrintClick(Sender: TObject);
begin
 qrDolgNash:=TqrDolgNash.Create(Application);
 try
 qrDolgNash.Preview;
 finally
 qrDolgNash.Free;
 end;
end;

end.
