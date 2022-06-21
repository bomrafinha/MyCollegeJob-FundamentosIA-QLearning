unit U_Learning;

interface

uses
  U_States, System.Classes, FMX.Objects, FMX.Types, Winapi.Windows,
  System.Types;

type
  TLearning = class(TInterfacedObject)
  private
    var
      fStateList : TStateList;
      fCurrentState : TState;
      cima : Integer;
      baixo : Integer;
      direita : Integer;
      esquerda : Integer;

    procedure createStateList(AOwner : TComponent);
    procedure fixedState();
    procedure changeState(position : TPosition);
    procedure toUp();
    procedure toDown();
    procedure toRigth();
    procedure toLeft();

    procedure testeTimer(Sender : TObject);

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
var
  timer : TTimer;

begin
  inherited Create();
  fStateList := TStateList.Create();
  Self.createStateList(AOwner);
  Self.fixedState;


  cima := 5;
  baixo := 3;
  direita := 1;
  esquerda := 4;

  timer := TTimer.Create(nil);
  timer.OnTimer := testeTimer;
  timer.Interval := 100;
  timer.Enabled := True;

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

procedure TLearning.testeTimer(Sender: TObject);
begin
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
  TTimer(Sender).Enabled := False;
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
