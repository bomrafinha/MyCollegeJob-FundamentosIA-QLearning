unit U_PositionList;

interface

uses
  System.Generics.Collections, FMX.Types, System.Types;

type
  TPositionList = class(TObjectList<TPosition>)
  public
    procedure Add(value : TPosition);
    procedure Clone(value : TPositionList);
    function Compare(value : TPositionList) : Boolean;

  end;

implementation

{ TPositionList }

procedure TPositionList.Add(value: TPosition);
begin
  inherited Add(
    TPosition.Create(
      TPointF.Create(
        value.X,
        value.Y
      )
    )
  );

end;

procedure TPositionList.Clone(value: TPositionList);
var
  position: TPosition;

begin
  Self.Clear;
  for position in value do
  begin
    Self.Add(position);
  end;

end;

function TPositionList.Compare(value: TPositionList): Boolean;
var
  I: Integer;

begin
  Result := True;
  if Self.Count <> value.Count then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to Self.Count - 1 do
  begin
    if ((Self[I].X <> value[I].X) and (Self[I].Y <> value[I].Y)) then
    begin
      Result := False;
      Exit;
    end;
  end;

end;

end.
