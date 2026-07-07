unit otchets7;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, DBTables, RxQuery, frxDBSet, frxClass;

type
  TfmOtchets7 = class(TForm)
    GroupBox1: TGroupBox;
    quRashodKEG: TRxQuery;
    frDBdsRashodKEG: TfrxDBDataset;
    dsRashodKEG: TDataSource;
    quRashodKEGName: TStringField;
    quRashodKEGKol: TBCDField;
    quRashodKEGSumma: TBCDField;
    quRashodKEGLiters: TBCDField;
    quRashodKEGWeight: TBCDField;
    quRashodKEGKolTara: TBCDField;
    quRashodKEGKolRetTara: TBCDField;
    quRashodKEGNameTara: TStringField;
    GroupBox2: TGroupBox;
    quRashodKEGPost: TRxQuery;
    dsRashodKEGPost: TDataSource;
    frDBdsRashodKEGPost: TfrxDBDataset;
    quRashodKEGSotrudName: TStringField;
    quRashodKEGPostName: TStringField;
    quRashodKEGPostNameTara: TStringField;
    quRashodKEGPostKol: TBCDField;
    quRashodKEGPostSumma: TBCDField;
    quRashodKEGPostLiters: TBCDField;
    quRashodKEGPostWeight: TBCDField;
    quRashodKEGPostKolTara: TBCDField;
    quRashodKEGPostKolRetTara: TBCDField;
    quRashodKEGPostOstatok: TBCDField;
    quRashodKEGOstatok: TBCDField;
    frxReport2: TfrxReport;
    frxReport1: TfrxReport;
    GroupBox3: TGroupBox;
    spMovingTaraOnType: TStoredProc;
    dsMovingTaraOnType: TDataSource;
    frxDBdsMovingTaraOnType: TfrxDBDataset;
    spMovingTaraOnTypeName: TStringField;
    spMovingTaraOnTypeNameTara: TStringField;
    spMovingTaraOnTypeKolBegin: TBCDField;
    spMovingTaraOnTypeKolRash: TBCDField;
    spMovingTaraOnTypeKolPrih: TBCDField;
    spMovingTaraOnTypeKolRashLitres: TBCDField;
    spMovingTaraOnTypeKolPrihLitres: TBCDField;
    spMovingTaraOnTypeSummaRashLitres: TBCDField;
    spMovingTaraOnTypeSummaPrihLitres: TBCDField;
    spMovingTaraOnTypeKolEnd: TBCDField;
    spMovingTaraOnTypeLimitDolg: TBCDField;
    spMovingTaraOnTypeOverLimitDolg: TBCDField;
    spMovingTaraOnTypeReturnTara: TBCDField;
    spMovingTaraOnTypeReturnTaraPost: TBCDField;
    spMovingTaraOnTypeReturnTaraAll: TBCDField;
    frxReport3: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quRashodKEGCalcFields(DataSet: TDataSet);
    procedure quRashodKEGPostCalcFields(DataSet: TDataSet);
    procedure frxReport3GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    RepTitle : string;
    { Public declarations }
  end;

var
  fmOtchets7: TfmOtchets7;
procedure RashodKEG;
procedure RashodKEGPost;
procedure MovingTaraOnTip;
implementation

uses GetDate0, SelectSotrud0, SelectPosts0, data, SelectTipTara0,
  SelectListPost0, SelectVidNakl0;

{$R *.DFM}

procedure MovingTaraOnTip;
var
 Period:TPeriodDate;
 Posts, Tips : string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Tips :=  SelectTipTara('(3)');
 if Tips='-1' then exit;
 case SelectTipListPost of
    -1   : Exit;
     0   : Posts := '-1';
     1   : Posts := SelectPosts;
     2   : Posts := '!'+SelectPosts;
 end;
 if (Posts = '') or (Posts = '!') then Exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets7:=TfmOtchets7.Create(Application);
 try
 with fmOtchets7 do
  begin
   if Period[1]<>Period[2] then
   RepTitle:='ќборот тары за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])
   else RepTitle:='ќборот тары за '+DateToStr(Period[1]);
   with spMovingTaraOnType do
     begin
      Close;
      ParamByName('@DateBegin').AsDate:=Period[1];
      ParamByName('@DateEnd').AsDate:=Period[2];
      ParamByName('@TipTara').AsString:=Tips;
      ParamByName('@Posts').AsString:=Posts;
      Open;
     end;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport3.LoadFromFile(PathFR3+'MovingTara0.fr3');
   Screen.Cursor:=crDefault;
   frxReport3.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets7.spMovingTaraOnType.Close;
 fmOtchets7.Free;
 end;
