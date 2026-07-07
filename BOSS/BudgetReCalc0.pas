unit BudgetReCalc0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Mask, ToolEdit, CheckLst, IUtils,
  DB, DBTables, ComCtrls,DateUtils;

type
  TfmBudgetReCalc = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    clbPlace: TCheckListBox;
    clbVidNaklR: TCheckListBox;
    clbOrganization: TCheckListBox;
    GroupBox1: TGroupBox;
    cbeOrganization: TComboEdit;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    cbePlace: TComboEdit;
    cbeVidNaklR: TComboEdit;
    GroupBox4: TGroupBox;
    cbeBuh: TComboEdit;
    clbBuh: TCheckListBox;
    spBudget_Recount: TStoredProc;
    StaticText1: TStaticText;
    Animate1: TAnimate;
    GroupBox5: TGroupBox;
    deBegin: TDateEdit;
    deEnd: TDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    GroupBox6: TGroupBox;
    cbeVidNaklP: TComboEdit;
    clbVidNaklP: TCheckListBox;
    procedure BitBtn1Click(Sender: TObject);
  private
    Points:string;

    { Private declarations }
  public

      clTocbeVidNaklP, clTocbeVidNaklR, clTocbeBuh, clTocbeOrganization, clTocbePlace  : TCheckListToComboEdit;
    { Public declarations }
    procedure ReadPoints;
  end;

var
  fmBudgetReCalc: TfmBudgetReCalc;
  procedure BudgetReCalc;

implementation

uses Data0;

{$R *.dfm}

procedure BudgetReCalc;
begin
  fmBudgetReCalc:= TfmBudgetReCalc.Create(Application);
  try
   with fmBudgetReCalc do
     begin
        deBegin.Date :=  EncodeDate(YearOf(date()),1,1);
        deEnd.Date   := EncodeDate(YearOf(date()),12,31);
        clTocbePlace  := TCheckListToComboEdit.Create(cbePlace,clbPlace, fmBudgetReCalc,
                         225,dmDataModule.quPlace,'PlaceNo','PlaceName');
        clTocbeOrganization := TCheckListToComboEdit.Create(cbeOrganization,clbOrganization, fmBudgetReCalc,
                         225,dmDataModule.quOrganization,'OrganizationNo','OrganizationName');
        clTocbeVidNaklR := TCheckListToComboEdit.Create(cbeVidNaklR,clbVidNaklR, fmBudgetReCalc,
                         150,dmDataModule.quVidNaklR,'VidNaklNo','VidNaklName');
        clTocbeVidNaklP := TCheckListToComboEdit.Create(cbeVidNaklP,clbVidNaklP, fmBudgetReCalc,
                         150,dmDataModule.quVidNaklPDop,'VidNaklPNo','VidNaklName');
        clTocbeBuh      := TCheckListToComboEdit.Create(cbeBuh,clbBuh, fmBudgetReCalc,
                         150,dmDataModule.quTipBuh,'BuhNo','BuhName');
     end;
    fmBudgetReCalc.ShowModal;
  finally
    fmBudgetReCalc.Free;
  end;
end;

procedure TfmBudgetReCalc.BitBtn1Click(Sender: TObject);
begin
  ReadPoints;
 if Points = '' then exit;

 if clTocbeVidNaklR.Value='' then exit;

 StaticText1.Caption :='Выполнение запроса...';
 Animate1.Play(1,1,1);
 Application.ProcessMessages;
 spBudget_Recount.ParamByName('@VidNaklR').AsString:=clTocbeVidNaklR.Value;
 spBudget_Recount.ParamByName('@VidNaklP').AsString:=clTocbeVidNaklP.Value;
 spBudget_Recount.ParamByName('@Buhs').AsString:=clTocbeBuh.Value;
 spBudget_Recount.ParamByName('@DateBegin').AsDateTime:=deBegin.Date;
 spBudget_Recount.ParamByName('@DateEnd').AsDateTime:=deEnd.Date;
 spBudget_Recount.ParamByName('@Points').AsString:=Points;
 spBudget_Recount.ExecProc;
 StaticText1.Caption :='Запрос выполнен';
 Animate1.Stop;
end;

procedure TfmBudgetReCalc.ReadPoints;
begin
  Points := '';
  if (clTocbePlace.Value <> '') and (clTocbeOrganization.Value <> '') then
  with dmDataModule do
   begin
     quPoints.Close;
     quPoints.MacroByName('_where').AsString :=
          ' (OrganizationNo IN '+clTocbeOrganization.Value+') and'+
          ' (PlaceNo IN '+clTocbePlace.Value+')';
     quPoints.Prepare;
     quPoints.Open;
     while not quPoints.Eof do
       begin
         if Points <> '' then Points := Points + ',';
         Points := Points + quPointsPointNo.AsString;
         quPoints.Next;
       end;
     if Points <> '' then Points := '('+Points + ')';
     quPoints.Close;
   end;
end;

end.
