tableextension 50452 HIStableextension50452 extends "ES Summary Result Line"
{
    Caption = 'Summary Result Line';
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
        modify("Line No.")
        {
            Caption = 'Line No.';
        }
        modify("Access Complete")
        {
            Caption = 'Access Complete';
        }
        modify("FlowField Summary Calc. Type")
        {
            Caption = 'FlowField Summary Calculation Type';
            OptionCaption = ' ,Violation,Ability';
        }
        modify("FlowField Summary Calc. Code")
        {
            Caption = 'FlowField Summary Calculation Code';
        }
        modify("FlowField Line No.")
        {
            Caption = 'FlowField Line No.';
        }
        modify("Ability Summ. Calculation Code")
        {
            Caption = 'Ability Summary Calculation Code';
        }
        modify("Line Description")
        {
            Caption = 'Line Description';
        }
        modify("Object Access Filter")
        {
            Caption = 'Summary Code Filter';
        }
        modify("Object Type")
        {
            Caption = 'Object Type';
            OptionCaption = 'TableData,Table,Form,Report,Dataport,Codeunit,XMLport,MenuSuite,Page,Query,System,,,,,,,,,,Ability';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify(Description)
        {
            Caption = 'Description';
        }
        modify("Object Caption")
        {
            Caption = 'Object Caption';
        }
        modify("Access Type")
        {
            Caption = 'Access Type';
            OptionCaption = ' ,Read,Insert,Modify,Delete,Insert or Modify,Modify or Delete,Insert and Modify,Insert and Delete,Modify and Delete,Insert and Modify and Delete';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=%1 %2 cannot be viewed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=%1 %2 kann nicht angezeigt werden.;ENU=%1 %2 cannot be viewed.;
    //Variable type has not been exported.
}

