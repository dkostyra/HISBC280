codeunit 50087 HISAssemblyPost
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly-Post", OnAfterPost, '', false, false)]
    local procedure PostSpareParts(AssemblyHeader: record "Assembly Header"; PostedAssemblyHeader: Record "Posted Assembly Header")
    VAR
        AssemblySparePart: Record "HISAssembly Spare Part";
        PostedAssemblySparePart: Record "HISPosted Assembly Spare Part";
        QtyToConsume: Decimal;
    begin
        AssemblySparePart.RESET;
        AssemblySparePart.SETRANGE("No.", AssemblyHeader."No.");
        IF AssemblySparePart.FINDSET THEN
            REPEAT
                // modify the lines
                QtyToConsume := AssemblySparePart."Total Quantity";
                AssemblySparePart."Total Quantity" := AssemblySparePart.Quantity * AssemblyHeader."Remaining Quantity (Base)";
                AssemblySparePart.MODIFY;
                // Insert posted assembly lines
                PostedAssemblySparePart.INIT;
                PostedAssemblySparePart.TRANSFERFIELDS(AssemblySparePart);
                PostedAssemblySparePart."No." := PostedAssemblyHeader."No.";
                PostedAssemblySparePart.Quantity := QtyToConsume;
                PostedAssemblySparePart.INSERT;
            UNTIL AssemblySparePart.NEXT = 0;
    end;
}
