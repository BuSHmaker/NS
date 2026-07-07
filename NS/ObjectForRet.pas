unit ObjectForRet;

interface
//список складов
type
  TRetSklad=class(TObject)
   SkladNo:SmallInt;
   SkladName:string;
   constructor Create(fSkladNo:SmallInt;fSkladName:string);
 end;
//типы накладных
type
  TRetBuh=class(TObject)
   TipNo:SmallInt;
   TipName:string;
   constructor Create(fTipNo:SmallInt;fTipName:string);
end;
//для печати возвратной ндс
type
  TPrintNaklRRetNDSNaklNo=class(TObject)
   NaklR_NaklNo:integer;
   NaklRRet_NaklNo:Integer;
   constructor Create(fNaklR_NaklNo,fNaklRRet_NaklNo:integer);
end;
//Группы агентов
type
  TGroupSotrud=class(TObject)
   GroupSotrudNo:SmallInt;
   GroupSotrudName:string;
   constructor Create(fGroupSotrudNo:SmallInt;fGroupSotrudName:string);
end;

implementation

constructor TRetSklad.Create(fSkladNo:SmallInt;fSkladName:string);
begin
 SkladNo:=fSkladNo;
 SkladName:=fSkladName;
end;

constructor TRetBuh.Create(fTipNo:SmallInt;fTipName:string);
begin
 TipNo:=fTipNo;
 TipName:=fTipName;
end;


constructor TPrintNaklRRetNDSNaklNo.Create(fNaklR_NaklNo,fNaklRRet_NaklNo:integer);
begin
 NaklR_NaklNo:=fNaklR_NaklNo;
 NaklrRet_NaklNo:=fNaklRRet_NaklNo;
end;

constructor TGroupSotrud.Create(fGroupSotrudNo:SmallInt;fGroupSotrudName:string);
begin
 GroupSotrudNo:=fGroupSotrudNo;
 GroupSotrudName:=fGroupSotrudName; 
end;

end.
