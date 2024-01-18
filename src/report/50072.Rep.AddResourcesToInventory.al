report 50072 "HISAdd Resources To Inventory"
{
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem(Equipment; Equipment)
        {
            DataItemTableView = WHERE (Type = CONST (Document));
            RequestFilterFields = "Equipment No.";
            dataitem(Resource; Resource)
            {
                DataItemTableView = WHERE (Blocked = CONST (false), Type = CONST (Person));
                RequestFilterFields = "No.";

                trigger OnAfterGetRecord()
                var
                    irEqEntry: Record "Equipment Check Entry";
                begin
                    irEqEntry.SetRange("Equipment No.", Equipment."Equipment No.");
                    irEqEntry.SetRange("Test Responsibility", Resource."No.");
                    if not irEqEntry.FindFirst then begin
                        irEqEntry.Init;
                        irEqEntry."Equipment No." := Equipment."Equipment No.";
                        irEqEntry.Validate("Entry Type", irEqEntry."Entry Type"::test);
                        irEqEntry."Internal Test" := true;
                        irEqEntry."Entry Date" := Today;
                        irEqEntry.Date := Today;
                        irEqEntry.Validate("Test Type", TestType.Code);
                        irEqEntry.Open := true;
                        irEqEntry.Validate("Test Responsibility", Resource."No.");
                        irEqEntry.Insert(true);
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if not ManualMode then
                    if not Equipment."Auto Resource Insert" then
                        CurrReport.Skip;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        TestType.SetRange("Document Test", true);
        if not TestType.FindFirst then
            Error('Sie müssen eine Prüfungsart als Dokumentenprüfung markieren!');
        if not ManualMode then
            Equipment.SetRange(Equipment."Auto Resource Insert", true);
    end;

    var
        TestType: Record "Equipment Test Type";
        ManualMode: Boolean;

    [Scope('Internal')]
    procedure SetManualMode()
    begin
        ManualMode := true;
    end;
}

