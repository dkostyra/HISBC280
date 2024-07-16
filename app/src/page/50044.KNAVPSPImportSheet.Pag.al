page 50044 "K-NAV PSP Import Sheet"
{
    ApplicationArea = All;
    Caption = 'K-NAV PSP Import Sheet';
    PageType = List;
    SourceTable = "HISK-NAV Import PSP";
    SourceTableView = sorting(IntSortH1, IntSortH2);
    UsageCategory = Tasks;
    InsertAllowed = false;


    layout
    {

        area(content)
        {
            repeater(General)
            {
                field(Arbeitspaketcode; Rec.Arbeitspaketcode)
                {
                }
                field(Beschreibung; Rec.Beschreibung)
                {
                }
                field(Budgetart; Rec.Budgetart)
                {
                }
                field(Budgetzeile; Rec.Budgetzeile)
                {
                }
                field(DecSort; Rec.DecSort)
                {
                }
                field(Einstandsbetrag; Rec.Einstandsbetrag)
                {
                }
                field(Einstandspreis; Rec.Einstandspreis)
                {
                }
                field(Enddatum; Rec.Enddatum)
                {
                }
                field("GK-Zuschlag Material"; Rec."GK-Zuschlag Material")
                {
                }
                field("GK-Zuschlag Stunden"; Rec."GK-Zuschlag Stunden")
                {
                }
                field("Hierarchy1 Description"; Rec."Hierarchy1 Description")
                {
                }
                field("Hierarchy2 Description"; Rec."Hierarchy2 Description")
                {
                }
                field(Index; Rec.Index)
                {
                }
                field(IntSortH1; Rec.IntSortH1)
                {
                }
                field(IntSortH2; Rec.IntSortH2)
                {
                }
                field(Kostenstelle; Rec.Kostenstelle)
                {
                }
                field("LV-Nr."; Rec."LV-Nr.")
                {
                }
                field(Menge; Rec.Menge)
                {
                }
                field(Nachtragsnummer; Rec.Nachtragsnummer)
                {
                }
                field(Organisationseinheit; Rec.Organisationseinheit)
                {
                }
                field("Parent Sorting"; Rec."Parent Sorting")
                {
                }
                field(Projektnummer; Rec.Projektnummer)
                {
                }
                field("Sorting"; Rec."Sorting")
                {
                }
                field(Startdatum; Rec.Startdatum)
                {
                }
                field("Std_Nr."; Rec."Std_Nr.")
                {
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                }
                field(SystemId; Rec.SystemId)
                {
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                }
                field("Verkaufsbetrag adjust"; Rec."Verkaufsbetrag adjust")
                {
                }
                field("Verkaufsbetrag calc"; Rec."Verkaufsbetrag calc")
                {
                }
                field(Verkaufspreis; Rec.Verkaufspreis)
                {
                }
                field(Zuschlagsfaktor; Rec.Zuschlagsfaktor)
                {
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Change Job Number")
            {

                Caption = 'Change Job Number';
                Image = SelectLineToApply;
                trigger OnAction()
                var
                    Job: Record Job;
                    JobList: Page "Job List";

                begin
                    IF JobList.RUNMODAL() = ACTION::OK THEN BEGIN
                        JobList.GETRECORD(Job);
                        Rec.MODIFYALL(Projektnummer, Job."No.");
                    END;
                end;
            }




        }
    }
}


