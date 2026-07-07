unit EditPereocenka0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, Mask, DBCtrls, Db, Grids, DBGrids;


type
  TfmEditPereocenka = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deNameTovar: TDBEdit;
    Label1: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    deLastPriceIn: TDBEdit;
    Label10: TLabel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Label15: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPereocenka: TfmEditPereocenka;
  procedure EditPereocenka;
implementation

uses Pereocenka0, data, DateUtils;

{$R *.DFM}
procedure EditPereocenka;
const
 StepBase=35;
var
 CurrentTop,Step:integer;
 Koeff: double;
begin
 fmEditPereocenka:=TfmEditPereocenka.Create(Application);
 try
 dmDataModule.quColnPrice.Open;


 if {(fmPereocenka.quOstatokTip.AsInteger=1) or} (not fmPereocenka.acShowSurPrice.Checked) then
  begin
   fmEditPereocenka.Label8.Visible:=False;
  end;

 //Динамическое добавление DataEdit-ов
{ if screen.Width/ screen.Height > 1.34 then
  begin
   Koeff:= 1.23;
   fmEditPereocenka.Font.Name:='Microsoft Sans Serif';
  end
 else
  begin
   Koeff:=1;
//   fmEditPereocenka.Font.Name:='MS Sans Serif';
  end;}
 Koeff:=1;
 Step:= Trunc(StepBase*Koeff);
 CurrentTop:= fmEditPereocenka.label6.Top+fmEditPereocenka.label6.Height+3; //64;//400;
 fmEditPereocenka.Bevel1.Top:= CurrentTop+ Step*4 -7 ;
 fmEditPereocenka.Bevel2.Top:= fmEditPereocenka.Bevel1.Top+ Step*3;

 dmDataModule.quColnPrice.First;
 while not dmDataModule.quColnPrice.Eof do
  begin
   if dmDataModule.quColnPriceColnPriceNo.AsInteger>=0 then
    begin
     //старая цена
     with TDBEdit.Create(fmEditPereocenka) do
      begin
       Parent:=fmEditPereocenka.Panel1;
       Top:=CurrentTop;
       Width:=81;
       Left:=24;
       DataSource:=fmPereocenka.dsOstatok;
       DataField:='Price'+dmDataModule.quColnPriceColnPriceNo.AsString+'Old';
       ReadOnly:=True;
       Color:=clBtnFace;
       TabStop:=False;
      end;
     //название цены
     with TLabel.Create(fmEditPereocenka) do
      begin
       Parent:=fmEditPereocenka.Panel1;
       Top:=CurrentTop;
       Left:=120;
       Caption:=dmDataModule.quColnPriceColnPriceName.AsString;
      end;
    //новая цена
     with TDBEdit.Create(fmEditPereocenka) do
      begin
       Parent:=fmEditPereocenka.Panel1;
       Top:=CurrentTop;
       Width:=Trunc(Koeff*81);
       Left:=192;
       DataSource:=fmPereocenka.dsOstatok;
       DataField:='Price'+dmDataModule.quColnPriceColnPriceNo.AsString+'New';
      end;
    //%
     with TDBEdit.Create(fmEditPereocenka) do
      begin
       Parent:=fmEditPereocenka.Panel1;
       Top:=CurrentTop;
       Width:=Trunc(Koeff*49);
       Left:=fmEditPereocenka.label6.left; //296;
       DataSource:=fmPereocenka.dsOstatok;
       DataField:='Percent'+dmDataModule.quColnPriceColnPriceNo.AsString;
      end;
     //наценка
     with TDBEdit.Create(fmEditPereocenka) do
      begin
       Parent:=fmEditPereocenka.Panel1;
       Top:=CurrentTop;
       Width:=Trunc(Koeff*49);
       Left:=fmEditPereocenka.label9.left;//368;
       DataSource:=fmPereocenka.dsOstatok;
       DataField:='Nacenka'+dmDataModule.quColnPriceColnPriceNo.AsString;
       TabStop:=False;
      end;
     //цена без НДС
     with TDBEdit.Create(fmEditPereocenka) do
      begin
       Parent:=fmEditPereocenka.Panel1;
       Top:=CurrentTop;
       Width:=Trunc(Koeff*81);
       Left:=fmEditPereocenka.label15.left;//448;
       DataSource:=fmPereocenka.dsOstatok;
       DataField:='PriceWithoutNDS'+dmDataModule.quColnPriceColnPriceNo.AsString;
       TabStop:=False;
      end;
    //:) цена
    if {(fmPereocenka.quOstatokTip.AsInteger<>1) and }(fmPereocenka.acShowSurPrice.Checked) then
     begin
      with TDBEdit.Create(fmEditPereocenka) do
       begin
        Parent:=fmEditPereocenka.Panel1;
        Top:=CurrentTop;
        Width:=Trunc(Koeff*81);
        Left:=fmEditPereocenka.label8.left;//544;
        DataSource:=fmPereocenka.dsOstatok;
        DataField:='SurPrice'+dmDataModule.quColnPriceColnPriceNo.AsString+'New';
       end;
     end;

     Inc(CurrentTop,Step);     // !!!!!
    end;
   dmDataModule.quColnPrice.Next;
  end;

  //showMessage(IntToStr(screen.height)+'x'+IntToStr(screen.width) );

 if fmEditPereocenka.ShowModal=mrOk then
  begin
   if fmPereocenka.quOstatok.State=dsEdit then
    fmPereocenka.quOstatok.Post;
  end
 else
  begin
   if fmPereocenka.quOstatok.State=dsEdit then
    fmPereocenka.quOstatok.Cancel;
  end;
 finally
 fmEditPereocenka.Free;
 end;
end;

end.
