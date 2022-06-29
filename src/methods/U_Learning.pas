unit U_Learning;

interface

uses
  System.Classes, FMX.Objects, FMX.Types, System.Types, FMX.StdCtrls, System.SysUtils,
  U_State, U_StateList, U_Constants;

type
  TLearning = class(TInterfacedObject)
  private
    var
      //Componentes de tela
      fStepByStep : TSwitch;
      fSpeed : TTrackBar;
      fLearn : TSpeedButton;
      fExecute : TSpeedButton;

      //Learn
      fTimedLearning : TTimer;
      fStateList : TStateList;
      fCurrentState : TState;
      fPreviousStatePosition : TPosition;
      fEpisodes : Integer;
      fMovements : Integer;
      fEndEpisode : boolean;
      fEnd : boolean;

    //Initialization
    procedure createStateList(AOwner : TComponent);
    procedure getControlElements(AOwner : TComponent);
    procedure fixedState();

    //Visuals
    procedure startPosition();
    procedure increaseSpeed(Sender : TObject);

    //Learn
    procedure onClickLearn(Sender : TObject);
    procedure startLearning();
    procedure onTimer(Sender : TObject);
    procedure changeState(position : TPosition; direction : Integer);

    function generateDirection() : Integer;
    function getDirection(value : Integer) : TPosition;

  public
    constructor Create(AOwner : TComponent);

  end;

implementation

{ TLearning }

procedure TLearning.changeState(position : TPosition; direction : Integer);
begin
  if fStateList.getState(position) = nil then
  begin
    fCurrentState.setReward(Constants.Punishment, direction);
    Exit;
  end;
  if fStateList.getState(position).getReward < Constants.InitialReward then
  begin
    fCurrentState.setReward(Constants.Punishment, direction);
  end;
  fPreviousStatePosition.Free;
  fPreviousStatePosition := fCurrentState.getPosition;
  fCurrentState.OnNode := False;
  fCurrentState := fStateList.getState(position);
  fCurrentState.OnNode := True;
  if fCurrentState.getReward > Constants.InitialReward then
  begin
    fStateList.getState(fPreviousStatePosition).setReward(Constants.Gamma * fCurrentState.getReward, direction);
  end else if fCurrentState.getReward = Constants.Punishment then
  begin
    fStateList.getState(fPreviousStatePosition).setReward(Constants.Punishment, direction);
  end;
  if fStateList.getState(position).getReward >= Constants.FinalReward then
  begin
    fEndEpisode := True;
  end;

end;

constructor TLearning.Create(AOwner: TComponent);
begin
  inherited Create();
  Self.fTimedLearning := TTimer.Create(nil);
  Self.fTimedLearning.Enabled := False;
  Self.fTimedLearning.OnTimer := onTimer;
  fStateList := TStateList.Create(True);
  Self.createStateList(AOwner);
  Self.getControlElements(AOwner);
  Self.fixedState;
  fEpisodes := 0;
  Randomize();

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

procedure TLearning.fixedState;
begin
  fStateList.getState('S32').setAllReward(Constants.FinalReward);
  fStateList.getState('S07').setAllReward(Constants.Punishment);
  fStateList.getState('S19').setAllReward(Constants.Punishment);
  fStateList.getState('S34').setAllReward(Constants.Punishment);
  fStateList.getState('S41').setAllReward(Constants.Punishment);
  fStateList.getState('S45').setAllReward(Constants.Punishment);
  fStateList.getState('S47').setAllReward(Constants.Punishment);
  fStateList.getState('S51').setAllReward(Constants.Punishment);
  fStateList.getState('S53').setAllReward(Constants.Punishment);
  fStateList.getState('S54').setAllReward(Constants.Punishment);
  fStateList.getState('S58').setAllReward(Constants.Punishment);
  fStateList.getState('S68').setAllReward(Constants.Punishment);
  fStateList.getState('S73').setAllReward(Constants.Punishment);
  fStateList.getState('S80').setAllReward(Constants.Punishment);
  fStateList.getState('S01').OnNode := True;
  fStateList.changeColor;
  fCurrentState := fStateList.getState('S01');

end;

function TLearning.generateDirection: Integer;
begin
  if fCurrentState.hasFullRewards then
  begin
    Result := fCurrentState.getRewardDirection;
    Exit;
  end;
  if fCurrentState.hasReward then
  begin
    repeat
      case Random(100) of
        0..29:
        begin
          Result :=  Random(4);
        end else begin
          Result := fCurrentState.getRewardDirection;
        end;
      end;
    until Result > -1;
  end else begin
    Result :=  Random(4);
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

procedure TLearning.startLearning();
begin
  startPosition();
  Self.fEndEpisode := False;
  Self.fMovements := 0;
  fTimedLearning.Enabled := True;

end;

procedure TLearning.startPosition;
begin
  fCurrentState.OnNode := False;
  fCurrentState := fStateList.getState(TPosition.Create(TPointF.Create(256, 378)));
  fCurrentState.OnNode := True;

end;

procedure TLearning.onTimer(Sender: TObject);
var
  direction : Integer;

begin
  if fEndEpisode then
  begin
    if fStepByStep.IsChecked then
    begin
      TTimer(Sender).Enabled := False;
      inc(fEpisodes, 1);
//      fStateList.changeColor;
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
  fStepByStep.Enabled := False;
  fLearn.Enabled := False;
  fExecute.Enabled := False;
  fTimedLearning.Interval := Trunc(fSpeed.Value);
  startLearning();

end;

end.
