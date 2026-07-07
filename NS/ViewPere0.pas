unit ViewPere0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, Grids, DBGrids, RXDBCtrl, RxQuery,
  ExtCtrls, frxDBSet, frxClass, StrUtils, rxStrUtils;

type
  TfmViewPere = class(TForm)
    Panel1: TPanel;
    quPereuchet: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    Panel2: TPanel;
    quPereuchetTovarNo: TSmallintField;
    quPereuchetNameTovar: TStringField;
    UpdateSQL1: TUpdateSQL;
    dsPereuchet: TDataSource;
    cbDatePere: TComboBox;
    bbExit: TBitBtn;
    quDatePere: TQuery;
    bbPrint: TBitBtn;
    frxDBPereuchet: TfrxDBDataset;
    quPereuchetEdIzm: TStringField;
    quPereuchetVidNo: TSmallintField;
    quPereuchetDatePere: TDateTimeField;
    quPereuchetPriceOut: TBCDField;
    quPereuchetPriceIn: TBCDField;
    quPereuchetKolCalc: TBCDField;
    quPereuchetKolOst: TBCDField;
    quDatePereDatePere: TDateTimeField;
    cbSklad: TComboBox;
    quWork: TQuery;
    quPereuchetSkladNo: TSmallintField;
    quPereuchetVidName: TStringField;
    quPereuchetCompanyName: TStringField;
    quPereuchetCompanyNo: TSmallintField;
    quPereuchetPriceIn1: TBCDField;
    frxReport1: TfrxReport;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure quPereuchetBeforePost(DataSet: TDataSet);
    procedure quPereuchetAfterInsert(DataSet: TDataSet);
    procedure bbPrintClick(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport1BeginDoc(Sender: TfrxReportComponent);
    procedure cbSkladChange(Sender: TObject);
    procedure ReOpenPereuchet;
    procedure cbDatePereChange(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
    SearchString:string;
    SummaCalc,SummaOst:double;
    SummaNed, SummaIzl:double;
    SkladNo:integer;
    Companyes,RepTitle:string;
    procedure quPereuchetFilterAll(DataSet: TDataSet;var Accept: Boolean);
    procedure quPereuchetFilterPlus(DataSet: TDataSet;var Accept: Boolean);
    procedure quPereuchetFilterMinus(DataSet: TDataSet;var Accept: Boolean);
    procedure quPereuchetFilterPlusAndMinus(DataSet: TDataSet;var Accept: Boolean);
    procedure quPereuchetFilterCompany(DataSet: TDataSet;var Accept: Boolean);
  public
    { Public declarations }
  end;

var
  fmViewPere: TfmViewPere;
  procedure ViewPere;

implementation

uses qrPrintPere1, SelectItem0, Utils, data, SelectCompany0;

{$R *.DFM}
procedure ViewPere;
begin
 fmViewPere:=TfmViewPere.Create(Application);
 try
 with fmViewPere do
  begin
   RxDBGrid1.ReadOnly:=Data.CodeAccess<>1;
   cbSklad.Items.Clear;
   quWork.SQL.Clear;
   quWork.SQL.Add('select SkladNo,SkladName '+
                  'from Sklads              '+
                  'order by SkladNo         ');
   quWork.Open;
   while not quWork.Eof do
    begin
     cbSklad.Items.AddObject(quWork.FieldByName('SkladName').AsString,TObject(quWork.FieldByName('SkladNo').AsInteger));
     quWork.Next;
    end;
   quWork.Close;
   if cbSklad.Items.Count>0 then
    begin
     cbSklad.ItemIndex:=0;
    end;
   cbSkladChange(nil);
  end;
 fmViewPere.ShowModal;
 finally
 fmViewPere.Free;
 end;
end;

procedure TfmViewPere.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmViewPere.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if (Key in ['A'..'Z','a'..'z','а'..'я','А'..'Я',' ']) then
  begin
   SearchString:=SearchString+Key;
   if not quPereuchet.Locate('NameTovar',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     Beep;
     SearchString:=Copy(SearchString,1,length(Trim(SearchString))-1);
    end;
    Key:=Chr(0);
  end
 else
  SearchString:='';
end;

procedure TfmViewPere.quPereuchetBeforePost(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukModify);
end;

procedure TfmViewPere.quPereuchetAfterInsert(DataSet: TDataSet);
begin
 quPereuchet.Cancel;
end;

procedure TfmViewPere.bbPrintClick(Sender: TObject);
var
 i,j:integer;
begin
 RepTitle:='';
 i:=SelectItem('Печать',['Переучет','Инвентаризация','Результат']);
 case i of
  0:PrintPere1(SkladNo,StrToDate(cbDatePere.Items[cbDatePere.ItemIndex]));
  1:begin
//     quPereuchet.Filter:='((KolCalc<>0) or (KolOst<>0)) and (VidNo<>28)';
     quPereuchet.Filter:='((KolCalc<>0) or (KolOst<>0))';
     quPereuchet.Filtered:=True;
     quPereuchet.DisableControls;
     try
     SummaOst:=0; SummaCalc:=0;
     SummaNed:=0; SummaIzl:=0;
     RepTitle:='Переучет на '+cbDatePere.Text+' '+cbSklad.Text;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport1.LoadFromFile(PathFR3+'Pereuchet0.fr3');
     frxReport1.ShowReport;
     finally
     quPereuchet.Filtered:=False;
     quPereuchet.EnableControls;
     end;
    end;
  2:begin
     RepTitle:='Переучет на '+cbDatePere.Text+' '+cbSklad.Text;
     j:=SelectItem('Результат',['Всё','Только излишки','Только недостачи','Излишки + недостачи','Выбранные производители']);
     case j of
      0:quPereuchet.OnFilterRecord:=quPereuchetFilterAll;
      1:quPereuchet.OnFilterRecord:=quPereuchetFilterPlus;
      2:quPereuchet.OnFilterRecord:=quPereuchetFilterMinus;
      3:quPereuchet.OnFilterRecord:=quPereuchetFilterPlusAndMinus;
      4:begin
         Companyes:=SelectCompany;
         if Companyes='' then exit;
         RepTitle:='Выборочная инвентаризация по товарным группам :';
         quWork.SQL.Clear;
         quWork.SQL.Add('select CompanyName from Company where CompanyNo in '+Companyes);
         quWork.Open;
         while not quWork.Eof do
          begin
           RepTitle:=RepTitle+quWork.FieldByName('CompanyName').AsString+' ';
           quWork.Next;
          end;
         quWork.Close;

         quPereuchet.OnFilterRecord:=quPereuchetFilterCompany;
        end;
     end;
     quPereuchet.DisableControls;
     //quPereuchet.Filter:='(VidNo<>28)';
     quPereuchet.Filtered:=True;
     try
     ChDir(ExtractFilePath(ParamStr(0)));
     SummaOst:=0; SummaCalc:=0;
     SummaNed:=0; SummaIzl:=0;
     frxReport1.LoadFromFile(PathFR3+'Pereuchet1.fr3');
     frxReport1.ShowReport;
     finally
     quPereuchet.Filtered:=False;
     quPereuchet.EnableControls;
     end;
    end;
 end;
end;

procedure TfmViewPere.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='mmm' then
  begin
   ParValue:='';
   SummaOst:=SummaOst+quPereuchetKolOst.AsFloat*quPereuchetPriceIn.AsFloat;
   SummaCalc:=SummaCalc+quPereuchetKolCalc.AsFloat*quPereuchetPriceIn.AsFloat;
   if quPereuchetKolCalc.AsFloat>quPereuchetKolOst.AsFloat then
    SummaNed:=SummaNed+(quPereuchetKolCalc.AsFloat-quPereuchetKolOst.AsFloat)*quPereuchetPriceIn.AsFloat
   else
    SummaIzl:=SummaIzl+(quPereuchetKolOst.AsFloat-quPereuchetKolCalc.AsFloat)*quPereuchetPriceIn.AsFloat;
  end;

 if ParName='SummaOstStr' then
  begin
   //ParValue:=format('%.2n',[SummaOst]);
   ParValue:=IntToString(Trunc(SummaOst))+format('грн. %.2d коп.',[Round(Frac(SummaOst)*100)]);
  end;

 if ParName='SummaCalcStr' then
  begin
   ParValue:=IntToString(Trunc(SummaCalc))+format('грн. %.2d коп.',[Round(Frac(SummaCalc)*100)]);
   //ParValue:=format('%.2n',[SummaCalc]);
  end;

 if ParName='SummaNed' then
  ParValue:=SummaNed;

 if ParName='SummaIzl' then
  ParValue:=SummaIzl;

 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

procedure TfmViewPere.frxReport1BeginDoc;
begin
// SummaOst:=0; SummaCalc:=0;
// SummaNed:=0; SummaIzl:=0;
end;

procedure TfmViewPere.cbSkladChange(Sender: TObject);
begin
 SkladNo:=Integer(cbSklad.Items.Objects[cbSklad.ItemIndex]);
 cbDatePere.Items.Clear;
 quDatePere.Close;
 quDatePere.ParamByName('SkladNo').AsInteger:=SkladNo;
 quDatePere.Open;
 while not quDatePere.Eof do
  begin
   cbDatePere.Items.Add(quDatePereDatePere.AsString);
   quDatePere.Next;
  end;
 quDatePere.Close;
 if cbDatePere.Items.Count=0 then
  begin
   cbDatePere.Items.Add(DateToStr(Date()));
  end;
 cbDatePere.ItemIndex:=cbDatePere.Items.Count-1;

 ReOpenPereuchet;
end;

procedure TfmViewPere.ReOpenPereuchet;
begin
 Screen.Cursor:=crHourGlass;
 quPereuchet.Close;
 quPereuchet.ParamByName('SkladNo').AsInteger:=SkladNo;
 quPereuchet.ParamByName('DatePere').AsDate:=StrToDate(cbDatePere.Items[cbDatePere.ItemIndex]);
 quPereuchet.Open;
 RxDBGrid1.col:=2;
 Screen.Cursor:=crDefault;
end;

procedure TfmViewPere.cbDatePereChange(Sender: TObject);
begin
 ReOpenPereuchet;
end;

procedure TfmViewPere.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 TovarNo:SmallInt;
begin
 TovarNo:=quPereuchetTovarNo.AsInteger;
 quPereuchet.Close;
 case ACol of
  0:quPereuchet.MacroByName('_order').AsString:='VidTov.VidName,Company.CompanyName,Tovar.NameTovar';
  1:quPereuchet.MacroByName('_order').AsString:='Tovar.NameTovar';
 end;
 quPereuchet.Open;
 quPereuchet.Locate('TovarNo',TovarNo,[]);
end;

procedure TfmViewPere.quPereuchetFilterAll(DataSet: TDataSet;var Accept: Boolean);
begin
 //Accept:=(quPereuchetVidNo.AsInteger<>28) ;
end;

procedure TfmViewPere.quPereuchetFilterPlus(DataSet: TDataSet;var Accept: Boolean);
begin
// Accept:=(quPereuchetVidNo.AsInteger<>28) and (quPereuchetKolCalc.AsCurrency<quPereuchetKolOst.AsCurrency);
 Accept:= (quPereuchetKolCalc.AsCurrency<quPereuchetKolOst.AsCurrency);
end;

procedure TfmViewPere.quPereuchetFilterMinus(DataSet: TDataSet;var Accept: Boolean);
begin
// Accept:=(quPereuchetVidNo.AsInteger<>28) and (quPereuchetKolCalc.AsCurrency>quPereuchetKolOst.AsCurrency);
 Accept:= (quPereuchetKolCalc.AsCurrency>quPereuchetKolOst.AsCurrency);
end;

procedure TfmViewPere.quPereuchetFilterPlusAndMinus(DataSet: TDataSet;var Accept: Boolean);
begin
 Accept:= (quPereuchetKolCalc.AsCurrency<quPereuchetKolOst.AsCurrency) or (quPereuchetKolCalc.AsCurrency>quPereuchetKolOst.AsCurrency);
end;


procedure TfmViewPere.quPereuchetFilterCompany(DataSet: TDataSet;var Accept: Boolean);
begin
 //Accept:=Pos(quPereuchetCompanyNo.AsString,Companyes)<>0;
 Accept:=IsWordPresent(quPereuchetCompanyNo.AsString,Companyes,[',',')','(']);
end;

end.
