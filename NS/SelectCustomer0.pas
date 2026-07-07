unit SelectCustomer0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl,
  CheckLst, frxClass, frxDBSet, Mask, ToolEdit, CurrEdit;

type
  TfmSelectCustomer = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    bbSelectCompany: TBitBtn;
    quCompany: TRxQuery;
    dsCompany: TDataSource;
    RxDBGrid1: TRxDBGrid;
    CheckListBox1: TCheckListBox;
    bbSelect: TBitBtn;
    quPost: TRxQuery;
    dsPost: TDataSource;
    frxDBPost: TfrxDBDataset;
    bbExit: TBitBtn;
    quPostPostNo: TSmallintField;
    quPostName: TStringField;
    quPostNameLong: TStringField;
    quPostDayDelayKassa: TSmallintField;
    quPostDayDelayBank: TSmallintField;
    quCompanyCompanyName: TStringField;
    quCompanyCompanyNo: TSmallintField;
    UpdateSQL1: TUpdateSQL;
    cbKassa: TCheckBox;
    ceDayDelayKASSA: TCurrencyEdit;
    cbBank: TCheckBox;
    ceDayDelayBank: TCurrencyEdit;
    frxReport1: TfrxReport;
    procedure bbSelectCompanyClick(Sender: TObject);
    procedure bbSelectClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbKassaClick(Sender: TObject);
    procedure cbBankClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectCustomer: TfmSelectCustomer;
  procedure SelectCustomer;
implementation

uses SelectCompany0, data;

{$R *.DFM}

procedure SelectCustomer;
begin
 fmSelectCustomer:=TfmSelectCustomer.Create(Application);
 try
 with fmSelectCustomer do
  begin
   cbBankClick(nil);
   cbKassaClick(nil);
   dmDataModule.quColnPrice.Open;
   dmDataModule.quColnPrice.First;
   while not dmDataModule.quColnPrice.Eof do
    begin
     if dmDataModule.quColnPriceColnPriceNo.AsInteger<>-1 then
      begin
       CheckListBox1.Items.AddObject(dmDataModule.quColnPriceColnPriceName.AsString,TObject(dmDataModule.quColnPriceColnPriceNo.AsInteger));
      end; 
     dmDataModule.quColnPrice.Next;
    end;
  end;
 fmSelectCustomer.ShowModal;
 finally
 fmSelectCustomer.Free;
 end;
end;

procedure TfmSelectCustomer.bbSelectCompanyClick(Sender: TObject);
var
 S:string;
begin
 S:=SelectCompany;
 if S<>'' then
  begin
   quCompany.Close;
   quCompany.MacroByName('Companyes').AsString:=S;
   quCompany.Open;
  end;
end;

procedure TfmSelectCustomer.bbSelectClick(Sender: TObject);
var
 S,Companyes,Where:string;
 i:integer;
begin
 S:='';
 for i:=0 to CheckListBox1.Items.Count-1 do
  begin
   if CheckListBox1.Checked[i] then
    S:=S+IntToStr(Integer(CheckListBox1.Items.Objects[i]))+',';
  end;
 if Length(S)>0 then
  begin
   S:='('+S;
   S[Length(S)]:=')';
  end
 else
  begin
   ShowMessage('Не указана ни одна из колонок!');
   exit;
  end;

 if quCompany.IsEmpty then
  begin
   ShowMessage('Не указан ни один производитель!');
   exit;
  end
 else
  begin
   Companyes:='';;
   quCompany.First;
   while not quCompany.Eof do
    begin
     Companyes:=Companyes+quCompanyCompanyNo.AsString+',';
     quCompany.Next;
    end;
   if Length(Companyes)>0 then
    begin
     Companyes:='('+Companyes;
     Companyes[Length(Companyes)]:=')';
    end;
  end;

 where:='0=0';
 if cbKassa.Checked then
  where:=where+'and Post.DayDelayKassa<>'+FloatToStr(ceDayDelayKASSA.Value);

 if cbBank.Checked then
  where:=where+'and Post.DayDelayBank<>'+FloatToStr(ceDayDelayBank.Value);

 quPost.Close;
 quPost.MacroByName('_where').AsString:=Where;
 quPost.MacroByName('Companyes').AsString:=Companyes;
 quPost.MacroByName('ColnPrice').AsString:=S;
 quPost.Open;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'SelectCustomer0.fr3');
 frxReport1.ShowReport;
 quPost.Close;
end;

procedure TfmSelectCustomer.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             Key:=0;
             if Application.MessageBox('Вы уверены?','Архив',MB_YESNO)=IDYES then
              begin
               quCompany.Delete;
              end;
            end;
 end;
end;

procedure TfmSelectCustomer.cbKassaClick(Sender: TObject);
begin
 ceDayDelayKASSA.Enabled:=cbKassa.Checked;
end;

procedure TfmSelectCustomer.cbBankClick(Sender: TObject);
begin
 ceDayDelayBank.Enabled:=cbBank.Checked;
end;

end.
