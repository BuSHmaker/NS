unit LoadFromCSV0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, ActnList, ComCtrls, ToolWin, DB, DBGridEh,
  {ZAbstractRODataset, ZAbstractDataset, ZDataset,} RxMemDS, ADODB;

type
  TfmLoadFromCSV = class(TForm)
    OpenDialog1: TOpenDialog;
    ToolBar1: TToolBar;
    ToolButton3: TToolButton;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    acPrintGrid: TAction;
    acLoadOrders: TAction;
    DBGridEh1: TDBGridEh;
    dsLine: TDataSource;
    quLine: TRxMemoryData;
    quLineDate: TStringField;
    quLineNom: TStringField;
    quLinePostName: TStringField;
    quLinePostNo: TStringField;
    quLinePostGLN: TStringField;
    quLineAddress: TStringField;
    quLineAddressNo: TStringField;
    quLineAddressGLN: TStringField;
    quLineNameTovar: TStringField;
    quLineArticul: TStringField;
    quLineBarCode: TStringField;
    quLineKol: TStringField;
    quWork: TADOQuery;
    ADOConnection: TADOConnection;
    spOrderM: TADOStoredProc;
    procedure acExitExecute(Sender: TObject);
    procedure acLoadOrdersExecute(Sender: TObject);
  private
    { Private declarations }
     procedure InsTovars(ZakazNo:integer);

  public
    { Public declarations }
  end;

var
  fmLoadFromCSV: TfmLoadFromCSV;
  procedure LoadFromCSV;

implementation
 uses data,IniFiles, StrUtils;

{$R *.dfm}

procedure LoadFromCSV;
var f: TextFile;
    s1, s2: string;
    i, j: integer;
    separator: char;
begin
 fmLoadFromCSV:=TfmLoadFromCSV.Create(Application);
 with  fmLoadFromCSV do
  begin
   try
   separator := ';';
   i := 0;
   quLine.Open;
   if OpenDialog1.Execute then
    begin
     AssignFile (f, OpenDialog1.FileName);
     if TTextRec(F).Mode <> fmClosed then
      begin
       ShowMessage('Этот файл уже открыт. Закройте файл и повторите попытку');
       exit;
      end;
     {$I-}
     Reset(f);
     {$I+}
     if IOresult <> 0 then
      begin
       MessageDlg( 'Ошибка доступа к файлу ' +OpenDialog1.FileName , mtError, [mbOk], 0);
       exit;
      end;

     while not eof(f) do
       begin
        readln (f, s1);
        s1:= StringReplace(s1,'";"',',',[ rfReplaceAll, rfIgnoreCase ]);
        j := 0;
        quLine.Append;
        while pos(separator, s1)<>0 do
         begin
          s2 := copy(s1,1,pos(separator, s1)-1);
          quLine.Fields[j].AsString := s2 ;
          j := j + 1;
          delete (s1, 1, pos(separator, S1));
         end;
        if pos (separator, s1)=0 then
          quLine.Fields[j].AsString := s1;
        quLine.Post;
       end;

  //   for i:=0 to DBGridEh1.Columns.Count-1 do
  //     DBGridEh1.Columns[i].AutoFitColWidth := true;
     quLine.First;     quLine.Delete;    // удаление строки с названиями колонок
     CloseFile(f);
     fmLoadFromCSV.ShowModal;
   end;

   finally
   quLine.Close;
//   {$I-}
//   CloseFile(f);
//   {$I+}
   fmLoadFromCSV.close;
   end;
  end
end;

procedure TfmLoadFromCSV.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmLoadFromCSV.acLoadOrdersExecute(Sender: TObject);
var
 CurOrderNo: string ;
 ZakazNo,PostNo,AddressNo :integer;
 CountNewOrder, CountUpdateOrder: integer;
 Ini:TIniFile;
