unit DolgNamService0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, ComCtrls, RxQuery,
  StdCtrls, Buttons;

type
  TfmDolgNamService = class(TForm)
    PageControl1: TPageControl;
    tsDolg: TTabSheet;
    Panel1: TPanel;
    tsNakl: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    quWork: TQuery;
    dsNaklR: TDataSource;
    quNaklR: TQuery;
    quNaklRNaklNo: TIntegerField;
    quNaklRNom: TIntegerField;
    quNaklRBuh: TSmallintField;
    quRashod: TQuery;
    quRashodRasNo: TSmallintField;
    quRashodNameTovar: TStringField;
    dsRashod: TDataSource;
    RxDBGrid2: TRxDBGrid;
    grPlat: TRxDBGrid;
    BitBtn1: TBitBtn;
    spDolgNamService: TStoredProc;
    spDolgNamServicePostNo: TSmallintField;
    spDolgNamServiceDolg1: TBCDField;
    spDolgNamServiceDolg2: TBCDField;
    spDolgNamServiceDolg3: TBCDField;
    spDolgNamServiceDolg4: TBCDField;
    spDolgNamServiceName: TStringField;
    dsDolgNamService: TDataSource;
    quNaklRSummaDolg: TBCDField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRSumma: TBCDField;
    quNaklRBuhName: TStringField;
    quNaklRServiceName: TStringField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quNaklRDateOpl: TDateTimeField;
    procedure PageControl1Change(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
   SearchString:string; 
  public
    { Public declarations }
  end;

var
  fmDolgNamService: TfmDolgNamService;
  procedure DolgNamService;
implementation

uses data;

{$R *.DFM}
procedure DolgNamService;
begin
 Screen.Cursor:=crHourGlass;
 fmDolgNamService:=TfmDolgNamService.Create(Application);
 try
 with fmDolgNamService do
 begin
  quWork.SQL.Clear;
  quWork.SQL.Add('select ServiceName from Service where ServiceNo=:ServiceNo');
  quWork.ParamByName('ServiceNo').AsInteger:=1;
  quWork.Open;
  RxDBGrid1.Columns[1].Title.Caption:=quWork.FieldByName('ServiceName').AsString;
  quWork.Close;
  quWork.ParamByName('ServiceNo').AsInteger:=2;
  quWork.Open;
  RxDBGrid1.Columns[2].Title.Caption:=quWork.FieldByName('ServiceName').AsString;
  quWork.Close;
  quWork.ParamByName('ServiceNo').AsInteger:=3;
  quWork.Open;
  RxDBGrid1.Columns[3].Title.Caption:=quWork.FieldByName('ServiceName').AsString;
  quWork.Close;
  quWork.ParamByName('ServiceNo').AsInteger:=4;
  quWork.Open;
  RxDBGrid1.Columns[4].Title.Caption:=quWork.FieldByName('ServiceName').AsString;
  quWork.Close;
  
  spDolgNamService.Open;
 end;
 fmDolgNamService.PageControl1.ActivePage:=fmDolgNamService.tsDolg;
 Screen.Cursor:=crDefault;
 fmDolgNamService.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmDolgNamService.spDolgNamService.Close;
 fmDolgNamService.Free;
 end;
end;

procedure TfmDolgNamService.PageControl1Change(Sender: TObject);
begin
 if PageControl1.ActivePage=tsNakl then
  begin
  Screen.Cursor:=crHourGlass;
  quNaklR.ParamByName('PostNo').AsInteger:=spDolgNamServicePostNo.AsInteger;
  quNaklR.Open;
  quRashod.Open;
  Screen.Cursor:=crDefault;
  end
 else
  begin
  quNaklR.Close;
  quRashod.Close;
  end
end;

procedure TfmDolgNamService.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
  VK_RETURN:begin
             PageControl1.SelectNextPage(True);
            end;
 end;
end;

procedure TfmDolgNamService.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key in ['A'..'Z','a'..'z','à'..'ÿ','À'..'ß','0'..'9'] then
  begin
   SearchString:=SearchString+Key;
   if not spDolgNamService.Locate('Name',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     SysUtils.Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';
end;

procedure TfmDolgNamService.RxDBGrid2KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             PageControl1.SelectNextPage(True);
            end;
 end;
end;

end.
