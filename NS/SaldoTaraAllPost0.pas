unit SaldoTaraAllPost0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ToolWin, Menus, DB, DBTables, RxQuery,
  Grids, DBGrids, RXDBCtrl, DBGridEh, frxClass, frxDBSet, frxExportXLS;

type
  TfmSaldoTaraAllPost = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    GroupBox1: TGroupBox;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    GroupBox2: TGroupBox;
    cbReturn: TCheckBox;
    cbSale: TCheckBox;
    GroupBox3: TGroupBox;
    cbSaldoBegin: TCheckBox;
    cbMotion: TCheckBox;
    cbSaldoEnd: TCheckBox;
    cbSaldoNotZero: TCheckBox;
    GroupBox5: TGroupBox;
    quTara: TRxQuery;
    quTaraTaraNo: TSmallintField;
    quTaraNameTara: TStringField;
    quTaraCheckTara: TBooleanField;
    dsTara: TDataSource;
    DBGridEh1: TDBGridEh;
    UpdateSQL1: TUpdateSQL;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    spTaraFullSaldo: TStoredProc;
    frxDBTaraFullSaldo: TfrxDBDataset;
    dsTaraFullSaldo: TDataSource;
    frxReport1: TfrxReport;
    procedure ToolButton3Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure Printreport(Mode:byte);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSaldoTaraAllPost: TfmSaldoTaraAllPost;
  procedure SaldoTaraAllPost;

implementation
uses IUtils,Data;
{$R *.dfm}

procedure SaldoTaraAllPost;
var Year,Month,Day:word;
begin
 fmSaldoTaraAllPost:=TfmSaldoTaraAllPost.Create(Application);
 try
 with fmSaldoTaraAllPost do
  begin
   DecodeDate(Date(),Year,Month,Day);
   DateTimePicker1.Date:= EncodeDate(Year,Month,1);
   DateTimePicker2.Date:= EncodeDate(Year,Month+1,1)-1 ;
   cbReturn.Checked:= true;
   cbSale.Checked  := true;
   cbSaldoBegin.Checked := true;
   cbMotion.Checked := true;
   quTara.Open;
   ShowModal;
  end;
 finally
 fmSaldoTaraAllPost.Free;
 end;
end;

procedure TfmSaldoTaraAllPost.ToolButton3Click(Sender: TObject);
begin
 Close;
end;

procedure TfmSaldoTaraAllPost.N1Click(Sender: TObject);
begin
 PrintReport(0);
end;

procedure TfmSaldoTaraAllPost.N2Click(Sender: TObject);
begin
 PrintReport(1);
end;

procedure  TfmSaldoTaraAllPost.PrintReport(Mode:byte) ;
var TipTara,TipTaraV,TipTaraP,StrTara: string;
    SaldoBegin,SaldoEnd,SaldoMotion:boolean;
begin
 try
 TipTaraV := '0';
 TipTaraP := '0';
 if cbReturn.Checked then TipTaraV := '1';
 if cbSale.Checked   then TipTaraP := '1';
 TipTara := TipTaraV + TipTaraP;
 if (TipTara = '00') then
  begin
   ShowMessage('Не задан тип тары');
   exit;
  end;

 StrTara := '(';
 quTara.First;
 while not quTara.Eof do
  begin
   if quTaraCheckTara.AsBoolean then
    StrTara:=StrTara+ quTaraTaraNo.AsString + ',';
   quTara.Next;
  end;
 if StrTara <> '(' then
  begin
   Delete( StrTara,length(StrTara),1);
   StrTara:=StrTara+')';
  end
 else
  begin
   ShowMessage('Не задана ни одна позиция тары');
   exit;
  end;

//    ShowMessage(StrTara);
 SaldoBegin :=false;
 SaldoEnd   :=false;
 SaldoMotion:=false;
 if cbSaldoBegin.Checked then SaldoBegin :=true;
 if cbSaldoEnd.Checked   then SaldoEnd   :=true;
 if cbMotion.Checked     then SaldoMotion :=true;

 spTaraFullSaldo.Close;
 spTaraFullSaldo.ParamByName('@DateBegin').AsDate:=DateTimePicker1.Date;
 spTaraFullSaldo.ParamByName('@DateEnd').AsDate:=DateTimePicker2.Date;
 spTaraFullSaldo.ParamByName('@TipTara').AsString:=TipTara;
 spTaraFullSaldo.ParamByName('@Tara').AsString:=StrTara;
 spTaraFullSaldo.ParamByName('@SaldoBegin').asBoolean:=SaldoBegin;
 spTaraFullSaldo.ParamByName('@SaldoEnd').asBoolean:=SaldoEnd;
 spTaraFullSaldo.ParamByName('@Motion').asBoolean:=SaldoMotion;
 spTaraFullSaldo.ParamByName('@OnlyNotZeroSaldoEnd').asBoolean:=cbSaldoNotZero.Checked;
 spTaraFullSaldo.ParamByName('@Mode').AsInteger :=Mode;
 spTaraFullSaldo.Open;

 ChDir(ExtractFilePath(ParamStr(0)));
 if Mode=0 then
  frxReport1.LoadFromFile(PathFR3+'TaraFullsaldoPost0.fr3');
 if Mode=1 then
  frxReport1.LoadFromFile(PathFR3+'TaraFullsaldoAddressPost0.fr3');
 frxReport1.ShowReport;
 finally
 spTaraFullSaldo.Close
 end;
 //CreateAndShowExcel('Сальдо по всем партнерам ','123',spTaraFullSaldo);

end;
end.