begin
 try
 CountNewOrder:=0;
 CountUpdateOrder:=0;
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 ADOConnection.DefaultDatabase := Ini.ReadString('Options','AliasName','NS');
 ADOConnection.ConnectionString :='Provider=SQLOLEDB.1;Password='+GetGP+';Persist Security Info=True;User ID='+GetGL+';'+
 'Initial Catalog='+Ini.ReadString('Options','AliasName','NS')+';Data Source='+Ini.ReadString('Options','Server','XEON');

 ADOConnection.Open;

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT TovarNo FROM Tovar WHERE TovarNo=-1 ');
 quWork.Open;
 if quWork.RecordCount = 0 then  begin
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('INSERT INTO Tovar(TovarNo,NameTovar,Tip,BarCode,TipNDS) VALUES(-1,''ПРЕДОПЛАТА'',1,''ПРЕДОПЛАТА'',1)') ;
  quWork.ExecSQL;
 end;
 quWork.Close;

 if quLine.RecordCount = 0 then exit;

 CurOrderNo:='';
 quLine.First;
 while not quLine.Eof do
  begin
   if (quLineNom.AsString <> '') and (quLinePostGLN.AsString <> '') then
    begin
     if (quLineNom.AsString <> CurOrderNo) then // новый заказ в файле
      begin
       CurOrderNo :=quLineNom.AsString;

       quWork.Close;
       quWork.SQL.Clear;
       quWork.SQL.Add('SELECT PostNo FROM Post WHERE ISNULL(GLNPost,'''') <> '''' and ISNULL(GLNPost,'''') =:GlnPost  ');
       quWork.Parameters.FindParam('GlnPost').Value:=quLinePostGLN.asString;
       quWork.Open;
       if quWork.RecordCount > 0 then
        begin
         quWork.First;
         PostNo := quWork.FieldValues['PostNo'];

         quWork.Close;
         quWork.SQL.Clear;
         quWork.SQL.Add('SELECT AddressNo FROM AddressPost WHERE PostNo= :PostNo and ISNULL(GLNAddress,'''') <> '''' and ISNULL(GLNAddress,'''') =:GlnAddress  ');
         quWork.Parameters.FindParam('GlnAddress').Value:=quLineAddressGLN.asString;
         quWork.Parameters.FindParam('PostNo').Value:=  PostNo;
         quWork.Open;
         if quWork.RecordCount > 0 then
          begin
           quWork.First;
           AddressNo := quWork.FieldValues['AddressNo'];
          end
         else
          begin
           AddressNo := 1;
           PostNo := 1;
          End

        end
       else
        begin
         PostNo := 1;
         AddressNo:=1;
        end;


       quWork.Close;
       quWork.SQL.Clear;
       quWork.SQL.Add('SELECT OrderM.NaklNo, ISNULL(NaklR.NaklNo,0) NaklRNo '+
                      'FROM OrderM left Outer join NaklR on NaklR.OrderNo = OrderM.NaklNo '+
                      'WHERE  EdiOrderNumber= :EdiOrderNumber  and DATEDIFF(year,OrderM.DateNakl,:DateOrder)=0');
       quWork.Parameters.FindParam('DateOrder').Value:=quLineDate.AsDateTime;
       quWork.Parameters.FindParam('EdiOrderNumber').Value:=CurOrderNo;
       quWork.Open;
       if quWork.RecordCount > 0 then  begin // заказ уже существует
         quWork.First;
         if quWork.FieldValues['NaklRNo'] =0 then begin  // из заказа еще не сформирована расходная накладная
           // обновление некоторых полей заказа
           inc(CountUpdateOrder);
           ZakaZNo:= quWork.FieldValues['NaklNo'];
           quWork.Close;
           quWork.SQL.Clear;
           quWork.SQL.Add('UPDATE OrderM SET IsReady=0, DateNakl= :DateNakl, EdiOrderDate= :EdiOrderDate WHERE NaklNo= :NaklNo');
           quWork.Parameters.FindParam('DateNakl').Value:= quLineDate.AsDateTime;;
           quWork.Parameters.FindParam('EdiOrderDate').Value:= quLineDate.AsDateTime;;
           quWork.Parameters.FindParam('NaklNo').Value:=ZakazNo;
           quWork.ExecSQL;

           //удаление всех товаров из заказа
           quWork.Close;
           quWork.SQL.Clear;
           quWork.SQL.Add('DELETE FROM OrderD WHERE NaklNo= :NaklNo');
           quWork.Parameters.FindParam('NaklNo').Value:=ZakazNo;
           quWork.ExecSQL;     
         end ;
       end
        else
         begin // новый заказ
           inc(CountNewOrder);
           spOrderM.Close;
           spOrderM.Parameters.FindParam('@DateInsert').Value:= Date;
           spOrderM.Parameters.FindParam('@PostNo').Value    := PostNo;
           spOrderM.Parameters.FindParam('@AddressNo').Value := AddressNo;
           spOrderM.Parameters.FindParam('@Buh').Value       := 2;
           spOrderM.Parameters.FindParam('@Tara').Value      := 1;
           spOrderM.Parameters.FindParam('@SotrudNo').Value  := 1;
           spOrderM.Parameters.FindParam('@TipNo').Value     := 4; // заказы из EDI
           spOrderM.Open;
           ZakazNo:=spOrderM.FieldValues['ZakazNo'];

           quWork.Close;
           quWork.SQL.Clear;
           quWork.SQL.Add('UPDATE OrderM SET EdiOrderNumber=:EdiOrderNumber,DateNakl=:DateNakl,EdiOrderDate=:EdiOrderDate, Spravka= :Spravka WHERE NaklNo=:NaklNo');
           quWork.Parameters.FindParam('EdiOrderNumber').Value:=quLineNom.AsString;
           quWork.Parameters.FindParam('EdiOrderDate').Value:= quLineDate.AsDateTime;
           quWork.Parameters.FindParam('DateNakl').Value:= quLineDate.AsDateTime;
           quWork.Parameters.FindParam('NaklNo').Value:= ZakazNo;
           quWork.Parameters.FindParam('Spravka').Value:=quLineNom.AsString;
           quWork.ExecSQL;

         end;  // новый заказ
      end; //if (quLineNom.AsString <> CurOrderNo)

      // добавление товара  в заказ
      InsTovars(ZakazNo);

    end; //if (quLineNom.AsString <> '') and (quLinePostGLN.AsString <> '')

   quLine.Next;
  end; //quLine.Eof do
  ShowMessage('Создано новых заказов: '+IntToStr(CountNewOrder)+chr(13)+chr(10)+'Обновлено существующих заказов: '+IntToStr(CountUpdateOrder) );


 finally
 quLine.First;
 ADOConnection.Close;
 end;
