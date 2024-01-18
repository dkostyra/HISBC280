codeunit 50031 "HISBOM-Explode Job Journal"
{
    TableNo = "Job Journal Line";

    trigger OnRun()
    begin
        Rec.TestField(Type, Rec.Type::Item);
        //IF "No." = "Parent Item No." THEN
        //  ERROR(Text000);

        FromBOMComp.SetRange("Parent Item No.", Rec."No.");
        //ToJobJournal.SETRANGE("Parent Item No.","Parent Item No.");
        ToJobJournal.SetRange("Journal Template Name", Rec."Journal Template Name");
        ToJobJournal.SetRange("Journal Batch Name", Rec."Journal Batch Name");


        NoOfBOMComp := FromBOMComp.Count;
        if NoOfBOMComp = 0 then
            Error(
              Text001,
              Rec."No.");

        ToJobJournal := Rec;
        if ToJobJournal.Find('>') then begin
            LineSpacing := (ToJobJournal."Line No." - Rec."Line No.") div (1 + NoOfBOMComp);
            if LineSpacing = 0 then
                Error(Text002);
        end else
            LineSpacing := 10000;

        Item.Get(Rec."No.");
        QtyPerUnitOfMeasure := UOMMgt.GetQtyPerUnitOfMeasure(Item, Rec."Unit of Measure Code");

        FromBOMComp.Find('-');
        NextLineNo := Rec."Line No.";
        repeat
            NextLineNo := NextLineNo + LineSpacing;
            ToJobJournal.Init;
            ToJobJournal."Journal Template Name" := Rec."Journal Template Name";
            ToJobJournal."Journal Batch Name" := Rec."Journal Batch Name";
            ToJobJournal.Validate("Posting Date", Rec."Posting Date");
            ToJobJournal."Document No." := Rec."Document No.";
            ToJobJournal.Validate("Job No.", Rec."Job No.");
            ToJobJournal.Validate("Location Code", Rec."Location Code");
            ToJobJournal.Validate("Entry Type", Rec."Entry Type");
            ToJobJournal."Source Code" := Rec."Source Code";
            ToJobJournal."Reason Code" := Rec."Reason Code";
            ToJobJournal."Document Date" := Rec."Document Date";
            ToJobJournal."External Document No." := Rec."External Document No.";
            ToJobJournal.Area := Rec.Area;
            ToJobJournal."Transaction Specification" := Rec."Transaction Specification";
            ToJobJournal."KVSPSAResponsibility Center" := Rec."KVSPSAResponsibility Center";
            ToJobJournal."KVSPSABudget Line No." := Rec."KVSPSABudget Line No.";
            ToJobJournal."KVSPSAPhase Code" := Rec."KVSPSAPhase Code";
            ToJobJournal."KVSPSATask Code" := Rec."KVSPSATask Code";
            ToJobJournal."KVSPSAStep Code" := Rec."KVSPSAStep Code";
            ToJobJournal."KVSPSATo-Do No.19" := Rec."KVSPSATo-Do No.19";


            //ToJobJournal := FromBOMComp;
            if FromBOMComp.Type = FromBOMComp.Type::Item then
                ToJobJournal.Validate(Type, ToJobJournal.Type::Item);
            if FromBOMComp.Type = FromBOMComp.Type::Resource then
                ToJobJournal.Validate(Type, ToJobJournal.Type::Resource);
            ToJobJournal.Validate("No.", FromBOMComp."No.");
            ToJobJournal."Line No." := NextLineNo;
            ToJobJournal.Validate("KVSPSAWork Package Code", Rec."KVSPSAWork Package Code");

            ToJobJournal.Validate("Unit of Measure Code", FromBOMComp."Unit of Measure Code");
            ToJobJournal.Validate(Quantity, FromBOMComp."Quantity per");
            ToJobJournal.Insert;
        until FromBOMComp.Next = 0;

        Rec.Delete;
    end;

    var
        Text000: Label 'A bill of materials cannot be a component of itself.';
        Text001: Label 'Item %1 is not a BOM.';
        Text002: Label 'There is not enough space to explode the BOM.';
        FromBOMComp: Record "BOM Component";
        ToJobJournal: Record "Job Journal Line";
        Item: Record Item;
        UOMMgt: Codeunit "Unit of Measure Management";
        LineSpacing: Integer;
        NextLineNo: Integer;
        NoOfBOMComp: Integer;
        QtyPerUnitOfMeasure: Decimal;
}

