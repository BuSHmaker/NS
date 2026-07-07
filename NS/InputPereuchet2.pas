unit InputPereuchet2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, ComCtrls, StdCtrls,
  Buttons, RxDBComb, frxClass, frxDBSet, ToolWin, ActnList, Menus;

type
  TfmInputPereuchetTara = class(TForm)
    spTara_InputPere: TStoredProc;
    dsTara_InputPere: TDataSource;
    spTara_InputPereTaraNo: TSmallintField;
    spTara_InputPereOstatokIn: TBCDField;
    spTara_InputPereKolPrih: TBCDField;
    spTara_InputPereKolZak: TBCDField;
    spTara_InputPereKolRas: TBCDField;
    spTara_InputPereKolPrihM: TBCDField;
    spTara_InputPereKolRasM: TBCDField;
    spTara_InputPereKolCalc: TBCDField;
    spTara_InputPereNameTara: TStringField;
    spTara_InputPereKolPere: TBCDField;
    spTara_InputPerePriceOut: TBCDField;
    quWork: TQuery;
    quTara_Pereuchet: TQuery;
    quOstatokTara: TQuery;
    UpdateSQL1: TUpdateSQL;
    frxDBTara_InputPere: TfrxDBDataset;
    frxReport1: TfrxReport;
    frxReport2: TfrxReport;
    ActionList1: TActionList;
    acWrite: TAction;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    acExit: TAction;
    ToolButton2: TToolButton;
    acPrint: TAction;
    tbPrint: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    StatusBar1: TStatusBar;
    Label2: TLabel;
    ToolButton4: TToolButton;
    cbOtdelNo: TComboBox;
    ToolButton5: TToolButton;
    deDate: TDateTimePicker;
    ProgressBar1: TProgressBar;
    acStart: TAction;
    RxDBGrid1: TRxDBGrid;
    ToolButton6: TToolButton;
    acKartTara: TAction;
    PopupMenu2: TPopupMenu;
    N3: TMenuItem;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2BeginDoc(Sender: TfrxReportComponent);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure acWriteExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure acStartExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acKartTaraExecute(Sender: TObject);
  private
    { Private declarations }
    OtdelNo:integer;
    DateLastPere:TDate;
    SummaOst,SummaCalc,SummaNed,SummaIzl:double;
  public
    { Public declarations }
  end;

var
  fmInputPereuchetTara: TfmInputPereuchetTara;
  procedure InputPereuchetTara;
implementation

uses data, TaraForPrih0, KartTara0, SelectItem0, Utils;

{$R *.DFM}
procedure InputPereuchetTara;
begin
 fmInputPereuchetTara:=TfmInputPereuchetTara.Create(Application);
 try
 with fmInputPereuchetTara do
  begin
   deDate.Date:=Date();
   quWork.SQL.Clear;
   quWork.SQL.Add('select OtdelNo, NameOtdel from SkladsTara order by OtdelNo');
   quWork.Open;
   cbOtdelNo.Items.Clear;
   while not quWork.Eof do
    begin
     cbOtdelNo.Items.AddObject(quWork.FieldByName('NameOtdel').AsString,TObject(quWork.FieldByName('OtdelNo').AsInteger));
     quWork.Next;
    end;
   quWork.Close;
   fmInputPereuchetTara.cbOtdelNo.ItemIndex:=0;
   fmInputPereuchetTara.ShowModal;
  end;
 finally
 fmInputPereuchetTara.spTara_InputPere.Close;
 fmInputPereuchetTara.Free;
 end;

end;
procedure TfmInputPereuchetTara.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 PrihTara:TPrihTara;
begin
 case Key of
  VK_INSERT:begin
             Key:=0;
             PrihTara:=PrihodTara(0);
             if PrihTara.TaraNo>0 then
              begin
               if spTara_InputPere.Locate('TaraNo',PrihTara.TaraNo,[]) then
                begin
                 ShowMessage(PrihTara.NameTara+' уже есть!');
                 exit;
                end;
               spTara_InputPere.Append;
               spTara_InputPereTaraNo.AsInteger:=PrihTara.TaraNo;
               spTara_InputPereKolCalc.AsFloat:=0;
               spTara_InputPereKolPere.AsFloat:=PrihTara.Kol;
               spTara_InputPereKolPrih.AsFloat:=0;
               spTara_InputPereKolPrihM.AsFloat:=0;
               spTara_InputPereKolRas.AsFloat:=0;
               spTara_InputPereKolRasM.AsFloat:=0;
               spTara_InputPereKolZak.AsFloat:=0;
               spTara_InputPereNameTara.AsString:=PrihTara.NameTara;
               spTara_InputPereOstatokIn.AsFloat:=0;
               spTara_InputPerePriceOut.AsFloat:=PrihTara.PriceIn;
               spTara_InputPere.Post;
              end;
            end;
 end;
