tableextension 50451 HIStableextension50451 extends "ES Summary Result"
{
    Caption = 'Summary Result';
    fields
    {
        modify(Type)
        {
            Caption = 'Type';
            OptionCaption = ' ,Database Login,User,Permission Group,Permission Set,Windows Group,Recording,Live Database Login,Live User,Live Permission Set';
        }
        modify("Code")
        {
            Caption = 'Code';
        }
        modify("Company Name")
        {
            Caption = 'Company Name';
        }
        modify("Summary Calculation Type")
        {
            Caption = 'Summary Calculation Type';
            OptionCaption = ' ,Violation,Ability';
        }
        modify("Summary Calculation Code")
        {
            Caption = 'Summary Calculation Code';
        }
        modify("Access Complete")
        {
            Caption = 'Access Complete';
        }
        modify("Access Percentage")
        {
            Caption = 'Access Percentage';
        }
        modify("Created Date Time")
        {
            Caption = 'Created Date Time';
        }
        modify(Description)
        {
            Caption = 'Description';
        }
    }
}

