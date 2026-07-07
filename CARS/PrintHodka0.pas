unit PrintHodka0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, ActnList, ToolWin, Grids, DBGridEh,
  StdCtrls, Mask, DBCtrls, DB, DBTables, RxQuery, DBGrids, RXDBCtrl, Menus,
  frxClass, frxDBSet;

type
  TfmPrintHodka = class(TForm)
    ActionList1: TActionList;
    ControlBar1: TControlBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    acExit: TAction;
    acPrintNaklRFr: TAction;
    acPrintNaklRZr: TAction;
    Panel1: TPanel;
    ProgressBar1: TProgressBar;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    deNom: TDBEdit;
    GroupBox5: TGroupBox;
    deDateHodka: TDBEdit;
    GroupBox4: TGroupBox;
    deCarName: TDBEdit;
    quHodkaDForPrint: TStoredProc;
    dsHodkaDForPrint: TDataSource;
    quHodkaDForPrintNaklNo: TIntegerField;
    quHodkaDForPrintPointNo: TSmallintField;
    quHodkaDForPrintOrderNo: TSmallintField;
    quHodkaDForPrintPostName: TStringField;
    quHodkaDForPrintAddress: TStringField;
    quHodkaDForPrintNom: TIntegerField;
    quHodkaDForPrintDateNakl: TDateTimeField;
    quHodkaDForPrintAlcohol: TBooleanField;
    quHodkaDForPrintTara: TBooleanField;
    quHodkaDForPrintDataBaseName: TStringField;
    DBGridEh1: TDBGridEh;
    quHodkaDForPrintPointName: TStringField;
    quHodkaDForPrintBuh: TSmallintField;
    quHodkaDForPrintOnPrint: TBooleanField;
    UpdateSQL1: TUpdateSQL;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    acSelectAll: TAction;
    acDeselectAll: TAction;
    N2: TMenuItem;
    quWork: TQuery;
    PopupMenu2: TPopupMenu;
    N3: TMenuItem;
    N4: TMenuItem;
    acPrintTTN: TAction;
    N5: TMenuItem;
    quHodkaDForPrintBuhName: TStringField;
    PrinterSetupDialog1: TPrinterSetupDialog;
    PrintDialog1: TPrintDialog;
    acPrintKoreshok: TAction;
    N6: TMenuItem;
    quKoreshok: TQuery;
    spKoreshokForHodka: TStoredProc;
    spKoreshokForHodkaDataBaseName: TStringField;
    spKoreshokForHodkaKoreshokNo: TIntegerField;
    spKoreshokForHodka2: TStoredProc;
    dsKoreshoks: TDataSource;
    spKoreshokForHodka2DataBaseName: TStringField;
    spKoreshokForHodka2KoreshokNo: TIntegerField;
    spKoreshokForHodka2Zayavka: TBCDField;
    spKoreshokForHodka2Summa: TBCDField;
    spKoreshokForHodka2Nom: TIntegerField;
    spKoreshokForHodka2DateKoreshok: TDateTimeField;
    spKoreshokForHodka2DateNakl: TDateTimeField;
    spKoreshokForHodka2SummaDolg: TBCDField;
    spKoreshokForHodka2NameLong: TStringField;
    spKoreshokForHodka2Buh: TSmallintField;
    spKoreshokForHodka2Address: TStringField;
    spKoreshokForHodka2SotrudName: TStringField;
    frxDBKoreshoks: TfrxDBDataset;
    frxReport1: TfrxReport;
    acPrintPaket: TAction;
    N7: TMenuItem;
    procedure acExitExecute(Sender: TObject);
    procedure acPrintNaklRFrExecute(Sender: TObject);
    procedure acSelectAllExecute(Sender: TObject);
    procedure acDeselectAllExecute(Sender: TObject);
    procedure acPrintTTNExecute(Sender: TObject);
    procedure acPrintNaklRZrExecute(Sender: TObject);
    procedure acPrintKoreshokExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acPrintPaketExecute(Sender: TObject);
  private
   HodkaNom: integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPrintHodka: TfmPrintHodka;
  procedure PrintHodka(HodkaNo:Integer);

