unit U_Actions.dto;

interface
type
  TActions = class(TInterfacedObject)
  private
    var
      fUp : Integer;
      fDown : Integer;
      fLeft : Integer;
      fRight : Integer;

  public
    constructor Create();

    property Up : Integer read fUp write fUp;
    property Down : Integer read fDown write fDown;
    property Left : Integer read fLeft write fLeft;
    property Right : Integer read fRight write fRight;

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
