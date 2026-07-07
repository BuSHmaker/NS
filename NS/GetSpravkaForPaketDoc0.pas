unit GetSpravkaForPaketDoc0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, DBTables, IniFiles;

type
  TfmGetSpravkaForPaketDoc = class(TForm)
    cbForma: TComboBox;
    Label3: TLabel;
    Label2: TLabel;
    Bevel1: TBevel;
    bbOk: TBitBtn;
    edTransport: TEdit;
    Label1: TLabel;
    cbPreview: TCheckBox;
    bbCancel: TBitBtn;
    quNaklR: TQuery;
    quNaklRBuh: TSmallintField;
    quNaklRTipNDS: TSmallintField;
    quNaklRPostNo: TSmallintField;
    quNaklRAddressNo: TSmallintField;
    quNaklRDateNakl: TDateTimeField;
    cbDogovor: TComboBox;
    quNaklRDateContract: TDateTimeField;
    quNaklRNameContract: TStringField;
    quNaklRNomContract: TStringField;
    quNaklRAddress: TStringField;
    quDocToDoc: TQuery;
    quDocToDocDocDNo: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetSpravkaForPaketDoc: TfmGetSpravkaForPaketDoc;
  procedure PrintPaketDoc(NaklNo:integer);
  procedure PrintTaraNaklDOS(NaklNo:integer);
  procedure PrintTaraNaklReturnDOS(NaklNo:integer);
implementation

uses zrCheckSklad0, zrNalogNakl0, zrPrintNaklR, Data, PrintDoc0;

{$R *.DFM}
procedure PrintTaraNaklReturnDOS(NaklNo:integer);
begin
 fmGetSpravkaForPaketDoc:=TfmGetSpravkaForPaketDoc.Create(Application);
 try
 with fmGetSpravkaForPaketDoc do
  begin
   cbForma.ItemIndex:=0;
   cbDogovor.Items.Clear;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   cbDogovor.Items.Add('Возвратная тара');
   while not quNaklR.Eof do
    begin
     cbDogovor.Items.Add(format('%s № %s от %s',
                             [quNaklRNameContract.AsString,
                              quNaklRNomContract.AsString,
                              quNaklRDateContract.AsString]));
     quNaklR.Next;
    end;
   if fmGetSpravkaForPaketDoc.cbDogovor.Items.Count>0 then
    begin
     fmGetSpravkaForPaketDoc.cbDogovor.ItemIndex:=0;
    end;
   quDocToDoc.Close;
   quDocToDoc.ParamByName('NaklNo').AsInteger := NaklNo;
   quDocToDoc.Open;
   if quDocToDoc.RecordCount > 0 then
   if fmGetSpravkaForPaketDoc.ShowModal=mrOk then
    begin
       PrintNaklTaraReturnDOS(quDocToDocDocDNo.AsInteger,cbDogovor.Text,edTransport.Text,cbPreview.Checked,False);
       PrintNaklTaraReturnDOS(quDocToDocDocDNo.AsInteger,cbDogovor.Text,edTransport.Text,cbPreview.Checked,False);
    end;
  end;
 finally
  fmGetSpravkaForPaketDoc.quNaklR.Close;
  fmGetSpravkaForPaketDoc.Free;
 end;

end;

procedure PrintTaraNaklDos(NaklNo:integer);
begin
 fmGetSpravkaForPaketDoc:=TfmGetSpravkaForPaketDoc.Create(Application);
 try
 with fmGetSpravkaForPaketDoc do
  begin
   cbForma.ItemIndex:=0;
   cbDogovor.Items.Clear;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   cbDogovor.Items.Add('Возвратная тара');
   while not quNaklR.Eof do
    begin
     cbDogovor.Items.Add(format('%s № %s от %s',
                             [quNaklRNameContract.AsString,
                              quNaklRNomContract.AsString,
                              quNaklRDateContract.AsString]));
     quNaklR.Next;
    end;
   if fmGetSpravkaForPaketDoc.cbDogovor.Items.Count>0 then
    begin
     fmGetSpravkaForPaketDoc.cbDogovor.ItemIndex:=0;
    end;
   quDocToDoc.Close;
   quDocToDoc.ParamByName('NaklNo').AsInteger := NaklNo;
   quDocToDoc.Open;
   if quDocToDoc.RecordCount > 0 then
   if fmGetSpravkaForPaketDoc.ShowModal=mrOk then
    begin
       PrintNaklRTaraDOS(quDocToDocDocDNo.AsInteger,cbDogovor.Text,edTransport.Text,cbPreview.Checked,False);
       PrintNaklRTaraDOS(quDocToDocDocDNo.AsInteger,cbDogovor.Text,edTransport.Text,cbPreview.Checked,False);
    end;
  end;
 finally
  fmGetSpravkaForPaketDoc.quNaklR.Close;
  fmGetSpravkaForPaketDoc.Free;
 end;

