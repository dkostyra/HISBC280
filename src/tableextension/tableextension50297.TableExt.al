tableextension 50297 HIStableextension50297 extends "TempVision Setup Vol.1/T"
{
    // #1..25
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""GE/Employee Number Series"(Field 15)".

        modify("TP/Fill Resources autom.")
        {

            //Unsupported feature: Property Modification (Name) on ""TP/Fill Resources autom."(Field 134)".

            Caption = 'P R E T T Y   V A C A N T   1';
        }

        //Unsupported feature: Deletion (FieldCollection) on ""EX/Barcode Number Series"(Field 50000)".

        field(339; "HISCC/Rounding Order C/unprod"; Integer)
        {
            Caption = 'CC/Rounding Order C/unprod';
        }
        field(384; "HISTP/FDC Integration Individual"; Boolean)
        {
            Caption = 'TP/FDC Integration Individual';
            DataClassification = ToBeClassified;
        }
        field(385; "HISGE/EP/TA-Group Additional Info"; Code[10])
        {
            Caption = 'GE/EP/TA-Group Additional Info';
            DataClassification = ToBeClassified;
            TableRelation = "Time Account Group/T"."No.";
        }
        field(386; HISFDCCollectMethod; Option)
        {
            Caption = 'FDC-Collect Method';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Individual,Count,Target Quantity,Actual Quantity,Runtime,Runtime+Setup';
            OptionMembers = " ",Individual,"Count","Target Quantity","Actual Quantity",Runtime,"Runtime+Setup";
        }
        field(387; HISFDCCollectBreakDeduction; Option)
        {
            Caption = 'FDC-Collect Break Deduction';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Target,Actual';
            OptionMembers = " ",Target,Actual;
        }
        field(388; HISFDCCollectInfoTAGrpDeduction; Code[10])
        {
            Caption = 'FDC-Collect Info TA-Grp Deduction';
            DataClassification = ToBeClassified;
            TableRelation = "Time Account Group/T"."No.";
        }
        field(389; "HISGE/FDC/Journal Template"; Code[10])
        {
            Caption = 'GE/FDC/Journal Batch Template';
            DataClassification = ToBeClassified;
        }
    }

    var
        GrUserLine2: Record "User Line Vol.2/T";
}

