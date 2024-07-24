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
                    Visible = false;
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
                    Visible = false;
                }
                field(IntSortH1; Rec.IntSortH1)
                {
                    Visible = false;
                }
                field(IntSortH2; Rec.IntSortH2)
                {
                    Visible = false;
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
                    Visible = false;
                }
                field(Projektnummer; Rec.Projektnummer)
                {
                }
                field("Sorting"; Rec."Sorting")
                {
                    Visible = false;
                }
                field(Startdatum; Rec.Startdatum)
                {
                }
                field("Std_Nr."; Rec."Std_Nr.")
                {
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    Visible = false;
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    Visible = false;
                }
                field(SystemId; Rec.SystemId)
                {
                    Visible = false;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    Visible = false;
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    Visible = false;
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
                    JobList.LookupMode(True);
                    IF JobList.RUNMODAL() = ACTION::LookupOK THEN BEGIN
                        JobList.GETRECORD(Job);
                        Rec.MODIFYALL(Projektnummer, Job."No.");
                        IF Job."Global Dimension 1 Code" <> '' then
                            Rec.ModifyAll(Kostenstelle, Job."Global Dimension 1 Code");
                    END;
                end;
            }




        }
    }
}