implementation
uses Data0, DataPrint, PrintDoc0,PrintTTN0,IniFiles,EnterNumber,Printers,PrintKoreshok0,SelectItem0;
{$R *.dfm}

procedure PrintHodka(HodkaNo:Integer);
begin
// Application.CreateForm(TdmPrint, dmPrint);
 fmPrintHodka:=TfmPrintHodka.Create(Application);
 try
 fmPrintHodka.HodkaNom:= HodkaNo;
 fmPrintHodka.quHodkaDForPrint.Close;
 fmPrintHodka.quHodkaDForPrint.ParamByName('@HodkaNo').AsInteger:= HodkaNo;
 fmPrintHodka.quHodkaDForPrint.ParamByName('@Select').AsBoolean:= true;
 fmPrintHodka.quHodkaDForPrint.Open;
 fmPrintHodka.ShowModal;
 finally
 fmPrintHodka.quHodkaDForPrint.Close;
 fmPrintHodka.Free;
// dataPrint.dmPrint.Free;
 end;

end;

procedure TfmPrintHodka.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmPrintHodka.acPrintNaklRFrExecute(Sender: TObject);
var KolNaklPrint, CurrentRec: integer;
    UserName, PartFr3Nakl: string;
    ini:TIniFile;
    LastPage, Blank: boolean;
begin
 quHodkaDForPrint.DisableControls;
 KolNaklPrint:=0;
 CurrentRec:=1;

 try
 Application.CreateForm(TdmPrint, dmPrint);

 quHodkaDForPrint.First;
 while not quHodkaDForPrint.Eof do begin
  if quHodkaDForPrintOnPrint.AsBoolean = true then inc(KolNaklPrint);
  quHodkaDForPrint.Next;
 end;

 if  KolNaklPrint=0 then begin
  ShowMessage('Не выделена ни одна накладная');
  exit;
 end;

 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 PartFr3Nakl := Ini.ReadString('Options','PathFr3ForPrintNakl',ExtractFilePath(Application.ExeName));

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT UserName FROM Users WHERE UserNo = :UserNo');
 quWork.ParamByName('UserNo').AsInteger:= data0.UserNo;
 quWork.Open;
 Username := ' из программы Ходки ('+quWork.FieldByName('UserName').AsString+')';
 quWork.Close;


 ProgressBar1.Position:=0;
 ProgressBar1.Max:= KolNaklPrint;
 quHodkaDForPrint.First;
 while not quHodkaDForPrint.Eof do begin
  if quHodkaDForPrintOnPrint.AsBoolean = true then
   begin
    LastPage:= (CurrentRec = KolNaklPrint);
    Blank := (quHodkaDForPrintBuh.asInteger =3);
    PrintNaklRGlobal_FR(quHodkaDForPrintNaklNo.AsInteger,quHodkaDForPrintDataBaseName.AsString, false, UserName, 0,PartFr3Nakl, false, false, false, false, false);
    PrintNaklRGlobal_FR(quHodkaDForPrintNaklNo.AsInteger,quHodkaDForPrintDataBaseName.AsString, false, UserName, 0,PartFr3Nakl, Blank, true,  false, false, false);
    ProgressBar1.Position:=ProgressBar1.Position+1;
    inc(CurrentRec);
   end;
  quHodkaDForPrint.Next;
 end;
 ShowPreparedReport;

 finally
 quHodkaDForPrint.EnableControls;
 ProgressBar1.Position:=0;
 quWork.Close;
 Ini.free;
 dataPrint.dmPrint.Free;
 end;

end;

procedure TfmPrintHodka.acSelectAllExecute(Sender: TObject);
begin
 quHodkaDForPrint.DisableControls;
 quHodkaDForPrint.Close;
 quHodkaDForPrint.ParamByName('@Select').AsBoolean:= true;
 quHodkaDForPrint.Open;
 quHodkaDForPrint.EnableControls;
end;

