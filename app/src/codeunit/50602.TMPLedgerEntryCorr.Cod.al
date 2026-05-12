// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-05-12  AnMa    200186128   Korrektur Fehler MwSr. Abstimmung

codeunit 50602 "HISTMP Ledger Entry Corr"
{
    Permissions = //tabledata "Item Ledger Entry" = rm,
                  //tabledata "Item Application Entry" = rmd
                  tabledata "VAT Entry" = r,
                  tabledata "G/L Entry" = r,
                  tabledata "G/L Entry - VAT Entry Link" = rmid;

    trigger OnRun()
    var
        GLEntry: Record "G/L Entry";
        VATEntry: Record "VAT Entry";
        TempGLEntryVATEntryLink: Record "G/L Entry - VAT Entry Link" temporary;
        GLEntryVATEntryLink: Record "G/L Entry - VAT Entry Link";
        GLEntryVATEntryLinkNew: Record "G/L Entry - VAT Entry Link";
    begin
        if (UserId <> 'AD-HAC\HIATR') and (UserId <> 'AD-HAC\HIADK') and (UserId <> 'AD-HAC\HIX272') then
            Error('Keine Berechtigung zur Ausführung der Funktion');

        if confirm('Sachposten - MwSt.-Posten (Verknüpfung) mit Sachkontonr. 0 korrigieren ?', false) then begin
            TempGLEntryVATEntryLink.Reset();
            TempGLEntryVATEntryLink.Deleteall();

            GLEntryVATEntryLink.SetRange("G/L Entry No.", 0);
            if GLEntryVATEntryLink.FindSet(true, false) then
                repeat
                    VATEntry.get(GLEntryVATEntryLink."VAT Entry No.");
                    GLEntry.SetRange("Document No.", VATEntry."Document No.");
                    GLEntry.SetRange("Posting Date", VATEntry."Posting Date");
                    GLEntry.SetRange("Source No.", VATEntry."Bill-to/Pay-to No.");
                    GLEntry.SetRange("VAT Bus. Posting Group", VATEntry."VAT Bus. Posting Group");
                    GLEntry.SetRange("VAT Prod. Posting Group", VATEntry."VAT Prod. Posting Group");
                    If GLEntry.FindFirst() then begin
                        TempGLEntryVATEntryLink := GLEntryVATEntryLink;
                        TempGLEntryVATEntryLink."G/L Entry No." := GLEntry."Entry No.";
                        TempGLEntryVATEntryLink.Insert(false);
                    end;
                until GLEntryVATEntryLink.Next() = 0;

            if TempGLEntryVATEntryLink.Findset() then
                repeat
                    if not GLEntryVATEntryLink.get(TempGLEntryVATEntryLink."G/L Entry No.", TempGLEntryVATEntryLink."VAT Entry No.") then
                        if GLEntryVATEntryLink.get(0, TempGLEntryVATEntryLink."VAT Entry No.") then begin
                            GLEntryVATEntryLinkNew := GLEntryVATEntryLink;
                            GLEntryVATEntryLinkNew."G/L Entry No." := TempGLEntryVATEntryLink."G/L Entry No.";
                            GLEntryVATEntryLinkNew.Insert(false);

                            GLEntryVATEntryLink.Delete(false);
                        end;
                until TempGLEntryVATEntryLink.Next() = 0;
        end;
    end;
}