unit EditAvans0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, ComCtrls, Grids, DBGridEh, ActnList,
  ToolWin, DBSumLst, avans0, DBCtrls, StdCtrls, Mask, ExtCtrls, Menus,
  frxClass, frxDBSet;

type
  TAvansRep = class
               Firm             : string;
               OKPOFirm         : string;
               OKPOPostKassa    : string;
               DateAvansString  : string;
               SaldoIn          : double;
               SumRash          : double;
               SumPrih          : double;
               SumOst           : double;
               SumOtch          : double;
               Ostatok          : double;
               Pererashod       : double;
               SumOtchString    : string;
               TitlePlat        : string;
               constructor Create;
               function GetOneLetter(VarName : string) : string;
              end;

  TfmEditAvans = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    ToolButton1: TToolButton;
    DBGridEh1: TDBGridEh;
    HeaderControl2: THeaderControl;
    HeaderControl3: THeaderControl;
    DBGridEh2: TDBGridEh;
    acExit: TAction;
    acAdd: TAction;
    ToolButton2: TToolButton;
    acDel: TAction;
    acEdit: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    acRefresh: TAction;
    Panel1: TPanel;
    deSpravka: TDBEdit;
    Label1: TLabel;
    tDateAvans: TDBText;
    tNamePost: TDBText;
    tTipName: TDBText;
    acConfirm: TAction;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    acPrint: TAction;
    N9: TMenuItem;
    frxDBDataset1: TfrxDBDataset;
    frxDBDataset2: TfrxDBDataset;
    frxDBDataset3: TfrxDBDataset;
    ToolButton8: TToolButton;
    frxReport1: TfrxReport;
    procedure acExitExecute(Sender: TObject);
    procedure HeaderControl3DrawSection(HeaderControl: THeaderControl;
      Section: THeaderSection; const Rect: TRect; Pressed: Boolean);
    procedure acRefreshExecute(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure acEditExecute(Sender: TObject);
    procedure acConfirmExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh2TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh2KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    SearchString1, SearchString2 :string;
    AvansRep : TAvansRep;
    procedure ShowHeaders;
    procedure SetReadOnly(ReadOnly:boolean);
    function GetSaldo(AvansNo:integer): double;
    { Public declarations }
  end;

var
  fmEditAvans: TfmEditAvans;
 function EditAvans : TModalResult;
 procedure PrintAvans;

implementation


uses data, EditAvansItem0, IUtils, Utils;

{$R *.dfm}
function EditAvans : TModalResult;
begin
  fmEditAvans:= TfmEditAvans.Create(Application);
  try
  with fmAvans do
    begin
      fmEditAvans.SetReadOnly(GetInfoDay(fmAvans.quAvansMDateAvans.AsDateTime)<>0);
      quPlat.Close;
      quPlat.ParamByName('AvansNo').AsInteger    := quAvansMAvansNo.AsInteger;
      quPlat.Open;
      quAvansD.Close;
      quAvansD.ParamByName('AvansNo').AsInteger := quAvansMAvansNo.AsInteger;
      quAvansD.Open;
      fmEditAvans.ShowHeaders;
      fmEditAvans.Caption :=  fmEditAvans.Caption +'  '+ quAvansMNamePost.AsString + ' от '+ quAvansMDateAvans.AsString+' ('+quAvansMTipName.AsString+')';
      if  fmEditAvans.ShowModal = mrOk then
        begin
          if quAvansM.State in [dsEdit, dsInsert] then  quAvansM.Post;
        end
        else
          if quAvansM.State in [dsEdit, dsInsert] then quAvansM.Cancel;
      Result := fmEditAvans.ModalResult;
    end;
  finally
   fmAvans.quPlat.Close;
   fmAvans.quAvansD.Close;
   fmEditAvans.Free;
  end;
end;

procedure PrintAvans;
begin
  fmEditAvans:= TfmEditAvans.Create(Application);
  try
  with fmAvans do
    begin
      quPlat.Close;
      quPlat.ParamByName('AvansNo').AsInteger    := quAvansMAvansNo.AsInteger;
      quPlat.Open;
      quAvansD.Close;
      quAvansD.ParamByName('AvansNo').AsInteger := quAvansMAvansNo.AsInteger;
      quAvansD.Open;
      fmEditAvans.acPrint.Execute;
    end;
  finally
   fmAvans.quPlat.Close;
   fmAvans.quAvansD.Close;
   fmEditAvans.Free;
  end;
end;

procedure TfmEditAvans.ShowHeaders;
var LastAvans : TLastAvans;
begin
  LastAvans       := fmAvans.GetLastAvans(fmAvans.quAvansMDateAvans.AsDateTime);
  HeaderControl2.Sections[3].Text := DateToStr(LastAvans.Date);
  HeaderControl2.Sections[1].Text := Format('%8.2n',[LastAvans.Summa]);
  HeaderControl3.Sections[3].Text := fmAvans.quAvansMDateAvans.AsString;
  HeaderControl3.Sections[1].Text := Format('%8.2n',[GetSaldo(fmAvans.quAvansMAvansNo.AsInteger)]);
end;

procedure TfmEditAvans.acExitExecute(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TfmEditAvans.HeaderControl3DrawSection(
  HeaderControl: THeaderControl; Section: THeaderSection;
  const Rect: TRect; Pressed: Boolean);
begin
  with HeaderControl.Canvas do
  begin
    // highlight pressed sections
     if Section.Index = 1 then Font.Color := clRed
                          else Font.Color := clGreen;
      TextOut(Rect.Left + Font.Size, Rect.Top + 2, Section.Text);
  end;
end;

procedure TfmEditAvans.acRefreshExecute(Sender: TObject);
begin
  ShowHeaders;
end;

procedure TfmEditAvans.acAddExecute(Sender: TObject);
begin
  fmAvans.quAvansD.Insert;
  EditAvansItem;
  ShowHeaders;
  SetSortingInDBGridEh(fmAvans.quAvansD, DBGridEh2, 0, 'DetailNo', fmAvans.quAvansDDetailNo.AsInteger);
end;

procedure TfmEditAvans.acDelExecute(Sender: TObject);
begin
if DBGridEh2.Focused then
if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=IDYES then
   begin
    fmAvans.quAvansD.Delete;
    ShowHeaders;
    SetSortingInDBGridEh(fmAvans.quAvansD, DBGridEh2, 0, 'DetailNo', fmAvans.quAvansDDetailNo.AsInteger);
   end;
end;

procedure TfmEditAvans.acEditExecute(Sender: TObject);
begin
  if acEdit.Enabled then
    begin
     EditAvansItem;
     ShowHeaders;
     SetSortingInDBGridEh(fmAvans.quAvansD, DBGridEh2, 0, 'DetailNo', fmAvans.quAvansDDetailNo.AsInteger);
    end; 
end;

procedure TfmEditAvans.acConfirmExecute(Sender: TObject);
begin
 ModalResult := mrOk;
end;

function TfmEditAvans.GetSaldo(AvansNo:integer):Double;
begin
 with dmDataModule do
  begin
   quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select isnull(Saldo,0) Saldo from AvansM where AvansNo = :AvansNo');
     quWork.ParamByName('AvansNo').AsInteger  := AvansNo;
   quWork.Open;
   Result := quWork.FieldByName('Saldo').AsFloat;
  end;
end;

procedure TfmEditAvans.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SetSortingInDBGridEh(fmAvans.quPlat, DBGridEh1, ACol, 'PlatNo; TipPlat', VarArrayOf([fmAvans.quPlatPlatNo.AsInteger, fmAvans.quPlatTipPlat.AsInteger]));
end;

procedure TfmEditAvans.DBGridEh2TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
   SetSortingInDBGridEh(fmAvans.quAvansD, DBGridEh2, ACol, 'DetailNo', fmAvans.quAvansDDetailNo.AsInteger);
end;

procedure TfmEditAvans.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString1, True);
end;

procedure TfmEditAvans.DBGridEh2KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh2, Key, SearchString2, True);
end;

