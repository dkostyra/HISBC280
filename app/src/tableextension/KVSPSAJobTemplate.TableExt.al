// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-01-21  AnMa    200177342   field "Business Area" added
// 2026-04-13  AnMa    200179918   field "HISPayment Terms Code" added

tableextension 50133 "HISKVSPSAJob Template" extends "KVSPSAJob Template"
{
    fields
    {
        field(50000; "HISResponsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            DataClassification = CustomerContent;
            TableRelation = "Responsibility Center";
        }
        field(50001; "HISAdv./Paym. Planning Level"; Option)
        {
            Caption = 'Adv./Paym. Planing Level';
            DataClassification = CustomerContent;
            Description = 'PSA field also option. (23.1)';
            OptionCaption = 'Job,PSP-Line';
            OptionMembers = Job,"PSP-Line";
        }
        // Start HIS Ticket#200179918
        field(50010; "HISPayment Terms Code"; Code[10])
        {
            Caption = 'Payment Terms Code';
            DataClassification = CustomerContent;
            TableRelation = "Payment Terms";
        }
        // Stop HIS Ticket#200179918
        // Start HIS Ticket#200177342
        field(50100; "HISBusiness Area"; Code[20])
        {
            Caption = 'Business Area';
            DataClassification = CustomerContent;
            TableRelation = "HISBusiness Area";
        }
        // Stop HIS Ticket#200177342
        field(50500; "HISIndividual Field Caption 1"; Text[50])
        {
            Caption = 'Individual Field Caption 1';
            DataClassification = CustomerContent;
        }
        field(50501; "HISIndividual Field Value 1"; Text[50])
        {
            Caption = 'Individual Field Value 1';
            CaptionClass = HISGetIndividualFieldCaption(1);
            DataClassification = CustomerContent;
        }
        field(50502; "HISIndividual Field Caption 2"; Text[50])
        {
            Caption = 'Individual Field Caption 2';
            DataClassification = CustomerContent;
        }
        field(50503; "HISIndividual Field Value 2"; Text[50])
        {
            Caption = 'Individual Field Value 2';
            CaptionClass = HISGetIndividualFieldCaption(2);
            DataClassification = CustomerContent;
        }
        field(50504; "HISIndividual Field Caption 3"; Text[50])
        {
            Caption = 'Individual Field Caption 3';
            DataClassification = CustomerContent;
        }
        field(50505; "HISIndividual Field Value 3"; Text[50])
        {
            Caption = 'Individual Field Value 3';
            CaptionClass = HISGetIndividualFieldCaption(3);
            DataClassification = CustomerContent;
        }
        field(50506; "HISIndividual Field Caption 4"; Text[50])
        {
            Caption = 'Individual Field Caption 4';
            DataClassification = CustomerContent;
        }
        field(50507; "HISIndividual Field Value 4"; Text[50])
        {
            Caption = 'Individual Field Value 4';
            CaptionClass = HISGetIndividualFieldCaption(4);
            DataClassification = CustomerContent;
        }
        field(50508; "HISIndividual Field Caption 5"; Text[50])
        {
            Caption = 'Individual Field Caption 5';
            DataClassification = CustomerContent;
        }
        field(50509; "HISIndividual Field Value 5"; Text[50])
        {
            Caption = 'Individual Field Value 5';
            CaptionClass = HISGetIndividualFieldCaption(5);
            DataClassification = CustomerContent;
        }
        field(50510; "HISIndividual Field Caption 6"; Text[50])
        {
            Caption = 'Individual Field Caption 6';
            DataClassification = CustomerContent;
        }
        field(50512; "HISIndividual Field Value 6"; Text[50])
        {
            Caption = 'Individual Field Value 6';
            CaptionClass = HISGetIndividualFieldCaption(6);
            DataClassification = CustomerContent;
        }
        field(50513; "HISAdministration Job"; Boolean)
        {
            Caption = 'Administration Job';
            DataClassification = CustomerContent;
        }
        field(50800; "HISOutline Agreement No."; Code[20])
        {
            Caption = 'Outline Agreement No.';
            DataClassification = CustomerContent;
            TableRelation = "HISOutline Agreement";
        }
    }

    local procedure HISGetIndividualFieldCaption(FieldNumber: Integer): Text
    var
        InternalErrorErr: Label 'Internal Error. Parameter is not valid.';
    begin
        if not (FieldNumber in [1 .. 6]) then
            Error(InternalErrorErr);
        case FieldNumber of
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
    end;
}
