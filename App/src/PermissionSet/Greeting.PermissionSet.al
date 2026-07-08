permissionset 50100 Greeting
{
    Caption = 'Greeting';
    Assignable = true;

    Permissions =
        table Greeting = X,
        page "Greeting Card" = X,
        page "Greeting List" = X,
        codeunit "Greeting Management" = X;
}
