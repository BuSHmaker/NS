unit ExportMmo0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, DB, DBTables, RxQuery, Outlook2000,
  OleServer, OutlookXP, ComCtrls;

type
  TfmExportMMO = class(TForm)
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    quNaklR: TRxQuery;
    quRashod: TRxQuery;
    quNaklROKPO: TStringField;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNalogNom: TStringField;
    quNaklRSumma: TBCDField;
    quNaklRDateOpl: TDateTimeField;
    quNaklRNaklNo: TIntegerField;
    quNaklRSumWithoutNDS: TBCDField;
    quRashodTovarNo: TSmallintField;
    quRashodNameTovar: TStringField;
    quRashodTipNDSValue: TBCDField;
    quRashodSertificat: TStringField;
    quRashodDateSertificat: TDateTimeField;
    quRashodEdIzm: TStringField;
    quRashodPriceOut: TBCDField;
    quRashodKol: TBCDField;
    quRashodOrderNo: TSmallintField;
    quRashodSumma: TBCDField;
    quNaklREMail: TStringField;
    quNaklRName: TStringField;
    quRashodCodeUKT: TStringField;
    quRashodBarCode: TStringField;
    RichEdit1: TRichEdit;
    quNaklRAddress: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmExportMMO: TfmExportMMO;
  procedure ExportMMO(ListNakl: TStringList);
  procedure ViewList(MessageList: TStringList);
  
implementation
uses data, IUtils, ShlObj,ComObj;
{$R *.dfm}
procedure ExportMMO(ListNakl: TStringList);
const olMailItem = 0;
      FormDecimal =4;
var
 TmpStr, OKPO,SelfName,RS,NameBank,MFO,Phone,Address:string;
 Path: string;
 i:integer;
 f:TextFile;
 Outlook: OLEVariant;
 MailItem: Variant;