end;

procedure RashodKEGPost;
var
 Period:TPeriodDate;
 Posts,VidNakl,Sotruds : string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 Posts := SelectPosts;
 if Posts = '' then Exit;

 if data.UsersGroups <> '' then
  begin
   Sotruds:=SelectSotrud;
   if Sotruds='' then exit;
  end;

 Screen.Cursor:=crHourGlass;
 fmOtchets7:=TfmOtchets7.Create(Application);
 try
 with fmOtchets7 do
  begin
   if Period[1]<>Period[2] then
   RepTitle:='ƒвижение по  ≈√ам за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])
   else RepTitle:='ƒвижение по  ≈√ам за '+DateToStr(Period[1]);
   with quRashodKEGPost do
     begin
      Close;
      MacroByName('_where').AsString:='NaklR.PostNo IN '+Posts+' and NaklR.VidNaklNo in '+VidNakl;
      MacroByName('_order').AsString:='Post.Name, Tara.NameTara ';
      if data.UsersGroups = '' then
       MacroByName('_Sotruds').AsString:= ' 0=0'
      else
       MacroByName('_Sotruds').AsString:= ' NaklR.SotrudNo in '+ Sotruds;
      Prepare;
      ParamByName('DateBegin').AsDate:=Period[1];
      ParamByName('DateEnd').AsDate:=Period[2];
//      ParamByName('PostNo').AsInteger:=PostNo;
      Open;
     end;
{  quRashodTovar.ParamByName('DateBegin').AsDate:=Period[1];
   quRashodTovar.ParamByName('DateEnd').AsDate:=Period[2];
   quRashodTovar.ParamByName('TovarNo').AsInteger:=RetTovar.TovarNo;
   quRashodTovar.MacroByName('Sotruds').AsString:=Sotruds;
   quRashodTovar.Open;                 }
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport2.LoadFromFile(PathFR3+'RashodKEG1.fr3');
   Screen.Cursor:=crDefault;
   frxReport2.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets7.quRashodKEGPost.Close;
 fmOtchets7.Free;
 end;
end;

procedure RashodKEG;
var
 Period:TPeriodDate;
 Sotruds,VidNakl:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 Sotruds:=SelectSotrud;
 if Sotruds='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets7:=TfmOtchets7.Create(Application);
 try
 with fmOtchets7 do
  begin
   if Period[1]<>Period[2] then
   RepTitle:='ƒвижение по  ≈√ам за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2])
   else RepTitle:='ƒвижение по  ≈√ам за '+DateToStr(Period[1]);
   with quRashodKEG do
     begin
      Close;
      ParamByName('DateBegin').AsDate:=Period[1];
      ParamByName('DateEnd').AsDate:=Period[2];
      MacroByName('_where').AsString:='NaklR.SotrudNo in '+ Sotruds+' and NaklR.VidNaklNo in '+VidNakl;
      MacroByName('_order').AsString:='Sotrud.SotrudName, Post.Name, Tara.NameTara';
      Open;
     end;
{  quRashodTovar.ParamByName('DateBegin').AsDate:=Period[1];
   quRashodTovar.ParamByName('DateEnd').AsDate:=Period[2];
   quRashodTovar.ParamByName('TovarNo').AsInteger:=RetTovar.TovarNo;
   quRashodTovar.MacroByName('Sotruds').AsString:=Sotruds;
   quRashodTovar.Open;                 }
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'RashodKEG0.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets7.quRashodKEG.Close;
 fmOtchets7.Free;
 end;
end;
procedure TfmOtchets7.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
  if ParName = 'RepTitle' then ParValue:= RepTitle;
end;

procedure TfmOtchets7.quRashodKEGCalcFields(DataSet: TDataSet);
begin
 quRashodKEGOstatok.AsFloat :=  quRashodKEGKolTara.AsFloat - quRashodKEGKolRetTara.AsFloat;
end;

procedure TfmOtchets7.quRashodKEGPostCalcFields(DataSet: TDataSet);
begin
 quRashodKEGPostOstatok.AsFloat :=  quRashodKEGPostKolTara.AsFloat - quRashodKEGPostKolRetTara.AsFloat;
end;

procedure TfmOtchets7.frxReport3GetValue(const VarName: String;
  var Value: Variant);
begin
   if VarName = 'RepTitle' then Value:= RepTitle;
end;

end.