end;

procedure TfmLoadFromCSV.InsTovars(ZakazNo:integer);
var
 TovarNo,TovarTip, ColnPrice, RasNo: integer;
 pOut, sOut: double;
 TmpStr1, TmpStr2:string;

begin
  try
   /////////////////////////////////////////
   // поиск товара по штрих-коду или артикулу покупателя
   TovarNo := -1;
   quWork.Close;
   quWork.Parameters.Clear;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT distinct Tovar.TovarNo, NameTovar '+
                  'FROM Tovar left outer join BarCodeAdd on Tovar.TovarNo = BarCodeAdd.TovarNo '+
                  'WHERE Tovar.BarCode=:BarCode1 or BarCodeAdd.BarCode=:BarCode2 ');
   quWork.Parameters.FindParam('BarCode1').Value:= quLineBarCode.AsString;
   quWork.Parameters.FindParam('BarCode2').Value:= quLineBarCode.AsString;
   quWork.Open;
   if quWork.RecordCount > 0 then    // позиция по штрих-коду найдена
    begin
     TovarNo:=quWork.FieldValues['TovarNo'];
     // запись артикула покупателя (если есть) в таблицу TovarArticle (артикулов покупателей)
   {  if (mdOrderDArticul.AsString <> '') and (PostNo > 0 ) then
      begin
       quWork.Close;
       quWork.Parameters.Clear;
       quWork.SQL.Clear;
       quWork.SQL.Add('SELECT Article FROM TovarArticle WHERE PostNo= :PostNo and TovarNo= :TovarNo');
       quWork.Parameters.FindParam('PostNo').Value:= PostNo;
       quWork.Parameters.FindParam('TovarNo').Value:= mdOrderDTovarNo.AsInteger;
       quWork.Open;
       if (quWork.RecordCount >0)  then // артикул уже существует
         begin
         if (quWork.FieldValues['Article'] <> mdOrderDArticul.AsString) then //и не равен новому из файла
          begin
           quWork.Close;
           quWork.Parameters.Clear;
           quWork.SQL.Clear;
           quWork.SQL.Add('UPDATE TovarArticle SET Article= :Article WHERE PostNo= :PostNo and TovarNo= :TovarNo');
           quWork.Parameters.FindParam('PostNo').Value:= PostNo;
           quWork.Parameters.FindParam('TovarNo').Value:= mdOrderDTovarNo.AsInteger;
           quWork.Parameters.FindParam('Article').Value:= mdOrderDArticul.AsString;
           quWork.ExecSQL;
          end;
         end
       else // добавить новый артикул
        begin
         quWork.Close;
         quWork.Parameters.Clear;
         quWork.SQL.Clear;
         quWork.SQL.Add('INSERT INTO TovarArticle (TovarNo,PostNo,Article) VALUES(:TovarNo,:PostNo,:Article)');
         quWork.Parameters.FindParam('PostNo').Value:= PostNo;
         quWork.Parameters.FindParam('TovarNo').Value:= mdOrderDTovarNo.AsInteger;
         quWork.Parameters.FindParam('Article').Value:= mdOrderDArticul.AsString;
         quWork.ExecSQL;
        end;
      end; }
    end
   else                              // попытка поиска позиции по артикулу покупателя
    begin
       quWork.Close;
       quWork.Parameters.Clear;
       quWork.SQL.Clear;
       quWork.SQL.Add('SELECT Top 1 Tovar.TovarNo, NameTovar FROM Tovar, TovarArticle TA '+
                      'WHERE Tovar.TovarNo = TA.TovarNo and TA.PostNo = :PostNo and TA.Article = :Article ');
       quWork.Parameters.FindParam('Article').Value:= quLineArticul.AsString;
       quWork.Parameters.FindParam('PostNo').Value:= 185; // код Молочной Слободы в базе Фреш
       quWork.Open;
       if quWork.RecordCount > 0 then    // позиция по артикулу покупателя найдена
        begin
         TovarNo:=quWork.FieldValues['TovarNo'];
        end
    end;

   /////////////////////////////////////////

  {   if TovarNo > 0 then
      begin
       // определяем цены
       spGetPriceOutForPost.Close;
       spGetPriceOutForPost.Parameters.FindParam('@PostNo').Value:=  mdOrderMPostNo.AsInteger;
       spGetPriceOutForPost.Parameters.FindParam('@TovarNo').Value:= mdOrderDTovarNo.AsInteger;
       spGetPriceOutForPost.Open;
       pOut:= spGetPriceOutForPost.FieldValues['PriceOut'];
       sOut:= spGetPriceOutForPost.FieldValues['SurPrice'];
       TovarTip:=spGetPriceOutForPost.FieldValues['Tip'];
       ColnPrice:= spGetPriceOutForPost.FieldValues['ColnPrice'];
      end
     else   }
      begin
       pOut:=1;
       sOut:=1;
       TovarTip:=1;
       ColnPrice:=1;
      end;

     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select Max(RasNo) RasNo from OrderD WHERE NaklNo = :OrderNo');
     quWork.Parameters.FindParam('OrderNo').Value := ZakazNo;  
     quWork.Open;
     RasNo:=quWork.FieldByName('RasNo').AsInteger+1;
     quWork.Close;

     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT	INTO OrderD	'+
                    '(NaklNo,RasNo,Kol,KolB,KolToNakl,KolToNaklB,TovarNo,TovarTip,ColnPrice,PriceOut,SurPrice) '+
                    'VALUES '+
                    '(:NaklNo,:RasNo,:Kol,:KolB,:KolToNakl,:KolToNaklB,:TovarNo,:TovarTip,:ColnPrice,:PriceOut,:SurPrice)');
     quWork.Parameters.FindParam('NaklNo').Value    := ZakazNo;
     quWork.Parameters.FindParam('RasNo').Value     := RasNo;

   //  ShowMessage(SysUtils.DecimalSeparator);
     TmpStr1:=AnsiReplaceStr(quLineKol.AsString, '.', SysUtils.DecimalSeparator);
     TmpStr2:=AnsiReplaceStr(TmpStr1, ',', SysUtils.DecimalSeparator);
     quWork.Parameters.FindParam('Kol').Value       := TmpStr2; //mdOrderDKol.AsCurrency;
     quWork.Parameters.FindParam('KolB').Value      := 0;
     quWork.Parameters.FindParam('KolToNakl').Value := TmpStr2; //mdOrderDKol.AsCurrency;
     quWork.Parameters.FindParam('KolToNaklB').Value:= 0;
     quWork.Parameters.FindParam('TovarNo').Value   := TovarNo;
     quWork.Parameters.FindParam('TovarTip').Value  := TovarTip;
     quWork.Parameters.FindParam('ColnPrice').Value := ColnPrice;
     quWork.Parameters.FindParam('PriceOut').Value  := pOut;
     quWork.Parameters.FindParam('SurPrice').Value  := sOut;
     quWork.ExecSQL;


  finally
  quWork.Close;
  //spGetPriceOutForPost.Close;
  end;
end;

end.
