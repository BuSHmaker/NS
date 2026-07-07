{Libbraly for Delphi 2.0 & High
 Библиотека функций для Delphi 2.0 и выше}
unit SysTools;

interface

uses Windows, Forms, SysUtils, Graphics, Printers, Controls, Messages, ExtCtrls, Variants,
     ComCtrls, StdCtrls, BDE, DB, DBTables, DBCtrls, Classes, Dialogs, Math, Menus;

const
  LenPassword = 20;

  Month: array [1..12] of String[8]= ('Январь', 'Февраль', 'Март', 'Апрель', 'Май',
                                      'Июнь', 'Июль', 'Август', 'Сентябрь', 'Октябрь',
                                      'Ноябрь', 'Декабрь');

  Months: array [1..12] of String[8]= ('Январе', 'Феврале', 'Марте', 'Апреле', 'Мае',
                                       'Июне', 'Июле', 'Августе', 'Сентябре', 'Октябре',
                                       'Ноябре', 'Декабре');

  RusOneMonth: array [1..12] of String[8]= ('января', 'февраля', 'марта', 'апреля', 'мая',
                                            'июня', 'июля', 'августа', 'сентября', 'октября',
                                            'ноября', 'декабря');

  UkrOneMonth: array [1..12] of String[9]= ('січня', 'лютого', 'березня', 'квітня', 'травня',
                                            'червня', 'липня', 'серпня', 'вересня', 'листопада',
                                            'жовтня', 'грудня');


  WeekDayName: array [1..7] of String[11]= ('Воскресенье', 'Понедельник', 'Вторник', 'Среда',
                                             'Четверг', 'Пятница', 'Суббота');

  CodePageANSItoANSCII: array [1..70, 1..2] of Byte= ((192, 128), (193, 129), (194, 130), (195, 131), (196, 132),
                                                      (197, 133), (198, 134), (199, 135), (200, 136), (201, 137),
                                                      (202, 138), (203, 139), (204, 140), (205, 141), (206, 142),
                                                      (207, 143), (208, 144), (209, 145), (210, 146), (211, 147),
                                                      (212, 148), (213, 149), (214, 150), (215, 151), (216, 152),
                                                      (217, 153), (218, 154), (219, 155), (220, 156), (221, 157),
                                                      (222, 158), (223, 159), (224, 160), (225, 161), (226, 162),
                                                      (227, 163), (228, 164), (229, 165), (230, 166), (231, 167),
                                                      (232, 168), (233, 169), (234, 170), (235, 171), (236, 172),
                                                      (237, 173), (238, 174), (239, 175), (240, 224), (241, 225),
                                                      (242, 226), (243, 227), (244, 228), (245, 229), (246, 230),
                                                      (247, 231), (248, 232), (249, 233), (250, 234), (251, 235),
                                                      (252, 236), (253, 237), (254, 238), (255, 239), (175, 73),
                                                      (178, 73),  (170, 237), (191, 105), (179, 105), (186, 237));

  Sim: array [1..9, 1..2] of Char=    (('о', 'О'), ('д', 'Д'), ('т', 'Т'),
                                       ('ч', 'Ч'), ('п', 'П'), ('ш', 'Ш'),
                                       ('с', 'С'), ('в', 'В'), ('м', 'М'));

