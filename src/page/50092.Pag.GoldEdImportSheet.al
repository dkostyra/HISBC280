page 50092 "HISGoldEd Import Sheet"
{
    PageType = List;
    SourceTable = "K-NAV Import PSP";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Index)
                {
                }
                field(ATK_Nummer; Organisationseinheit)
                {
                }
                field(ATK_Datum; Projektnummer)
                {
                }
                field(ATK_Kunde; Nachtragsnummer)
                {
                }
                field(ATK_Kommission; Kostenstelle)
                {
                }
                field("ATK_Währung"; Startdatum)
                {
                }
                field(ATK_Wert; Enddatum)
                {
                }
                field("ATK_Materialkosten Ist"; "GK-Zuschlag Stunden")
                {
                }
                field("ATK_Arbeitskosten Ist"; "GK-Zuschlag Material")
                {
                }
                field(ATP_Posnum; Sorting)
                {
                }
                field(ATP_Menge; "Hierarchy1 Description")
                {
                }
                field(ATP_Einheit; "Hierarchy2 Description")
                {
                }
                field(ATP_Artikelnummer; "Parent Sorting")
                {
                }
                field("ATP_Bezeichnung 1"; "ATP_Bezeichnung 1")
                {
                }
                field("ATP_Bezeichnung 2"; "ATP_Bezeichnung 2")
                {
                }
                field(ATP_Wert; ATP_Wert)
                {
                }
                field("Line Type"; "Line Type")
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Create Job")
            {

                trigger OnAction()
                var
                    Job: Record Job;
                    JobsSetup: Record "Jobs Setup";
                    JobCard: Page "Job Card";
                    CopyPSPTemplateMgt: Codeunit "Copy PSP Template Management";
                    GoldEdMgt: Codeunit "Klatt Projekt Import";
                begin
                    JobsSetup.Get;
                    JobsSetup.TestField("GoldEd Job Template Code");
                    if not Job.Get(Organisationseinheit) then begin
                        Job.Init;
                        Job."No." := Organisationseinheit;
                        Job.CreateJob(JobsSetup."GoldEd Job Template Code");
                        Job.Description := Kostenstelle;
                        Job."Starting Date" := Projektnummer;

                        Job.Insert;
                        CopyPSPTemplateMgt.SetHideMessage(true);
                        CopyPSPTemplateMgt.InsertFirstPSPFromTemplate(Job);
                        Commit;

                        //JobCard.SETRECORD(Job);
                        //JobCard.RUNMODAL;
                    end;
                    SetRange(Organisationseinheit, Job."No.");
                    FindSet;
                    GoldEdMgt.CreateJobJournal(Rec);
                    SetRange(Organisationseinheit);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        cuGoldEd.GetData(Rec);
    end;

    var
        cuGoldEd: Codeunit "Klatt Projekt Import";
}

