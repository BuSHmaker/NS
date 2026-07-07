unit ComPort0;

interface

uses
  Classes;

type
  TReceiveThread = class(TThread)
  private
    { Private declarations }
    SRead:string;
  protected
    procedure Execute; override;
    procedure UpdateProcedure;
  public
    P:function(S:string):integer;
  end;

procedure InitComPort(Num,Baud:integer);
function ReadCom:string;
procedure CloseComPort;

implementation

uses SysUtils,Windows;

var
 ComHandle:integer;

function ReadCom:string;
var
 KolRead:integer;
 Buff:char;
begin
 Result:='';
 repeat
  KolRead:=FileRead(ComHandle,Buff,1);
  if KolRead>0 then
   begin
    if (Buff=#13) then
     FileRead(ComHandle,Buff,1)
    else
     Result:=Result+Buff;
   end;
 until (KolRead<=0) or (Buff=#10)
end;

procedure InitComPort(Num,Baud:integer);
var
 TimeOut:TCommTimeouts;
 sizeLP:Cardinal;
 lpCC:TCommConfig;
begin
 ComHandle:=FileOpen('COM'+IntToStr(Num),fmOpenReadWrite or fmShareExclusive);
 GetCommTimeouts(ComHandle,TimeOut);
 TimeOut.ReadIntervalTimeout:=10;
 TimeOut.ReadTotalTimeoutConstant:=30;
 TimeOut.ReadTotalTimeoutMultiplier:=10;
 SetCommTimeouts(ComHandle,TimeOut);
 sizeLP:=sizeof(lpCC);
 GetCommConfig(ComHandle,lpCC,sizeLP);
 lpCC.dcb.BaudRate:=Baud;
 lpCC.dcb.ByteSize:=8;
 lpCC.dcb.Parity:=0;
 lpCC.dcb.StopBits:=0;

 SetCommConfig(ComHandle,lpCC,sizeof(lpcc));
end;

procedure CloseComPort;
begin
 FileClose(ComHandle);
end;

procedure TReceiveThread.Execute;
begin
 while not Terminated do
  begin
   SRead:=ReadCom;
   if SRead<>'' then
    Synchronize(UpdateProcedure);
  end;
end;

procedure TReceiveThread.UpdateProcedure;
begin
 if Assigned(P) then
  P(SRead);
end;

end.
