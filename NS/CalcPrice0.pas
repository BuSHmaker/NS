unit CalcPrice0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, ExtCtrls, ActnList, ComCtrls, ToolWin, DB,
  DBTables, RxQuery, DBGrids, RXDBCtrl, StdCtrls, RxDBComb, DBCtrls;

type
  TfmCalcPrice = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acCalc: TAction;
    acExit: TAction;
    Panel1: TPanel;
    quSetColnPrice: TRxQuery;
    dsSetColnPrice: TDataSource;
    UpdateSQL1: TUpdateSQL;
    dsSetPrice: TDataSource;
    DBGridEh1: TDBGridEh;
    quSetColnPriceColnPriceNo: TSmallintField;
    quSetColnPriceColnPriceName: TStringField;
    quSetColnPricePercent0: TBCDField;
    quSetColnPriceKeyFields: TIntegerField;
    quSetColnPriceBasePriceName: TStringField;
    quColnPrice: TRxQuery;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    quColnPrice2: TQuery;
    quColnPrice2ColnPriceNo: TSmallintField;
    quColnPrice2ColnPriceName: TStringField;
    quColnPrice2ColnPriceNameShort: TStringField;
    quColnPrice2Formula: TStringField;
    quColnPrice2Order_: TSmallintField;
    quColnPrice2Enabled: TBooleanField;
    dsColnPrice2: TDataSource;
    DBLookupComboBox1: TDBLookupComboBox;
    quPercentColnPrice: TQuery;
    procedure acExitExecute(Sender: TObject);
    procedure acCalcExecute(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure DBLookupComboBox1Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmCalcPrice: TfmCalcPrice;
  procedure CalcPrice;

implementation
uses SetPrice0,EditSetPrice0;
{$R *.dfm}

procedure CalcPrice;
begin
 fmCalcPrice:=TfmCalcPrice.Create(Application);
 try
 with fmCalcPrice do
  begin
   RadioButton1.Checked := true;
   quColnPrice2.Open;
   quColnPrice.Close;
   quColnPrice.ParamByName('DocNo').AsInteger := fmSetPrice.quSetPriceDocNo.AsInteger;
   quColnPrice.Open;
   quSetColnPrice.Close;
   quSetColnPrice.ParamByName('DocNo').AsInteger := fmSetPrice.quSetPriceDocNo.AsInteger;
   quSetColnPrice.Open;

   ShowModal;
  end;
 finally
 fmCalcPrice.quColnPrice2.Close;
 fmCalcPrice.quColnPrice.Close;
 fmCalcPrice.quSetColnPrice.Close;
 fmCalcPrice.Free;
 end;
end;

procedure TfmCalcPrice.acExitExecute(Sender: TObject);
begin
 fmCalcPrice.quSetColnPrice.Close;
 fmCalcPrice.quColnPrice.Close;
 fmCalcPrice.Close;
end;

procedure TfmCalcPrice.acCalcExecute(Sender: TObject);
begin
// ShowMessage('price='+quSetColnPriceColnPriceNo.AsString);
// ShowMessage('basePrice='+quSetColnPriceKeyFields.AsString);
 if RadioButton1.Checked then
  begin
   quSetColnPrice.First;
   while not quSetColnPrice.Eof do
    begin
     if  (quSetColnPriceKeyFields.AsInteger > -100) and (quSetColnPriceKeyFields.AsString <> '') then
      begin
       fmEditSetPrice.spSetPrice.First;
       while not fmEditSetPrice.spSetPrice.Eof do
        begin
         fmEditSetPrice.spSetPrice.Edit;
         fmEditSetPrice.spSetPrice.FieldByName(quSetColnPriceColnPriceNo.AsString).AsCurrency:= fmEditSetPrice.spSetPrice.FieldByName(quSetColnPriceKeyFields.AsString).AsCurrency *(1+quSetColnPricePercent0.AsCurrency/100);
         fmEditSetPrice.spSetPrice.Post;
         fmEditSetPrice.spSetPrice.Next;
        end;

      end;
     quSetColnPrice.Next;
    end;
   fmEditSetPrice.spSetPrice.Close;
   fmEditSetPrice.spSetPrice.Open;
  end;

 if RadioButton2.Checked then
  begin
   quSetColnPrice.First;
   while not quSetColnPrice.Eof do
    begin
     if  (quSetColnPriceKeyFields.AsInteger > -100) and (quSetColnPriceKeyFields.AsString <> '') then
      begin
       fmEditSetPrice.spSetPrice.First;
       while not fmEditSetPrice.spSetPrice.Eof do
        begin
         quPercentColnPrice.Close;
         quPercentColnPrice.SQL.Clear;
         quPercentColnPrice.SQL.Add('SELECT  1+Percent'+quSetColnPriceColnPriceNo.AsString+'/100  as PercentValue '+
                                    'FROM Tovar WHERE TovarNo=:TovarNo ');

         quPercentColnPrice.ParamByName('TovarNo').AsInteger:= fmEditSetPrice.spSetPrice.FieldByName('TovarNo').AsInteger;
         quPercentColnPrice.Open;

         fmEditSetPrice.spSetPrice.Edit;
         fmEditSetPrice.spSetPrice.FieldByName(quSetColnPriceColnPriceNo.AsString).AsCurrency:=fmEditSetPrice.spSetPrice.FieldByName(quSetColnPriceKeyFields.AsString).AsCurrency * quPercentColnPrice.FieldByName('PercentValue').AsCurrency;
         fmEditSetPrice.spSetPrice.Post;
         fmEditSetPrice.spSetPrice.Next;

         quPercentColnPrice.Close;
        end;

      end;
     quSetColnPrice.Next;
    end;
   fmEditSetPrice.spSetPrice.Close;
   fmEditSetPrice.spSetPrice.Open;
  end;

end;

procedure TfmCalcPrice.RadioButton1Click(Sender: TObject);
begin
 DBLookupComboBox1.Enabled := RadioButton2.Checked;
 DBGridEh1.Columns[1].Visible := RadioButton1.Checked;

 quColnPrice.Close;
 quSetColnPrice.Close;
 if RadioButton1.Checked then
   quColnPrice.MacroByName('where').AsString:= ' 0=0'
 else
   if DBLookupComboBox1.KeyValue <> null then
    quColnPrice.MacroByName('where').AsString:= ' ColnPriceNo='+IntToStr(DBLookupComboBox1.KeyValue)
   else
    quColnPrice.MacroByName('where').AsString:= ' 0=1';
 quColnPrice.Open;
 quSetColnPrice.Open;

end;

procedure TfmCalcPrice.DBLookupComboBox1Exit(Sender: TObject);
begin
 if DBLookupComboBox1.KeyValue <> null then
  begin
   quColnPrice.Close;
   quColnPrice.MacroByName('where').AsString:= ' ColnPriceNo='+IntToStr(DBLookupComboBox1.KeyValue);
   quColnPrice.Open;
   quSetColnPrice.Close;
   quSetColnPrice.Open;
  end;

end;

end.
