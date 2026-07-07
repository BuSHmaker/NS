unit NaklRinXML0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, IniFiles, StdCtrls, DBTables, RxQuery;

type
  TfmNaklRinXML = class(TForm)
    quRashod: TADOQuery;
    quNaklR: TADOQuery;
    quNaklROKPO: TStringField;
    quNaklRName: TStringField;
    quNaklRSumma: TBCDField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNom: TIntegerField;
    quRashodOKPO: TStringField;
    quRashodRasNo: TSmallintField;
    quRashodTovarNo: TSmallintField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodNameTovar: TStringField;
    GroupBox1: TGroupBox;
    SaveDialog1: TSaveDialog;
    OpenDialog1: TOpenDialog;
    GroupBox2: TGroupBox;
    tbXML: TADOTable;
    RxQuery1: TRxQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmNaklRinXML: TfmNaklRinXML;
procedure NaklRinXML(NaklNo : integer);
procedure XMLToDemandD(quDemandD:TRxQuery;NaklNo : integer);

implementation

uses data;

{$R *.dfm}
procedure NaklRinXML(NaklNo : integer);
var
 Ini:TIniFile;
 NameDataBase, XMLFileName : string;
begin
   fmNaklRinXML:= TfmNaklRinXML.Create(Application);
 try
   with fmNaklRinXML do
     begin
       quRashod.Parameters.ParamByName('NaklNo').Value := NaklNo;
       quRashod.Open;
       quNaklR.Parameters.ParamByName('NaklNo').Value := NaklNo;
       quNaklR.Open;
       Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
       NameDataBase := Ini.ReadString('Options','AliasName','NS');
       Ini.Free;
       if not quRashod.isEmpty then
         begin
           XMLFileName := NameDataBase+'_'+quNaklRNom.asString+'_'+quNaklRDateNakl.asString+'_'+quNaklRName.asString+'_'+quNaklRSumma.asString+'.xml';
           SaveDialog1.FileName :=XMLFileName;
           if SaveDialog1.Execute then
            begin
             quRashod.SaveToFile(SaveDialog1.FileName,pfXML);
             Application.MessageBox(PChar('Накладная успешно записана в файл '+CHR(13)+SaveDialog1.FileName),'Расходная накладная',MB_OK);
            end;
         end
        else Application.MessageBox('Накладная без товара. Запись не возможна.','Расходная накладная',MB_OK);
       quRashod.Close;
       quNaklR.Close;
     end;
 finally
   fmNaklRinXML.Free;
 end;
end;

procedure XMLToDemandD(quDemandD:TRxQuery;NaklNo : integer);
var
 XMLFileName : string;
begin
   fmNaklRinXML:= TfmNaklRinXML.Create(Application);
 try
   with fmNaklRinXML do
     begin
       if OpenDialog1.Execute then
           tbXML.LoadFromFile(OpenDialog1.FileName);
        tbXML.Open;
        while not tbXML.Eof do
          begin
            quDemandD.Append;
            quDemandD.FieldByName('NaklNo').AsInteger := NaklNo;
            quDemandD.FieldByName('PrihNo').AsInteger := tbXML.FieldByName('RasNo').AsInteger;
            quDemandD.FieldByName('TovarNo').AsInteger := tbXML.FieldByName('TovarNo').AsInteger;
            quDemandD.FieldByName('Kol').AsFloat := tbXML.FieldByName('Kol').AsFloat;
            quDemandD.FieldByName('KolBreak').AsFloat := 0.00;
            quDemandD.FieldByName('Price').AsFloat := tbXML.FieldByName('PriceOut').AsFloat;
            quDemandD.FieldByName('KolIn').AsFloat := tbXML.FieldByName('Kol').AsFloat;
            quDemandD.FieldByName('NomNakl').AsInteger := 1;
            quDemandD.Post;
            tbXML.Next;
          end;
       tbXML.Close;
     end;
 finally
   fmNaklRinXML.Free;
 end;
end;

end.
