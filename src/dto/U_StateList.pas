unit U_StateList;

interface

uses
  System.Generics.Collections, FMX.Objects, FMX.Types, System.SysUtils,
  U_State, FMX.Grid;

type
  TStateList = class(TObjectList<TState>)
  private
    fRealTimeColor: Boolean;
    procedure setRealTimeColor(const Value: Boolean);

  public
    constructor Create(aRealTimeColor : Boolean);

    procedure Add(aRectangle: TRectangle; aTableActions : TStringGrid); Overload;
    procedure changeColor();

    function getState(name : String) : TState; Overload;
    function getState(position : TPosition) : TState; Overload;
    function allStatesHasFullActions : boolean;

    property RealTimeColor : Boolean read fRealTimeColor write setRealTimeColor;


  end;

implementation

{ TStateList }

procedure TStateList.Add(aRectangle: TRectangle; aTableActions : TStringGrid);
begin
  inherited Add(TState.Create(aRectangle, aTableActions));
  Self[Self.Count - 1].RealTimeColor := Self.fRealTimeColor

end;

function TStateList.getState(name: String): TState;
var
  state: TState;

begin
  Result := nil;
  for state in Self do
  begin
    if state.Name.Equals(name) then
    begin
      Result := state;
      Exit;
    end;
  end;

end;

function TStateList.allStatesHasFullActions: boolean;
var
  state: TState;

begin
  Result := True;
  for state in Self do
  begin
    if ((not state.hasFullRewards) and (not state.IsWall)) then
    begin
      Result := False;
      Exit;
    end;
  end;

end;

procedure TStateList.changeColor;
var
  state: TState;

begin
  for state in Self do
  begin
    state.setColor();
  end;

end;

constructor TStateList.Create(aRealTimeColor : Boolean);
begin
  inherited Create();
  Self.fRealTimeColor := aRealTimeColor;

end;

function TStateList.getState(position: TPosition): TState;
var
  state: TState;

begin
  Result := nil;
  if position = nil then Exit;
  for state in Self do
  begin
    if ((state.Position.X = position.X) and
        (state.Position.Y = position.Y)) then
    begin
      Result := state;
      Exit;
    end;
  end;
end;

procedure TStateList.setRealTimeColor(const Value: Boolean);
var
  state: TState;

begin
  fRealTimeColor := Value;
  for state in Self do
  begin
    state.RealTimeColor := value;
  end;
end;

end.
