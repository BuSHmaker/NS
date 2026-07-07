unit ForLogistic;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls;

type
  TfmForLogistic = class(TForm)
    spSelectNaklToHodkaForLogistic: TStoredProc;
    GroupBox1: TGroupBox;
    spLoadFromLogistic: TStoredProc;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    spDeleteHodkaM: TStoredProc;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmForLogistic: TfmForLogistic;
procedure LoadDocumend;
procedure UnLoadDocumend;
procedure DeleteHodkaMOnDay;

implementation

uses Data0, GetDate0, RegionName0;

{$R *.dfm}
procedure LoadDocumend;
var
   Period:TPeriodDate;
   RegionNames : string;
begin
   if Application.MessageBox('Вы хотите загрузить новые документы в программу карты?',
     'Внимание',MB_YESNO)<>ID_YES then exit;

   Period:=ZapDate(2);
   if Period[1]=0 then exit;

   RegionNames := SelectRegionName(Period[1], Period[2]);
   if RegionNames = '-1' then Exit;

   fmForLogistic := TfmForLogistic.Create(Application);
  try
   fmForLogistic.spSelectNaklToHodkaForLogistic.ParamByName('@DateBegin').AsDate := Period[1];
   fmForLogistic.spSelectNaklToHodkaForLogistic.ParamByName('@DateEnd').AsDate := Period[2];
   fmForLogistic.spSelectNaklToHodkaForLogistic.ParamByName('@RegionNames').AsString := RegionNames;
   fmForLogistic.spSelectNaklToHodkaForLogistic.ExecProc;
   Application.MessageBox(PChar('Загрузка успешко завершена. Загружено '+
   fmForLogistic.spSelectNaklToHodkaForLogistic.ParamByName('Result').AsString +
   ' документов'),'Загрузка',MB_OK);
  finally
   fmForLogistic.Free;
  end;
end;
procedure UnLoadDocumend;
var
   Period:TPeriodDate;
begin
  if Application.MessageBox('Вы хотите выгрузить ходки из программы карты?',
     'Внимание',MB_YESNO)<>ID_YES then exit;

   Period:=ZapDate(1);
   if Period[1]=0 then exit;

   fmForLogistic := TfmForLogistic.Create(Application);
  try
   fmForLogistic.spLoadFromLogistic.ParamByName('@DateHodka').AsDate := Period[1];
   fmForLogistic.spLoadFromLogistic.ExecProc;
   Application.MessageBox(PChar('Выгрузка успешко завершена. Создано '+
    fmForLogistic.spLoadFromLogistic.ParamByName('Result').AsString +
    ' новых маршрутов'),'Выгрузка',MB_OK);
  finally
   fmForLogistic.Free;
  end;
end;
procedure DeleteHodkaMOnDay;
var
   Period:TPeriodDate;
begin
  if Application.MessageBox('Вы хотите удалить ходки за день?',
     'Внимание',MB_YESNO)<>ID_YES then exit;

   Period:=ZapDate(1);
   if Period[1]=0 then exit;

  if Application.MessageBox(PChar('За '+DateToStr(Period[1])+' будут удалены. Удаляем?'),
     'Внимание',MB_YESNO)<>ID_YES then exit;

   fmForLogistic := TfmForLogistic.Create(Application);
  try
   fmForLogistic.spDeleteHodkaM.ParamByName('@DateHodka').AsDate := Period[1];
   fmForLogistic.spDeleteHodkaM.ExecProc;
  finally
   fmForLogistic.Free;
  end;
end;

end.
