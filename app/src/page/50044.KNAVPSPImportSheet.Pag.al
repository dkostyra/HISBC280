page 50044 HISKNAVPSPImportSheet
{
    ApplicationArea = All;
    Caption = 'K-NAV PSP Import Sheet';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "HISK-NAV Import PSP";
    SourceTableView = sorting(IntSortH1, IntSortH2);
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Arbeitspaketcode; Rec.Arbeitspaketcode)
                {
                    Lookup = true;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        WorkPackage: record "KVSPSAWork Package";
                        WorkPackageList: Page "KVSPSAWork Packages";
                    begin
                        WorkPackageList.LookupMode(true);
                        if WorkPackageList.RunModal() = Action::LookupOK then begin
                            WorkPackageList.GetRecord(WorkPackage);
                            Rec.Arbeitspaketcode := WorkPackage.Code;
                            Rec.Modify();
                        end;

                    end;
                }
                field(Beschreibung; Rec.Beschreibung) { }
                field(Budgetart; Rec.Budgetart) { }
                field(Budgetzeile; Rec.Budgetzeile)
                {
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BudgetLine: Record "KVSPSA Job Budget Line";
                        PSPHeader: Record KVSPSAJobPSPHeader;
                        BudgetList: Page "KVSPSAPSP Budget Lines";
                    begin
                        PSPHeader.SetRange("Job No.", Rec.Projektnummer);
                        if PSPHeader.FindLast() then begin
                            BudgetLine.SetRange("Job No.", PSPHeader."Job No.");
                            BudgetLine.SetRange("Version No.", PSPHeader."Version No.");
                            BudgetLine.SetRange("Work Package Code", Rec.Arbeitspaketcode);
                            BudgetLine.SetRange(Type, Rec.Budgetart);
                            BudgetList.SetTableView(BudgetLine);
                            BudgetList.LookupMode(true);
                            if BudgetList.RunModal() = Action::LookupOK then
                                BudgetList.GetRecord(BudgetLine);
                            Rec.Budgetzeile := BudgetLine."No.";
                            Rec.Modify();
                        end;

                    end;
                }
                field(DecSort; Rec.DecSort)
                {
                    Visible = false;
                }
                field(Einstandsbetrag; Rec.Einstandsbetrag) { }
                field(Einstandspreis; Rec.Einstandspreis) { }
                field(Enddatum; Rec.Enddatum) { }
                field("GK-Zuschlag Material"; Rec."GK-Zuschlag Material") { }
                field("GK-Zuschlag Stunden"; Rec."GK-Zuschlag Stunden") { }
                field(Index; Rec.Index)
                {
                    Visible = false;
                }
                field(Kostenstelle; Rec.Kostenstelle) { }
                field("LV-Nr."; Rec."LV-Nr.") { }
                field(Projektnummer; Rec.Projektnummer) { }
                field(Menge; Rec.Menge) { }
                field(Nachtragsnummer; Rec.Nachtragsnummer) { }
                field(Organisationseinheit; Rec.Organisationseinheit) { }
                field(Startdatum; Rec.Startdatum) { }
                field("Std_Nr."; Rec."Std_Nr.") { }
                field("Verkaufsbetrag adjust"; Rec."Verkaufsbetrag adjust") { }
                field("Verkaufsbetrag calc"; Rec."Verkaufsbetrag calc") { }
                field(Verkaufspreis; Rec.Verkaufspreis) { }
                field(Zuschlagsfaktor; Rec.Zuschlagsfaktor) { }
                field(Projektergebnis; Rec.Projektergebnis)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(DBI; Rec.DBI)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(DBII; Rec.DBII)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Indentation; Rec.Indentation) { }
                field(Hierarchy1; Rec.Hierarchy1) { }
                field("Hierarchy1 Description"; Rec."Hierarchy1 Description") { }
                field(Hierarchy2; Rec.Hierarchy2) { }
                field("Hierarchy2 Description"; Rec."Hierarchy2 Description") { }
                field(IntSortH1; Rec.IntSortH1)
                {
                    //    Visible = false;
                }
                field(IntSortH2; Rec.IntSortH2)
                {
                    //   Visible = false;
                }
                field(IntSortH3; Rec.IntSortH3)
                {

                }
                field("Parent Sorting"; Rec."Parent Sorting")
                {
                    //Visible = false;
                }
                field("Sorting"; Rec."Sorting")
                {
                    // Visible = false;
                }
                field("Position No."; Rec."Position No.") { }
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
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ChangeJobNumber)
            {
                Caption = 'Change Job Number';
                Image = SelectLineToApply;
                trigger OnAction()
                var
                    Job: Record Job;
                    JobList: Page "Job List";

                begin
                    JobList.LookupMode(true);
                    if JobList.RunModal() = Action::LookupOK then begin
                        JobList.GetRecord(Job);
                        Rec.ModifyAll(Projektnummer, Job."No.");
                        if Job."Global Dimension 1 Code" <> '' then
                            Rec.ModifyAll(Kostenstelle, Job."Global Dimension 1 Code");
                    end;
                end;
            }
        }
    }
}
