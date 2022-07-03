unit U_Learning;

interface

uses
  System.Classes, FMX.Objects, FMX.Types, System.Types, FMX.StdCtrls, System.SysUtils,
  U_State, U_StateList, U_Constants, FMX.Grid;

type
  TLearning = class(TInterfacedObject)
  private
    var
      //View Components
      fStepByStep : TSwitch;
      fStartStop : TSwitch;
      fSpeed : TTrackBar;
      fTableActions : TStringGrid;
      fTextEpisodes : TText;
      fTextMoves : TText;
      fTextRandomMoves : TText;
      fTextNonRandomMoves : TText;
      fTextEnd : TText;
      fRunning : Boolean;
      fPause : Boolean;

      //Learn
      fTimedLearning : TTimer;
      fStateList : TStateList;
      fCurrentState : TState;
      fPreviousStatePosition : TPosition;
      fEpisodes : Integer;
      fTotalRandom : Integer;
      fGrandTotal : Integer;
      fEndEpisode : boolean;
      fEnd : boolean;

    //Initialization
    procedure getControlElements(AOwner : TComponent);
    procedure createStateList(AOwner : TComponent);
    procedure fixedState();

    //Visuals
    procedure startPosition();
    procedure increaseSpeed(Sender : TObject);
    procedure onSwitchLearn(Sender : TObject);
    procedure onSwitchStep(Sender : TObject);
    procedure onTimer(Sender : TObject);

    //Learn
    procedure onClickLearn(Sender : TObject);
    procedure startLearning();
    procedure actionExecute();
    procedure changeState(position : TPosition; direction : Integer);
    procedure incTotalRandom();
    procedure incGrandTotal();
    procedure incEpisode();

    function generateDirection() : Integer;
    function getDirection(value : Integer) : TPosition;

  public
    constructor Create(AOwner : TComponent);

  end;

implementation

{ TLearning }

procedure TLearning.actionExecute;
var
  direction : Integer;

begin
  if not fPause then
  begin
    if fEndEpisode then
    begin
      if fStateList.allStatesHasFullActions then
      begin
        fEnd := true;
        fTextEnd.Visible := fEnd;
      end;
      if fStepByStep.IsChecked then
      begin
        fTimedLearning.Enabled := False;
      end;
      if not fEnd then incEpisode;
      startLearning();
      Exit;
    end;
    if not fEnd then
    begin
      if not fEnd then incGrandTotal();
      direction := generateDirection();
      changeState(getDirection(direction), direction);
    end else begin
      changeState(getDirection(fCurrentState.getRewardDirection), fCurrentState.getRewardDirection);
    end;
  end;

end;

procedure TLearning.changeState(position : TPosition; direction : Integer);
begin
  if fStateList.getState(position) = nil then
  begin
    fCurrentState.setReward(-200, direction);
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
  Self.fRunning := False;
  Self.getControlElements(AOwner);
  fStateList := TStateList.Create(True);
  Self.createStateList(AOwner);
  Self.fixedState;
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
      if AOwner.Components[I].Name <> 'rInformations' then
      begin
        fStateList.Add(TRectangle(AOwner.Components[I]), fTableActions);
      end;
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
var
  hasRandom : Boolean;
  
