pageextension 50318 HISpageextension50318 extends "CRK Entry Voucher Lines"
{
    PromotedActionCategories = 'New,Process,Report,4x,5x,General,Documents';
    layout
    {

        //Unsupported feature: Code Modification on ""Voucher Type"(Control 2).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        PageMgt.LookupVoucherType("Voucher Type",lLookupOk);
        if lLookupOk = ACTION::LookupOK then
          Validate("Voucher Type");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PageMgt.LookupVoucherType("Voucher Type",lLookupOk);
        if lLookupOk = ACTION::LookupOK then begin
          Validate("Voucher Type");
          PageMgt.ErrorIfNotShowAtDocumentEntryVoucherType(Rec);
          PageMgt.MessageIfTaxLiableVoucherType(Rec);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on ""Voucher Type"(Control 2).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        PageMgt.ErrorIfTaxLiableVoucherType(Rec);
        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PageMgt.ErrorIfNotShowAtDocumentEntryVoucherType(Rec);
        //PageMgt.ErrorIfTaxLiableVoucherType(Rec);
        PageMgt.MessageIfTaxLiableVoucherType(Rec);
        CurrPage.Update;
        */
        //end;
    }
    actions
    {
        modify(CustomerGifts)
        {
            Promoted = true;
            Enabled = EntertainmentEnabled;
            PromotedIsBig = true;
            PromotedCategory = Category6;
        }
        modify("Dokument hochladen")
        {
            Promoted = true;
            PromotedIsBig = true;
            PromotedCategory = Category7;
        }
        modify("Dokument anzeigen")
        {
            Promoted = true;
            PromotedIsBig = true;
            PromotedCategory = Category7;
        }
        modify("Dokument löschen")
        {
            Promoted = true;
            PromotedIsBig = true;
            PromotedCategory = Category7;
        }
        modify(ManageDocuments)
        {
            Promoted = true;
            PromotedIsBig = true;
            PromotedCategory = Category7;
        }
    }

    var
        lVoucherType: Record "CRK Voucher Type";

    var
        NoModificationAllowedInPaymentInAdvanceErr: Label 'You are not allowed to make any changes in a voucher type with category "%1".';
        NoDeleteAllowedInPaymentInAdvanceErr: Label 'You are not allowed to delete a voucher type line with category "%1".';
        EntertainmentEnabled: Boolean;


        //Unsupported feature: Code Insertion (VariableCollection) on "OnAfterGetRecord".

        //trigger (Variable: lVoucherType)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ShowShortcutDimCode(Shortcutdimcode);
        CalcFields(HasEntertainmentEntry);
        EntertainmentDocExists := HasEntertainmentEntry;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        EntertainmentEnabled := lVoucherType.VoucherTypeIsEntertainment(Rec."Voucher Type");
        */
        //end;


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if Rec."Vouch-Type Category" = Rec."Vouch-Type Category"::"Payment in advance" then
          Error(NoDeleteAllowedInPaymentInAdvanceErr,Rec."Vouch-Type Category");
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if Rec."Vouch-Type Category" = Rec."Vouch-Type Category"::"Payment in advance" then
          Error(NoModificationAllowedInPaymentInAdvanceErr,Rec."Vouch-Type Category");
        */
        //end;
}

