unit OtchetsPodo0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons,data, SelNakl0;

type
  TfmOtchetsPodo = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quOtchets: TRxQuery;
    Panel1: TPanel;
    dsOtchets: TDataSource;
    quOtchetsPlatNo: TIntegerField;
    quOtchetsNom: TIntegerField;
    quOtchetsPostNo: TSmallintField;
    quOtchetsSummaClose: TBCDField;
    quOtchetsDateClose: TDateTimeField;
    quOtchetsSpravka: TStringField;
    quOtchetsName: TStringField;
    BitBtn1: TBitBtn;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOtchetsPodo: TfmOtchetsPodo;
  procedure OtchetsPodo(RetSelNakl:TRetSelNakl);
implementation


{$R *.DFM}
procedure OtchetsPodo(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 fmOtchetsPodo:=TfmOtchetsPodo.Create(Application);
 try
 with fmOtchetsPodo do
  begin
   TmpSql:='';
   if RetSelNakl.PostNo>0 then
    TmpSql:='(Otchets.PostNo='+IntToStr(RetSelNakl.PostNo)+')';

   if (RetSelNakl.DateBegin>0) then
    begin
     if Length(TmpSql)>0 then
      TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' (DateClose>=:DateBegin) and (DateClose<=:DateEnd) ';
    end;

   if TmpSql<>'' then
    begin
     quOtchets.MacroByName('_where').AsString:=TmpSql;
     quOtchets.Prepare;
     if (RetSelNakl.DateBegin>0) then
      begin
       quOtchets.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
       quOtchets.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
      end;
    end;
   quOtchets.Open;
  end;
 fmOtchetsPodo.ShowModal;
 finally
 fmOtchetsPodo.quOtchets.Close;
 fmOtchetsPodo.Free;
 end;
end;

procedure TfmOtchetsPodo.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 PlatNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 PlatNo:=quOtchetsPlatNo.AsInteger;
 quOtchets.Close;
 case ACol of
  0:quOtchets.MacroByName('_order').AsString:='DateClose,Post.Name';
  1:quOtchets.MacroByName('_order').AsString:='Nom,Post.Name';
  2:quOtchets.MacroByName('_order').AsString:='Post.Name,Otchets.DateClose';
  3:quOtchets.MacroByName('_order').AsString:='SummaClose,Otchets.DateClose';
 end;
 quOtchets.Open;
 quOtchets.Locate('PlatNo',PlatNo,[]);
 Screen.Cursor:=crDefault;
end;

end.
