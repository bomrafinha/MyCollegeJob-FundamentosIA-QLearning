unit U_Actions;

interface
type
  TActions = class(TInterfacedObject)
  private
    var
      fUp : Single;
      fDown : Single;
      fLeft : Single;
      fRight : Single;

  public
    constructor Create();

    property Up : Single read fUp write fUp;
    property Down : Single read fDown write fDown;
    property Left : Single read fLeft write fLeft;
    property Right : Single read fRight write fRight;

  end;

implementation

{ TActions }

constructor TActions.Create;
begin
  inherited Create();
  Self.fUp := 0;
  Self.fDown := 0;
  Self.fLeft := 0;
  Self.fRight := 0;

end;

end.