end;

procedure TfmInputPereuchetTara.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:='Переучет по '+cbOtdelNo.Text+' '+DateToStr(deDate.Date);
end;

procedure TfmInputPereuchetTara.frxReport2BeginDoc;
begin
// SummaOst:=0; SummaCalc:=0;
// SummaNed:=0; SummaIzl:=0;
end;

procedure TfmInputPereuchetTara.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='mmm' then
  begin
   ParValue:='';
   SummaOst:=SummaOst+spTara_InputPereKolPere.AsFloat*spTara_InputPerePriceOut.AsFloat;
   SummaCalc:=SummaCalc+spTara_InputPereKolCalc.AsFloat*spTara_InputPerePriceOut.AsFloat;
   if spTara_InputPereKolCalc.AsFloat>spTara_InputPereKolPere.AsFloat then
    SummaNed:=SummaNed+(spTara_InputPereKolCalc.AsFloat-spTara_InputPereKolPere.AsFloat)*spTara_InputPerePriceOut.AsFloat
   else
    SummaIzl:=SummaIzl+(spTara_InputPereKolPere.AsFloat-spTara_InputPereKolCalc.AsFloat)*spTara_InputPerePriceOut.AsFloat;

  end;

 if ParName='SummaOstStr' then
  begin
   ParValue:=IntToString(Trunc(SummaOst))+format('грв. %.2d коп.',[Round(Frac(SummaOst)*100)]);
  end;

 if ParName='SummaCalcStr' then
  begin
   ParValue:=IntToString(Trunc(SummaCalc))+format('грв. %.2d коп.',[Round(Frac(SummaCalc)*100)]);
  end;

 if ParName='SummaNed' then
  ParValue:=SummaNed;

 if ParName='SummaIzl' then
  ParValue:=SummaIzl;

end;

procedure TfmInputPereuchetTara.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if spTara_InputPereKolCalc.AsCurrency<>spTara_InputPereKolPere.AsCurrency then
  AFont.Color:=clRed;
end;

procedure TfmInputPereuchetTara.acWriteExecute(Sender: TObject);
begin
 if ((Date - deDate.Date > 3)and (Data.CodeAccess <> 1)) then
  begin
   Application.MessageBox('Нельзя записать переучет задним числом','Ошибка!',MB_OK);
   exit;
  end ;

 if Application.MessageBox('Записать переучет ?','Запись',MB_YESNO or MB_DEFBUTTON2)<>IDYES then exit;
 Screen.Cursor:=crHourGlass;
 dmDataModule.dbDatabase.StartTransaction;
 try
 StatusBar1.Panels[1].Text:='Удаление...';
 Application.ProcessMessages;
 quWork.SQL.Clear;
 quWork.SQL.Add('delete from Tara_Pereuchet where (DatePere=:DatePere) and OtdelNo=:OtdelNo');
 quWork.ParamByName('DatePere').AsDate:=deDate.Date;
 quWork.ParamByName('OtdelNo').AsInteger:=OtdelNo;
 quWork.ExecSQL;

 StatusBar1.Panels[1].Text:='Блокировка накладных...';
 Application.ProcessMessages;
 quWork.SQL.Clear;
 quWork.SQL.Add('update NaklZakTara set Locked=1 where OtdelNo=:OtdelNo and Locked=0 ');
 quWork.ParamByName('OtdelNo').AsInteger:=OtdelNo;
 quWork.ExecSQL;

 quWork.SQL.Clear;
 quWork.SQL.Add('update NaklRasTara set Locked=1 where OtdelNo=:OtdelNo and Locked=0');
 quWork.ParamByName('OtdelNo').AsInteger:=OtdelNo;
 quWork.ExecSQL;

 StatusBar1.Panels[1].Text:='Запись...';
 Application.ProcessMessages;
 spTara_InputPere.DisableControls;
 spTara_InputPere.First;
 ProgressBar1.Visible:=True;
 ProgressBar1.Max:=spTara_InputPere.RecordCount;
 ProgressBar1.Position:=1;
 while not spTara_InputPere.EOF do
  begin
   quTara_Pereuchet.ParamByName('DatePere').AsDate:=deDate.Date;
   quTara_Pereuchet.ParamByName('OtdelNo').AsInteger:=OtdelNo;
   quTara_Pereuchet.ParamByName('TaraNo').AsInteger:=spTara_InputPereTaraNo.AsInteger;
   quTara_Pereuchet.ParamByName('KolOst').AsFloat:=spTara_InputPereKolPere.AsFloat;
   quTara_Pereuchet.ParamByName('PriceOut').AsFloat:=spTara_InputPerePriceOut.AsFloat;
   quTara_Pereuchet.ExecSQL;

   quOstatokTara.ParamByName('OtdelNo').AsInteger:=OtdelNo;
   quOstatokTara.ParamByName('TaraNo').AsInteger:=spTara_InputPereTaraNo.AsInteger;
   quOstatokTara.ParamByName('Kol').AsFloat:=spTara_InputPereKolPere.AsFloat;
   quOstatokTara.ParamByName('Price').AsFloat:=spTara_InputPerePriceOut.AsFloat;
   quOstatokTara.ExecSQL;
   spTara_InputPere.Next;
   ProgressBar1.Position:=ProgressBar1.Position+1;
  end;

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc, DocNo, Spravka, UserNo,TipChange) '+
                           ' VALUES(16, 0, :Spravka,:UserNo,5)');
 quWork.Prepare;
 quWork.ParamByName('Spravka').AsString := 'Записан переучет по таре по складу <'+ cbOtdelNo.Text+'> датой '+DateToStr(deDate.Date);
 quWork.ParamByName('UserNo').AsInteger := data.UserNo;
 quWork.ExecSQL;

 ProgressBar1.Visible:=False;
 except
 dmDataModule.dbDatabase.Rollback;
 raise
 end;
 dmDataModule.dbDatabase.Commit;
 //
 Screen.Cursor:=crDefault;
 fmInputPereuchetTara.Close;
