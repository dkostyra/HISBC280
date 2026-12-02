page 50193 "HISX2API Secret Dialog"
{
    ApplicationArea = All;
    Caption = 'Zugangsdaten';
    PageType = StandardDialog;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(Input)
            {
                Caption = '';
                ShowCaption = false;

                field(SecretValue; SecretValue)
                {
                    ApplicationArea = All;
                    Caption = 'Token oder Passwort';
                    ExtendedDatatype = Masked;
                    ToolTip = 'Geben Sie den Bearer Token oder das Passwort ein. Der Wert wird verschlüsselt im Isolated Storage gespeichert und ist danach nicht mehr lesbar.';
                }
            }
        }
    }

    procedure GetSecret(): Text
    begin
        exit(SecretValue);
    end;

    var
        SecretValue: Text;
}
