unit PictureView;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ActnList, ComCtrls, ToolWin, ExtCtrls, StdCtrls, Spin,IniFiles;
//const
//  PathForPic = '\\XEON\ISL\Коллекция картинок\';

type
  TfmPicture = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList: TActionList;
    aExit: TAction;
    ScrollBox1: TScrollBox;
    pbPic: TPaintBox;
    Label1: TLabel;
    SpinEdit1: TSpinEdit;
    procedure aExitExecute(Sender: TObject);
    procedure pbPicPaint(Sender: TObject);
    procedure pbPicMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure pbPicClick(Sender: TObject);
    procedure SpinEdit1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
   PathForPic : string;
   Thumb,CountPictures:integer;
    { Public declarations }
  end;
var
  fmPicture: TfmPicture;
procedure PictureView0;
procedure PictureView1;
implementation
uses data, PictureCollectionClass, StoreChek0, StoreChekForContract0;
{$R *.DFM}

procedure PictureView0;
 var i : integer;
 begin
   fmPicture:= TfmPicture.Create(Application);
    try
      fmPicture.Thumb := 175;
      PicCollect := TPicturesCollection.create(fmPicture.Thumb);
      PicCollect.Path := fmPicture.PathForPic ;
      PicCollect.Filter(fmStroreCheck.PostNo,fmStroreCheck.AddrNo);
      PicCollect.Cols := 3;

      fmPicture.Caption := fmPicture.Caption + ' с '+DateToStr(fmStroreCheck.DateBegin)+ ' по '+DateToStr(fmStroreCheck.DateEnd);
      for i := 0 to PicCollect.Count -1 do
         begin
           if (PicCollect.Dates[i] < fmStroreCheck.DateBegin) or
              (PicCollect.Dates[i] > fmStroreCheck.DateEnd) then
               begin
                PicCollect.Orders[i] := -1;
              //  PicCollect.DelPic(i);
               end else fmPicture.CountPictures := fmPicture.CountPictures+1;
         end;
      fmPicture.pbPic.Align := alNone;
      fmPicture.pbPic.Height := Round(fmPicture.Thumb*fmPicture.CountPictures / PicCollect.Cols);
      with fmPicture do
        begin
         pbPic.Width := PicCollect.Width;
         pbPic.Height := PicCollect.Height;
  //  fmPict.Photos.Active := True;
         ShowModal;
//  fmPict.Photos.Active := False;
//  fmPict.WindowState := wsNormal;
        end;
    finally
      fmPicture.Free;
    end;
 end;

procedure PictureView1;
 var i: integer;
 begin
   fmPicture:= TfmPicture.Create(Application);
    try
      fmPicture.Thumb := 175;
      PicCollect := TPicturesCollection.create(fmPicture.Thumb);
      PicCollect.Path := fmPicture.PathForPic;
      PicCollect.Filter(fmStroreCheckForContract.PostNo,fmStroreCheckForContract.AddrNo);
      PicCollect.Cols := 3;

      fmPicture.Caption := fmPicture.Caption + ' с '+DateToStr(fmStroreCheckForContract.DateBegin)+ ' по '+DateToStr(fmStroreCheckForContract.DateEnd);
      for i := 0 to PicCollect.Count -1 do
         begin
           if (PicCollect.Dates[i] < fmStroreCheckForContract.DateBegin) or
              (PicCollect.Dates[i] > fmStroreCheckForContract.DateEnd) then
               begin
                PicCollect.Orders[i] := -1;
                //PicCollect.DelPic(i);
               end else fmPicture.CountPictures := fmPicture.CountPictures+1;
         end;
      fmPicture.pbPic.Align := alNone;
      fmPicture.pbPic.Height := Round(fmPicture.Thumb*fmPicture.CountPictures / PicCollect.Cols);
      with fmPicture do
        begin
         pbPic.Width := PicCollect.Width;
         pbPic.Height := PicCollect.Height;
         ShowModal;
        end;
    finally
      fmPicture.Free;
    end;



 end;
procedure TfmPicture.aExitExecute(Sender: TObject);
begin
Close;
end;

procedure TfmPicture.pbPicPaint(Sender: TObject);
begin
  PicCollect.Paint(pbPic.Canvas);
end;

procedure TfmPicture.pbPicMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  PicCollect.Select(x,y);
  PicCollect.Paint(pbPic.Canvas);
end;

procedure TfmPicture.pbPicClick(Sender: TObject);
begin
  PicCollect.ExtView(fmPicture.Handle,PicCollect.Selected);
end;

procedure TfmPicture.SpinEdit1Change(Sender: TObject);
begin
 try
 if SpinEdit1.Value > 50 then
 begin
  PicCollect.ThrumbSize := SpinEdit1.Value;
  fmPicture.pbPic.Height := Round(fmPicture.Thumb*fmPicture.CountPictures / PicCollect.Cols);
  PicCollect.Paint(pbPic.Canvas);
 end;
 except
  //
 end;
end;

procedure TfmPicture.FormCreate(Sender: TObject);
var Ini:TIniFile;

begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 PathForPic:=Ini.ReadString('Options','PathForPictures','\\XEON\ISL\Коллекция картинок');
 Ini.Free;
end;

end.
