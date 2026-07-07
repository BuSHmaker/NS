unit ChoiceAddress0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, Buttons, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxDBEdit, RxLookup, RxDBComb,
  Mask;

type
  TfmChoiceAddress = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    deStreet: TDBEdit;
    deBuild: TDBEdit;
    procedure deStreetDblClick(Sender: TObject);
    procedure SetStreet;
    procedure SetBuild;
    procedure SetFilterBuild;
    procedure deStreetEnter(Sender: TObject);
    procedure deBuildDblClick(Sender: TObject);
    procedure deBuildEnter(Sender: TObject);
    procedure deStreetExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmChoiceAddress: TfmChoiceAddress;
procedure ChoiceAddress;
implementation

uses AddressPostStreet0, DB, Selectstreet0, selectbuild0;

{$R *.dfm}
procedure ChoiceAddress;
begin
    fmChoiceAddress := TfmChoiceAddress.Create(Application);
  try
    fmAddressPostStreet.spShowAddressPostStreet.Edit;

    fmChoiceAddress.SetFilterBuild;

    if fmChoiceAddress.ShowModal = mrOK
      then
         fmAddressPostStreet.spShowAddressPostStreet.Post
      else
         fmAddressPostStreet.spShowAddressPostStreet.Cancel;
  finally
    fmChoiceAddress.Free;
  end;
end;
procedure TfmChoiceAddress.deStreetDblClick(Sender: TObject);
begin
  SetStreet;
end;

procedure TfmChoiceAddress.SetStreet;
var Street : TStreet;
begin
  Street := SelectStreet;
  if Street.ID <> '-1' then
    begin
      fmAddressPostStreet.spShowAddressPostStreetStreetID.AsString := Street.ID;
      fmAddressPostStreet.spShowAddressPostStreetSTRNAME.AsString  := Street.Name;
    end;

end;
procedure TfmChoiceAddress.SetBuild;
var Build : TBuild;
begin
  Build := SelectBuild;
  if Build.ID <> '-1' then
    begin
      fmAddressPostStreet.spShowAddressPostStreetBuildID.AsString := Build.ID;
      fmAddressPostStreet.spShowAddressPostStreetBUILDNAME.AsString  := Build.Name;
    end;
end;

procedure TfmChoiceAddress.deStreetEnter(Sender: TObject);
begin
 if  (fmAddressPostStreet.spShowAddressPostStreetSTRNAME.IsNull) or
     (fmAddressPostStreet.spShowAddressPostStreetSTRNAME.AsString = '') then  SetStreet;
end;

procedure TfmChoiceAddress.deBuildDblClick(Sender: TObject);
begin
  SetBuild;
end;

procedure TfmChoiceAddress.deBuildEnter(Sender: TObject);
begin
 if  (fmAddressPostStreet.spShowAddressPostStreetBUILDNAME.IsNull) or
     (fmAddressPostStreet.spShowAddressPostStreetBUILDNAME.AsString = '') then SetBuild;
end;

procedure TfmChoiceAddress.deStreetExit(Sender: TObject);
begin
with fmAddressPostStreet do
  begin
   fmAddressPostStreet.spShowAddressPostStreetTip.AsInteger := quStreetsTip.AsInteger;
   if fmAddressPostStreet.spShowAddressPostStreetTip.AsInteger = 1 then
     begin
      deBuild.Enabled := True;
      quBuilds.Close;
      quBuilds.ParamByName('STREETID').AsString := fmAddressPostStreet.spShowAddressPostStreetStreetID.AsString;
      quBuilds.Open;
     end
     else
     begin
      deBuild.Enabled := False;
      fmAddressPostStreet.spShowAddressPostStreetBuildID.AsInteger := -1;
    end
  end;


end;

procedure TfmChoiceAddress.SetFilterBuild;
begin
  with fmAddressPostStreet do
   begin
    quBuilds.Close;
    quBuilds.ParamByName('STREETID').AsString := fmAddressPostStreet.spShowAddressPostStreetStreetID.AsString;
    quBuilds.Open;
   end;
end;

end.
