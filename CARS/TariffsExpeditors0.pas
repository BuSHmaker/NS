unit TariffsExpeditors0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, Menus, ActnList, Grids, DBGridEh, ComCtrls,
  ToolWin;

type
  TfmTariffsExpeditors = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    DBGridEh: TDBGridEh;
    acExit: TAction;
    Action2: TAction;
    ToolButton3: TToolButton;
    N1: TMenuItem;
    spShowTariffsExpeditors: TStoredProc;
    dsShowTariffsExpeditors: TDataSource;
    procedure acExitExecute(Sender: TObject);
    procedure spShowTariffsExpeditorsAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTariffsExpeditors: TfmTariffsExpeditors;

implementation

uses Data0;

{$R *.dfm}

procedure TfmTariffsExpeditors.acExitExecute(Sender: TObject);
begin
  close;
end;

procedure TfmTariffsExpeditors.spShowTariffsExpeditorsAfterOpen(
  DataSet: TDataSet);
{var
 i:integer;
 Col:TColumnEh;
 ColnName:TRetColnName;}
begin
{ DBGridEh.FrozenCols:=0;
 for i := 0 to spShowTariffsExpeditors.FieldCount-1 do
  begin
//   if spShowTariffsExpeditors.Fields[i].FieldName='PostNo' then Continue;
   Col:=DBGridEh.Columns.Add;
   Col.Field := spShowTariffsExpeditors.Fields[i];
   if Col.Field.FieldName='MinCountPoints' then
    begin
     Col.Width:=300;
     Col.Title.Caption:='Количество точек|Min';
    end
    else
   if Col.Field.FieldName='MaxCountPoints' then
    begin
     Col.Width:=300;
     Col.Title.Caption:='Количество точек|Max';
    end
    else
     begin
       ColnName := GetColnName(Col.Field.FieldName);
               Col.Width:=50;
               TFloatField(Col.Field).DisplayFormat:='0.00';
       spShowTariffsExpeditors.Fields[i].DisplayLabel := ColnName.CompanyName;
       Col.Title.Caption:=ColnName.CompanyName+'|'+ColnName.TipName;
       if ColnName.TipNo=3 then
        begin
         Col.ReadOnly:=False;
        end
       else
        Col.ReadOnly:=True;
      end;
     end;
  end;
  try
  DBGridEh.FrozenCols:=3;
  except
  end;
  DBGridEh.SelectedIndex := CurrentCol;}
end;

end.