begin
  if fCurrentState.hasReward then
  begin
    hasRandom := False;
      case Random(100) of
        0..29:
        begin
          Result :=  Random(4); 
          hasRandom := True;
        end else begin
          Result := fCurrentState.getRewardDirection;
        end;
      end;
    if ((not fEnd) and (hasRandom)) then incTotalRandom();
  end else begin
    Result :=  Random(4);
    if not fEnd then incTotalRandom();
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
        fStepByStep.OnSwitch := onSwitchStep;
      end; 
      if AOwner.Components[I].Name = 'sStartStop' then
      begin
        fStartStop := TSwitch(AOwner.Components[I]);
        fStartStop.OnClick := onClickLearn;
        fStartStop.OnSwitch := onSwitchLearn;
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
    if AOwner.Components[I] is TStringGrid then
    begin
      if AOwner.Components[I].Name = 'sgTableActions' then
      begin
        fTableActions := TStringGrid(AOwner.Components[I]);
      end;
    end;       
    if AOwner.Components[I] is TText then
    begin
      if AOwner.Components[I].Name = 'tEpisodes' then
      begin
        fTextEpisodes := TText(AOwner.Components[I]);
      end;
      if AOwner.Components[I].Name = 'tMoves' then
      begin
        fTextMoves := TText(AOwner.Components[I]);
      end;
      if AOwner.Components[I].Name = 'tRandomMoves' then
      begin
        fTextRandomMoves := TText(AOwner.Components[I]);
      end;
      if AOwner.Components[I].Name = 'tNonRandomMoves' then
      begin
        fTextNonRandomMoves := TText(AOwner.Components[I]);
      end;
      if AOwner.Components[I].Name = 'tEnd' then
      begin
        fTextEnd := TText(AOwner.Components[I]);
      end;
    end;

  end;

end;

procedure TLearning.incEpisode;
begin
  inc(fEpisodes, 1);
  if fStepByStep.IsChecked then
  begin
    fTextEpisodes.Text := 'Episódios: ' + fEpisodes.ToString;
  end;
end;

procedure TLearning.incGrandTotal;
begin  
  inc(fGrandTotal, 1);
  if fStepByStep.IsChecked then
  begin
    fTextMoves.Text := 'Movimentos: ' + fGrandTotal.ToString;
  end;

end;

procedure TLearning.increaseSpeed(Sender: TObject);
begin
  fTimedLearning.Interval := Trunc(1001 - fSpeed.Value);

end;

procedure TLearning.incTotalRandom;
var
  perRandom : Single;
  perNonRandom : Single;
  
begin   
  inc(fTotalRandom, 1);  
  perRandom := (fTotalRandom * 100) / fGrandTotal;
  perNonRandom := 100 - perRandom;
  if fStepByStep.IsChecked then
  begin
    fTextRandomMoves.Text := 'Aleatórios: ' + fTotalRandom.ToString + '  ( ' + FormatFloat('#0.00', perRandom) + '% )';
    fTextNonRandomMoves.Text := 'Não Aleatórios: ' + (fGrandTotal - fTotalRandom).ToString + '  ( ' + FormatFloat('#0.00', perNonRandom) + '% )';
  end;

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
  Self.startPosition();
  Self.fEndEpisode := False;
  if Self.fStepByStep.IsChecked then
  begin
    Self.fTimedLearning.Enabled := True;
  end else begin
    repeat
      Self.actionExecute();
    until Self.fEndEpisode;
  end;

end;

procedure TLearning.startPosition;
begin
  fCurrentState.OnNode := False;
  fCurrentState := fStateList.getState(TPosition.Create(TPointF.Create(256, 378)));
  fCurrentState.OnNode := True;

end;

procedure TLearning.onTimer(Sender: TObject);
begin
  Self.actionExecute;

end;

procedure TLearning.onClickLearn(Sender: TObject);
begin
  if not Self.fRunning then
  begin
    fRunning := True;
    fPause := False;
    fTimedLearning.Interval := Trunc(1001 - fSpeed.Value);
    fEpisodes := 0;
    fTotalRandom := 0;
    fGrandTotal := 0;
    fEnd := False;
    startLearning();
  end;

end;

procedure TLearning.onSwitchLearn(Sender: TObject);
begin
  fPause := not TSwitch(Sender).IsChecked;
  if not fPause then
  begin
    fStateList.changeColor;
  end;
end;

procedure TLearning.onSwitchStep(Sender: TObject);
begin
  fStateList.RealTimeColor := fStepByStep.IsChecked;
end;

end.
