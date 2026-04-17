// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-01-21  AnMa    200177342   field "Business Area" added
// 2026-04-13  AnMa    200179918   field "HISPayment Terms Code" added
pageextension 50228 HISKVSPSAJobTemplateCard extends "KVSPSAJob Template Card"
{
    layout
    {
        addafter(Status)
        {
            field("HISResponsibility Center"; Rec."HISResponsibility Center") { ApplicationArea = All; }
            field("HISAdministration Job"; Rec."HISAdministration Job") { ApplicationArea = All; }
        }
        addafter(PlanningDirection)
        {
            field("HISAdv./Paym. Planning Level"; Rec."HISAdv./Paym. Planning Level") { ApplicationArea = All; }
        }
        addbefore("Paym. Planing Level")
        {
            field("HISIndividual Field Caption 1"; Rec."HISIndividual Field Caption 1")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 1"; Rec."HISIndividual Field Value 1") { ApplicationArea = All; }
            field("HISIndividual Field Caption 2"; Rec."HISIndividual Field Caption 2")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 2"; Rec."HISIndividual Field Value 2") { ApplicationArea = All; }
            field("HISIndividual Field Caption 3"; Rec."HISIndividual Field Caption 3")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 3"; Rec."HISIndividual Field Value 3") { ApplicationArea = All; }
            field("HISIndividual Field Caption 4"; Rec."HISIndividual Field Caption 4")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 4"; Rec."HISIndividual Field Value 4") { ApplicationArea = All; }
            field("HISIndividual Field Caption 5"; Rec."HISIndividual Field Caption 5")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 5"; Rec."HISIndividual Field Value 5") { ApplicationArea = All; }
            field("HISIndividual Field Caption 6"; Rec."HISIndividual Field Caption 6")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 6"; Rec."HISIndividual Field Value 6") { ApplicationArea = All; }
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.") { ApplicationArea = All; }
            // Start HIS Ticket#200177342
            field("HISBusiness Area"; Rec."HISBusiness Area") { ApplicationArea = All; }
            // Stop HIS Ticket#200177342
            // Start HIS Ticket#200179918
            field("HISPayment Terms Code"; Rec."HISPayment Terms Code") { ApplicationArea = all; }
            // Stop HIS Ticket#200179918
        }
    }
}
