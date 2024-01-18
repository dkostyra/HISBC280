tableextension 50442 HIStableextension50442 extends "ES Role Usage"
{
    Caption = 'Permission Set Usage';
    fields
    {
        modify("Primary Key")
        {
            Caption = 'Primary Key';
        }
        modify("Role ID")
        {
            Caption = 'Permission Set ID';
        }
        modify("Role Name")
        {
            Caption = 'Permission Set Name';
        }
        modify("Windows Access Controls")
        {
            Caption = 'User Access Controls';
        }
        modify(Roles)
        {
            Caption = 'Permission Sets';
        }
        modify("RestPnt Windows Access Ctrls.")
        {
            Caption = 'Restore Point User Access Controls';
        }
        modify("Restore Point Roles")
        {
            Caption = 'Restore Point Permission Sets';
        }
        modify("Role Group Lines")
        {
            Caption = 'Permission Group Lines';
        }
        modify("Login Access Controls")
        {
            Caption = 'Login Access Controls';
        }
        modify("Role Details")
        {
            Caption = 'Permission Set Details';
        }
        modify("Live Windows Access Controls")
        {
            Caption = 'Live User Access Controls';
        }
        modify("Live Roles")
        {
            Caption = 'Live Permission Sets';
        }
    }
}

