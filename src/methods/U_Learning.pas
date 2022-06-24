unit U_Learning;

interface

uses
  U_States, System.Classes, FMX.Objects, FMX.Types, Winapi.Windows, System.Math,
  System.Types, FMX.StdCtrls, U_PositionList, FMX.Dialogs, System.SysUtils;

type
  TLearning = class(TInterfacedObject)
  private
    const
      gamma : Single = 0.8;
      isWall : Boolean = False;

    var
      fTimedLearning : TTimer;
      fStateList : TStateList;
      fWay : TPositionList;
      fPreviousWay : TPositionList;
      fCurrentState : TState;
      fStepByStep : TSwitch;
      fSpeed : TTrackBar;
      fLearn : TSpeedButton;
      fExecute : TSpeedButton;
      fEndEpisode : boolean;
      fEnd : boolean;
      fEpisodes : Integer;

    procedure onClickLearn(Sender : TObject);
    procedure createStateList(AOwner : TComponent);
    procedure getControlElements(AOwner : TComponent);
    procedure fixedState();
    procedure increaseSpeed(Sender : TObject);
    procedure startPosition();
    procedure startLearning();
    procedure loop(Sender : TObject);
    procedure changeState(position : TPosition; direction : Integer);
    procedure learn();

    function filledActions() : Integer;
    function getBiggerAction() : Integer;
    function generateDirection() : Integer;
    function getDirection(value : Integer) : TPosition;
    function whichDirection(currentPosition, previousPosition : TPosition) : Integer;
    function setReward(direction : Integer; reward : Single) : Boolean;

  public
    constructor Create(AOwner : TComponent);

  end;

implementation

{ TLearning }

procedure TLearning.changeState(position : TPosition; direction : Integer);
begin
  if fStateList.getState(position) = nil then
  begin
    case direction of
      0: fCurrentState.Actions.Up := -100;
      1: fCurrentState.Actions.Down := -100;
      2: fCurrentState.Actions.Right := -100;
      3: fCurrentState.Actions.Left := -100;
    end;
    Exit;
  end;
  if fStateList.getState(position).Reward < 0 then
  begin
    case direction of
      0: fCurrentState.Actions.Up := -100;
      1: fCurrentState.Actions.Down := -100;
      2: fCurrentState.Actions.Right := -100;
      3: fCurrentState.Actions.Left := -100;
    end;
    if isWall then Exit;
  end;
  fCurrentState.OnNode := False;
  fCurrentState := fStateList.getState(position);
  fCurrentState.OnNode := True;
  fWay.Add(fCurrentState.Position);
  if fStateList.getState(position).Reward >= 100 then
  begin
    fEndEpisode := True;
  end;

end;

constructor TLearning.Create(AOwner: TComponent);
begin
  inherited Create();
  Self.fTimedLearning := TTimer.Create(nil);
  Self.fTimedLearning.Enabled := False;
  Self.fTimedLearning.OnTimer := loop;
  fStateList := TStateList.Create();
  fWay := TPositionList.Create();
  fPreviousWay := TPositionList.Create();
  Self.createStateList(AOwner);
  Self.getControlElements(AOwner);
  Self.fixedState;
  fEpisodes := 0;

end;

procedure TLearning.createStateList(AOwner: TComponent);
var
  I: Integer;

begin
  for I := 0 to AOwner.ComponentCount - 1 do
  begin
    if AOwner.Components[I] is TRectangle then
    begin
      fStateList.Add(TRectangle(AOwner.Components[I]));
    end;

  end;

end;

function TLearning.filledActions: Integer;
begin
  Result := 0;
  if fCurrentState.Actions.Up <> 0 then Result := Result + 1;
  if fCurrentState.Actions.Down <> 0 then Result := Result + 1;
  if fCurrentState.Actions.Right <> 0 then Result := Result + 1;
  if fCurrentState.Actions.Left <> 0 then Result := Result + 1;

end;