begin
 fmExportMMO:=TfmExportMMO.Create(Application);
 try
 with fmExportMMO do
  begin
   TmpStr:='(';
   for i:=0 to ListNakl.Count-1 do
    begin
     TmpStr:=TmpStr+ListNakl[i]+',';
    end;
   if Length(TmpStr)>1 then
    TmpStr:=Copy(TmpStr,1,Length(TmpStr)-1);
   TmpStr:=TmpStr+')';
   quNaklR.MacroByName('_Nakls').AsString:=TmpStr;
   quNaklR.Open;
   quNaklR.First;

   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:= dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   OKPO:=dmDataModule.quGetPost.FieldByName('OKPO').AsString;
   SelfName:=dmDataModule.quGetPost.FieldByName('Name').AsString;
   RS:=dmDataModule.quGetPost.FieldByName('RS').AsString;
   NameBank:=dmDataModule.quGetPost.FieldByName('NameBank').AsString;
   MFO:=dmDataModule.quGetPost.FieldByName('MFO').AsString;
   Phone:=dmDataModule.quGetPost.FieldByName('Phone').AsString;
   Address:=Copy(dmDataModule.quGetPost.FieldByName('Address').AsString,1,100);

   Path:=GetSpecialPath(CSIDL_PERSONAL)+'\FileMMO\';
   if not DirectoryExists(Path) then
    CreateDirectory(PChar(Path),nil);

   if  CheckOutlookInstall then
    begin
     try
      Outlook:=GetActiveOleObject('Outlook.Application') ;
     except
      Outlook:=CreateOleObject('Outlook.Application') ;
     end
    end
   else
    begin
     RichEdit1.Lines.Add('Outlook не установлен. ќтправл€йте файлы самосто€тельно.');
     RichEdit1.Lines.Add('');
    end;

   while not quNaklR.Eof do
    begin
    try
     AssignFile(f,Path+ quNaklRNaklNo.asString+'_'+quNaklRNom.asString+'.mmo');
     Rewrite(f);
     Writeln(f,'–ј—’ќƒЌјя_Ќј ЋјƒЌјя'+#09+OKPO+#09+quNaklROKPO.asString+#09+'верси€_3');
     Writeln(f,quNaklRNom.asString+#09+quNaklRDateNakl.asString+#09+quNaklRNalogNom.asString+#09+SelfName+#09+NameBank+#09+
               RS+#09+MFO+#09+Phone+#09+Address+#09+#09+#09+quNaklRSumWithoutNDS.asString+#09+quNaklRSumma.asString+#09+
               quNaklRDateOpl.asString+#09+'1'+#09+'1'+#09+IntToStr(FormDecimal));
     Writeln(f,quNaklRAddress.AsString);
     quRashod.Close;
     quRashod.ParamByName('NaklNo').AsInteger:=quNaklRNaklNo.AsInteger;
     quRashod.Open;
     quRashod.First;
     while not quRashod.Eof do
      begin
      Writeln(f,quRashodTovarNo.asString+#09+quRashodNameTovar.asString+#09+#09+#09+quRashodCodeUKT.asString+#09+#09+#09+#09+
                quRashodTipNDSValue.asString+#09+#09+ quRashodBarCode.asString +#09+quRashodSertificat.asString+#09+#09+#09+
                quRashodEdIzm.asString+#09+quRashodKol.asString+#09+#09+#09+#09+quRashodPriceOut.asString+#09+Format('%0.'+IntToStr(FormDecimal)+'f',[quRashodSumma.asFloat]));
      quRashod.Next;
      end;

     CloseFile(f);
     RichEdit1.Lines.Add('—формирован файл '+Path+ quNaklRNaklNo.asString+'_'+quNaklRNom.asString+'.mmo');

    except
     RichEdit1.Lines.Add('ќшибка формировани€ файла '+Path+ quNaklRNaklNo.asString+'_'+quNaklRNom.asString+'.mmo');
    end;

    try
     if quNaklREMail.AsString <> ''
      then
       begin
        if  CheckOutlookInstall() then
         begin
          MailItem := Outlook.CreateItem(olMailItem) ;
          MailItem.Body := '';
          MailItem.Subject := 'расходна€ накладна€ є '+quNaklRNom.asString;
          MailItem.Attachments.Add(Path+ quNaklRNaklNo.asString+'_'+quNaklRNom.asString+'.mmo') ;
          MailItem.Recipients.Add(quNaklREMail.AsString) ;
          MailItem.Send;
         end;
         RichEdit1.Lines.Add('‘айл отправлен '+Path+ quNaklRNaklNo.asString+'_'+quNaklRNom.asString+'.mmo');
       end
      else
       RichEdit1.Lines.Add('ќтсутсвует адрес у клиента '+quNaklRName.AsString+'. ‘айл не отправлен: '+Path+ quNaklRNaklNo.asString+'_'+quNaklRNom.asString+'.mmo');
    except
     RichEdit1.Lines.Add('ќшибка отправки файла '+Path+ quNaklRNaklNo.asString+'_'+quNaklRNom.asString+'.mmo');
    end;

    RichEdit1.Lines.Add('');
    quNaklR.Next;
    end;

  end;


 finally
 Outlook := Unassigned;
 fmExportMMO.ShowModal;

 dmDataModule.quGetPost.Close;
 fmExportMMO.quNaklR.Close;
 fmExportMMO.quRashod.Close;
// fmStoreCheckReport0.quStoreCheck.Close;
 fmExportMMO.Free;
 end;
end;

procedure ViewList(MessageList: TStringList);
var i:integer;
begin
 fmExportMMO:=TfmExportMMO.Create(Application);
 try
 fmExportMMO.Caption:= 'Ёкспорт EDI';
 fmExportMMO.RichEdit1.SelStart:=0;
 for i:=0 to MessageList.Count -1 do
  begin
   if Pos('успешно',MessageList[i]) = 0 then
    fmExportMMO.RichEdit1.SelAttributes.Color:= clRed
   else
    fmExportMMO.RichEdit1.SelAttributes.Color:=clGreen;
   fmExportMMO.RichEdit1.Lines.Add(MessageList[i]);
  end;
 fmExportMMO.ShowModal;
 finally
 fmExportMMO.Free
 end;
end;

end.