procedure TfmPrintHodka.acDeselectAllExecute(Sender: TObject);
begin
 quHodkaDForPrint.DisableControls;
 quHodkaDForPrint.Close;
 quHodkaDForPrint.ParamByName('@Select').AsBoolean:= false;
 quHodkaDForPrint.Open;
 quHodkaDForPrint.EnableControls;
end;

procedure TfmPrintHodka.acPrintTTNExecute(Sender: TObject);
var KolNaklPrint, CurrentRec: integer;
    PartFr3Nakl: string;
    ini:TIniFile;
    LastPage: boolean;
    KolCopy,i: integer;
begin
 quHodkaDForPrint.DisableControls;
 KolNaklPrint:=0;
 CurrentRec:=1;

 try
 Application.CreateForm(TdmPrint, dmPrint);

 quHodkaDForPrint.First;
 while not quHodkaDForPrint.Eof do begin
  if (quHodkaDForPrintOnPrint.AsBoolean = true) and (quHodkaDForPrintBuh.AsInteger <> 3) then inc(KolNaklPrint);
  quHodkaDForPrint.Next;
 end;

 if  KolNaklPrint=0 then begin
  ShowMessage('Нет накладных для печати ТТН');
  exit;
 end;

 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 PartFr3Nakl := Ini.ReadString('Options','PathFr3ForPrintNakl',ExtractFilePath(Application.ExeName));
 KolCopy:= Round(EnterNumberValue('Внесите число копий ТТН для печати',2));
 if KolCopy > 4 then begin
  ShowMessage('Было внесено слишком большое число копий. Число копий установлено по умолчанию (2 копии)');
  KolCopy:=2;
 end;

// ShowMessage(IntToStr(KolCopy));

 ProgressBar1.Position:=0;
 ProgressBar1.Max:= KolNaklPrint;
 quHodkaDForPrint.First;
 while not quHodkaDForPrint.Eof do begin
  if (quHodkaDForPrintOnPrint.AsBoolean = true) and (quHodkaDForPrintBuh.AsInteger <> 3) then
   begin
    LastPage:= (CurrentRec = KolNaklPrint);
    for i:=1 to KolCopy do
     if quHodkaDForPrintAlcohol.AsBoolean then
      PrintTTN_Alcogol(quHodkaDForPrintNaklNo.AsInteger, quHodkaDForPrintDataBaseName.AsString, PartFr3Nakl, false,LastPage and (i=KolCopy))
     else
      PrintNaklTTNew2(quHodkaDForPrintNaklNo.AsInteger, quHodkaDForPrintDataBaseName.AsString, PartFr3Nakl, false,LastPage and (i=KolCopy));
     ProgressBar1.Position:=ProgressBar1.Position+1;
    inc(CurrentRec);
   end;
  quHodkaDForPrint.Next;
 end;

 finally
 quHodkaDForPrint.EnableControls;
 ProgressBar1.Position:=0;
 quWork.Close;
 Ini.free;
 dataPrint.dmPrint.Free;
 end;

end;

procedure TfmPrintHodka.acPrintNaklRZrExecute(Sender: TObject);
var KolNaklPrint, PrinterIndexDef: integer;
    UserName: string;
    Blank, Preview: boolean;
