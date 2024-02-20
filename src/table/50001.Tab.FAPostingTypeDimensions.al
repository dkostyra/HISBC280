table 50001 "HISFA Posting Type Dimensions"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     272          Created

    Caption = 'FA Posting Type Dimensions';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = Dimension;
        }
        field(2; "Dimension Value Code"; Code[20])
        {
            Caption = 'Dimension Value Code';
            NotBlank = true;
            TableRelation = "Dimension Value".Code where("Dimension Code" = field("Dimension Code"));

            trigger OnValidate()
            begin
                if DimValue.Get("Dimension Code", "Dimension Value Code") then
                    Name := DimValue.Name;
            end;
        }
        field(3; Name; Text[30])
        {
            Caption = 'Name';
        }
        field(5; "FA Posting Type"; Option)
        {
            Caption = 'Anlagenbuchungsart';
            OptionCaption = ' ,Anschaffung,Normal-AfA,Erhöhte AfA,Zuschreibung,Sonder-AfA,Benutzerdef. AfA,Verkauf,Wartung';
            OptionMembers = " ","Acquisition Cost",Depreciation,"Write-Down",Appreciation,"Custom 1","Custom 2",Disposal,Maintenance;
        }
        field(6; "FA Reclassification Entry"; Boolean)
        {
            Caption = 'FA Reclassification Entry';
        }
        field(7; "FA Disposal"; Boolean)
        {
            Caption = 'FA Disposal';
        }
    }

    keys
    {
        key(Key1; "Dimension Code", "Dimension Value Code")
        {
            Clustered = true;
        }
        key(Key2; "FA Posting Type", "FA Reclassification Entry", "FA Disposal")
        {
        }
    }

    var
        DimValue: Record "Dimension Value";

    internal procedure AssignFAPostingDim(FaPostingTypePar: Option; FaReclassEntryPar: Boolean; var ActDimSetIDVar: Integer)
    var
        DimSetEntry: Record "Dimension Set Entry";
        tempDimSetEntryLoc: Record "Dimension Set Entry" temporary;
        faPostingDimLoc: Record "HISFA Posting Type Dimensions";
        dimMgtLoc: Codeunit DimensionManagement;
    begin
        DimSetEntry.SetRange("Dimension Set ID", ActDimSetIDVar);
        if DimSetEntry.FindFirst() then
            repeat
                if tempDimSetEntryLoc.Get(0, DimSetEntry."Dimension Code") then
                    tempDimSetEntryLoc.Delete();
                tempDimSetEntryLoc := DimSetEntry;
                tempDimSetEntryLoc."Dimension Set ID" := 0;
                tempDimSetEntryLoc.Insert();
            until DimSetEntry.Next() = 0;

        faPostingDimLoc.SetCurrentKey("FA Posting Type", "FA Reclassification Entry");
        faPostingDimLoc.SetRange("FA Posting Type", FaPostingTypePar);
        faPostingDimLoc.SetRange("FA Reclassification Entry", FaReclassEntryPar);
        if faPostingDimLoc.FindFirst() then begin
            if tempDimSetEntryLoc.Get(0, faPostingDimLoc."Dimension Code") then
                tempDimSetEntryLoc.Delete();
            tempDimSetEntryLoc.Init();
            tempDimSetEntryLoc."Dimension Set ID" := 0;
            tempDimSetEntryLoc.Validate("Dimension Code", faPostingDimLoc."Dimension Code");
            tempDimSetEntryLoc.Validate("Dimension Value Code", faPostingDimLoc."Dimension Value Code");
            tempDimSetEntryLoc.Insert();
            ActDimSetIDVar := dimMgtLoc.GetDimensionSetID(tempDimSetEntryLoc);
        end;
    end;
}
