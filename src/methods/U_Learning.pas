unit U_Learning;

interface

uses
  U_States, System.Classes, FMX.Objects, FMX.Types, Winapi.Windows,
  System.Types, FMX.StdCtrls;

type
  TLearning = class(TInterfacedObject)
  private
    var
      fTimedLearning : TTimer;
      fStateList : TStateList;
      fCurrentState : TState;
      fStepByStep : TSwitch;
      fSpeed : TTrackBar;
      fLearn : TSpeedButton;
      fExecute : TSpeedButton;
      fEnd : boolean;


      cima : Integer;
      baixo : Integer;
      direita : Integer;
      esquerda : Integer;

    procedure createStateList(AOwner : TComponent);
    procedure getControlElements(AOwner : TComponent);
    procedure increaseSpeed(Sender : TObject);
    procedure startPosition();
    procedure startLearning(Sender : TObject);
    procedure loop(Sender : TObject);

    procedure fixedState();
    procedure changeState(position : TPosition);

    procedure toUp();
    procedure toDown();
    procedure toRigth();
    procedure toLeft();


  public
    constructor Create(AOwner : TComponent);

  end;

implementation

{ TLearning }

procedure TLearning.changeState(position : TPosition);
begin
  if fStateList.getState(position) <> nil then
  begin
    fCurrentState.OnNode := False;
    fCurrentState := fStateList.getState(position);
    fCurrentState.OnNode := True;

  end;

end;

constructor TLearning.Create(AOwner: TComponent);
begin
  inherited Create();
  Self.fTimedLearning := TTimer.Create(nil);
  Self.fTimedLearning.Enabled := False;
  Self.fTimedLearning.OnTimer := loop;
  fStateList := TStateList.Create();
  Self.createStateList(AOwner);
  Self.getControlElements(AOwner);
  Self.fixedState;
  Self.fEnd := False;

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
        fLearn.OnClick := startLearning;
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

procedure TLearning.startLearning(Sender: TObject);
begin
  cima := 5;
  baixo := 3;
  direita := 1;
  esquerda := 4;
  startPosition();
  fStepByStep.Enabled := False;
  fLearn.Enabled := False;
  fExecute.Enabled := False;
  if fStepByStep.isChecked then
  begin
    fTimedLearning.Interval := Trunc(fSpeed.Value);
    fTimedLearning.Enabled := True;
  end else begin
    while not fEnd do
    begin
      loop(nil);
    end;
    fStepByStep.Enabled := True;
    fLearn.Enabled := True;
    fExecute.Enabled := True;
  end;

end;

procedure TLearning.startPosition;
begin
  changeState(
    TPosition.Create(
      TPointF.Create(256, 378)
    )
  );
end;

procedure TLearning.loop(Sender: TObject);
begin
  {$region Q Learning aqui}
  if cima > 0 then
  begin
    Self.toUp;
    dec(cima, 1);
    Exit;
  end;
  if direita > 0 then
  begin
    Self.toRigth;
    if direita = 1 then
    begin
      cima := 3;
    end;
    dec(direita, 1);
    Exit;
  end;
  if esquerda > 0 then
  begin
    Self.toLeft;
    dec(esquerda, 1);
    Exit;
  end;
  if baixo > 0 then
  begin
    Self.toDown;
    if baixo = 1 then
    begin
      esquerda := 4;
    end;
    dec(baixo, 1);
    Exit;
  end;
  {$endregion}
  if fStepByStep.IsChecked then
  begin
    TTimer(Sender).Enabled := False;
    fStepByStep.Enabled := True;
    fLearn.Enabled := True;
    fExecute.Enabled := True;
  end else begin
    fEnd := true;
    fStepByStep.Enabled := True;
    fLearn.Enabled := True;
    fExecute.Enabled := True;
  end;
end;

procedure TLearning.toDown;
begin
  changeState(
    TPosition.Create(
      TPointF.Create(
        fCurrentState.Position.X,
        fCurrentState.Position.Y + 42
      )
    )
  );

end;

procedure TLearning.toLeft;
begin
  changeState(
    TPosition.Create(
      TPointF.Create(
        fCurrentState.Position.X + 64,
        fCurrentState.Position.Y
      )
    )
  );

end;

procedure TLearning.toRigth;
begin
  changeState(
    TPosition.Create(
      TPointF.Create(
        fCurrentState.Position.X - 64,
        fCurrentState.Position.Y
      )
    )
  );

end;

procedure TLearning.toUp;
begin
  changeState(
    TPosition.Create(
      TPointF.Create(
        fCurrentState.Position.X,
        fCurrentState.Position.Y - 42
      )
    )
  );

end;

end.
