unit U_State;

interface

uses
  FMX.Objects, FMX.Types, System.SysUtils, System.UITypes, System.Types, System.Math,
  U_Actions;

type
  TState = class(TInterfacedObject)
  private
    const
      cGamaColor : Integer = 255;
      
    var
      fName : String;
      fRectangle : TRectangle;
      fPosition : TPosition;
      fOnNode : Boolean;
      fRealTimeColor : Boolean;
      fActions : TActions;
      isWall : Boolean;

    function getColorRGB(R, G, B, A : Integer) : TAlphaColor;
    function getRewardColor(reward : Single) : Integer;
    function getName(value : String) : String;
    procedure setOnNode(const Value: Boolean);

  public
    constructor Create(aRectangle : TRectangle);

    function getPosition() : TPosition;
    function getReward() : Single;
    function getRewardDirection() : Integer;
    function hasReward() : Boolean;
    function hasFullRewards : Boolean;

    procedure setReward(const aReward: Single; const aDirection: Integer);
    procedure setAllReward(const aReward: Single);
    procedure setColor();

    property Name : String read fName;
    property Position : TPosition read fPosition;
    property OnNode : Boolean read fOnNode write setOnNode;
    property RealTimeColor : Boolean read fRealTimeColor write fRealTimeColor;

  end;

implementation

{ TState }

constructor TState.Create(aRectangle: TRectangle);
begin
  inherited Create();
  Self.fName := getName(aRectangle.Name);
  Self.fRectangle := aRectangle;
  Self.fPosition := aRectangle.Position;
  Self.fOnNode := False;
  Self.fRealTimeColor := False;
  Self.fActions := TActions.Create();
  isWall := False;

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

function TState.getPosition: TPosition;
begin
  Result := TPosition.Create(
    TPointF.Create(
      Self.fPosition.X,
      Self.fPosition.Y
    )
  );

end;

function TState.getReward: Single;
begin
  Result := Self.fActions.Left;
  if Self.fActions.Right > Result then Result := Self.fActions.Right;
  if Self.fActions.Down > Result then Result := Self.fActions.Down;
  if Self.fActions.Up > Result then Result := Self.fActions.Up;

end;

function TState.getRewardColor(reward: Single): Integer;
begin
  reward := 100 - (reward * 1.4);
  reward := cGamaColor - (cGamaColor * reward / 100);
  Result := IfThen(reward >= 10, Trunc(reward), 10);

end;

function TState.getRewardDirection: Integer;
var
  reward : Single;

begin
  if Self.getReward = 1 then
  begin
    Result := -1;
    Exit;
  end;
  reward := Self.fActions.Left;
  Result := 3;
  if Self.fActions.Right > reward then
  begin
    reward := Self.fActions.Right;
    Result := 2;
  end;
  if Self.fActions.Down > reward then
  begin
    reward := Self.fActions.Down;
    Result := 1;
  end;
  if Self.fActions.Up > reward then
  begin
    reward := Self.fActions.Up;
    Result := 0;
  end;

end;

function TState.hasFullRewards: Boolean;
begin
  Result := False;
  if not Self.isWall then
  begin
    if (((Self.fActions.Up <> 1) or (Self.fActions.Up <= -100)) and
        ((Self.fActions.Down <> 1) or (Self.fActions.Down <= -100)) and
        ((Self.fActions.Right <> 1) or (Self.fActions.Right <= -100)) and
        ((Self.fActions.Left <> 1) or (Self.fActions.Left <= -100))) then
    begin
      Result := True;
    end;
  end;

end;

function TState.hasReward: Boolean;
begin
  Result := False;
  if not isWall then
  begin
    if (((Self.fActions.Up > 1) or (Self.fActions.Up <= -100)) or
        ((Self.fActions.Down > 1) or (Self.fActions.Down <= -100)) or
        ((Self.fActions.Right > 1) or (Self.fActions.Right <= -100)) or
        ((Self.fActions.Left > 1) or (Self.fActions.Left <= -100))) then
    begin
      Result := True;
    end;
  end;

end;

procedure TState.setAllReward(const aReward: Single);
begin
  Self.fActions.Up := aReward;
  Self.fActions.Down := aReward;
  Self.fActions.Right := aReward;
  Self.fActions.Left := aReward;
  if aReward = -100 then
  begin
    isWall := True;
  end;

end;

procedure TState.setColor;
begin
  with fRectangle do
  begin
    with fRectangle do
    begin
      if fOnNode then
      begin
        Fill.Color := TAlphaColors.Red;
      end else begin
        if getReward < 0 then
        begin
          Fill.Color := TAlphaColors.Black;
        end else if getReward >= 100 then
        begin
          Fill.Color := getColorRGB(0, 128, 0, cGamaColor);
        end else if getReward = 1 then
        begin
          Fill.Color := TAlphaColors.Azure;
      end else if ((getReward > 1) and (getReward < 100)) then
      begin
        Fill.Color := getColorRGB(0, 128, 0, getRewardColor(getReward));
      end;
      end;
      UpdateEffects;
    end;
  end;

end;

procedure TState.setOnNode(const Value: Boolean);
begin
  fOnNode := Value;
  if fRealTimeColor then
  begin
    Self.setColor;
  end;

end;

procedure TState.setReward(const aReward: Single; const aDirection: Integer);
begin
  if (not isWall and ((aReward > Self.getReward) or (aReward < 0) or ((Self.getReward = 1)))) then
  begin
    case aDirection of
      0: Self.fActions.Up := aReward;
      1: Self.fActions.Down := aReward;
      2: Self.fActions.Right := aReward;
      3: Self.fActions.Left := aReward;
    end;
    if fRealTimeColor then
    begin
      with fRectangle do
      begin
        Self.setColor;
      end;
    end;
  end;
end;

end.