type
   TAnketaOffice = record
    Name:       String[40];
    Country:    String[40];
    Oblast:     String[30];
    Index:      Integer;
    Adress:     String[40];
    FormaSob:   String[40];
    Schet:      String[15];
    Okpo:       String[15];
    BankCod:    String[15];
    BankMfo:    Integer;
    BankName:   String[40];
    BankAdress: String[40];
    Boss1:      String[40];
    Boss2:      String[40];
    TelBoss1:   String[16];
    TelBoss2:   String[16];
    TelSec:     String[16];
   end;

   TAnketaOfficeFile = File of TAnketaOffice;

   TRecordInfOper= record
     OpenMonth: Integer;
     CloseMonth:Integer;
     WorkDate:  TDateTime;
     Arxiv:     Integer;
     ArxivDate: TDateTime;
   end;

   TReestrData= packed record
     FileName: String[12];
     FilePath: String[79];
     Arxiv:    Boolean;
   end;

   pTRecordFileReestr= ^TRecordFileReestr;
   TRecordFileReestr= packed record
     Index: Integer;
     ReestrData: TReestrData;
     Next: pTRecordFileReestr;
   end;

   TFileInf= File of TRecordInfOper;
   TAllignStringGrid = (Center, Leftt, Rightt);
   TAllignFormat = (ALeft, ARight);
   TDeviceOutInfo = (goPrinter, goFile, goScreen);
   TFormShow = (fsDirect, fsForm);
   TEditType = (etAppend, etEdit, etCopy);
   TKindSearch = (kschOne, kschGroup);
   TPassword = array [1..LenPassword] of Char;
   TLeng = (Rus, Ukr);

   TSFDFile = class
     private
       FSFDFile: TStringList;
       FSize: Integer;
       function GetDataFile(Index: Integer): String;
     public
       property    DataFile[Index: Integer]: String read GetDataFile;
       property    Size: Integer read FSize;
       constructor Create(FileName: String);
       destructor  Destroy; override;
       procedure   Free;
       procedure   SetDataRepl(SeekValue, SetValue: String);
   end;

   TFileReestr = class
     private
       FFileName: String;
       FSize: Integer;
       FRecordData: TReestrData;
       FFileReestr: File of TReestrData;
       IndexPtr: pTRecordFileReestr;
       FirstPtr: pTRecordFileReestr;
       LastPtr:  pTRecordFileReestr;
       procedure SetFileName(Name: String);
     public
       property FileName: String read FFileName write SetFileName;
       property Size: Integer read FSize;
       constructor Create;
       destructor  Destroy; override;
       procedure   Free;
       function    CreateFile: Integer;
       function    Open: Integer;
       procedure   Close;
       procedure   Empty;
       procedure   AppendRecord(Value: TReestrData);
       function    GetRecord(Index: Integer): TReestrData;
       procedure   Delete(Index: Integer);
   end;

   function  FormatRealString(s: String): String;
   function  FormatString(s: String; count: Integer; AllignFormat: TAllignFormat): String;
   function  ScrollBoxPrint(SB: TScrollBox; mmLeft, mmTop: Real): Real;
   procedure PanelPrint(PN: TPanel; mmLeft, mmTop: Real);
   function  OpenTables(const ValueTables: array of TTable; fActive: Boolean): Integer;
   function  WriteOperInf(fRecordInfOper: TRecordInfOper; PathFileInf: String): Integer;
   function  ReadOperInf(PathFileInf: String; var RecordInfOper: TRecordInfOper): Integer;
   function  MakeReadArxiv(PathArxIstochnic, PathArxPrijm: String; Flag: Integer): Integer;
   procedure EnabledButton(const Button: array of TButton; Enable: Boolean);{Запрет/разреш. кнопок}
   procedure LockTables(const Tables: array of TTable; LockType: TLockType);
   procedure UnLockTables(const Tables: array of TTable; LockType: TLockType);
   function  AllignTextStringGrid(ColWidths, TextWidth: Integer; Text: String; AllignStringGrid: TAllignStringGrid): String;
   function  GetAnsciiText(const AnsiStr: String): String;
   function  GetAnsiText(const AnsciiStr: String): String;
   function  GetStrOtchetDate(OtchetDate: Integer): String;
   procedure GetSpaceToTextFile(var F: TextFile; Count: Integer);
   function  Space(Count: Integer): String;
   function  GetStringSim(Count: Integer; CodSim: Byte): String;
   function  GetTextFieldTable(Table: TDataSet; Field: String): String;{Возвращает значение поля из таблицы}
   function  GetStringToAscii(s: String): String;{ Возвращает строку символов в ASCII формате}
   function  GenDBPassword(s: String): TPassword;{Генерация пароля для баз данных}
   function  GenInputPassword(s: String): TPassword;{Генерация пароля для входа в систему}
   procedure DecoderPassword(var p: TPassword);{Декодирование строки с паролем }
   procedure CoderPassword(var p: TPassword);{Кодирование строки с паролем}
   procedure TblPXPasswordTable(hDb: hDBIDb; Password: String; const ValueTables: array of TTable);{Установка пароля для таблиц Paradox}
   procedure TblPXPasswordQuery(hDb: hDBIDb; Password: String; const ValueTables: array of String);{Установка пароля для таблиц Paradox}
   procedure TblPXPack(hDb: hDBIDb; const ValueTables: array of TTable);{Упаковка таблиц Paradox}
   procedure EnabledItemsMenu(const Value: array of TMenuItem; Enable: Boolean);{Запрет/Разреш. опций меню}
   function  LeadingZero(w: Integer): String;
   procedure ErrorMessage(const s: String);
   function  RenameFiles(Path1, Path2: String): Integer;
   function  CopyFiles(Path1, Path2: String): Integer;
   function  UpString(stInp: String): String;
   procedure Delay(ASec, AMill: Word);
   function  ChengeString(const Source, OldSim, NewSim: String): String; //Изменить символ в строке
   function  GetMonthText(Value: Integer): String; //Возвратить строку названия месяца
   function  GetOneMonthText(Value: Integer; Leng: TLeng): String; //Возвратить строку названия месяца в настоящем времени
   function  GetUpFirstSimString(Value: String): String; //Возвращает строку с первым символом в верхнем регистре
   function  GetCurrencyString: String;

implementation

// Описание методов класса TSDFFile;

constructor TSFDFile.Create(FileName: String);
var
  F: TextFile;
  s: String;

begin
  inherited Create;
  FSize:= 0;
  AssignFile(F, FileName);
  try
    FSFDFile:= TStringList.Create;
    Reset(F);
    While not Eof(F) do
    begin
      ReadLn(F, s);
      FSFDFile.Add(s);
      Inc(FSize);
    end;
    CloseFile(F);
  except
    on E: EInOutError do
      Application.MessageBox(pChar('Ошибка # ' + IntToStr(E.ErrorCode) + #13'Доступа к ' +
      FileName), 'Ошибка', MB_ICONERROR+MB_OK);
  end;