procedure TfmEditAvans.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString1);
end;

procedure TfmEditAvans.DBGridEh2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh2, Key, SearchString2);
end;

procedure TfmEditAvans.acPrintExecute(Sender: TObject);
begin
 AvansRep := TAvansRep.Create;
 frxReport1.LoadFromFile(PathFR3+'Avans0.FR3');
 frxReport1.ShowReport(true);
 AvansRep.Free;
end;

procedure TfmEditAvans.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
  if Length(VarName)=2 then Value := AvansRep.GetOneLetter(VarName);
   if VarName = 'TitlePlat'     then Value := AvansRep.TitlePlat;
   if VarName = 'DateAvansString'  then Value := AvansRep.DateAvansString;
   if VarName = 'Firm'          then Value := AvansRep.Firm;
   if VarName = 'SaldoIn'       then Value := AvansRep.SaldoIn;
   if VarName = 'SumRash'       then Value := AvansRep.SumRash;
   if VarName = 'SumPrih'       then Value := AvansRep.SumPrih;
   if VarName = 'SumOst'        then Value := AvansRep.SumOst;
   if VarName = 'SumOtch'       then Value := AvansRep.SumOtch;
   if VarName = 'Ostatok'       then Value := AvansRep.Ostatok;
   if VarName = 'Pererashod'    then Value := AvansRep.Pererashod;
   if VarName = 'SumOtchString' then Value := AvansRep.SumOtchString;