end;
procedure PrintPaketDoc(NaklNo:integer);
var  Ini:TIniFile;
     PrintNalogNakl : integer;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   PrintNalogNakl:=Ini.ReadInteger('Options','PrintNalogNakl',1);
 Ini.Free;
 fmGetSpravkaForPaketDoc:=TfmGetSpravkaForPaketDoc.Create(Application);
 try
 with fmGetSpravkaForPaketDoc do
  begin
   cbForma.ItemIndex:=1;
   cbDogovor.Items.Clear;

   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   while not quNaklR.Eof do
    begin
     cbDogovor.Items.Add(format('%s № %s от %s',
                             [quNaklRNameContract.AsString,
                              quNaklRNomContract.AsString,
                              quNaklRDateContract.AsString]));
     quNaklR.Next;
    end;

   if fmGetSpravkaForPaketDoc.cbDogovor.Items.Count>0 then
    begin
     fmGetSpravkaForPaketDoc.cbDogovor.ItemIndex:=0;
    end;

   if fmGetSpravkaForPaketDoc.ShowModal=mrOk then
    begin
  //   PrintCheckDos(NaklNo,cbPreview.Checked);
   {  if quNaklRBuh.AsInteger=3 then
      begin
       PrintNaklRDOS(NaklNo,cbDogovor.Text,edTransport.Text,cbPreview.Checked,false);
       PrintNaklRDOS(NaklNo,cbDogovor.Text,edTransport.Text,cbPreview.Checked,True);
      end
     else
      begin
       PrintNaklRDOS(NaklNo,cbDogovor.Text,edTransport.Text,cbPreview.Checked,false);
       PrintNaklRDOS(NaklNo,cbDogovor.Text,edTransport.Text,cbPreview.Checked,false);
      end;    }
     if quNaklRBuh.AsInteger=3 then
      begin
       PrintNaklRGlobal_DOS(NaklNo,data.DataBaseName, '', data.UserNo,cbDogovor.Text,edTransport.Text,cbPreview.Checked,false);
       PrintNaklRGlobal_DOS(NaklNo,data.DataBaseName, '', data.UserNo,cbDogovor.Text,edTransport.Text,cbPreview.Checked,True);
      end
     else
      begin
       PrintNaklRGlobal_DOS(NaklNo,data.DataBaseName, '', data.UserNo,cbDogovor.Text,edTransport.Text,cbPreview.Checked,false);
       PrintNaklRGlobal_DOS(NaklNo,data.DataBaseName, '', data.UserNo,cbDogovor.Text,edTransport.Text,cbPreview.Checked,false);
      end;

  //
  //
  //
     if PrintNalogNakl = 1 then
     if (quNaklRBuh.AsInteger=2) and ((quNaklRTipNDS.AsInteger<>3) or (cbPreview.Checked)) then
      PrintNalogNaklDOS(NaklNo,cbForma.Text,cbDogovor.Text,cbPreview.Checked);
     //PrintCheckKOplat(quNaklRPostNo.AsInteger,quNaklRAddressNo.AsInteger,quNaklRDateNakl.AsDateTime,cbPreview.Checked);
    end;
  end;
 finally
  fmGetSpravkaForPaketDoc.quNaklR.Close;
  fmGetSpravkaForPaketDoc.Free;
 end;
end;

end.
