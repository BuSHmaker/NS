unit SelNaklI0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs;

type
  TfmSelNaklI = class(TForm)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type
 TSelNaklI=record
  Tip:SmallInt;
  DateBegin:TDate;
  DateEnd:TDate;
end;  

var
  fmSelNaklI: TfmSelNaklI;

implementation

{$R *.DFM}

end.