end;
procedure TfmEditAvans.SetReadOnly(ReadOnly:boolean);
begin
  deSpravka.ReadOnly := ReadOnly;
  acAdd.Enabled      := not ReadOnly;
  acEdit.Enabled     := not ReadOnly;
  acDel.Enabled      := not ReadOnly;
end;

{ TAvansRep }

constructor TAvansRep.Create;
var LastAvans : TLastAvans;
begin
with fmAvans do
 begin
   LastAvans     := fmAvans.GetLastAvans(fmAvans.quAvansMDateAvans.AsDateTime);
   TitlePlat     := 'Расходные и приходные платежи за ';
   if LastAvans.Date <> fmAvans.quAvansMDateAvans.AsDateTime then
     TitlePlat :=TitlePlat +' период с '+ DateToStr(LastAvans.Date) + ' по '+fmAvans.quAvansMDateAvans.AsString
      else TitlePlat := TitlePlat +DateToStr(LastAvans.Date);
   Firm          := GetOurFirmName;
   DateAvansString := DateToString(fmAvans.quAvansMDateAvans.AsDateTime);
   OKPOFirm      := GetOurFirmOKPO;
   with dmDataModule do
   begin
    quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('select OKPO from PostKassa where PostNo = :PostNo');
      quWork.ParamByName('PostNo').AsInteger  := fmAvans.quAvansMPostNo.asInteger;
   quWork.Open;
   OKPOPostKassa := quWork.FieldByName('OKPO').AsString;
   quWork.Close;
   end;
   SaldoIn       := LastAvans.Summa;
   SumRash       := 0;
   SumPrih       := 0;
   SumOtch       := 0;
   quPlat.First;
   while not quPlat.Eof do
     begin
       SumRash  := SumRash + quPlatSummaRash.AsFloat;
       SumPrih  := SumPrih + quPlatSummaPrih.AsFloat;
       quPlat.Next;
     end;
   quPlat.First;
   quAvansD.First;
   while not quAvansD.Eof do
     begin
       SumOtch  := SumOtch + quAvansDSummaOst.AsFloat;
       quAvansD.Next;
     end;
   quAvansD.First;
   SumOst := SumRash - SumPrih;
   if  SumOtch < SumOst then
                         begin
                          Ostatok    := SumOst - SumOtch;
                          Pererashod :=0;
                         end
                        else
                         begin
                          Ostatok    := 0;
                          Pererashod := SumOtch - SumOst;
                         end;
  SumOtchString := IntToString(Trunc(SumOtch))+format('грн. %.2d коп',[Round(Frac(SumOtch)*100)]);
 end;
end;

function TAvansRep.GetOneLetter(VarName: string): string;
begin
Result := '';
if Length(VarName)=2 then
 begin
   if Copy(VarName,1,1) = 'R' then
    if StrToInt(Copy(VarName,2,1)) < 8 then
          Result := Copy(OKPOFirm,(StrToInt(Copy(VarName,2,1))+1),1);
   if Copy(VarName,1,1) = 'O' then
    if StrToInt(Copy(VarName,2,1)) < 10 then
          Result := Copy(OKPOPostKassa,(StrToInt(Copy(VarName,2,1))+1),1);
 end;
end;

end.
