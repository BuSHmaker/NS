unit List;

interface

uses
  SysUtils, inifiles, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, Mask, ExtCtrls, Buttons, DBTables;

type
  TfmList = class(TForm)
    ScrollBox: TScrollBox;
    Label1: TLabel;
    EditListNo: TEdit;
    Label2: TLabel;
    EditSeria: TEdit;
    Label3: TLabel;
    EditDateList: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    EditDriver: TEdit;
    Label6: TLabel;
    EditTimeBegin: TMaskEdit;
    Label7: TLabel;
    EditTimeEnd: TMaskEdit;
    Label8: TLabel;
    EditPetrolMark: TEdit;
    Label9: TLabel;
    EditPetrolGiven: TEdit;
    Label10: TLabel;
    EditPetrolBegin: TEdit;
    Label11: TLabel;
    EditPetrolEnd: TEdit;
    Label12: TLabel;
    Label13: TLabel;
    Edit_15: TEdit;
    Label14: TLabel;
    Edit_16: TEdit;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Edit_21: TEdit;
    Label19: TLabel;
    Edit_22: TEdit;
    Label20: TLabel;
    Edit_23: TEdit;
    Panel1: TPanel;
    Panel2: TPanel;
    EditKmBegin: TEdit;
    EditKmEnd: TEdit;
    Label21: TLabel;
    Label22: TLabel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    bbPrint: TBitBtn;
    EditWorkMode: TEdit;
    Label23: TLabel;
    quHodkaM: TQuery;
    quHodkaMNom: TIntegerField;
    quHodkaMCarName: TStringField;
    quHodkaMDateHodka: TDateTimeField;
    quHodkaMDateBegin: TDateTimeField;
    quHodkaMDateEnd: TDateTimeField;
    quHodkaMSpravka: TStringField;
    dsHodkaM: TDataSource;
    EditCar: TEdit;
    Edit_14: TMemo;
    Edit_18: TMemo;
    Edit_19: TMemo;
    Edit_20: TMemo;
    quWork: TQuery;
    quHodkaD: TQuery;
    quHodkaDNom: TIntegerField;
    quHodkaMDriverName: TStringField;
    quHodkaMTipFuel: TStringField;
    procedure bbPrintClick(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  fmList: TfmList;
  procedure PrintList(HodkaNo:integer);
implementation

uses  qrList0, Data0, qrList1, EditHodka0;

{$R *.DFM}

procedure PrintList(HodkaNo:integer);
var  Ini:TIniFile;
begin
 fmList:=TfmList.Create(Application);
 try
 with fmList do
  begin
   quHodkaM.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quHodkaM.Open;
   quHodkaD.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quHodkaD.Open;
   EditDateList.Text:=quHodkaMDateHodka.AsString;
   EditCar.Text:=quHodkaMCarName.AsString;
   EditPetrolMark.Text := quHodkaMTipFuel.AsString;
   EditTimeBegin.Text:=FormatDateTime('HH:MM',quHodkaMDateBegin.AsDateTime);
   EditTimeEnd.Text:=FormatDateTime('HH:MM',quHodkaMDateEnd.AsDateTime);
   EditDriver.Text:=quHodkaMDriverName.AsString;
{   quWork.SQL.Clear;
   quWork.SQL.Add('select NameLong,Address from Post where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quWork.Open;}
  Edit_23.Text := format('%.2f',[fmEditHodka.ceWeight.Value]);
  Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  try
   Edit_14.Lines.Text := Ini.ReadString('Options','FirmName','ООО "Компания НС"');
   Edit_18.Lines.Text := Ini.ReadString('Options','Address','г.Харьков, ул.Морозова, 11');

  finally
   Ini.Free;
  end;
  // quWork.Close;
   fmList.ShowModal;
  end;
 finally
 fmList.quHodkaM.Close;
 fmList.quHodkaD.Close;
 fmList.Free;
 end;

end;

procedure TfmList.bbPrintClick(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 qrList:=TqrList.Create(Application);
 qrList_1:=TqrList_1.Create(Application);
 try
 Screen.Cursor:=crDefault;
 qrList.Preview;
 qrList_1.Preview;
 finally
 Screen.Cursor:=crDefault;
 qrList_1.Free;
 qrList.Free;
 end;
end;

end.
