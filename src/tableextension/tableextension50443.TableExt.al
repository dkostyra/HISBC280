tableextension 50443 HIStableextension50443 extends "ES Company Usage"
{
    Caption = 'Company Usage';
    fields
    {
        modify("Primary Key")
        {
            Caption = 'Primary Key';
        }
        modify("Company Name")
        {
            Caption = 'Company Name';
        }
        modify("Windows Access Controls")
        {
            Caption = 'User Access Controls';
        }
        modify(Companies)
        {
            Caption = 'Companies';
        }
        modify("RestPnt Windows Access Ctrls.")
        {
            Caption = 'Restore Point User Access Controls';
        }
        modify("Restore Point Companies")
        {
            Caption = 'Restore Point Companies';
        }
        modify("Company Group Lines")
        {
            Caption = 'Company Group Lines';
        }
        modify("Live Windows Access Controls")
        {
            Caption = 'Live User Access Controls';
        }
        modify("Live Companies")
        {
            Caption = 'Live Companies';
        }
        modify("Summary Permissions")
        {
            Caption = 'Summary Permissions';
        }
    }
}

