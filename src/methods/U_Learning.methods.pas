unit U_Learning.methods;

interface

uses
  U_States.dto, System.Classes, FMX.Objects, FMX.Types, Winapi.Windows,
  System.Types;

type
  TLearning = class(TInterfacedObject)
  private
    var
      fStateList : TStateList;
      fCurrentState : TState;
      fTimer : TTimer;

    procedure createStateList(AOwner : TComponent);
    procedure fixedState();
    procedure changeState(X, Y : Single);
    procedure toUp();
    procedure toLeft();

    procedure testeTimer(Sender : TObject);

  public
    constructor Create(AOwner : TComponent);

  end;

implementation

{ TLearning }

procedure TLearning.changeState(X, Y : Single);
begin
  if fStateList.getState(X, Y) <> nil then
  begin
    fCurrentState.OnNode := False;
    fCurrentState := fStateList.getState(X, Y);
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

   timer := TTimer.Create(nil);
   timer.OnTimer := testeTimer;
   timer.Interval := 1000;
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
    if AOwner.Components[I] is TTimer then
    begin
      fTimer := TTimer(AOwner.Components[I]);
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
  if fCurrentState.Position.Y <> 168 then
  begin
    Self.toUp;
  end else begin
    if fCurrentState.Position.X <> 704 then
    begin
      Self.toLeft;
    end else begin
      TTimer(Sender).Enabled := False;
    end;
  end;
end;

procedure TLearning.toUp;
begin
  changeState(fCurrentState.Position.X, fCurrentState.Position.Y - 42);

end;

end.
