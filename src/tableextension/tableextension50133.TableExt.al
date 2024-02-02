tableextension 50133 HIStableextension50133 extends "KVSPSAJob Template"
{
    // #1..52
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     38           IndividualFields
    //                         39           New Field "Outline Agreement No."
    //                         1420         New field "Administration Job"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS104  2020-07-31  DAKO    100057732    New Field "Responsibility Center"
    // 002 HIS360  2021-11-17  DAKO    200061227    New Field "Adv./Paym. Planning Level"
    fields
    {
        field(50000; "HISResponsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            DataClassification = CustomerContent;
            Description = 'HIS104.dako';
            TableRelation = "Responsibility Center";
        }
        field(50001; "HISAdv./Paym. Planning Level"; Option)
        {
            Caption = 'Adv./Paym. Planing Level';
            DataClassification = CustomerContent;
            Description = 'HIS360.DAKO';
            OptionCaption = 'Job,PSP-Line';
            OptionMembers = Job,"PSP-Line";
        }
        field(50500; "HISIndividual Field Caption 1"; Text[50])
        {
            Caption = 'Individual Field Caption 1';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50501; "HISIndividual Field Value 1"; Text[50])
        {
            CaptionClass = GetIndividualFieldCaption(1);
            Caption = 'Individual Field Value 1';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50502; "HISIndividual Field Caption 2"; Text[50])
        {
            Caption = 'Individual Field Caption 2';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50503; "HISIndividual Field Value 2"; Text[50])
        {
            CaptionClass = GetIndividualFieldCaption(2);
            Caption = 'Individual Field Value 2';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50504; "HISIndividual Field Caption 3"; Text[50])
        {
            Caption = 'Individual Field Caption 3';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50505; "HISIndividual Field Value 3"; Text[50])
        {
            CaptionClass = GetIndividualFieldCaption(3);
            Caption = 'Individual Field Value 3';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50506; "HISIndividual Field Caption 4"; Text[50])
        {
            Caption = 'Individual Field Caption 4';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50507; "HISIndividual Field Value 4"; Text[50])
        {
            CaptionClass = GetIndividualFieldCaption(4);
            Caption = 'Individual Field Value 4';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50508; "HISIndividual Field Caption 5"; Text[50])
        {
            Caption = 'Individual Field Caption 5';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50509; "HISIndividual Field Value 5"; Text[50])
        {
            CaptionClass = GetIndividualFieldCaption(5);
            Caption = 'Individual Field Value 5';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50510; "HISIndividual Field Caption 6"; Text[50])
        {
            Caption = 'Individual Field Caption 6';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50512; "HISIndividual Field Value 6"; Text[50])
        {
            CaptionClass = GetIndividualFieldCaption(6);
            Caption = 'Individual Field Value 6';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50513; "HISAdministration Job"; Boolean)
        {
            Caption = 'Administration Job';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50800; "HISOutline Agreement No."; Code[20])
        {
            Caption = 'Outline Agreement No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "HISOutline Agreement";
        }
    }

    local procedure _KVSF_()
    begin
    end;

    local procedure GetIndividualFieldCaption(FieldNoPar: Integer): Text
    begin
        // START KVS001.stw
        if not (FieldNoPar in [1 .. 6]) then begin
            Error(C_KVS_InternalErrorErr);
        end;
        case FieldNoPar of
            1:
                exit("HISIndividual Field Caption 1");
            2:
                exit("HISIndividual Field Caption 2");
            3:
                exit("HISIndividual Field Caption 3");
            4:
                exit("HISIndividual Field Caption 4");
            5:
                exit("HISIndividual Field Caption 5");
            6:
                exit("HISIndividual Field Caption 6");
        end;
        // STOP KVS006.stw
    end;

    var
        C_KVS_InternalErrorErr: Label 'Internal Error. Parameter is not valid.';
}

