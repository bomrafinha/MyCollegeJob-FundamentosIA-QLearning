unit U_Actions;

interface

uses
  U_Constants;

type
  TActions = class(TInterfacedObject)
  private
    var
      fUp : Single;
      fDown : Single;
      fLeft : Single;
      fRight : Single;

    procedure setDown(const Value: Single);
    procedure setLeft(const Value: Single);
    procedure setRight(const Value: Single);
    procedure setUp(const Value: Single);

  public
    constructor Create();

    property Up : Single read fUp write setUp;
    property Down : Single read fDown write setDown;
    property Left : Single read fLeft write setLeft;
    property Right : Single read fRight write setRight;

  end;

implementation

{ TActions }

constructor TActions.Create;
begin
  inherited Create();
  Self.fUp := Constants.InitialReward;
  Self.fDown := Constants.InitialReward;
  Self.fLeft := Constants.InitialReward;
  Self.fRight := Constants.InitialReward;

end;

procedure TActions.setDown(const Value: Single);
begin
  if ((Value > fDown) or (Value < Constants.InitialReward)) then fDown := Value;
end;

procedure TActions.setLeft(const Value: Single);
begin
  if ((Value > fLeft) or (Value < Constants.InitialReward)) then fLeft := Value;
end;

procedure TActions.setRight(const Value: Single);
begin
  if ((Value > fRight) or (Value < Constants.InitialReward)) then fRight := Value;
end;

procedure TActions.setUp(const Value: Single);
begin
  if ((Value > fUp) or (Value < Constants.InitialReward)) then fUp := Value;
end;

end.
