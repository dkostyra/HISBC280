page 50007 "aWF Puchase Comments FactBox"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 HIS019  2019-11-05  DAKO    100046326    created
    // 001 HIS035  2019-12-05  DAKO                 Prevent Field Overflow

    Editable = false;
    PageType = ListPart;
    SourceTable = "aWF - Workflow Comment Line";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Date"; Date)
                {
                }
                field("Workflow Code"; "Workflow Code")
                {
                }
                field("Text"; Text)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Loadrec(gPurchHeader);
    end;

    var
        gPurchHeader: Record "Purchase Header";
        Text001: Label 'No Comments found for open Workflow To-Do''s.';
        NoteText: Text[250];

    [Scope('Internal')]
    procedure Loadrec(pPurchHeader: Record "Purchase Header")
    var
        AssignedtoRecordIDRelation: Record "aWF - Assigned to RecordID Rel";
        Workflow: Record "aWF - Workflow";
        FilterString: Text[80];
        TableIDLoc: Integer;
        EntryNoLoc: Integer;
        RecRefLoc: RecordRef;
        aWFTodo: Record "aWF - To-do";
        lRecordLink: Record "Record Link";
        iStream: InStream;
        iiNextLineNo: Integer;
    begin
        DeleteAll;
        TableIDLoc := 0;
        EntryNoLoc := 0;
        RecRefLoc.GetTable(pPurchHeader);
        if AssignedtoRecordIDRelation.Get(RecRefLoc.Number, RecRefLoc.RecordId) then begin
            TableIDLoc := AssignedtoRecordIDRelation."Table ID";
            EntryNoLoc := AssignedtoRecordIDRelation."Entry No.";
        end;
        RecRefLoc.Close;
        if (EntryNoLoc <> 0) then begin
            AssignedtoRecordIDRelation.Reset;
            AssignedtoRecordIDRelation.SetCurrentKey("Table ID", "Entry No.");
            AssignedtoRecordIDRelation.SetRange("Table ID", TableIDLoc);// RecordIDRelationTableNo);
            AssignedtoRecordIDRelation.SetRange("Entry No.", EntryNoLoc);
            if AssignedtoRecordIDRelation.FindFirst then begin
                Workflow.Reset;
                Workflow.SetCurrentKey("Reference Type No.", "Assigned To Entry No.");
                Workflow.SetRange("Reference Type No.", AssignedtoRecordIDRelation."Table ID");
                Workflow.SetRange("Assigned To Entry No.", AssignedtoRecordIDRelation."Entry No.");
                //Workflow.SETRANGE(Open,TRUE);
                if Workflow.FindSet then
                    repeat
                        //IF TodoGroup.GET(Workflow."Main To-do Group") THEN
                        //  MESSAGE('%1',Workflow."Main To-Do Group");
                        aWFTodo.SetRange("Workflow Code", Workflow.Code);
                        aWFTodo.SetRange(Open, true);
                        if aWFTodo.FindSet then
                            repeat
                                if FilterString = '' then
                                    FilterString := aWFTodo."No."
                                else
                                    if StrLen(FilterString + StrSubstNo('|%1', aWFTodo."No.")) <= 80 then  //001
                                        FilterString += StrSubstNo('|%1', aWFTodo."No.");
                                RecRefLoc.GetTable(aWFTodo);
                                lRecordLink.SetRange(lRecordLink."Record ID", RecRefLoc.RecordId);
                                if lRecordLink.FindSet then
                                    repeat
                                        lRecordLink.CalcFields(Note);
                                        lRecordLink.Note.CreateInStream(iStream);
                                        while not iStream.EOS do begin
                                            iStream.Read(NoteText, 80);
                                            //MESSAGE('%1',NoteText);
                                            Init;
                                            "Line No." := iiNextLineNo;
                                            Date := DT2Date(lRecordLink.Created);
                                            Text := NoteText;
                                            "Workflow Code" := aWFTodo."No.";
                                            Insert;
                                            iiNextLineNo += 10000;
                                        end;
                                    until lRecordLink.Next = 0;
                            until (aWFTodo.Next = 0) or (StrLen(FilterString) > 240);
                    until Workflow.Next = 0;
            end;
        end;
        /*
        IF FilterString <> '' THEN BEGIN
          SETRANGE("Reference Type No.",TableIDLoc);
          SETFILTER(Code,FilterString);
        END ELSE
          ERROR(Text001);
        */

    end;

    [Scope('Internal')]
    procedure SetPurchHeader(pPurchHeader: Record "Purchase Header")
    begin
        gPurchHeader := pPurchHeader;
    end;
}

