pageextension 50228 HISpageextension50228 extends "Job Template Card"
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
            field("HISResponsibility Center"; "Responsibility Center")
            {
                Description = 'HIS New';
            }
        }
        addafter("Posting Level for Job Journal")
        {
            field("HISAdministration Job"; "Administration Job")
            {
                Description = 'HIS New';
            }
        }
        addafter("Planning Direction")
        {
            field("HISAdv./Paym. Planning Level"; "Adv./Paym. Planning Level")
            {
                Description = 'HIS New';
            }
        }
        addafter("Default Use EVA")
        {
            field("HISIndividual Field Caption 1"; "Individual Field Caption 1")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 1"; "Individual Field Value 1")
            {
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 2"; "Individual Field Caption 2")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 2"; "Individual Field Value 2")
            {
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 3"; "Individual Field Caption 3")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 3"; "Individual Field Value 3")
            {
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 4"; "Individual Field Caption 4")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 4"; "Individual Field Value 4")
            {
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 5"; "Individual Field Caption 5")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 5"; "Individual Field Value 5")
            {
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 6"; "Individual Field Caption 6")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 6"; "Individual Field Value 6")
            {
                Description = 'KVS';
            }
            field("HISOutline Agreement No."; "Outline Agreement No.")
            {
                Description = 'KVS New';
            }
        }
    }
}

