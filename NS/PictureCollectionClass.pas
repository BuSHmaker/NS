unit PictureCollectionClass;

interface

uses
  Windows, ShellAPI,Messages, SysUtils, FileCtrl,Classes, Graphics, Jpeg, Dialogs;


Type
  TPicturesCollection = class
  Private
    Thumb : Array of TBitmap;
    JPEG : TJPEGImage;
    TMP : TBitmap;
    fCount : Integer;
    hi : Integer;
    fSelect : Integer;
    Coord : Array of TRect;
    Order : Array of Integer;
    Descr : Array of TDateTime;
    Files : Array of String;
    fMyPath : String;
    fThSize : Integer;
    fCols : Integer;
    fPostNo, fAddrNo : Integer;
    Procedure IncLen;
    function GetPic(Index : Integer) : Integer;
    function GetDate(Index : Integer) : TDateTime;
    function GetPath(Index : Integer) : String;
    function GetWidth : Integer;
    function GetHeight : Integer;
    Procedure SetDate(Index : Integer; Value : TDateTime);
    Procedure SetPic(Index, Value : Integer);
    Procedure SetThrumb(Value : Integer);
    Procedure SetCols(Value : Integer);
    Procedure PaintPic(Index : Integer);
  Public
    Constructor Create(ThrumbSize : Integer = 100);   //Создаёт массив картинок с высотой картинки = ThrumbSize
    Destructor Destroy; override;
    Function AddPic(FileName : String; DatePic : TDateTime) : String;  // Добавляет картинку в Массив
    Function DelPic(Index : Integer) : Integer; //Удаление картинки (Index - её номер)
    Function ExtView(Handle : HWND; Index : Integer) : Boolean; //Внешний просмотр - Handle- Окно владелец, Index - Номер кртинки
    Function Select(x,y : Integer) : Integer; overload; //Выделение кртинки по координатам контекста
    Function Select(Next : Boolean) : Integer; overload; //Выделение Next = True - След-я, False - Предыдущая
    Procedure Paint(Canvas : TCanvas); //Canvas - Канва контекста отображения
    Procedure Filter(PostNo, AddrNo : Integer); //После Create задаёт параметры фильтрации картинок.
    Property Count : Integer Read fCount;//Кол-во картинок
    Property Cols : Integer Read fCols Write SetCols; //Кол-во колонок
    Property Width : Integer Read GetWidth;
    Property Height : Integer Read GetHeight;
    Property _PostNo : Integer Read fPostNo;
    Property _AddrNo : Integer Read fAddrNo;
    Property Selected : Integer Read fSelect Write fSelect;  //Возвращает номер выделенной картинки
    Property Path : String Read fMyPath Write fMyPath; //Указывать после Create (Из ИНИ)
    Property Orders[Index : Integer] : Integer Read GetPic Write SetPic; //Порядок
    Property Paths[Index : Integer] : String Read GetPath;
    Property Dates[Index : Integer] : TDateTime Read GetDate Write SetDate;
    Property ThrumbSize : Integer Read fThSize Write SetThrumb;  //Верт. размер кртинок
  end;

  //Порядок - Create - Path - Filter - Cols

Var
  PicCollect : TPicturesCollection;