begin
 PrinterIndexDef:= Printer.PrinterIndex;
 quHodkaDForPrint.DisableControls;
 KolNaklPrint:=0;

 try
 quHodkaDForPrint.First;
 while not quHodkaDForPrint.Eof do begin
  if quHodkaDForPrintOnPrint.AsBoolean = true then inc(KolNaklPrint);
  quHodkaDForPrint.Next;
 end;

 if  KolNaklPrint=0 then begin
  ShowMessage('Не выделена ни одна накладная');
  exit;
 end;

 PrintDialog1.Execute;
 if Application.MessageBox(PAnsiChar('Для печати будет использоваться принтер <'+Printer.Printers[Printer.PrinterIndex]+'>. Печатать?'),'Внимание!',MB_YESNO) <> ID_YES then exit  ;

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT UserName FROM Users WHERE UserNo = :UserNo');
 quWork.ParamByName('UserNo').AsInteger:= data0.UserNo;
 quWork.Open;
 Username := ' из программы Ходки ('+quWork.FieldByName('UserName').AsString+')';
 quWork.Close;

 ProgressBar1.Position:=0;
 Preview:=false;
 ProgressBar1.Max:= KolNaklPrint;
 quHodkaDForPrint.First;
 while not quHodkaDForPrint.Eof do begin
  if quHodkaDForPrintOnPrint.AsBoolean = true then
   begin
    Blank := (quHodkaDForPrintBuh.asInteger =3);
    PrintNaklRGlobal_DOS(quHodkaDForPrintNaklNo.AsInteger,quHodkaDForPrintDataBaseName.AsString,UserName, 0,'','',Preview,false);
    PrintNaklRGlobal_DOS(quHodkaDForPrintNaklNo.AsInteger,quHodkaDForPrintDataBaseName.AsString,UserName, 0,'','',Preview,Blank);
    ProgressBar1.Position:=ProgressBar1.Position+1;
   end;
  quHodkaDForPrint.Next;
 end;

 finally
 Printer.PrinterIndex := PrinterIndexDef;
 quHodkaDForPrint.EnableControls;
 ProgressBar1.Position:=0;
 quWork.Close;
 end;

end;


procedure TfmPrintHodka.acPrintKoreshokExecute(Sender: TObject);
var PrinterIndexDef,i: integer;
begin
 i:=SelectItem('Печать',['Матричный принтер','Лазерный принтер'],0);
 if i=0 then begin
  PrinterIndexDef:= Printer.PrinterIndex;

  try
  spKoreshokForHodka.Close;
  spKoreshokForHodka.ParamByName('@HodkaNo').AsInteger:= fmPrintHodka.HodkaNom;
  spKoreshokForHodka.Open;
  if spKoreshokForHodka.RecordCount > 0 then
   ShowMessage('Есть '+IntToStr(spKoreshokForHodka.RecordCount)+' корешков для печати' )
  else
   begin
     ShowMessage('Корешков для печати нет!' );
     exit;
   end;

  PrintDialog1.Execute;
  if Application.MessageBox(PAnsiChar('Для печати будет использоваться принтер <'+Printer.Printers[Printer.PrinterIndex]+'>. Печатать?'),'Внимание!',MB_YESNO) <> ID_YES then exit  ;

  ProgressBar1.Position:=0;
  ProgressBar1.Max:= spKoreshokForHodka.RecordCount;
  spKoreshokForHodka.First;
  while not spKoreshokForHodka.Eof do begin
   PrintKoreshok(spKoreshokForHodkaKoreshokNo.AsInteger, spKoreshokForHodkaDataBaseName.AsString);
   ProgressBar1.Position:=ProgressBar1.Position+1;
   spKoreshokForHodka.Next;
  end;
  finally
  Printer.PrinterIndex := PrinterIndexDef;
  ProgressBar1.Position:=0;
  spKoreshokForHodka.Close;
  end;
 end;

 if i=1 then begin
  try
  spKoreshokForHodka2.Close;
  spKoreshokForHodka2.ParamByName('@HodkaNo').AsInteger:= fmPrintHodka.HodkaNom;
  spKoreshokForHodka2.Open;
  if spKoreshokForHodka2.RecordCount > 0 then
   ShowMessage('Есть '+IntToStr(spKoreshokForHodka2.RecordCount)+' корешков для печати' )
  else
   begin
     ShowMessage('Корешков для печати нет!' );
     exit;
   end;
  frxReport1.LoadFromFile('Koreshoks0.fr3');
  frxReport1.PrepareReport;
  frxReport1.ShowPreparedReport;

  finally
  spKoreshokForHodka2.Close;
  end;
 end;

end;

