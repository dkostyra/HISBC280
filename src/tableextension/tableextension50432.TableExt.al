tableextension 50432 HIStableextension50432 extends "ES Comment"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     709          Change Table Caption (Unique Captions)
    Caption = 'Comment (ES)';
    Description = 'KVS TAblecaption Unique';
    fields
    {
        modify("Table ID")
        {
            Caption = 'Table ID';
        }
        modify("Code")
        {
            Caption = 'Code';
        }
        modify("Role ID")
        {
            Caption = 'Permission Set ID';
        }
        modify(Type)
        {
            Caption = 'Type';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify(SID)
        {
            Caption = 'User Security ID';
        }
        modify("User ID")
        {
            Caption = 'User ID';
        }
        modify("Company Name")
        {
            Caption = 'Company Name';
        }
        modify("Entry No.")
        {
            Caption = 'Entry No.';
        }
        modify("Line No.")
        {
            Caption = 'Line No.';
        }
        modify(Text)
        {
            Caption = 'Text';
        }
        modify("Created By User")
        {
            Caption = 'Created By User';
        }
        modify("Created Date Time")
        {
            Caption = 'Created Date Time';
        }
        modify("Modified By User")
        {
            Caption = 'Modified By User';
        }
        modify("Modified Date Time")
        {
            Caption = 'Modified Date Time';
        }
        modify("Created Manually")
        {
            Caption = 'Created Manually';
        }
    }


    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Filter must be applied when using InsertComment.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Filter muss angewandt werden wenn InsertComment benützt wird.;ENU=Filter must be applied when using InsertComment.;
    //Variable type has not been exported.
}