end;

destructor TSFDFile.Destroy;
begin
  FSFDFile.Free;
  inherited Destroy;
end;

procedure TSFDFile.Free;
begin
  if Self <> nil then Destroy;
end;

function TSFDFile.GetDataFile(Index: Integer): String;
begin
  Result:= FSFDFile.Strings[Index];
end;

procedure TSFDFile.SetDataRepl(SeekValue, SetValue: String);
var
  i, spos: Integer;
  SFDStr: String;
begin
  for i:= 0 to FSize-1 do
  begin
    spos:= Pos(SeekValue, FSFDFile.Strings[i]);
    if spos <> 0 then
      begin
        SFDStr:= FSFDFile.Strings[i];
        Delete(SFDStr, spos, Length(SeekValue));
        Insert(Space(Length(SeekValue)), SFDStr, spos);
        Delete(SFDStr, spos, Length(SeekValue));
        Insert(SetValue, SFDStr, spos);
        FSFDFile.Strings[i]:= SFDStr;
      end;
  end;
end;
//------------------------------------------------------------------------------

// Описание методов класса TFileReestr;

constructor TFileReestr.Create;
begin
  inherited Create;
  FFileName:= '';
  FSize:= 0;
  IndexPtr:= nil;
  FirstPtr:= nil;
  LastPtr:= nil;
end;

destructor TFileReestr.Destroy;
begin
  inherited Destroy;
end;

procedure TFileReestr.Free;
begin
  if Self <> nil then Destroy;
end;

procedure TFileReestr.SetFileName(Name: String);
begin
  FFileName:= Name;
end;

function TFileReestr.CreateFile: Integer;
begin
  AssignFile(FFileReestr, FFileName);
  try
    Rewrite(FFileReestr);
    FSize:= FileSize(FFileReestr);
    Close;
    Result:= 0;
  except
    on E: EInOutError do
    begin
      Result:= 1;
      Application.MessageBox(pChar('Не возможно создать файл : ' + FFileName), 'Ошибка',
      MB_ICONERROR+MB_OK);
    end;
  end;
end;

function TFileReestr.Open: Integer;
begin
  AssignFile(FFileReestr, FFileName);
  try
    Reset(FFileReestr);
    FSize:= FileSize(FFileReestr);
    Result:= 0;
  except
    on E: EInOutError do
    begin
      Result:= 1;
      Application.MessageBox(pChar('Не возможно открыть файл : ' + FFileName), 'Ошибка',
      MB_ICONERROR+MB_OK);
    end;
  end;
end;

procedure TFileReestr.Close;
begin
  try
    CloseFile(FFileReestr);
  except
    on E: EInOutError do
      Application.MessageBox(pChar('Ошибка доступа к файлу ' + FFileName), 'Ошибка',
      MB_ICONERROR+MB_OK);
  end;
end;

procedure TFileReestr.Empty;
begin
  AssignFile(FFileReestr, FFileName);
  try
    Rewrite(FFileReestr);
    FSize:= FileSize(FFileReestr);
  except
    on E: EInOutError do
      Application.MessageBox(pChar('Ошибка доступа к файл : ' + FFileName), 'Ошибка',
      MB_ICONERROR+MB_OK);
  end;
end;

procedure TFileReestr.AppendRecord(Value: TReestrData);
begin
  try
    Seek(FFileReestr, FSize);
    Write(FFileReestr, Value);
  except
    on EInOutError do
      Application.MessageBox(pChar('Ошибка доступа к файлу : ' + FFileName), 'Ошибка',
      MB_ICONERROR+MB_OK);
  end;
end;

function TFileReestr.GetRecord(Index: Integer): TReestrData;
begin
  try
    Seek(FFileReestr, Index);
    Read(FFileReestr, FRecordData);
    Result:= FRecordData;
  except
    on EInOutError do
      Application.MessageBox(pChar('Ошибка доступа к файл : ' + FFileName), 'Ошибка',
      MB_ICONERROR+MB_OK);
  end;
end;

procedure TFileReestr.Delete(Index: Integer);
var
  i: Integer;

begin
  try
    for i:= 0 to FSize-1 do
    begin
      if i <> Index then begin
        Seek(FFileReestr, i);
        New(IndexPtr);
        With IndexPtr^ do
        begin
          Index:= i;
          Read(FFileReestr, ReestrData);
          Next:= nil;
        end;
        if LastPtr <> nil then
          LastPtr^.Next:= IndexPtr
        else
           FirstPtr:= IndexPtr;
        LastPtr:= IndexPtr;
      end;
    end;
    Close;
    Rewrite(FFileReestr);
    IndexPtr:= FirstPtr;
    While IndexPtr <> nil do
    begin
      Write(FFileReestr, IndexPtr^.ReestrData);
      LastPtr:= IndexPtr^.Next;
      Dispose(IndexPtr);
      IndexPtr:= LastPtr;
    end;
    Close;
    Open;
    if Index <> 0 then
      Seek(FFileReestr, Index-1)
    else
      Seek(FFileReestr, 0);
  except
    on EInOutError do
      Application.MessageBox(pChar('Ошибка доступа к файлу : ' + FFileName), 'Ошибка',
      MB_ICONERROR+MB_OK);
  end;
