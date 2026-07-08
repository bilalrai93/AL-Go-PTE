page 50100 "Greeting List"
{
    Caption = 'Greetings';
    PageType = List;
    SourceTable = Greeting;
    UsageCategory = Lists;
    ApplicationArea = All;
    CardPageId = "Greeting Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the greeting.';
                }
                field(Message; Rec.Message)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the greeting message.';
                }
                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the greeting was created.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SayHello)
            {
                Caption = 'Say Hello';
                ApplicationArea = All;
                Image = TextBox;
                ToolTip = 'Generates a new greeting message.';

                trigger OnAction()
                var
                    GreetingMgt: Codeunit "Greeting Management";
                begin
                    GreetingMgt.CreateGreeting(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
