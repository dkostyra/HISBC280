page 50010 "HISAssigned Attributes"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Assigned Attributes';
    PageType = List;
    SourceTable = "HISAssigned Attribute";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field(Reference; Rec.Reference) { }
                field(Name; GetName())
                {
                    Caption = 'Name';
                }
                field("Code"; Rec.Code) { }
                field("Individual Description"; Rec."Individual Description") { }
                field(Description; Rec.Description) { }
                field("Description 2"; Rec."Description 2") { }
                field(Department; Rec.Department) { }
                field("Department Name"; Rec."Department Name") { }
                field("Department Name 2"; Rec."Department Name 2") { }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Table No." := GlobalTableNo;
        Rec.Reference := GlobalReference;
        Rec."Sub Reference" := GlobalSubReference;
    end;

    // trigger OnOpenPage()
    // begin
    //     Rec.FilterGroup(0);
    //     Rec.SetRange("Table No.", GlobalTableNo);
    //     Rec.SetRange(Reference, GlobalReference);
    //     Rec.SetRange("Sub Reference", GlobalSubReference);
    //     Rec.FilterGroup(2);
    // end;

    var
        GlobalReference: Code[20];
        GlobalSubReference: Integer;
        GlobalTableNo: Integer;

    procedure SetReference(pTableNo: Integer; pReference: Code[20]; pSubReference: Integer)
    begin
        GlobalTableNo := pTableNo;
        GlobalReference := pReference;
        GlobalSubReference := pSubReference;
    end;

    local procedure GetName(): Text[80]
    var
        AssignedAttribute: Record "HISAssigned Attribute";
        Item: Record Item;
        Job: Record Job;
        Vendor: Record Vendor;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        i: Integer;
        NameFieldNo: Integer;
    begin
        AssignedAttribute.SetRange("Table No.", GlobalTableNo);
        AssignedAttribute.SetRange(Reference, GlobalReference);
        AssignedAttribute.SetRange("Sub Reference", GlobalSubReference);
        if AssignedAttribute.IsEmpty then
            exit('');

        if Rec."Table No." = Database::Vendor then begin
            Vendor.Get(Rec.Reference);

            RecRef.Open(Database::Vendor);
            RecRef.Get(Vendor.RecordId);

            NameFieldNo := 0;
            for i := 1 to RecRef.FieldCount do begin
                FieldRef := RecRef.FieldIndex(i);
                if FieldRef.Name = 'Name' then
                    NameFieldNo := i;
            end;
            if NameFieldNo <> 0 then begin
                FieldRef := RecRef.Field(NameFieldNo);
                exit(FieldRef.Value);
            end;
        end;
        if Rec."Table No." = Database::Item then begin
            Item.Get(Rec.Reference);

            RecRef.Open(Database::Item);
            RecRef.Get(Item.RecordId);
            NameFieldNo := 0;
            for i := 1 to RecRef.FieldCount do begin
                FieldRef := RecRef.FieldIndex(i);
                if FieldRef.Name = 'Description' then
                    NameFieldNo := i;
            end;
            if NameFieldNo <> 0 then begin
                FieldRef := RecRef.Field(NameFieldNo);
                exit(FieldRef.Value);
            end;
        end;
        if Rec."Table No." = Database::Job then begin
            Job.Get(Rec.Reference);

            RecRef.Open(Database::Job);
            RecRef.Get(Job.RecordId);

            NameFieldNo := 0;
            for i := 1 to RecRef.FieldCount do begin
                FieldRef := RecRef.FieldIndex(i);
                if FieldRef.Name = 'Description' then
                    NameFieldNo := i;
            end;
            if NameFieldNo <> 0 then begin
                FieldRef := RecRef.Field(NameFieldNo);
                exit(FieldRef.Value);
            end;
        end;
        exit('');
    end;
}
