unit SelectOrderHodkaForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs;

type
  TfmSelectOrderHodka = class(TForm)
  private
    { Private declarations }
     FOrderNo: Integer;
     FPostNo: Integer;
     FDateBegin: TDateTime;
     FDateEnd: TDateTime;
  public
    { Public declarations }
  end;

  TGetOrderHodka = record
     OrderNo: Integer;
     PostNo: Integer;
     DateBegin: TDateTime;
     DateEnd: TDateTime;
  end;

var
  fmSelectOrderHodka: TfmSelectOrderHodka;

  function ShowSelectOrderHodkaForm: TGetOrderHodka;


implementation

{$R *.DFM}

function ShowSelectOrderHodkaForm: TGetOrderHodka;
begin
  Result.OrderNo:= 0;
  Result.PostNo:= 0;
  Result.DateBegin:= 0;
  Result.DateEnd:= 0;
  with TfmSelectOrderHodka.Create(Application) do
    try
      if ShowModal = mrOK then
      begin
        Result.OrderNo:=   FOrderNo;
        Result.PostNo:=    FPostNo;
        Result.DateBegin:= FDateBegin;
        Result.DateEnd:=   FDateEnd;
      end;
    finally
      Free;
    end;
end;

end.
