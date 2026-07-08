codeunit 50100 "Greeting Management"
{
    procedure CreateGreeting(var Greeting: Record Greeting)
    var
        LastGreeting: Record Greeting;
        NextNo: Integer;
    begin
        if LastGreeting.FindLast() then;
        Evaluate(NextNo, LastGreeting."No.");
        NextNo += 1;

        Greeting.Init();
        Greeting."No." := Format(NextNo);
        Greeting.Message := GetGreetingMessage();
        Greeting."Created Date" := Today;
        Greeting.Insert(true);
    end;

    local procedure GetGreetingMessage(): Text[250]
    begin
        exit(StrSubstNo(HelloWorldMsg, WorkDate()));
    end;

    var
        HelloWorldMsg: Label 'Hello, World! Today is %1.';
}
