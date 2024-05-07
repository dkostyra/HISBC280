codeunit 50087 HISAssemblyPost
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly-Post", OnAfterPost, '', false, false)]
    local procedure PostSpareParts(AssemblyHeader: Record "Assembly Header"; PostedAssemblyHeader: Record "Posted Assembly Header")
    var
        AssemblySparePart: Record "HISAssembly Spare Part";
        PostedAssemblySparePart: Record "HISPosted Assembly Spare Part";
        QtyToConsume: Decimal;
    begin
        AssemblySparePart.Reset();
        AssemblySparePart.SetRange("No.", AssemblyHeader."No.");
        if AssemblySparePart.FindSet() then
            repeat
                // modify the lines
                QtyToConsume := AssemblySparePart."Total Quantity";
                AssemblySparePart."Total Quantity" := AssemblySparePart.Quantity * AssemblyHeader."Remaining Quantity (Base)";
                AssemblySparePart.Modify();
                // Insert posted assembly lines
                PostedAssemblySparePart.Init();
                PostedAssemblySparePart.TransferFields(AssemblySparePart);
                PostedAssemblySparePart."No." := PostedAssemblyHeader."No.";
                PostedAssemblySparePart.Quantity := QtyToConsume;
                PostedAssemblySparePart.Insert();
            until AssemblySparePart.Next() = 0;
    end;
}
