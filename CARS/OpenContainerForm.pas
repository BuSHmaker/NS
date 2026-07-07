unit OpenContainerForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls;

type
  TfmOpenContainer = class(TForm)
    Label1: TLabel;
    cboxCnt: TComboBox;
    pnButtom: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOpenContainer: TfmOpenContainer;

  function ShowOpenContainerForm(var CntID, ALeft, ATop: Integer; var CntCaption, CntObjName: String): Boolean;

implementation

{$R *.DFM}

uses Data0, ObjTable, MainMrmForm;

var
  NewCntID, NewLeft, NewTop: Integer;
  NewCntCaption, NewCntObjName: String;
  //OpenDate: TDateTime;

function ShowOpenContainerForm(var CntID, ALeft, ATop: Integer; var CntCaption, CntObjName: String): Boolean;
begin
  Result:= False;
  //OpenDate:= Date();
  //MainMrmForm.SetOrderHodka.DateBegin;
  with TfmOpenContainer.Create(Application) do
    try
      if ShowModal = mrOK then
      begin
        CntID:= NewCntID;
        ALeft:= NewLeft;
        ATop:=  NewTop;
        CntCaption:= NewCntCaption;
        CntObjName:= NewCntObjName;
        Result:= True;
      end;
    finally
      Free;
    end;
end;

procedure TfmOpenContainer.FormShow(Sender: TObject);
var
  CntList: TStringList;

begin
  CntList:= TStringList.Create;
  try
    //dmDataModule.SelectFromContainer(CntList, OpenDate);
    dmDataModule.SelectFromContainerWidthDateToOpen(CntList, MainMrmForm.SetOrderHodka);
    cboxCnt.Items.Assign(CntList);
  finally
    CntList.Free;
  end;
end;

procedure TfmOpenContainer.btnOKClick(Sender: TObject);
begin
  NewCntID:= 0;
  NewLeft:= 0;
  NewTop:= 0;
  NewCntCaption:= '';
  NewCntObjName:= '';
  if cboxCnt.ItemIndex >= 0 then
  begin
    NewCntID:= TContainer(cboxCnt.Items.Objects[cboxCnt.ItemIndex]).CNT_ID;
    NewLeft:= TContainer(cboxCnt.Items.Objects[cboxCnt.ItemIndex]).CNT_LEFT;
    NewTop:= TContainer(cboxCnt.Items.Objects[cboxCnt.ItemIndex]).CNT_TOP;
    NewCntCaption:= cboxCnt.Text;
    NewCntObjName:= TContainer(cboxCnt.Items.Objects[cboxCnt.ItemIndex]).CNT_OBJNAME;
    if dmDataModule.tblContainer_Update(NewCntID, NewLeft, NewTop, cboxCnt.Text, MainMrmForm.SetOrderHodka.DateBegin, sOpenCnt) then
      ModalResult:= mrOK;
  end
    else
      MessageDlg('Ќаименование контейнера должно быть задано', mtError, [mbOK], 0);
end;

end.