implementation

  Procedure TPicturesCollection.SetThrumb;
  Var
    i : Integer;
  Begin
    For i := 0 To Hi do
    Begin
      JPEG.LoadFromFile(Files[i]);
      JPEG.DIBNeeded;
      TMP.Width := JPEG.Width;
      TMP.Height := JPEG.Height;
      TMP.Canvas.Draw(0,0,JPEG);
      PaintPic(i);
    end;
  end;

  function TPicturesCollection.GetPath;
  Begin
    If (Index >= 0)and(Index <= Hi) Then Result := Files[Index];
  end;

  function TPicturesCollection.GetDate;
  Begin
    If (Index >= 0)and(Index <= Hi) Then Result := Descr[Index];
  end;

  Procedure TPicturesCollection.SetDate;
  Begin
    Descr[Index] := Value;
  end;

  Procedure TPicturesCollection.Filter;
  Var
    i : Integer;
    FileName, Desc : String;
    F : TSearchRec;
  Begin
    For i := 0 to hi do
      Thumb[i].Free;
    fCount := 0;
    Hi := -1;
    fSelect := -1;
    fPostNo := PostNo; fAddrNo := AddrNo;
    SetLength(Thumb,fCount);
    SetLength(Order,fCount);
    SetLength(Descr,fCount);
    SetLength(Coord,fCount);
    SetLength(Files,fCount);
    FileName := Path+'\_'+IntToStr(fPostNo)+'\_'+IntToStr(fAddrNo)+'\';
    i := FindFirst(FileName+'*.jpg',$3F,F);
    While i = 0 do
    Begin
      Desc := F.Name;
      While Pos('_',Desc)<>0 do Desc[Pos('_',Desc)] := '.';
      Delete(Desc,Pos('-',Desc),Length(Desc));
      IncLen;
      JPEG.LoadFromFile(FileName+F.Name);
      JPEG.DIBNeeded;
      TMP.Width := JPEG.Width;
      TMP.Height := JPEG.Height;
      TMP.Canvas.Draw(0,0,JPEG);
      Files[hi] := FileName+F.Name;
      Descr[hi] := StrToDate(Desc);
      PaintPic(Hi);
      i := FindNext(F);
    end;
    FindClose(F);
  end;

  function TPicturesCollection.GetPic(Index : Integer) : Integer;
  Begin
    Result := Order[index];
  end;


  Procedure TPicturesCollection.SetCols(Value : Integer);
  Begin
    fCols := Value;
  end;

  function TPicturesCollection.GetWidth;
  Begin
    Result := Round(fThSize*1.5+5)*fCols;
  end;

  function TPicturesCollection.GetHeight;
  Begin
    Result := (fThSize+20)*(fCount div fCols+1);
  end;

  Procedure TPicturesCollection.SetPic;
  Begin
    Order[index] := Value;
  end;

  Procedure TPicturesCollection.IncLen;
  Begin
    inc(fCount);
    inc(hi);
    SetLength(Thumb,fCount);
    Thumb[hi] := TBitmap.Create;
    SetLength(Order,fCount);
    Order[hi] := hi;
    SetLength(Descr,fCount);
    SetLength(Coord,fCount);
    SetLength(Files,fCount);
  end;

  Function TPicturesCollection.ExtView;
  Begin
    If (Index >= 0)and(Index <= Hi) Then ShellExecute(Handle,'open',PChar(Files[Index]),nil,PChar(ExtractFilePath(Files[Index])),SW_SHOWNORMAL);
  end;

  Constructor TPicturesCollection.Create;
  Begin
    fCount := 0;
    hi := -1;
    fselect := -1;
    fAddrNo := -1;
    fPostNo := -1;
    TMP := TBitmap.Create;
    JPEG := TJPEGImage.Create;
    fCols := 1;
    fThSize := ThrumbSize;
  end;

  Destructor TPicturesCollection.Destroy;
  Var
    i : Integer;
  Begin
    For i := 0 to hi do
      Thumb[i].Free;
    Finalize(Thumb);
    Finalize(Order);
    Finalize(Descr);
    Finalize(Files);
    TMP.Free;
    JPEG.Free;
  end;


  Function TPicturesCollection.AddPic;
  Var
    i : Integer;
  Begin
    Result := '';
    If Not FileExists(FileName) Then Exit;
    IncLen;
    JPEG.LoadFromFile(FileName);
    JPEG.DIBNeeded;
    TMP.Width := JPEG.Width;
    TMP.Height := JPEG.Height;
    TMP.Canvas.Draw(0,0,JPEG);
    FileName := DateToStr(DatePic);
    While Pos('.',FileName)<>0 do FileName[Pos('.',FileName)] := '_';
    If Not DirectoryExists(Path+'\_'+IntToStr(fPostNo)) Then
    If Not CreateDir(Path+'\_'+IntToStr(fPostNo)) Then MessageBox(GetDC(GetForegroundWindow),PChar(Path+'\_'+IntToStr(fPostNo)),'Error',MB_OK);
    If Not DirectoryExists(Path+'\_'+IntToStr(fPostNo)+'\_'+IntToStr(fAddrNo)) Then
    If Not CreateDir(Path+'\_'+IntToStr(fPostNo)+'\_'+IntToStr(fAddrNo)) Then MessageBox(GetDC(GetForegroundWindow),PChar(Path+'\_'+IntToStr(fPostNo)+'\_'+IntToStr(fAddrNo)),'Error',MB_OK);
    For i := 0 to 10000 do
      If not FileExists(Path+'\_'+IntToStr(fPostNo)+'\_'+IntToStr(fAddrNo)+'\'+FileName+'-'+IntToStr(i)+'.jpg') Then
      Begin
        FileName := FileName+'-'+IntToStr(i);
        Break;
      end;
    Files[hi] := Path+'\_'+IntToStr(fPostNo)+'\_'+IntToStr(fAddrNo)+'\'+FileName+'.jpg';
    JPEG.SaveToFile(Files[hi]);
    Descr[hi] := DatePic;
    PaintPic(Hi);
    Result := Files[hi];
  end;

  Function TPicturesCollection.DelPic(Index : Integer) : Integer;
  Var
     F : File;
  Begin
    Result := -1;
    If (index < 0) or (Index > hi) Then Exit;
    AssignFile(F,Files[Index]);
    Erase(F);
    Dec(fCount);
    Thumb[Index] := Thumb[hi];
    Order[Index] := Order[hi];
    Descr[Index] := Descr[hi];
    Coord[Index] := Coord[hi];
    Files[Index] := Files[hi];
    Dec(Hi);
    SetLength(Thumb,fCount);
    SetLength(Order,fCount);
    SetLength(Descr,fCount);
    SetLength(Coord,fCount);
    SetLength(Files,fCount);
  end;

  Procedure TPicturesCollection.PaintPic;
  Var
    W,H : Integer;
  Begin
    If (Index < 0) or (Index > hi) Then Exit;
    Thumb[index].Canvas.Brush.Color := clBtnShadow;
    Thumb[index].TransparentColor := clBtnShadow;
    Thumb[index].Canvas.Font.Name := 'Times New Roman';
    Thumb[index].Canvas.Font.Size := 10;
    Thumb[index].Canvas.Font.Color := clBlack;
    W := Round(fThSize*1.5);
    H := Round(fThSize+15);
    Thumb[index].Width := W;
    Thumb[index].Height := H;
    If fSelect <> Index Then
      Thumb[index].Canvas.Brush.Color := clWhite
    else
      Thumb[index].Canvas.Brush.Color := clBlack;
    Thumb[index].Canvas.FillRect(Rect(0,0,W-1,H-1));
    If fSelect <> Index Then
      Thumb[index].Canvas.Brush.Color := clBlack
    else
      Thumb[index].Canvas.Brush.Color := clWhite;
    Thumb[index].Canvas.FillRect(Rect(1,1,W,H));
    Thumb[index].Canvas.Brush.Color := clBtnFace;
    Thumb[index].Canvas.FillRect(Rect(1,1,W-1,H-1));
    W := TMP.Width;
    H := TMP.Height;
    If W div 2 > H Then
    Begin
      H := Round((fThSize*1.5-20)/W*H); W := Round(fThSize*1.5-20);
      Thumb[index].Canvas.StretchDraw(Rect(10,Round((fThSize-H)/2),W+10,H+Round((fThSize-H)/2)),TMP);
    end
    else
    Begin
      W := Round((fThSize-5)/H*W); H := Round(fThSize-5);
      Thumb[index].Canvas.StretchDraw(Rect(Round((fThSize*1.5-W)/2),3,W+Round((fThSize*1.5-W)/2),H+3),TMP);
    end;
    W := Thumb[index].Canvas.TextWidth(DateToStr(Descr[Index]));
    Thumb[index].Canvas.TextRect(Rect(1,fThSize,Round(fThSize*1.5)-1,fThSize+14),Round(fThSize*1.5/2-W/2),fThSize,DateToStr(Descr[Index]));
  end;

  Function TPicturesCollection.Select(x,y : Integer) : Integer;
  Var
   i : Integer;
  Begin
    Result := -1;
    For i := 0 To hi do
      If PtInRect(Coord[i],Point(x,y)) Then
      Begin
        Result := i;
        Break
      end;
    i := fSelect;
    If fSelect <> Result Then fSelect := Result;
    If (fSelect >= 0) and (fSelect <= Hi) Then
    Begin
      JPEG.LoadFromFile(Files[fSelect]);
      JPEG.DIBNeeded;
      TMP.Width := JPEG.Width;
      TMP.Height := JPEG.Height;
      TMP.Canvas.Draw(0,0,JPEG);
      PaintPic(fSelect);
    end;
    If (i >= 0) and (i <= Hi) Then
    Begin
      JPEG.LoadFromFile(Files[i]);
      JPEG.DIBNeeded;
      TMP.Width := JPEG.Width;
      TMP.Height := JPEG.Height;
      TMP.Canvas.Draw(0,0,JPEG);
      PaintPic(i);
    end;
    Exit;
  end;

  Function TPicturesCollection.Select(Next : Boolean) : Integer;
  Var
   i : Integer;
  Begin
    If Hi = -1 Then Exit;
    i := fSelect;
    If Next Then
    Begin
      If fSelect < Hi Then
        Inc(fSelect)
      else
        fSelect := 0;
    end
    else
    Begin
      If fSelect > 0 Then
        Dec(fSelect)
      else
        fSelect := Hi;
    end;
    If (fSelect >= 0) and (fSelect <= Hi) Then
    Begin
      JPEG.LoadFromFile(Files[fSelect]);
      JPEG.DIBNeeded;
      TMP.Width := JPEG.Width;
      TMP.Height := JPEG.Height;
      TMP.Canvas.Draw(0,0,JPEG);
      PaintPic(fSelect);
    end;
    If (i >= 0) and (i <= Hi) Then
    Begin
      JPEG.LoadFromFile(Files[i]);
      JPEG.DIBNeeded;
      TMP.Width := JPEG.Width;
      TMP.Height := JPEG.Height;
      TMP.Canvas.Draw(0,0,JPEG);
      PaintPic(i);
    end;
    Result := fSelect;
    Exit;
  end;

  Procedure TPicturesCollection.Paint;
  Var
    W,H,r,c,x,y,Index : Integer;
  Begin
    W := Round(fThSize*1.5);
    H := Round(fThSize+15);
    TMP.Width := (W+5)*fCols;
    TMP.Height := (H+5)*(fCount div Cols+1);
    TMP.Canvas.Brush.Color := clBtnFace;
    TMP.Canvas.FillRect(Rect(0,0,TMP.Width,TMP.Height));
    For Index := 0 To Hi Do
    if Orders[Index] <> -1 then
    Begin
      C := ((Index) mod fcols);
      R := (Index DIV fcols);
      X := C*(W+5); Y := R*(H+5);
      Coord[index] := Rect(x,y,Thumb[index].Width+x,Thumb[index].Height+y);
      TMP.Canvas.CopyRect(Coord[Index],Thumb[index].Canvas,Rect(0,0,w,h));
    end;
    Canvas.CopyRect(Rect(0,0,Tmp.Width,TMP.Height),Tmp.Canvas,Rect(0,0,Tmp.Width,TMP.Height));
  end;
end.


