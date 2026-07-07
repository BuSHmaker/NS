unit EditDiscountCard0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, DB;

type
  TfmEditDiscountCard = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deDiscountCardNo: TDBEdit;
    deDiscountCardName: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    deNameFirm: TDBEdit;
    deAddress: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    deDateCard: TDBEdit;
    deDescription: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    cbLocked: TDBCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditDiscountCard: TfmEditDiscountCard;
  procedure EditDiscountCard;
implementation

uses DiscountCards0;

{$R *.DFM}

procedure EditDiscountCard;
begin
 fmEditDiscountCard:=TfmEditDiscountCard.Create(Application);
 try
 if fmEditDiscountCard.ShowModal=mrOk then
  begin
   if fmDiscountCards.quDiscountCards.State in [dsInsert,dsEdit] then
    fmDiscountCards.quDiscountCards.Post;
  end
 else
  begin
   if fmDiscountCards.quDiscountCards.State in [dsInsert,dsEdit] then
    fmDiscountCards.quDiscountCards.Cancel;
  end;
 finally
 fmEditDiscountCard.Free;
 end;
end;
end.
