unit NaklZakTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, RxQuery, ExtCtrls, Grids, DBGrids, RXDBCtrl, SelNakl0,
  StdCtrls, Buttons, data, frxDBSet, frxClass;

type
  TfmNaklZakTara = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    quNaklZakTara: TRxQuery;
    dsNaklZakTara: TDataSource;
    UpdateNaklZakTara: TUpdateSQL;
    bbCancel: TBitBtn;
    bbPrint: TBitBtn;
    quNaklZakTaraNaklNo: TIntegerField;
    quNaklZakTaraPostNo: TSmallintField;
    quNaklZakTaraName: TStringField;
    quZakTara: TRxQuery;
    quZakTaraNameTara: TStringField;
    frxDBZakTara: TfrxDBDataset;
    dsZakTara: TDataSource;
    quNaklZakTaraNameLong: TStringField;
    quNaklZakTaraNom: TStringField;
    quWork: TQuery;
    quNaklZakTaraDateNakl: TDateTimeField;
    quNaklZakTaraSumma: TBCDField;
    quZakTaraKol: TBCDField;
    quZakTaraPrice: TBCDField;
    quNaklZakTaraOtdelNo: TSmallintField;
    quNaklZakTaraLocked: TBooleanField;
    quNaklZakTaraUserNoLocked: TSmallintField;
    frxDBNaklZakTara: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure quNaklZakTaraAfterPost(DataSet: TDataSet);
    procedure quNaklZakTaraBeforeDelete(DataSet: TDataSet);
    procedure bbPrintClick(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport1BeginPage(pg: Integer; MasterMemo, DetailMemo,
      SubDetailMemo: TStringList);
    procedure quNaklZakTaraLockedChange(Sender: TField);
  private
    { Private declarations }
   SearchString:string;
   Nom,DateNakl,Spravka:string;
   SummaNakl:double;
  public
    { Public declarations }
  end;

var
  fmNaklZakTara: TfmNaklZakTara;
  procedure NaklZakTara(RetSelNakl:TRetSelNakl);
implementation

uses  EditZakTara0, qrNaklZakTara0, SelectItem0, qrZakTara0,
  GetSpravka4, Utils, PasswArhiv;

{$R *.DFM}
procedure NaklZakTara(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 Screen.Cursor:=crHourGlass;
 fmNaklZakTara:=TfmNaklZakTara.Create(Application);
 try
 if RetSelNakl.PostNo>0 then
  TmpSql:='(NaklZakTara.PostNo='+IntToStr(RetSelNakl.PostNo)+')';
 if (RetSelNakl.DateBegin>0) then
  begin
   if Length(TmpSql)>0 then
    TmpSql:=TmpSql+' and ';

   TmpSql:=TmpSql+'(DateNakl>=:DateBegin) and (DateNakl<=:DateEnd) ';
  end;
 //
 if Length(TmpSql)>0 then
  begin
   fmNaklZakTara.quNaklZakTara.MacroByName('_where').AsString:=TmpSQL;
   fmNaklZakTara.quZakTara.MacroByName('_where').AsString:=' and '+TmpSQL;
   fmNaklZakTara.quNaklZakTara.Prepare;
   fmNaklZakTara.quZakTara.Prepare;
   if (RetSelNakl.DateBegin>0) then
    begin
     fmNaklZakTara.quNaklZakTara.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     fmNaklZakTara.quNaklZakTara.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
     fmNaklZakTara.quZakTara.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     fmNaklZakTara.quZakTara.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end
  end;
 fmNaklZakTara.quNaklZakTara.Open;
 fmNaklZakTara.quNaklZakTara.Last;
 Screen.Cursor:=crDefault;
 fmNaklZakTara.ShowModal
 finally
 Screen.Cursor:=crDefault;
 fmNaklZakTara.quNaklZakTara.Close;
 fmNaklZakTara.Free;
 end;
end;
procedure TfmNaklZakTara.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 NaklNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 NaklNo:=quNaklZakTaraNaklNo.AsInteger;
 quNaklZakTara.Close;
 case ACol of
  0:quNaklZakTara.MacroByName('_order').AsString:='NaklNo';
  1:quNaklZakTara.MacroByName('_order').AsString:='Nom,DateNakl,Name';
  2:quNaklZakTara.MacroByName('_order').AsString:='DateNakl,Name';
  3:quNaklZakTara.MacroByName('_order').AsString:='Name,DateNakl';
  4:quNaklZakTara.MacroByName('_order').AsString:='Summa';
 end;
 quNaklZakTara.Open;
 quNaklZakTara.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmNaklZakTara.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=quNaklZakTara.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end;
end;

procedure TfmNaklZakTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             EditZakTara;
             Key:=0;
            end;
  VK_DELETE:begin
             Key:=0;
             if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
              begin
               try
               quNaklZakTara.Delete;
               except
               end;
              end;
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmNaklZakTara.RxDBGrid1DblClick(Sender: TObject);
begin
 EditZakTara;
end;

procedure TfmNaklZakTara.quNaklZakTaraAfterPost(DataSet: TDataSet);
begin
 if quNaklZakTara.State in [dsInsert] then
  UpdateNaklZakTara.Apply(ukInsert)
 else
  UpdateNaklZakTara.Apply(ukModify);
end;

procedure TfmNaklZakTara.quNaklZakTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdateNaklZakTara.Apply(ukDelete);
end;

procedure TfmNaklZakTara.bbPrintClick(Sender: TObject);
var
 i:integer;
begin
 i:=SelectItem('Печать',['Накладные','Товар','Накладная']);
 case i of
  0:begin
     qrNaklZakTara:=TqrNaklZakTara.Create(Application);
     try
     qrNaklZakTara.Preview;
     finally
     qrNaklZakTara.Free;
     end;
    end;
  1:begin
     quZakTara.Open;
     qrZakTara:=TqrZakTara.Create(Application);
     try
     qrZakTara.Preview;
     finally
     qrZakTara.Free;
     quZakTara.Close;
     end
    end;
  2:begin
     Screen.Cursor:=crHourGlass;
     fmGetSpravka4:=TfmGetSpravka4.Create(Application);
     quZakTara.Open;
     try
     fmGetSpravka4.edDateNakl.Text:=DateToStr(Date());
     fmGetSpravka4.edSpravka.Text:='Закупка тары от населения';
     fmGetSpravka4.ShowModal;
     Nom:=fmGetSpravka4.edNom.Text;
     DateNakl:=fmGetSpravka4.edDateNakl.Text;
     Spravka:=fmGetSpravka4.edSpravka.Text;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport1.LoadFromFile(PathFR3+'NaklZakTara1.fr3');
     Screen.Cursor:=crDefault;
     frxReport1.ShowReport;
     finally
     Screen.Cursor:=crDefault;
     fmGetSpravka4.Free;
     quZakTara.Close;
     end;
  end;
 end;
end;

procedure TfmNaklZakTara.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='Nom' then
  ParValue:=Nom;

 if ParName='DateNakl' then
  ParValue:=DateNakl;

 if ParName='Spravka' then
  ParValue:=Spravka;

 if ParName='NameFirm' then
  begin
   ParValue:='';
   quWork.SQL.Clear;
   quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quWork.Open;
   ParValue:=quWork.FieldByName('NameLong').AsString;
   quWork.Close;
  end;

 if ParName='mmm' then
  begin
   SummaNakl:=SummaNakl+quZakTaraKol.AsFloat*quZakTaraPrice.AsFloat;
   ParValue:='';
  end;

 if ParName='SummaSTR' then
  begin
   ParValue:=IntToString(Trunc(SummaNakl))+' грн. '+
    format('%.2d коп.',[Round(Frac(SummaNakl)*100)]);
  end;

end;

procedure TfmNaklZakTara.frxReport1BeginPage(pg: Integer; MasterMemo,
  DetailMemo, SubDetailMemo: TStringList);
begin
 SummaNakl:=0;
end;


procedure TfmNaklZakTara.quNaklZakTaraLockedChange(Sender: TField);
begin
 if (data.CodeAccess<>1) and
    (not quNaklZakTaraLocked.AsBoolean) then
  begin
   quNaklZakTara.RevertRecord;
   exit;
  end;

 quWork.SQL.Clear;
 quWork.SQL.Add('select Password2,ColorLocked from Users where UserNo=:UserNo');
 quWork.ParamByName('UserNo').AsInteger:=data.UserNo;
 quWork.Open;
 if not (
    (quWork.FieldByName('Password2').AsString<>'' ) and
    (GetPasswordArhiv=quWork.FieldByName('Password2').AsString)
    ) then
  begin
   quNaklZakTara.RevertRecord;
   quWork.Close;
   exit;
  end;

 quNaklZakTaraUserNoLocked.AsInteger:=data.UserNo;
 quWork.Close;


end;

end.
