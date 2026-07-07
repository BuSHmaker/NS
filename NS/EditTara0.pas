unit EditTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Buttons, db;

type
  TfmEditTara = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deNameTara: TDBEdit;
    deTaraNo: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    bbOk: TBitBtn;
    BitBtn2: TBitBtn;
    deTipNo: TDBEdit;
    Label3: TLabel;
    deTipTara: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
    dePrice: TDBEdit;
    Label6: TLabel;
    deEdIzm: TDBEdit;
    deBarCode: TDBEdit;
    Label7: TLabel;
    lcNameTipNDS: TDBLookupComboBox;
    Label8: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditTara: TfmEditTara;
  procedure EditTara;
implementation

uses data;

{$R *.DFM}
procedure EditTara;
 Var i: smallint;
begin
 fmEditTara:=TfmEditTara.Create(Application);
 try
  dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
  dmDataModule.quGetUsers.Open;
  if (not dmDataModule.quGetUsersEnableEditTovar.AsBoolean) then
   begin
    for i:=0 to fmEditTara.ComponentCount-1 do
     begin
      if fmEditTara.Components[i] is TDbEdit then
       TDBEdit(fmEditTara.Components[i]).Enabled:=False; //ReadOnly:=True
      if fmEditTara.Components[i] is TDBCheckBox then
       TDBCheckBox(fmEditTara.Components[i]).Enabled:=False;    //ReadOnly:=True
      if fmEditTara.Components[i] is TDBLookupComboBox then
       TDBLookupComboBox(fmEditTara.Components[i]).Enabled:=False;  //ReadOnly:=True
      if fmEditTara.Components[i] is TComboBox then
       TDBLookupComboBox(fmEditTara.Components[i]).Enabled:=False;
     end;
     fmEditTara.bbOk.Enabled:= false;
   end;
  dmDataModule.quGetUsers.Close;

 if fmEditTara.ShowModal=mrOk then
  begin
   if dmDataModule.quTara.State in [dsEdit,dsInsert] then
    dmDataModule.quTara.Post;
  end
 else
  begin
   if dmDataModule.quTara.State in [dsEdit,dsInsert] then
    dmDataModule.quTara.Cancel;
  end
 finally
 dmDataModule.quGetUsers.Close;
 fmEditTara.Free;
 end;
end;
end.
