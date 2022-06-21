program QLearning;

uses
  System.StartUpCopy,
  FMX.Forms,
  U_Main.View in '..\src\view\U_Main.View.pas' {MainView},
  U_States.dto in '..\src\dto\U_States.dto.pas',
  U_Actions.dto in '..\src\dto\U_Actions.dto.pas',
  U_Learning in '..\src\methods\U_Learning.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.
