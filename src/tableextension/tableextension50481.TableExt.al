tableextension 50481 HIStableextension50481 extends "ES FLADS Control"
{
    Caption = 'Field Level and Data Security Control';
    fields
    {
        modify("Object Type")
        {
            Caption = 'Object Type';
            OptionCaption = 'TableData,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify("Control ID")
        {
            Caption = 'Control ID';
        }
        modify(Index)
        {
            Caption = 'Index';
        }
        modify("Object Caption")
        {
            Caption = 'Object Caption';
        }
        modify("Control Type Text")
        {
            Caption = 'Control Type Text';
        }
        modify(Type)
        {
            Caption = 'Type';
            OptionCaption = ' ,TextBox,Command Button,Menu Button,Menu Item';
        }
        modify("Control Name")
        {
            Caption = 'Control Name';
        }
        modify("Field ID")
        {
            Caption = 'Field ID';
        }
        modify("Field Caption")
        {
            Caption = 'Field Caption';
        }
        modify("Source Table No.")
        {
            Caption = 'Source Table No.';
        }
        modify("Source Table Caption")
        {
            Caption = 'Source Table Caption';
        }
        modify(Editable)
        {
            Caption = 'Editable';
        }
        modify(Visible)
        {
            Caption = 'Visible';
        }
        modify(Level)
        {
            Caption = 'Level';
        }
        modify("Visible Code")
        {
            Caption = 'Visible Code';
        }
        modify("Editable Code")
        {
            Caption = 'Editable Code';
        }
        modify("HideValue Code")
        {
            Caption = 'HideValue Code';
        }
        modify("SourceExpr Code")
        {
            Caption = 'SourceExpr Code';
        }
        modify("RunObject Code")
        {
            Caption = 'RunObject Code';
        }
        modify("Parent Control ID")
        {
            Caption = 'Parent Control ID';
        }
        modify("PageType Code")
        {
            Caption = 'PageType Code';
        }
        modify("Control Number in Code")
        {
            Caption = 'Control Number in Code';
        }
        modify("Field Name")
        {
            Caption = 'Field Name';
        }
        modify("Enabled Code")
        {
            Caption = 'Enabled Code';
        }
        modify("Run Object Type")
        {
            Caption = 'Run Object Type';
            OptionCaption = 'TableData,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Run Object ID")
        {
            Caption = 'Run Object ID';
        }
        modify("Run Object Caption")
        {
            Caption = 'Run Object Caption';
        }
        modify("First Variable ID")
        {
            Caption = 'First Variable ID';
        }
        modify("Control Name Blank")
        {
            Caption = 'Control Name Blank';
        }
        modify("Control Caption")
        {
            Caption = 'Control Caption';
        }
        modify("Control Type")
        {
            Caption = 'Control Type';
            OptionCaption = ' ,MenuButton,CommandButton,Action,TableBox,Field,TextBox,CheckBox,PictureBox,SubForm,Part,Group,TabControl,Separator,Frame,OptionButton,Indicator,Image,MatrixBox,ActionGroup,Container,ActionContainer,Label';
        }
        modify("ENU Control Caption")
        {
            Caption = 'ENU Control Caption';
        }
        modify("Field Class")
        {
            Caption = 'Field Class';
            OptionCaption = 'Normal,FlowField,Flowfilter';
        }
        modify("Visible Variable Name")
        {
            Caption = 'Visible Variable Name';
        }
        modify("Editable Variable Name")
        {
            Caption = 'Editable Variable Name';
        }
        modify("HideValue Variable Name")
        {
            Caption = 'HideValue Variable Name';
        }
        modify("Enabled Variable Name")
        {
            Caption = 'Enabled Variable Name';
        }
        modify("Control Used")
        {
            Caption = 'Control Used';
        }
        modify("Conflicting Code")
        {
            Caption = 'Conflicting Code';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=%1 must be positive.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=%1 muss positiv sein.;ENU=%1 must be positive.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=%1 records inserted and %2 records modified.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=%1 Datensätze wurden eingefügt und %2 Datensätze geändert.;ENU=%1 records inserted and %2 records modified.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=%1 must be negative.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=%1 muss negativ sein.;ENU=%1 must be negative.;
    //Variable type has not been exported.
}

