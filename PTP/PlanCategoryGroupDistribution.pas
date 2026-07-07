unit PlanCategoryGroupDistribution;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEh;
type
  TRetPlanCategoryGroupDistribution=class
   PlanCategoryNo:integer;
   GroupDistributionNo:integer;
   PlanCategoryName:string;
   GroupDistributionName:string;
   constructor Create(nPlanCategoryNo:integer;nGroupDistributionNo:integer;sPlanCategoryName:string;sGroupDistributionName:string);
end;
type
  TfmPlanCategoryGroupDistribution = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DBGridEh1: TDBGridEh;
    procedure BitBtn2Click(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
  private
  SearchString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPlanCategoryGroupDistribution: TfmPlanCategoryGroupDistribution;
  function EnterPlanCategoryGroupDistribution(GroupDistributionList : string):TList;
implementation
 uses  data_tp, iutils;
{$R *.dfm}
function EnterPlanCategoryGroupDistribution(GroupDistributionList : string):TList;
 var i:integer;
 begin
    Result := TList.Create;
    with DataProject do
     begin
      if GroupDistributionList = '' then GroupDistributionList := '-1';
      quPlanCategoryGroupDistribution.Close;
      quPlanCategoryGroupDistribution.MacroByName('_Where').AsString :=   ' GroupDistributionNo not in ( '+GroupDistributionList+') ';
      quPlanCategoryGroupDistribution.Open;
      if not quPlanCategoryGroupDistribution.IsEmpty then
        begin
          fmPlanCategoryGroupDistribution:=TfmPlanCategoryGroupDistribution.Create(Application);
          with fmPlanCategoryGroupDistribution do
             try
               if ShowModal = mrOk then
                 if DBGridEh1.SelectedRows.Count > 0 then
                  for i:=0 to DBGridEh1.SelectedRows.Count-1 do
                    begin
                     quPlanCategoryGroupDistribution.Bookmark:=DBGridEh1.SelectedRows[i];
                     Result.Add(TRetPlanCategoryGroupDistribution.Create(quPlanCategoryGroupDistributionPlanCategoryNo.AsInteger,quPlanCategoryGroupDistributionGroupDistributionNo.AsInteger,quPlanCategoryGroupDistributionPlanCategoryName.AsString,quPlanCategoryGroupDistributionGroupDistributionName.AsString));
                    end
                  else
                     Result.Add(TRetPlanCategoryGroupDistribution.Create(quPlanCategoryGroupDistributionPlanCategoryNo.AsInteger,quPlanCategoryGroupDistributionGroupDistributionNo.AsInteger,quPlanCategoryGroupDistributionPlanCategoryName.AsString,quPlanCategoryGroupDistributionGroupDistributionName.AsString));
             finally
               quPlanCategoryGroupDistribution.Close;
               Free;
             end;
        end
        else Application.MessageBox('Не возможно добавить новую категорию планирования. Сначала удалите лишние!','Внимание!',MB_OK);
     end;
 end;

{ TRetPlanCategoryGroupDistribution }

constructor TRetPlanCategoryGroupDistribution.Create(nPlanCategoryNo,nGroupDistributionNo: integer; sPlanCategoryName,sGroupDistributionName: string);
begin
 PlanCategoryNo       := nPlanCategoryNo;
 GroupDistributionNo  := nGroupDistributionNo;
 PlanCategoryName     := sPlanCategoryName;
 GroupDistributionName:= sGroupDistributionName;
end;

procedure TfmPlanCategoryGroupDistribution.BitBtn2Click(Sender: TObject);
var i,j : integer;{, PlanCategoryNo, GroupDistributionNo : integer;}
    GD : array of integer;
    DuplicateFlag : Boolean;
begin
 with DataProject do
  begin
   {PlanCategoryNo        := quPlanCategoryGroupDistributionPlanCategoryNo.AsInteger;
   GroupDistributionNo   := quPlanCategoryGroupDistributionGroupDistributionNo.AsInteger;
   if DBGridEh1.SelectedRows.Count > 0
    then}
      begin
        SetLength(GD, DBGridEh1.SelectedRows.Count);
        for i:=0 to DBGridEh1.SelectedRows.Count-1 do
          begin
            quPlanCategoryGroupDistribution.Bookmark:=DBGridEh1.SelectedRows[i];
            GD[i]:=quPlanCategoryGroupDistributionGroupDistributionNo.AsInteger;
          end;
         DuplicateFlag := False;
         for i := Low(GD) to High(GD) do for j := i+1 to High(GD) do if GD[i] = GD[j] then DuplicateFlag := True;
         if DuplicateFlag then
                            begin
                                Application.MessageBox('Вы выбрали разные категории планирования для одной группы дистрибуции. Измените выбор!','Внимание!',MB_OK);
                                {quPlanCategoryGroupDistribution.Locate('PlanCategoryNo,GroupDistributionNo', VarArrayOf([PlanCategoryNo,GroupDistributionNo]),[]);}
                            end
                          else ModalResult := mrOk;
      end;
     //else Application.MessageBox('Сделайте, пожалуйста, выбор!','Внимание!',MB_OK);
  end;
end;

procedure TfmPlanCategoryGroupDistribution.DBGridEh1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmPlanCategoryGroupDistribution.DBGridEh1KeyPress(
  Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmPlanCategoryGroupDistribution.DBGridEh1TitleBtnClick(
  Sender: TObject; ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(DataProject.quPlanCategoryGroupDistribution, DBGridEh1, ACol, 'PlanCategoryNo', DataProject.quPlanCategoryGroupDistributionPlanCategoryNo.AsInteger);
end;

end.
