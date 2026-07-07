unit GetDate0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, Mask;

type
  TfmZapDate = class(TForm)
    Panel1: TPanel;
    mdDate: TMaskEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    mdDate2: TMaskEdit;
    bbPeriod: TBitBtn;
    procedure bbPeriodClick(Sender: TObject);
    procedure mdDateChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure mdDate2Change(Sender: TObject);
  private
    Tip : Byte;
    { Private declarations }
  public
    { Public declarations }
  end;
type TPeriodDate = array [1..2] of tDateTime;
 //Тип для передачи периода дат
var
  fmZapDate: TfmZapDate;
function ZapDate(Tip:integer):TPeriodDate;
implementation

{$R *.DFM}
function ZapDate(Tip:integer):TPeriodDate;
var
 vYear,vMonth,vDay:word;
 OldFormat:string;
{ tip 1-только дата
      2-дата и возможен период
      3-только период
      4-период возможна дата
      5-только период текущая минус месяц
      6-период возможна дата текущая минус месяц
      7-только период текущая минус 2 недели
      8-период возможна дата текущая 2 недели
}
begin
 fmZapDate:=TfmZapDate.Create(Application);
 OldFormat:=SysUtils.ShortDateFormat;
 SysUtils.ShortDateFormat:='dd.mm.yyyy';
 try
 fmZapDate.bbPeriod.Enabled:=(Tip=2) or (Tip=4) or (Tip=6) or (Tip=8);
 fmZapDate.mdDate.Focused;
 fmZapDate.Tip := Tip;
 fmZapDate.mdDate.Text:=(DateToStr(Now));
 fmZapDate.mdDate2.Visible:=Tip>2;
 if fmZapDate.mdDate2.Visible then
  begin
   DecodeDate(Date(),vYear,vMonth,vDay);
   fmZapDate.mdDate.Text:=DateToStr(EncodeDate(vYear,vMonth,1));
   if vMonth=12 then
    begin
     vMonth:=0;
     Inc(vYear)
    end;
   fmZapDate.mdDate2.Text:=DateToStr(EncodeDate(vYear,vMonth+1,1));
   if (Tip = 5) or (Tip = 6) then
    begin
      fmZapDate.mdDate2.Text:= DateToStr(Date());
      fmZapDate.mdDate.Text:= DateToStr(IncMonth(Date(),-1));
    end;
   if (Tip = 7) or (Tip = 8) then
    begin
      fmZapDate.mdDate2.Text:= DateToStr(Date());
      fmZapDate.mdDate.Text:= DateToStr(Date()-14);
    end;
   fmZapDate.bbPeriod.Caption:='&Дата';
   fmZapDate.Caption:='Введите период'
  end else
  begin
   fmZapDate.bbPeriod.Caption:='&Период';
   fmZapDate.Caption:='Введите дату';
  end;

 fmZapDate.ShowModal;

 Result[1]:=0;
 Result[2]:=0;
 if (fmZapDate.ModalResult=mrOk) then
  begin
   try
   Result[1]:=StrToDate(fmZapDate.mdDate.Text);
   if fmZapDate.mdDate2.Visible then
    Result[2]:=StrToDate(fmZapDate.mdDate2.Text)
   else
    Result[2]:=Result[1];
   except
    on EConvertError do MessageDlg('Некорректная дата',mtError,[mbOk],0);
   end;
  end;
 finally
 fmZapDate.Free;
 SysUtils.ShortDateFormat:=OldFormat;
 end;
end;

procedure TfmZapDate.bbPeriodClick(Sender: TObject);
var vYear,vMonth,vDay:word;
begin
 with fmZapDate.mdDate2 do
  begin
   Visible:=Not Visible;
   if Visible then
    begin
     DecodeDate(Date(),vYear,vMonth,vDay);
     fmZapDate.mdDate.Text:=DateToStr(EncodeDate(vYear,vMonth,1));
     if vMonth=12 then
      fmZapDate.mdDate2.Text:=DateToStr(EncodeDate(vYear+1,1,1))
     else
      fmZapDate.mdDate2.Text:=DateToStr(EncodeDate(vYear,vMonth+1,1));
   if (fmZapDate.Tip = 5) or (fmZapDate.Tip = 6) then
    begin
      fmZapDate.mdDate2.Text:= DateToStr(Date());
      fmZapDate.mdDate.Text:= DateToStr(IncMonth(Date(),-1));
    end;
   if (fmZapDate.Tip = 7) or (fmZapDate.Tip = 8) then
    begin
      fmZapDate.mdDate2.Text:= DateToStr(Date());
      fmZapDate.mdDate.Text:= DateToStr(Date()-14);
    end;

     fmZapDate.bbPeriod.Caption:='&Дата';
     fmZapDate.Caption:='Введите период';
    end
   else
    begin
     fmZapDate.mdDate.Text:=(DateToStr(Now));
     fmZapDate.bbPeriod.Caption:='&Период';
     fmZapDate.Caption:='Введите дату';
    end;
  end;
 fmZapDate.ActiveControl:=mdDate;
end;

procedure TfmZapDate.mdDateChange(Sender: TObject);
begin
  if (mdDate.Showing)and(mdDate.SelStart=8)then
   begin
    try
     StrToDate(mdDate.Text);
    except
     mdDate.Clear;
    end;
   end;
end;

procedure TfmZapDate.BitBtn1Click(Sender: TObject);
begin
 try
  StrToDate(mdDate.Text);
 except
  mdDate.Clear;
  ActiveControl:=mdDate;
  exit;
 end;

 if mdDate2.Visible then
  begin
   try
    StrToDate(mdDate2.Text);
   except
    mdDate2.Clear;
    ActiveControl:=mdDate2;
    exit;
   end;
  end;
  // Если нет except-шенов то закрываем форму
  fmZapDate.ModalResult:=mrOK;
end;

procedure TfmZapDate.mdDate2Change(Sender: TObject);
begin
  if (mdDate2.Showing)and(mdDate2.SelStart=8)then
   begin
    try
     StrToDate(mdDate2.Text);
    except
     mdDate2.Clear;
    end;
   end;
end;

end.