end;
//------------------------------------------------------------------------------

function LeadingZero(w: Integer): String;
var
  s: String;

begin
  s:= IntToStr(w);
  if Length(s) < 3 then
    Result:= Copy('00', 1, 2 - Length(s)) + s
  else
     Result:= s;
end;

procedure ErrorMessage(const s: String);
begin
  MessageDlg(s, mtError, [mbOK], 0);
end;

function CopyFiles(Path1, Path2: String): Integer;
var
  Buf: array [1..8048] of Byte;
  fs, NumRead, NumWrite: Integer;
  FromFile, ToFile: File;
  SearchRec: TSearchRec;

begin
  Result:= 0;
  try
    fs:= FindFirst(Path1 +'\*.*', faArchive, SearchRec);
    while fs = 0 do
      begin
        try
          AssignFile(FromFile, Path1 + '\' + SearchRec.Name);
          AssignFile(ToFile, Path2 + '\' + SearchRec.Name);
          Reset(FromFile, 1); Rewrite(ToFile, 1);
          repeat
            BlockRead(FromFile, Buf, SizeOf(Buf), NumRead);
            BlockWrite(ToFile, Buf, NumRead, NumWrite);
          until (NumRead = 0) or (NumWrite <> NumRead);
          CloseFile(FromFile); CloseFile(ToFile);
        except
          Result:= 1;
          Break;
        end;
        fs:= FindNext(SearchRec);
      end;
  finally
    FindClose(SearchRec);
  end;  
end;

function RenameFiles(Path1, Path2: String): Integer;
var
  Buf: array [1..8048] of Byte;
  fs, NumRead, NumWrite: Integer;
  FromFile, ToFile: File;
  SearchRec: TSearchRec;

begin
  Result:= 0;
  try
    fs:= FindFirst(Path1 + '\*.*', faArchive, SearchRec);
    while fs = 0 do
      begin
        try
          AssignFile(FromFile, Path1 + '\' + SearchRec.Name);
          AssignFile(ToFile, Path2 + '\' + SearchRec.Name);
          Reset(FromFile, 1); Rewrite(ToFile, 1);
          repeat
            BlockRead(FromFile, Buf, SizeOf(Buf), NumRead);
            BlockWrite(ToFile, Buf, NumRead, NumWrite);
          until (NumRead = 0) or (NumWrite <> NumRead);
          CloseFile(FromFile); CloseFile(ToFile);
          Erase(FromFile);
        except
          on EInOutError do
            begin
              Result:= 1;
              Break;
            end;
        end;
        fs:= FindNext(SearchRec);
      end;
  finally
    FindClose(SearchRec);
  end;
end;

function FormatRealString(s: String): String;
var
   i: Integer;

begin
  if Length(Trim(s)) <> 0 then
   begin
     Result:= '';
     if s[1]= '0' then
       Delete(s, 1, 1);
     for i:= 1 to Length(s) do
        if s[i]<> ' ' then
          Result:= Result+s[i];
   end
      else
          Result:= '0.00';
end;

function FormatString(s: String; count: Integer; AllignFormat: TAllignFormat): String;
var
   Buffer: String[255];
   size, i: Integer;
begin
  if Length(s) < count then
    begin
      size:= count-Length(s);
      for i:= 1 to size do
         Buffer[i]:= ' ';
      SetLength(Buffer, size);
      if AllignFormat = ALeft then
        s:= Buffer + s
      else
        s:= s + Buffer;
      Result:= s;
    end
  else
    Result:= s;
end;

function ScrollBoxPrint(SB: TScrollBox; mmLeft, mmTop: Real): Real;
const
    mmPerInch: Real = 25.4;
var
   SB_Inch:    Integer;
   Prn_Inch:   Integer;
   LeftMargin: Integer;
   TopMargin:  Integer;
   Scale:      Real;
   Ymax:       Integer;
   i:          Integer;

procedure PrintText(X0, Y0: Integer; Font0: TFont; S: String);
var
   X, Y: Integer;
begin
     X:= LeftMargin+Trunc((X0+SB.HorzScrollBar.Position)*Scale);
     Y:= TopMargin+Trunc((Y0+SB.VertScrollBar.Position)*Scale);
     With Printer.Canvas do
     begin
          Font:= Font0;
          TextOut(X, Y, S);
          if Y+ABS(Font.Height)>Ymax then
            Ymax:= Y+ABS(Font.Height);
     end;
end;

procedure PrintBevel(X0, Y0, dX, dY, Width0: Integer);
var
   X1, Y1, X2, Y2: Integer;
begin
     X1:= LeftMargin+Trunc((X0+SB.HorzScrollBar.Position)*Scale);
     Y1:= TopMargin+Trunc((Y0+SB.VertScrollBar.Position)*Scale);
     X2:= X1+Trunc(dX*Scale);
     Y2:= Y1+Trunc(dY*Scale);
     if Width0= 0 then Width0:= 1;
     With Printer.Canvas do
     begin
          Pen.Width:= Trunc(Width0*Scale);
          if (dX > 0) AND (dY > 0) then
            Rectangle(X1, Y1, X2, Y2)
          else
              begin
                   MoveTo(X1,Y1);
                   LineTo(X2, Y2);
              end;
         if Y2+Pen.Width div 2 > Ymax then
           Ymax:= Y2+Pen.Width div 2;
     end;
end;

begin
     SB_Inch:= SB.Font.PixelsPerInch;
     Prn_Inch:= GetDeviceCaps(Printer.Handle, LOGPIXELSX);
     Printer.Canvas.Font.PixelsPerInch:= Prn_Inch;
     {Расчет полей}
     LeftMargin:= Trunc(mmLeft/mmPerInch*Prn_Inch);
     TopMargin:= Trunc(mmTop/mmPerInch*Prn_Inch);
     {масштаб - отношение плотности/дюйм экранных пикселей к "принтерным"}
     Scale:= Prn_Inch/SB_Inch;
     {Лист не заполнен}
     Ymax:= 0;
     With SB do
         { Перебераем все компоненты}
         for i:= 0 to ControlCount-1 do
            if Controls[i] is TLabel then
              With Controls[i] as TLabel do
                  PrintText(Left, Top, Font, Caption)
            else
                if Controls[i] is TEdit then
                  With Controls[i] as TEdit do
                      PrintText(Left, Top, Font, Text)
                else
                    if Controls[i] is TBevel then
                      With Controls[i] as TBevel do
                          case Shape of
                            bsBox:        PrintBevel(Left, Top, Width, Height, Tag);
                            bsTopLine:    PrintBevel(Left, Top, Width-1, 0, Tag);
                            bsLeftLine:   PrintBevel(Left, Top, 0, Height-1, Tag);
                            bsRightLine:  PrintBevel(Left+Width-1, Top, 0, Height-1, Tag);
                            bsBottomLine: PrintBevel(Left, Top+Height-1, Width, 0, Tag);
                          end
                    else
                       if Controls[i] is TDBText then
                         With Controls[i] as TDBText do
                             PrintText(Left, Top, Font, GetTextFieldTable(DataSource.DataSet, DataField));

     {Высота заполнения листа}
     Result:= Trunc(Ymax/Prn_Inch*mmPerInch);
end;

procedure PanelPrint(PN: TPanel; mmLeft, mmTop: Real);
const
     mmPerInch: Real = 25.4;
var
   PN_Inch:    Integer;
   Prn_Inch:   Integer;
   LeftMargin: Integer;
   TopMargin:  Integer;
   Scale:      Real;
   i:          Integer;

procedure PrintText(X0, Y0: Integer; Font0: TFont; S: String);
var
   X, Y: Integer;
begin
     X:= LeftMargin+Trunc(X0*Scale);
     Y:= TopMargin+Trunc(Y0*Scale);
     With Printer.Canvas do
     begin
          Font:= Font0;
          TextOut(X, Y, S);
     end;
end;

procedure PrintBevel(X0, Y0, dX, dY, Width0: Integer);
var
   X1, Y1, X2, Y2: Integer;
begin
     X1:= LeftMargin+Trunc(X0*Scale);
     Y1:= TopMargin+Trunc(Y0*Scale);
     X2:= X1+Trunc(dX*Scale);
     Y2:= Y1+Trunc(dY*Scale);
     if Width0= 0 then Width0:= 1;
     With Printer.Canvas do
     begin
          Pen.Width:= Trunc(Width0*Scale);
          if (dX > 0) AND (dY > 0) then
            Rectangle(X1, Y1, X2, Y2)
          else
              begin
                   MoveTo(X1,Y1);
                   LineTo(X2, Y2);
              end;
     end;
end;

begin
     PN_Inch:= PN.Font.PixelsPerInch;
     Prn_Inch:= GetDeviceCaps(Printer.Handle, LOGPIXELSX);
     Printer.Canvas.Font.PixelsPerInch:= Prn_Inch;
     {Расчет полей}
     LeftMargin:= Trunc(mmLeft/mmPerInch*Prn_Inch);
     TopMargin:= Trunc(mmTop/mmPerInch*Prn_Inch);
     {масштаб - отношение плотности/дюйм экранных пикселей к "принтерным"}
     Scale:= Prn_Inch/PN_Inch;
     {Лист не заполнен}
     With PN do
         { Перебераем все компоненты}
         for i:= 0 to ControlCount-1 do
            if Controls[i] is TLabel then
              With Controls[i] as TLabel do
                  PrintText(Left, Top, Font, Caption)
            else
                if Controls[i] is TEdit then
                  With Controls[i] as TEdit do
                      PrintText(Left, Top, Font, Text)
                else
                    if Controls[i] is TBevel then
                      With Controls[i] as TBevel do
                          case Shape of
                            bsBox:        PrintBevel(Left, Top, Width, Height, Tag);
                            bsTopLine:    PrintBevel(Left, Top, Width-1, 0, Tag);
                            bsLeftLine:   PrintBevel(Left, Top, 0, Height-1, Tag);
                            bsRightLine:  PrintBevel(Left+Width-1, Top, 0, Height-1, Tag);
                            bsBottomLine: PrintBevel(Left, Top+Height-1, Width, 0, Tag);
                          end
                    else
                       if Controls[i] is TDBText then
                         With Controls[i] as TDBText do
                             PrintText(Left, Top, Font, GetTextFieldTable(DataSource.DataSet, DataField));
end;

function OpenTables(const ValueTables: array of TTable; fActive: Boolean): Integer;
var
   i: Integer;
begin
  Result:= 0;
  if fActive then
    Application.Hint:= 'Загрузка данных...';
  for i:= Low(ValueTables) to High(ValueTables) do
    try
       if ValueTables[i] <> nil then
           ValueTables[i].Active:= fActive;
       Application.ProcessMessages;
    except
        on E: EDatabaseError do begin
          MessageDlg('Ошибка доступа к таблице: ' + ValueTables[i].TableName,
            mtError, [mbOK], 0);
          Result:= 1;
          Break;
        end;
    end;
  Application.Hint:= '';
end;

function WriteOperInf(fRecordInfOper: TRecordInfOper; PathFileInf: String): Integer;
var
   FileInf: TFileInf;
begin
  Result:= 0;
  try
    AssignFile(FileInf, PathFileInf);
    Rewrite(FileInf);
    Write(FileInf, fRecordInfOper);
    CloseFile(FileInf);
  except
    on EInOutError do
    begin
      Result:= 1;
      Application.MessageBox(pChar('Ошибка доступа к файлу: ' + PathFileInf), 'Ошибка', MB_ICONERROR+MB_OK);
    end;
  end;
end;

function ReadOperInf(PathFileInf: String; var RecordInfOper: TRecordInfOper): Integer;
var
   FileInf: TFileInf;

begin
  Result:= 0;
  if FileExists(PathFileInf) then
    begin
      try
        AssignFile(FileInf, PathFileInf);
        Reset(FileInf);
        Read(FileInf, RecordInfOper);
        CloseFile(FileInf);
      except
        on EInOutError do
        begin
          Result:= 1;
          Application.MessageBox(pChar('Ошибка доступа к ' + PathFileInf), 'Ошибка', MB_ICONERROR+MB_OK);
        end;
      end;
    end
  else
    begin
      Result:= 1;
      Application.MessageBox(pChar('Файл  ' + PathFileInf + ' не найден.'), 'Ошибка', MB_ICONERROR+MB_OK);
    end;
end;

function MakeReadArxiv(PathArxIstochnic, PathArxPrijm: String; Flag: Integer): Integer;
var
  SearchRec: TSearchRec;
begin
  {$I-}
  Result:= 0;
  if Flag= 1 then
    begin
    {Создание архива}
      if FindFirst(PathArxPrijm, faDirectory, SearchRec) <> 0 then
        begin
          MkDir(PathArxPrijm);
          if IOResult <> 0 then
            Result:= 1
          else
            if CopyFiles(PathArxIstochnic, PathArxPrijm) <> 0 then
              Result:= 1;
        end
      else
        if CopyFiles(PathArxIstochnic, PathArxPrijm) <> 0 then
          Result:= 1;
      FindClose(SearchRec);
    end
  else
    begin
    {Чтение архива}
      if CopyFiles(PathArxIstochnic, PathArxPrijm) <> 0 then
        Result:= 1;
    end;
  {$I+}
end;

procedure EnabledButton(const Button: array of TButton; Enable: Boolean);
var
   i: Integer;
begin
  for i:= Low(Button) to High(Button) do
     if Button[i]<> nil then
       Button[i].Enabled:= Enable;
end;

procedure LockTables(const Tables: array of TTable; LockType: TLockType);
var
   i: Integer;
begin
  for i:= Low(Tables) to High(Tables) do
     if Tables[i]<> nil then
       Tables[i].LockTable(LockType);
end;

procedure UnLockTables(const Tables: array of TTable; LockType: TLockType);
var
   i: Integer;
begin
  for i:= Low(Tables) to High(Tables) do
     if Tables[i]<> nil then
       Tables[i].UnLockTable(LockType);
end;

function AllignTextStringGrid(ColWidths, TextWidth: Integer; Text: String; AllignStringGrid: TAllignStringGrid): String;

const
    OffSetSim= ' ';
    PixelsOffSetSim= 6;

var
  i: Integer;
  Delta: Integer;
  OffSetDelta: Integer;
  ResultWidthString: Integer;
  LenPixelText: Integer;

begin
  LenPixelText:= TextWidth;
  Delta:= ColWidths-TextWidth;
  case AllignStringGrid of
      Center: begin
                OffSetDelta:= Delta div 2;
                ResultWidthString:= TextWidth+OffSetDelta;
                for i:= 1 to OffSetDelta do
                   begin
                     LenPixelText:= LenPixelText+PixelsOffSetSim;
                     if LenPixelText>= ResultWidthString then
                       Break
                     else
                        Text:= OffSetSim+Text;
                   end;
                Result:= Text;
              end;
      Leftt:  begin
                Result:= Text;
              end;
      Rightt: begin
                ResultWidthString:= TextWidth+Delta;
                for i:= 1 to Delta do
                   begin
                     LenPixelText:= LenPixelText+PixelsOffSetSim;
                     if LenPixelText>= ResultWidthString then
                       Break
                     else
                        Text:= OffSetSim+Text;
                   end;
                Result:= Text;
              end;
  end;
end;

function GetAnsciiText(const AnsiStr: String): String;
var
  Row: Byte;
  i:   Integer;
  F_Search: Boolean;
begin
  Result:= '';
  for i:= 1 to Length(AnsiStr) do
     begin
       F_Search:= False;
       for Row:= 1 to 70 do
          if CodePageANSItoANSCII[Row, 1]= Ord(AnsiStr[i]) then
            begin
              Result:= Result + Char(CodePageANSItoANSCII[Row, 2]);
              F_Search:= True;
              Break;
            end;
       if not F_Search then
         Result:= Result + AnsiStr[i];
     end;
end;

function GetAnsiText(const AnsciiStr: String): String;
var
  Row: Byte;
  i:   Integer;
  F_Search: Boolean;
begin
  Result:= '';
  for i:= 1 to Length(AnsciiStr) do
     begin
       F_Search:= False;
       for Row:= 1 to 70 do
          if CodePageANSItoANSCII[Row, 2]= Ord(AnsciiStr[i]) then
            begin
              Result:= Result + Char(CodePageANSItoANSCII[Row, 1]);
              F_Search:= True;
              Break;
            end;
       if not F_Search then
         Result:= Result + AnsciiStr[i];
     end;
end;

function GetStrOtchetDate(OtchetDate: Integer): String;
var
  s:    String;
  Mes:  Integer;
  Year: String;

begin
  s:= IntToStr(OtchetDate);
  if Length(s)<6 then
    begin
      Mes:= StrToIntDef(Copy(s, 1, 1), 0);
      Year:= Copy(s, 2, 4);
    end
  else
    begin
      Mes:= StrToIntDef(Copy(s, 1, 2), 0);
      Year:= Copy(s, 3, 4);
    end;
  Result:= Month[Mes] + ' месяц ' + Year + 'г.';
end;

procedure GetSpaceToTextFile(var F: TextFile; Count: Integer);
var
  i: Integer;
begin
  for i:= 1 to Count do
    WriteLn(F, '');
end;

function Space(Count: Integer): String;
var
  i: Integer;
begin
  Result:= '';
  for i:= 1 to Count do
     Result:= Result + ' ';
end;

function GetStringSim(Count: Integer; CodSim: Byte): String;
var
  i: Integer;
begin
  Result:= '';
  for i:= 1 to Count do
     Result:= Result + Chr(CodSim);
end;

function GetTextFieldTable(Table: TDataSet; Field: String): String;
var
  TextField: Variant;
begin
  TextField:= Table[Field];
  case VarType(TextField) of
      varString:   Result:= TextField;
      varSmallint: Result:= IntToStr(TextField);
      varInteger:  Result:= IntToStr(TextField);
      varSingle:   Result:= IntToStr(TextField);
      varDouble:   Result:= FloatToStr(TextField);
      varCurrency: Result:= FloatToStr(TextField);
      varDate:     Result:= DateToStr(TextField);
      varBoolean:  if TextField then
                     Result:= 'Да '
                   else
                      Result:= 'Нет';
  end;
end;

function GetStringToAscii(s: String): String;
var
  i: Integer;
  CountSpace: Integer;
  AsciiSpace: Integer;

begin
  CountSpace:= 0;
  s:= TrimRight(s);
  for i:= 1 to Length(s) do
     if s[i]= ' ' then
       CountSpace:= CountSpace + 1
     else
       Break;
  AsciiSpace:= CountSpace div 2;
  s:= Trim(s);
  for i:= 1 to AsciiSpace do
     s:= ' ' + s;
  Result:= s;
end;

function GenDBPassword(s: String): TPassword;
var
  i: Integer;
  p: TPassword;

begin
  FillChar(p, sizeOf(p), #0);
  for i:= 1 to Length(s) do
     p[i]:= s[i];
  Result:= p;
end;

function GenInputPassword(s: String): TPassword;
var
  i: Integer;
  P: TPassword;
  Value: Integer;
  Key_Sum: Integer;
begin
  Key_Sum:= 0;
  FillChar(P, SizeOf(P), #0);
  for i:= 1 to Length(s) do
     Key_Sum:= Key_Sum + Ord(s[i]);
  for i:= 1 to Length(s) do begin
     Value:= Key_Sum mod Ord(s[i]);
     P[i]:= Chr(Value);
  end;
  Result:= P;
end;

procedure DecoderPassword(var p: TPassword);
var
  i: Integer;

begin
  for i:= 1 to sizeOf(p) do
     p[i]:= Chr(Ord(p[i]) xor LenPassword);
end;

procedure CoderPassword(var p: TPassword);
var
  i: Integer;

begin
  for i:= 1 to sizeOf(p) do
     p[i]:= Chr(Ord(p[i]) xor LenPassword);
end;

procedure TblPXPasswordTable(hDb: hDBIDb; Password: String; const ValueTables: array of TTable);
var
  TblDesc: CRTblDesc;
  i: Integer;

begin
  for i:= Low(ValueTables) to High(ValueTables) do
     if ValueTables[i] <> nil then begin
       FillChar(TblDesc, sizeof(CRTblDesc), #0);
       StrPCopy(TblDesc.szTblName, ValueTables[i].TableName);
       TblDesc.szTblType:= szParadox;
       StrPCopy(TblDesc.szPassword, Password);
       TblDesc.bProtected:= True;
       Check(DbiDoRestructure(hDb, 1, @TblDesc, nil, nil, nil, false));
     end;
end;

procedure TblPXPasswordQuery(hDb: hDBIDb; Password: String; const ValueTables: array of String);
var
  TblDesc: CRTblDesc;
  i: Integer;

begin
  for i:= Low(ValueTables) to High(ValueTables) do
     if ValueTables[i] <> 'Null' then begin
       FillChar(TblDesc, sizeof(CRTblDesc), #0);
       StrPCopy(TblDesc.szTblName, ValueTables[i]);
       TblDesc.szTblType:= szParadox;
       StrPCopy(TblDesc.szPassword, Password);
       if Password <> '' then
         TblDesc.bProtected:= True
       else
         TblDesc.bProtected:= False;
       Check(DbiDoRestructure(hDb, 1, @TblDesc, nil, nil, nil, false));
     end;
end;

procedure TblPXPack(hDb: hDBIDb; const ValueTables: array of TTable);
var
  TblDesc: CRTblDesc;
  i: Integer;

begin
  for i:= Low(ValueTables) to High(ValueTables) do
     if ValueTables[i] <> nil then
       begin
         FillChar(TblDesc, sizeof(CRTblDesc), #0);
         StrPCopy(TblDesc.szTblName, ValueTables[i].TableName);
         TblDesc.szTblType:= szParadox;
         TblDesc.bPack:= TRUE;
         Check(DbiDoRestructure(hDb, 1, @TblDesc, nil, nil, nil, false));
       end;
end;

procedure EnabledItemsMenu(const Value: array of TMenuItem; Enable: Boolean);
var
  i: Integer;

begin
  for i:= Low(Value) to High(Value) do
     if Value[i] <> nil then
       Value[i].Enabled:= Enable;
end;

function UpString(stInp: String): String;
var
  k: Integer;
begin
  Result:= stInp;
  for k:= 1 to Length(Result) do
    begin
      Result[k]:= UpCase(Result[k]);
      if Result[k] >= 'а' then
        Result[k]:= Chr(Ord('А') + Ord(Result[k]) - Ord('а'));
      if Result[k] = 'е' then
        Result[k]:= 'Е';
    end;
end;

procedure Delay(ASec, AMill: Word);
var
  TimeOut: TDateTime;
begin
  TimeOut:= Now + EncodeTime(0, ASec div 60, ASec mod 60, AMill);
  while Now < TimeOut do
    Application.ProcessMessages;
end;

function  ChengeString(const Source, OldSim, NewSim: String): String;
var
  i: Integer;

begin
  Result:= '';
  for i:= 1 to Length(Source) do
    if Source[i] = OldSim then
      Result:= Result + NewSim
      else
        Result:= Result + Source[i];
end;

function GetMonthText(Value: Integer): String;
begin
  Result:= '';
  if (Value <= 12) AND (Value >= 1) then
    Result:= Month[Value];
end;

function GetOneMonthText(Value: Integer; Leng: TLeng): String;
begin
  Result:= '';
  if (Value <= 12) AND (Value >= 1) then
  begin
    if Leng = Rus then
      Result:= RusOneMonth[Value];
    if Leng = Ukr then
      Result:= UkrOneMonth[Value];
  end;
end;

function GetUpFirstSimString(Value: String): String;
var
  i: Integer;

begin
  for i:= 1 to 9 do
    if Value[1] = Sim[i, 1] then
    begin
      Value[1]:= Sim[i, 2];
      Break;
   end;
   Result:= Value;
end;

function GetCurrencyString: String;
begin
  Result:= CurrencyString;
end;

end.
