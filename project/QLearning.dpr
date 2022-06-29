program QLearning;

uses
  System.StartUpCopy,
  FMX.Forms,
  U_Main in '..\src\view\U_Main.pas' {MainView},
  U_State in '..\src\dto\U_State.pas',
  U_Actions in '..\src\dto\U_Actions.pas',
  U_Learning in '..\src\methods\U_Learning.pas',
  U_StateList in '..\src\dto\U_StateList.pas',
  U_Constants in '..\src\variables\U_Constants.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainView, MainView);
  Constants := TConstants.Instance;
  Application.Run;
end.