procedure TfmPrintHodka.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
   if ParName = 'SotrudName'
    then ParValue := spKoreshokForHodka2SotrudName.asString;
   if ParName = 'NameLong'
    then ParValue := spKoreshokForHodka2NameLong.asString;
   if ParName = 'Address'
    then ParValue := spKoreshokForHodka2Address.asString;
   if ParName = 'Metka'
     then
      begin
        case spKoreshokForHodka2Buh.AsInteger of
          1: ParValue := 'о';
          2: ParValue := 'БН';
          3: ParValue := 'К';
        end;
      end;
   if ParName = 'KoreshokNo'
    then ParValue := spKoreshokForHodka2KoreshokNo.AsInteger;
   if ParName = 'DateKoreshok'
    then ParValue := spKoreshokForHodka2DateKoreshok.AsDateTime;

end;

procedure TfmPrintHodka.acPrintPaketExecute(Sender: TObject);
var KolNaklPrint, CurrentRec: integer;
    UserName, PartFr3Nakl: string;
    ini:TIniFile;
    LastPage, Blank: boolean;
begin
 quHodkaDForPrint.DisableControls;
 KolNaklPrint:=0;
 CurrentRec:=1;

 try
 Application.CreateForm(TdmPrint, dmPrint);

 quHodkaDForPrint.First;
 while not quHodkaDForPrint.Eof do begin
  if quHodkaDForPrintOnPrint.AsBoolean = true then inc(KolNaklPrint);
  quHodkaDForPrint.Next;
 end;

 if  KolNaklPrint=0 then begin
  ShowMessage('Не выделена ни одна накладная');
  exit;
 end;

 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 PartFr3Nakl := Ini.ReadString('Options','PathFr3ForPrintNakl',ExtractFilePath(Application.ExeName));

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT UserName FROM Users WHERE UserNo = :UserNo');
 quWork.ParamByName('UserNo').AsInteger:= data0.UserNo;
 quWork.Open;
 Username := ' из программы Ходки ('+quWork.FieldByName('UserName').AsString+')';
 quWork.Close;


 ProgressBar1.Position:=0;
 ProgressBar1.Max:= KolNaklPrint;
 quHodkaDForPrint.First;
 while not quHodkaDForPrint.Eof do begin
  if quHodkaDForPrintOnPrint.AsBoolean = true then
   begin
    LastPage:= (CurrentRec = KolNaklPrint);
    Blank := (quHodkaDForPrintBuh.asInteger =3);
    PrintNaklRGlobal_FR(quHodkaDForPrintNaklNo.AsInteger,quHodkaDForPrintDataBaseName.AsString, false, UserName, 0,PartFr3Nakl, false, false, false, false, false);
    PrintNaklRGlobal_FR(quHodkaDForPrintNaklNo.AsInteger,quHodkaDForPrintDataBaseName.AsString, false, UserName, 0,PartFr3Nakl, Blank, true,  false, false, false);
    // ----------- печать ТТН в пакете --------
    if (quHodkaDForPrintBuh.AsInteger <> 3) then
     begin
      if quHodkaDForPrintAlcohol.AsBoolean then
       begin
        PrintTTN_Alcogol(quHodkaDForPrintNaklNo.AsInteger, quHodkaDForPrintDataBaseName.AsString, PartFr3Nakl, false,false);
        PrintTTN_Alcogol(quHodkaDForPrintNaklNo.AsInteger, quHodkaDForPrintDataBaseName.AsString, PartFr3Nakl, false,false);
       end
      else
       begin
        PrintNaklTTNew2(quHodkaDForPrintNaklNo.AsInteger, quHodkaDForPrintDataBaseName.AsString, PartFr3Nakl, false,false);
        PrintNaklTTNew2(quHodkaDForPrintNaklNo.AsInteger, quHodkaDForPrintDataBaseName.AsString, PartFr3Nakl, false,false);
       end;

     end;
    // -----------------------------------------
    ProgressBar1.Position:=ProgressBar1.Position+1;
    inc(CurrentRec);
   end;
  quHodkaDForPrint.Next;
 end;
 ShowPreparedReport;

 finally
 quHodkaDForPrint.EnableControls;
 ProgressBar1.Position:=0;
 quWork.Close;
 Ini.free;
 dataPrint.dmPrint.Free;
 end;

end;

end.
