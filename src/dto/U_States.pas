unit U_States;

interface

uses
  System.Generics.Collections, FMX.Objects, FMX.Types, U_Actions,
  System.SysUtils, System.UITypes, System.Types, System.Math;

type
  TState = class(TInterfacedObject)
  private
    const
      cGamaColor : Integer = 255;
      
    var
      fName : String;
      fRectangle : TRectangle;
      fPosition : TPosition;
      fReward : Single;
      fOnNode : Boolean;
      fActions : TActions;

    function getColorRGB(R, G, B, A : Integer) : TAlphaColor;
    function getRewardColor(reward : Single) : Integer;
    function getName(value : String) : String;
    procedure setOnNode(const Value: Boolean);
    procedure setReward(const Value: Single);

  public
    constructor Create(aRectangle : TRectangle);

    property Name : String read fName;
    property Rectangle : TRectangle read fRectangle;
    property Position : TPosition read fPosition;
    property Reward : Single read fReward write setReward;
    property OnNode : Boolean read fOnNode write setOnNode;
    property Actions : TActions read fActions write fActions;

  end;

  TStateList = class(TObjectList<TState>)
  public
    procedure Add(value : TRectangle); Overload;
    function getState(name : String) : TState; Overload;
    function getState(position : TPosition) : TState; Overload;


  end;

implementation

{ TState }

constructor TState.Create(aRectangle: TRectangle);
begin
  inherited Create();
  Self.fName := getName(aRectangle.Name);
  Self.fRectangle := aRectangle;
  Self.fPosition := aRectangle.Position;
  Self.fReward := 0;
  Self.fOnNode := False;
  Self.fActions := TActions.Create();
end;

function TState.getColorRGB(R, G, B, A : Integer): TAlphaColor;
var
  color: TAlphaColorRec;
  
begin 
  color.R := R;
  color.G := G;
  color.B := B;
  color.A := A;

  Result := TAlphaColor(color);

end;

function TState.getName(value: String): String;
begin
  Result := StringReplace(value, 'R', 'S', [rfReplaceAll, rfIgnoreCase]);

end;

function TState.getRewardColor(reward: Single): Integer;
begin
  reward := reward - 100;
  reward := (cGamaColor * reward / 100) - cGamaColor;
  Result := Trunc(reward);

end;

procedure TState.setOnNode(const Value: Boolean);
begin
  fOnNode := Value;
  with fRectangle do
  begin
    if Value then
    begin
      Fill.Color := TAlphaColors.Red;
    end else begin
      if fReward < 0 then
      begin
        Fill.Color := TAlphaColors.Black;
      end else if fReward >= 100 then
      begin
        Fill.Color := getColorRGB(0, 128, 0, cGamaColor);
      end else if fReward = 0 then
      begin
        Fill.Color := TAlphaColors.Azure;
    end else if ((fReward > 0) and (fReward < 100)) then
    begin
      Fill.Color := getColorRGB(0, 128, 0, getRewardColor(fReward));
    end;
    end;
    UpdateEffects;
  end;
end;

procedure TState.setReward(const Value: Single);
begin
  fReward := Value;
  with fRectangle do
  begin
    if Value < 0 then
    begin
      Fill.Color := TAlphaColors.Black;
    end else if Value >= 100 then
    begin
      Fill.Color := getColorRGB(0, 128, 0, cGamaColor);
    end else if Value = 0 then
    begin
      Fill.Color := TAlphaColors.Azure;
    end else if ((Value > 0) and (Value < 100)) then
    begin
      Fill.Color := getColorRGB(0, 128, 0, getRewardColor(Value));
    end;
    UpdateEffects;
  end;
end;

{ TStateList }

procedure TStateList.Add(value : TRectangle);
begin
  inherited Add(TState.Create(value));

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

function TStateList.getState(position: TPosition): TState;
var
  state: TState;

begin
  Result := nil;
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

end.
