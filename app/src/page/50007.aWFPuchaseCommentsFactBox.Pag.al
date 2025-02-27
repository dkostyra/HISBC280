page 50007 "aWF Puchase Comments FactBox"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'aWF Puchase Comments FactBox';

    Editable = false;
    PageType = ListPart;
    SourceTable = "aWF - Workflow Comment Line";
    SourceTableTemporary = true;
    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Date"; Rec.Date) { }
                field("Workflow Code"; Rec."Workflow Code") { }
                field("Text"; Rec."Preview Text") { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Loadrec(gPurchHeader);
    end;

    var
        gPurchHeader: Record "Purchase Header";
        NoteText: Text[250];

    internal procedure Loadrec(pPurchHeader: Record "Purchase Header")
    var
        AssignedtoRecordIDRelation: Record "aWF - Assigned to RecordID Rel";
        aWFTodo: Record "aWF - To-do";
        Workflow: Record "aWF - Workflow";
        lRecordLink: Record "Record Link";
        RecRefLoc: RecordRef;
        iStream: InStream;
        EntryNoLoc: Integer;
        iiNextLineNo: Integer;
        TableIDLoc: Integer;
        FilterString: Text[80];
    begin
        Rec.DeleteAll();
        TableIDLoc := 0;
        EntryNoLoc := 0;
        RecRefLoc.GetTable(pPurchHeader);
        if AssignedtoRecordIDRelation.Get(RecRefLoc.Number, RecRefLoc.RecordId) then begin
            TableIDLoc := AssignedtoRecordIDRelation."Table ID";
            EntryNoLoc := AssignedtoRecordIDRelation."Entry No.";
        end;
        RecRefLoc.Close();
        if (EntryNoLoc <> 0) then begin
            AssignedtoRecordIDRelation.Reset();
            AssignedtoRecordIDRelation.SetCurrentKey("Table ID", "Entry No.");
            AssignedtoRecordIDRelation.SetRange("Table ID", TableIDLoc);// RecordIDRelationTableNo);
            AssignedtoRecordIDRelation.SetRange("Entry No.", EntryNoLoc);
            if AssignedtoRecordIDRelation.FindFirst() then begin
                Workflow.Reset();
                Workflow.SetCurrentKey("Reference Type No.", "Assigned To Entry No.");
                Workflow.SetRange("Reference Type No.", AssignedtoRecordIDRelation."Table ID");
                Workflow.SetRange("Assigned To Entry No.", AssignedtoRecordIDRelation."Entry No.");
                iiNextLineNo := 10000;
                if Workflow.FindSet() then
                    repeat
                        aWFTodo.SetRange("Workflow Code", Workflow.Code);
                        aWFTodo.SetRange(Open, true);
                        if aWFTodo.FindSet() then
                            repeat
                                if FilterString = '' then
                                    FilterString := aWFTodo."No."
                                else
                                    if StrLen(FilterString + StrSubstNo('|%1', aWFTodo."No.")) <= 80 then  //001
                                        FilterString += StrSubstNo('|%1', aWFTodo."No.");
                                RecRefLoc.GetTable(aWFTodo);
                                lRecordLink.SetRange(lRecordLink."Record ID", RecRefLoc.RecordId);
                                if lRecordLink.FindSet() then
                                    repeat
                                        lRecordLink.CalcFields(Note);
                                        lRecordLink.Note.CreateInStream(iStream);
                                        while not iStream.EOS do begin
                                            iStream.Read(NoteText, 80);
                                            Rec.Init();
                                            Rec."Line No." := iiNextLineNo;
                                            Rec.Date := DT2Date(lRecordLink.Created);
                                            Rec."Preview Text" := NoteText;
                                            Rec."Workflow Code" := aWFTodo."No.";
                                            Rec.Insert();
                                            iiNextLineNo += 10000;
                                        end;
                                    until lRecordLink.Next() = 0;
                            until (aWFTodo.Next() = 0) or (StrLen(FilterString) > 240);
                    until Workflow.Next() = 0;
            end;
        end;

    end;

    internal procedure SetPurchHeader(pPurchHeader: Record "Purchase Header")
    begin
        gPurchHeader := pPurchHeader;
    end;
}
