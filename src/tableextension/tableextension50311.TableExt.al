tableextension 50311 HIStableextension50311 extends "Time Account/T"
{
    fields
    {
        modify("Class (Vacation Reduction)")
        {
            OptionCaption = ' ,Reduction Agreed Vacation,Reduction Special Vacation 1,Reduction Special Vacation 2,Reduction Special Vacation 3,Reduction Vacation in Hours,Adaptation Vacation in Hours,Adaptation Vacation in Days';
        }
        field(235; "HISAbsent Day - Insert Comment"; Boolean)
        {
            Caption = 'Absent Day - Insert Comment';
        }
        field(271; "HISFDC/TA No. UNPROD"; Code[10])
        {
            Caption = 'FDC/TA No. UNPROD';
            TableRelation = "Time Account/T"."No.";
        }
        field(272; "HISFDC/TA No. PROD"; Code[10])
        {
            Caption = 'FDC/TA No. PROD';
            TableRelation = "Time Account/T"."No.";
        }
        field(291; "HISAT-Wf w/o Abs. Verification"; Boolean)
        {
            Caption = 'AT-Workflow w/o Abs. Verification';
        }
        field(300; "HISPresence Times Board Active"; Boolean)
        {
            Caption = 'Presence Times Board Active';
            DataClassification = ToBeClassified;
        }
        field(301; "HISColor Presence Times Board"; Option)
        {
            Caption = 'Color Presence Times Board';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,red,darkred,blue,darkblue,green,darkgreen,yellow,turquoise,violet,lilac,grey';
            OptionMembers = " ",red,darkred,blue,darkblue,green,darkgreen,yellow,turquoise,violet,lilac,grey;
        }
        field(302; "HISColor Value Pres. Times Board"; Integer)
        {
            Caption = 'Color Value Pres. Times Board';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(303; "HISST/Info Clock. Check Present"; Boolean)
        {
            Caption = 'ST/Info Clock. Check Present';
            DataClassification = ToBeClassified;
        }
    }
}

