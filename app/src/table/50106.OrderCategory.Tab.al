table 50106 "HISOrder Category"
{
    Caption = 'Order Category', Comment = 'Auftragskategorie';
    DataClassification = CustomerContent;
    LookupPageId = "HISOrder Categories";
    DrillDownPageId = "HISOrder Categories";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[250])
        {
            Caption = 'Description', Comment = 'Beschreibung';
        }
        field(3; "Single Order"; Boolean)
        {
            Caption = 'Single Order', Comment = 'Einzelauftrag';
        }
        field(4; "Internal ID"; Integer)
        {
            Caption = 'Internal ID', Comment = 'Interne Kennung';

            trigger OnValidate()
            var
                OrderCategory: Record "HISOrder Category";
                DuplicateInternalIDErr: Label 'Internal ID %1 is already used by order category %2.', Comment = 'Interne Kennung %1 wird bereits von Auftragskategorie %2 verwendet.';
            begin
                if Rec."Internal ID" = 0 then
                    exit;
                OrderCategory.SetRange("Internal ID", Rec."Internal ID");
                OrderCategory.SetFilter(Code, '<>%1', Rec.Code);
                if not OrderCategory.IsEmpty() then begin
                    OrderCategory.FindFirst();
                    Error(DuplicateInternalIDErr, Rec."Internal ID", OrderCategory.Code);
                end;
            end;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(InternalID; "Internal ID") { }
    }

    trigger OnInsert()
    begin
        if Rec."Internal ID" = 0 then
            Rec."Internal ID" := GetNextInternalID();
    end;

    local procedure GetNextInternalID(): Integer
    var
        OrderCategory: Record "HISOrder Category";
    begin
        OrderCategory.SetCurrentKey("Internal ID");
        if OrderCategory.FindLast() then
            exit(OrderCategory."Internal ID" + 1);
        exit(1);
    end;
}
