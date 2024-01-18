page 50010 "HISAssigned Attributes"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS027  2019-11-12  DAKO    100046691/947 New.
    // 002 HIS169  2021-01-11  DAKO    200041157    New Function "GetName"
    // 003 HIS     2022-07-14  DAKO                 New Fields "Department Name", "Department Name 2"

    Caption = 'Assigned Attributes';
    PageType = List;
    SourceTable = "Assigned Attribute";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Reference; Rec.Reference)
                {
                }
                field(Name; GetName)
                {
                    Caption = 'Name';
                }
                field("Code"; Rec.Code)
                {
                }
                field("Individual Description"; Rec."Individual Description")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                }
                field(Department; Rec.Department)
                {
                }
                field("Department Name"; Rec."Department Name")
                {
                }
                field("Department Name 2"; Rec."Department Name 2")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Table No." := gTableNo;
        Rec.Reference := gReference;
        Rec."Sub Reference" := gSubReference;
    end;

    trigger OnOpenPage()
    begin
        Rec.FilterGroup(0);
        Rec.SetRange("Table No.", gTableNo);
        Rec.SetRange(Reference, gReference);
        Rec.SetRange("Sub Reference", gSubReference);
        Rec.FilterGroup(2);
    end;

    var
        gTableNo: Integer;
        gReference: Code[20];
        gSubReference: Integer;

    procedure SetReference(pTableNo: Integer; pReference: Code[20]; pSubReference: Integer)
    begin
        gTableNo := pTableNo;
        gReference := pReference;
        gSubReference := pSubReference;
    end;

    local procedure GetName(): Text[80]
    var
        RecRef: RecordRef;
        FieldRef: FieldRef;
        i: Integer;
        NameFieldNo: Integer;
        Vendor: Record Vendor;
        Item: Record Item;
        AssAtt: Record "Assigned Attribute";
        Job: Record Job;
    begin
        // HIS.DAKO++
        AssAtt.SetRange("Table No.", gTableNo);
        AssAtt.SetRange(Reference, gReference);
        AssAtt.SetRange("Sub Reference", gSubReference);
        if not AssAtt.FindFirst then
            exit('');
        // HIS.DAKO--

        // HIS169.DAKO++
        if Rec."Table No." = DATABASE::Vendor then begin
            Vendor.Get(Rec.Reference);

            RecRef.Open(DATABASE::Vendor);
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
        if Rec."Table No." = DATABASE::Item then begin
            Item.Get(Rec.Reference);

            RecRef.Open(DATABASE::Item);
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
        if rec."Table No." = DATABASE::Job then begin
            Job.Get(Rec.Reference);

            RecRef.Open(DATABASE::Job);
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
        // HIS169.DAKO--
    end;
}

