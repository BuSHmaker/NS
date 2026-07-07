unit Skidki0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ExtCtrls, data, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, SelNakl0,
  StdCtrls, Buttons;

type
  TfmSkidki = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quRashod: TRxQuery;
    Panel1: TPanel;
    dsRashod: TDataSource;
    quRashodNaklNo: TIntegerField;
    quRashodName: TStringField;
    bbExit: TBitBtn;
    bbPrint: TBitBtn;
    quRashodNamePostFirst: TStringField;
    quRashodSummaBase: TBCDField;
    quRashodSumma: TBCDField;
    quRashodPercent_: TBCDField;
    quRashodDateNakl: TDateTimeField;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSkidki: TfmSkidki;
  procedure Skidki(RetSelNakl:TRetSelNakl);
implementation

uses qrNaklRSkidka0, NaklR0;


{$R *.DFM}
procedure Skidki(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 Screen.Cursor:=crHourGlass;
 fmSkidki:=TfmSkidki.Create(Application);
 try
 if RetSelNakl.PostNo>0 then
  TmpSql:='(NaklR.PostNo='+IntToStr(RetSelNakl.PostNo)+')';
 if (RetSelNakl.DateBegin>0) then
  begin
   if Length(TmpSql)>0 then
    TmpSql:=TmpSql+' and ';
   TmpSql:=TmpSql+'(DateNakl>=:DateBegin) and (DateNakl<=:DateEnd)';
  end;

 with fmSkidki do
  begin
   if Length(TmpSql)>0 then
    begin
     quRashod.MacroByName('_where').AsString:=TmpSQL;
     quRashod.Prepare;
     if (RetSelNakl.DateBegin>0) then
      begin
       quRashod.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
       quRashod.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
      end;
    end;
   quRashod.Open;
  end;
 Screen.Cursor:=crDefault;
 fmSkidki.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmSkidki.quRashod.Close;
 fmSkidki.Free;
 end;
end;

procedure TfmSkidki.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 NaklNo:integer; 
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quRashodNaklNo.AsInteger;
 quRashod.Close;
 case ACol of
  0:quRashod.MacroByName('_order').AsString:='NaklNo';
  1:quRashod.MacroByName('_order').AsString:='DateNakl';
  2:quRashod.MacroByName('_order').AsString:='Name,DateNakl';
  3:quRashod.MacroByName('_order').AsString:='SummaBase';
  4:quRashod.MacroByName('_order').AsString:='Summa';
  5:quRashod.MacroByName('_order').AsString:='Percent_';
 end;
 quRashod.Prepare;
 quRashod.Open;
 quRashod.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmSkidki.RxDBGrid1DblClick(Sender: TObject);
begin
 EditNaklREx(quRashodNaklNo.AsInteger);
end;

procedure TfmSkidki.bbPrintClick(Sender: TObject);
begin
 qrNaklRSkidka:=TqrNaklRSkidka.Create(Application);
 try
 qrNaklRSkidka.Preview;
 finally
 qrNaklRSkidka.Free;
 end;
end;

procedure TfmSkidki.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_F12:begin
          if (ssShift in Shift) and (ssShift in Shift) then
           begin
            if RxDBGrid1.Columns[6].Width=0 then
             RxDBGrid1.Columns[6].Width:=185
            else
             RxDBGrid1.Columns[6].Width:=0;
            Key:=0;
           end
         end;
 end;
end;

end.