procedure TLearning.fixedState;
begin
  fStateList.getState('S32').Reward := 100;
  fStateList.getState('S07').Reward := -100;
  fStateList.getState('S19').Reward := -100;
  fStateList.getState('S34').Reward := -100;
  fStateList.getState('S41').Reward := -100;
  fStateList.getState('S45').Reward := -100;
  fStateList.getState('S47').Reward := -100;
  fStateList.getState('S51').Reward := -100;
  fStateList.getState('S53').Reward := -100;
  fStateList.getState('S54').Reward := -100;
  fStateList.getState('S58').Reward := -100;
  fStateList.getState('S68').Reward := -100;
  fStateList.getState('S73').Reward := -100;
  fStateList.getState('S80').Reward := -100;
  fStateList.getState('S01').OnNode := True;
  fCurrentState := fStateList.getState('S01');

end;

function TLearning.generateDirection: Integer;
var
  generated : Boolean;
  filled : Integer;

begin
  filled := filledActions();

  case filled of
    0:
    begin
      Randomize();
      generated := False;
      while not generated do
      begin
        Result := Random(4);
        case Result of
          0:if fCurrentState.Actions.Up >= 0 then generated := True;
          1:if fCurrentState.Actions.Down >= 0 then generated := True;
          2:if fCurrentState.Actions.Right >= 0 then generated := True;
          3:if fCurrentState.Actions.Left >= 0 then generated := True;
        end;
      end;
    end;
    1:
    begin
      Randomize();
      generated := False;
      while not generated do
      begin
        Result := Random(4);
        case Result of
          0:if fCurrentState.Actions.Up = 0 then generated := True;
          1:if fCurrentState.Actions.Down = 0 then generated := True;
          2:if fCurrentState.Actions.Right = 0 then generated := True;
          3:if fCurrentState.Actions.Left = 0 then generated := True;
        end;
      end;
    end;
    2, 3:
    begin
      Randomize();
      case Random(10) of
        0, 1, 2: Result := getBiggerAction();
        else begin
          generated := False;
          while not generated do
          begin
            Result := Random(4);
            case Result of
              0:if fCurrentState.Actions.Up = 0 then generated := True;
              1:if fCurrentState.Actions.Down = 0 then generated := True;
              2:if fCurrentState.Actions.Right = 0 then generated := True;
              3:if fCurrentState.Actions.Left = 0 then generated := True;
            end;
          end;
        end;
      end;
    end;
    4: Result := getBiggerAction();
  end;

end;

function TLearning.getBiggerAction: Integer;
var
  reward : Single;

begin
  reward := fCurrentState.Actions.Up;
  Result := 0;
  if fCurrentState.Actions.Down > reward then
  begin
    reward := fCurrentState.Actions.Down;
    Result := 1;
  end;
  if fCurrentState.Actions.Right > reward then
  begin
    reward := fCurrentState.Actions.Right;
    Result := 2;
  end;
  if fCurrentState.Actions.Left > reward then
  begin
    Result := 3;
  end;

end;

procedure TLearning.getControlElements(AOwner: TComponent);
var
  I: Integer;

begin
  for I := 0 to AOwner.ComponentCount - 1 do
  begin
    if AOwner.Components[I] is TSwitch then
    begin
      if AOwner.Components[I].Name = 'sStepByStep' then
      begin
        fStepByStep := TSwitch(AOwner.Components[I]);
      end;
    end;
    if AOwner.Components[I] is TSpeedButton then
    begin
      if AOwner.Components[I].Name = 'sbLearn' then
      begin
        fLearn := TSpeedButton(AOwner.Components[I]);
        fLearn.OnClick := onClickLearn;
      end;
      if AOwner.Components[I].Name = 'sbExecute' then
      begin
        fExecute := TSpeedButton(AOwner.Components[I]);
//        fExecute.OnClick := startLearning;
      end;
    end;
    if AOwner.Components[I] is TTrackBar then
    begin
      if AOwner.Components[I].Name = 'tbSpeed' then
      begin
        fSpeed := TTrackBar(AOwner.Components[I]);
        fSpeed.OnChange := increaseSpeed;
      end;
    end;

  end;

end;

procedure TLearning.increaseSpeed(Sender: TObject);
begin
  fTimedLearning.Interval := Trunc(fSpeed.Value);

end;