end;

procedure TfmInputPereuchetTara.acExitExecute(Sender: TObject);
begin
 fmInputPereuchetTara.Close;
end;

procedure TfmInputPereuchetTara.N1Click(Sender: TObject);
begin
 spTara_InputPere.DisableControls;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'PereuchetTara0.fr3');
 frxReport1.ShowReport;
 spTara_InputPere.EnableControls;
end;

procedure TfmInputPereuchetTara.N2Click(Sender: TObject);
begin
 SummaOst:=0; SummaCalc:=0;
 SummaNed:=0; SummaIzl:=0;
 spTara_InputPere.DisableControls;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport2.LoadFromFile(PathFR3+'PereuchetTara1.fr3');
 frxReport2.ShowReport;
 spTara_InputPere.EnableControls;
end;

procedure TfmInputPereuchetTara.acStartExecute(Sender: TObject);
begin
 OtdelNo:=Integer(cbOtdelNo.Items.Objects[cbOtdelNo.ItemIndex]);
 quWork.SQL.Clear;
 quWork.SQL.Add('select ISNULL(Max(DatePere),"2001.01.01") DatePere  '+
                'from Tara_Pereuchet            '+
                'where (DatePere<:DatePere) and '+
                '      (OtdelNo=:OtdelNo)       ');
 quWork.ParamByName('DatePere').AsDate:=deDate.Date;
 quWork.ParamByName('OtdelNo').AsInteger:=OtdelNo;
 quWork.Open;
 DateLastPere:=quWork.FieldByName('DatePere').AsDateTime;
 StatusBar1.Panels[1].Text:='Предыдущий переучет '+quWork.FieldByName('DatePere').AsString;
 quWork.Close;
 spTara_InputPere.Close;
 spTara_InputPere.ParamByName('@DatePere').AsDate:=deDate.Date;
 spTara_InputPere.ParamByName('@OtdelNo').AsInteger:=OtdelNo;
 spTara_InputPere.Open;
end;

procedure TfmInputPereuchetTara.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acStart.Enabled:=not spTara_InputPere.Active;
 acWrite.Enabled:=spTara_InputPere.Active;
 tbPrint.Enabled:=spTara_InputPere.Active;
 cbOtdelNo.Enabled:=acStart.Enabled;
 deDate.Enabled:=acStart.Enabled;
end;

procedure TfmInputPereuchetTara.acKartTaraExecute(Sender: TObject);
begin
 KartTaraNew(OtdelNo,
             spTara_InputPereTaraNo.AsInteger,
             DateLastPere+1,
             TDate(deDate.Date));
end;

end.
