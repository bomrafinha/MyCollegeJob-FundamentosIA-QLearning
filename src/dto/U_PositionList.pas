unit U_PositionList;

interface

uses
  System.Generics.Collections, FMX.Types, System.Types;

type
  TPositionList = class(TObjectList<TPosition>)
  public
    procedure Add(value : TPosition);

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

end.