function TLearning.getDirection(value: Integer): TPosition;
begin
  Result := nil;
  case value of
    0: //toTop
    begin
      Result :=
      TPosition.Create(
        TPointF.Create(
          fCurrentState.Position.X,
          fCurrentState.Position.Y - 42
        )
      );
    end;
    1: //toDown
    begin
      Result :=
      TPosition.Create(
        TPointF.Create(
          fCurrentState.Position.X,
          fCurrentState.Position.Y + 42
        )
      );
    end;
    2: //toRigth
    begin
      Result :=
      TPosition.Create(
        TPointF.Create(
          fCurrentState.Position.X - 64,
          fCurrentState.Position.Y
        )
      );
    end;
    3: //toLeft
    begin
      Result :=
      TPosition.Create(
        TPointF.Create(
          fCurrentState.Position.X + 64,
          fCurrentState.Position.Y
        )
      );
    end;
  end;

end;

function TLearning.setReward(direction : Integer; reward : Single) : Boolean;
begin
  Result := False;
  case direction of
    0:
    begin
      if reward > fCurrentState.Actions.Up then
      begin
        fCurrentState.Actions.Up := reward;
        Result := True;
      end;
    end;
    1:
    begin
      if reward > fCurrentState.Actions.Down then
      begin
        fCurrentState.Actions.Down := reward;
        Result := True;
      end;
    end;
    2:
    begin
      if reward > fCurrentState.Actions.Right then
      begin
        fCurrentState.Actions.Right := reward;
        Result := True;
      end;
    end;
    3:
    begin
      if reward > fCurrentState.Actions.Left then
      begin
        fCurrentState.Actions.Left := reward;
        Result := True;
      end;
    end;
  end;
end;

procedure TLearning.startLearning();
begin     
  if ((fEpisodes > 0) and (fWay.Compare(fPreviousWay))) then
  begin
    Exit;
  end;  
  fPreviousWay.Clone(fWay);
  fWay.Clear;
  startPosition();
  fWay.Add(fCurrentState.Position);
  fStepByStep.Enabled := False;
  fLearn.Enabled := False;
  fExecute.Enabled := False;
  Self.fEndEpisode := False;
  fTimedLearning.Interval := Trunc(fSpeed.Value);
  fTimedLearning.Enabled := True;

end;

procedure TLearning.startPosition;
begin
  fCurrentState.OnNode := False;
  fCurrentState := fStateList.getState(TPosition.Create(TPointF.Create(256, 378)));
  fCurrentState.OnNode := True;

end;

function TLearning.whichDirection(currentPosition, previousPosition: TPosition): Integer;
begin
  Result := -1;
  if currentPosition.Y - previousPosition.Y < 0 then Result := 0;
  if currentPosition.Y - previousPosition.Y > 0 then Result := 1;
  if currentPosition.X - previousPosition.X < 0 then Result := 2;
  if currentPosition.X - previousPosition.X > 0 then Result := 3;

end;

procedure TLearning.learn;
var
  currentPosition: TPosition;
  previousPosition: TPosition;
  direction : Integer;
  reward : Single;
  I: Integer;

begin
  reward := fCurrentState.Reward;
  for I := fWay.Count - 1 downto 1 do
  begin
    currentPosition := fWay[I];
    previousPosition := fWay[I-1];
    direction := whichDirection(currentPosition, previousPosition);
    fCurrentState := fStateList.getState(fWay[I-1]);
    reward := gamma * reward;
    if setReward(direction, reward) then
    begin
      if ((reward > fCurrentState.Reward) and (fCurrentState.Reward <> -100)) then
      begin
        fCurrentState.Reward := reward;
      end;
    end;
  end;
end;

procedure TLearning.loop(Sender: TObject);
var
  direction : Integer;

begin
  if fEndEpisode then
  begin
    if fStepByStep.IsChecked then
    begin
      TTimer(Sender).Enabled := False;
      fStepByStep.Enabled := True;
      fLearn.Enabled := True;
      fExecute.Enabled := True;
      learn();
      inc(fEpisodes, 1);
      startLearning();
      Exit;
    end;
  end;

  direction := generateDirection();
  changeState(getDirection(direction), direction);

end;

procedure TLearning.onClickLearn(Sender: TObject);
begin
  fEnd := False;
  fPreviousWay.Clear;
  startLearning();

end;

end.
