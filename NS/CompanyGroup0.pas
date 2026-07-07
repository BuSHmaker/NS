unit CompanyGroup0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl, db;

type
  TfmCompanyGroup = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmCompanyGroup: TfmCompanyGroup;
  procedure CompanyGroup;
implementation

uses data, EditCompanyGroup0;

{$R *.DFM}
procedure CompanyGroup;
begin
 fmCompanyGroup:=TfmCompanyGroup.Create(Application);
 try
 dmDataModule.quCompanyGroup.Open;
 fmCompanyGroup.RxDBGrid1.Col:=2;
 fmCompanyGroup.ShowModal;
 finally
 dmDataModule.quCompanyGroup.Close;
 fmCompanyGroup.Free;
 end;
end;

procedure TfmCompanyGroup.RxDBGrid1DblClick(Sender: TObject);
begin
 EditCompanyGroup;
end;

procedure TfmCompanyGroup.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_INSERT:begin
             Key:=0;
             dmDataModule.quCompanyGroup.Append;
             EditCompanyGroup;
            end;
  VK_RETURN:begin
             EditCompanyGroup;
            end;
  VK_DELETE:begin
              if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=IDYES then
               dmDataModule.quCompanyGroup.Delete;
            end;
 end;
end;

procedure TfmCompanyGroup.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 Screen.Cursor:=crHourGlass;
 dmDataModule.quCompanyGroup.Close;
 case ACol of
  0:dmDataModule.quCompanyGroup.MacroByName('_order').AsString:='CompanyGroupNo';
  1:dmDataModule.quCompanyGroup.MacroByName('_order').AsString:='CompanyGroupName';
 end;
 dmDataModule.quCompanyGroup.Open;
 Screen.Cursor:=crDefault;
end;

end.
