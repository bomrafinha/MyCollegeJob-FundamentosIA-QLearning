unit U_Constants;

interface

type
  TConstants = class(TInterfacedObject)
  private
    var
      fInitialReward : Single;
      fFinalReward : Single;
      fPunishment : Single;

    class var
      fInstance : TConstants;

    constructor Create();
    class function GetInstance : TConstants; static;
    function getGammaColorCorrection: Single;

  public
    const
      Gamma : Single = 0.8;
      GammaColor : Integer = 255;

    class property Instance : TConstants read GetInstance;

    property InitialReward : Single read fInitialReward;
    property FinalReward : Single read fFinalReward;
    property Punishment : Single read fPunishment;
    property GammaColorCorrection : Single read getGammaColorCorrection;

  end;
var
  Constants : TConstants;

implementation

{ TVariables }

constructor TConstants.Create;
begin
  inherited Create();
  Self.fInitialReward := 0;
  Self.fFinalReward := 100;
  Self.fPunishment := -100;

end;

function TConstants.getGammaColorCorrection: Single;
begin
  Result := 1 + ((100 - (fFinalReward * Gamma)) / 100);

end;

class function TConstants.getInstance: TConstants;
begin
  if fInstance = nil then
  begin
    fInstance := TConstants.Create();
  end;
  Result := fInstance;

end;

end.
