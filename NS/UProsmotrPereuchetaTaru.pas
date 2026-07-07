unit UProsmotrPereuchetaTaru;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, Grids, DBGridEh, StdCtrls, DB, DBTables,
  RxQuery, frxClass, frxDBSet;

type
  TfmProsmotrPereucheTara = class(TForm)
    DBGridEh1: TDBGridEh;
    QSklad: TRxQuery;
    QDataPereucheta: TRxQuery;
    DataSource1: TDataSource;
    spViewPereuchet: TStoredProc;
    spViewPereuchetTaraNo: TSmallintField;
    spViewPereuchetOstatokIn: TBCDField;
    spViewPereuchetKolPrih: TBCDField;
    spViewPereuchetKolZak: TBCDField;
    spViewPereuchetKolRas: TBCDField;
    spViewPereuchetKolPrihM: TBCDField;
    spViewPereuchetKolRasM: TBCDField;
    spViewPereuchetKolCalc: TBCDField;
    spViewPereuchetKolPere: TBCDField;
    spViewPereuchetPriceOut: TBCDField;
    spViewPereuchetNameTara: TStringField;
    frxDBTara_InputPere: TfrxDBDataset;
    frxReport1: TfrxReport;
    ToolBar1: TToolBar;
    CBSklad: TComboBox;
    CBDatePere: TComboBox;
    ToolButton2: TToolButton;
    ToolButton1: TToolButton;
    procedure ToolButton1Click(Sender: TObject);
    procedure CBSkladChange(Sender: TObject);
    procedure CBDatePereChange(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
    SummaOst,SummaCalc,SummaNed,SummaIzl:double;
  public
     procedure LoadInGrid ();
    { Public declarations }

  end;

var
  fmProsmotrPereucheTara: TfmProsmotrPereucheTara;
  procedure Load_Data_Form();
  procedure DatePereucheta(Item : Integer);

implementation

uses data, Utils;

{$R *.dfm}

procedure Load_Data_Form();
 begin
  fmProsmotrPereucheTara:=TfmProsmotrPereucheTara.Create(Application);
  With fmProsmotrPereucheTara do
      begin
       QSklad.Active:=false;
       QSklad.Active:=true;

       CBSklad.Items.Clear;
       While not QSklad.Eof do
            begin
             CBSklad.Items.AddObject(QSklad.FieldValues['NameOtdel'], TObject(QSklad.FieldByName('OtdelNo').AsInteger));
             QSklad.Next;
            end;
       CBSklad.ItemIndex:=0;
       QDataPereucheta.Active:=false;
       QDataPereucheta.ParamByName('OtdelNo').AsInteger:=Integer(CBSklad.Items.Objects[0]);
       QDataPereucheta.Active:=true;
       CBDatePere.Items.Clear;
       While not QDataPereucheta.Eof do
            begin
             CBDatePere.Items.Add(QDataPereucheta.FieldValues['DatePere']);
             QDataPereucheta.Next;
            end;
      CBDatePere.ItemIndex:=0;
      end;
  fmProsmotrPereucheTara.LoadInGrid();
  fmProsmotrPereucheTara.ShowModal;

 end;
procedure DatePereucheta(Item : Integer);
 begin
   With fmProsmotrPereucheTara do
      begin
       CBDatePere.Items.Clear;
       QDataPereucheta.Active:=false;
       QDataPereucheta.ParamByName('OtdelNo').AsInteger:=Integer(CBSklad.Items.Objects[Item]);
       QDataPereucheta.Active:=true;
       CBDatePere.Items.Clear;
       While not QDataPereucheta.Eof do
            begin
             CBDatePere.Items.Add(QDataPereucheta.FieldValues['DatePere']);
             QDataPereucheta.Next;
            end;
      CBDatePere.ItemIndex:=0;
      end;

 end;
procedure TfmProsmotrPereucheTara.LoadInGrid ();
 begin
   With fmProsmotrPereucheTara do
      begin
       { QViewPereuchet.Active:=false;
        QViewPereuchet.ParamByName('Date').Value:=CBDatePere.Items.Strings[CBDatePere.ItemIndex];
        QViewPereuchet.ParamByName('OtdelNo').AsInteger:=Integer(CBSklad.Items.Objects[CBSklad.ItemIndex]);
        QViewPereuchet.MacroByName('Order').AsString:='T.NameTara';
        QViewPereuchet.Active:=true; }
        spViewPereuchet.Active:=false;
        If  CBDatePere.Items.Strings[CBDatePere.ItemIndex] <> '' Then
         begin
        spViewPereuchet.Active:=false;
        spViewPereuchet.ParamByName('@OtdelNo').AsInteger:=Integer(CBSklad.Items.Objects[CBSklad.ItemIndex]);
        spViewPereuchet.ParamByName('@DatePere').Value:=CBDatePere.Items.Strings[CBDatePere.ItemIndex];
        spViewPereuchet.Active:=true;
         end;
      end;
 end;
procedure TfmProsmotrPereucheTara.ToolButton1Click(Sender: TObject);
begin
 fmProsmotrPereucheTara.Close;
end;

procedure TfmProsmotrPereucheTara.CBSkladChange(Sender: TObject);
begin
 DatePereucheta(CBSklad.ItemIndex);
 LoadInGrid();
end;

procedure TfmProsmotrPereucheTara.CBDatePereChange(Sender: TObject);
begin
 LoadInGrid();
end;
 procedure TfmProsmotrPereucheTara.ToolButton2Click(Sender: TObject);
begin
 SummaOst:=0; SummaCalc:=0;
 SummaNed:=0; SummaIzl:=0;
 spViewPereuchet.DisableControls;
 //ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'PereuchetTara1.fr3');
 frxReport1.ShowReport;
 spViewPereuchet.EnableControls;
end;

procedure TfmProsmotrPereucheTara.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='mmm' then
  begin
   Value:='';
   SummaOst:=SummaOst+spViewPereuchetKolPere.AsFloat*spViewPereuchetPriceOut.AsFloat;
   SummaCalc:=SummaCalc+spViewPereuchetKolCalc.AsFloat*spViewPereuchetPriceOut.AsFloat;
   if spViewPereuchetKolCalc.AsFloat>spViewPereuchetKolPere.AsFloat then
    SummaNed:=SummaNed+(spViewPereuchetKolCalc.AsFloat-spViewPereuchetKolPere.AsFloat)*spViewPereuchetPriceOut.AsFloat
   else
    SummaIzl:=SummaIzl+(spViewPereuchetKolPere.AsFloat-spViewPereuchetKolCalc.AsFloat)*spViewPereuchetPriceOut.AsFloat;

  end;

 if VarName='SummaOstStr' then
  begin
   Value:=IntToString(Trunc(SummaOst))+format('грв. %.2d коп.',[Round(Frac(SummaOst)*100)]);
  end;

 if VarName='SummaCalcStr' then
  begin
   Value:=IntToString(Trunc(SummaCalc))+format('грв. %.2d коп.',[Round(Frac(SummaCalc)*100)]);
  end;

 if VarName='SummaNed' then
    Value:=SummaNed;

 if VarName='SummaIzl' then
    Value:=SummaIzl;
end;

end.






