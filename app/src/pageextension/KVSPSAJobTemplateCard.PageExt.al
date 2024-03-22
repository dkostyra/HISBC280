pageextension 50228 "HISKVSPSAJob Template Card" extends "KVSPSAJob Template Card"
{
    // #1..51
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     38           IndividualFields
    //                         39           New Field "Outline Agreement No."
    //                         1420         New field "Administration Job"
    //
    // HIS.DAKO New Field "Responsibility Center", Adv./Paym. Planning Level
    layout
    {
        addafter(Status)
        {
            field("HISResponsibility Center"; Rec."HISResponsibility Center")
            {
                ApplicationArea = All;

            }
        }
        addafter(PostingLevelforGenJournal)
        {
            field("HISAdministration Job"; Rec."HISAdministration Job")
            {
                ApplicationArea = All;

            }
        }
        addafter(PlanningDirection)
        {
            field("HISAdv./Paym. Planning Level"; Rec."HISAdv./Paym. Planning Level")
            {
                ApplicationArea = All;

            }
        }
        addafter(DefaultUseEVA)
        {
            field("HISIndividual Field Caption 1"; Rec."HISIndividual Field Caption 1")
            {
                ApplicationArea = All;


                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 1"; Rec."HISIndividual Field Value 1")
            {
                ApplicationArea = All;

            }
            field("HISIndividual Field Caption 2"; Rec."HISIndividual Field Caption 2")
            {
                ApplicationArea = All;


                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 2"; Rec."HISIndividual Field Value 2")
            {
                ApplicationArea = All;

            }
            field("HISIndividual Field Caption 3"; Rec."HISIndividual Field Caption 3")
            {
                ApplicationArea = All;


                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 3"; Rec."HISIndividual Field Value 3")
            {
                ApplicationArea = All;

            }
            field("HISIndividual Field Caption 4"; Rec."HISIndividual Field Caption 4")
            {
                ApplicationArea = All;


                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 4"; Rec."HISIndividual Field Value 4")
            {
                ApplicationArea = All;

            }
            field("HISIndividual Field Caption 5"; Rec."HISIndividual Field Caption 5")
            {
                ApplicationArea = All;


                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 5"; Rec."HISIndividual Field Value 5")
            {
                ApplicationArea = All;

            }
            field("HISIndividual Field Caption 6"; Rec."HISIndividual Field Caption 6")
            {
                ApplicationArea = All;


                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 6"; Rec."HISIndividual Field Value 6")
            {
                ApplicationArea = All;

            }
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;

            }
        }
    }
}

