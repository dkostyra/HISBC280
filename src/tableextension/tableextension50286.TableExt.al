tableextension 50286 HIStableextension50286 extends "CRK Permission Group"
{
    fields
    {

        //Unsupported feature: Property Deletion (DataClassification) on "Code(Field 1)".


        //Unsupported feature: Property Deletion (DataClassification) on ""Group Description"(Field 11)".


        //Unsupported feature: Property Deletion (DataClassification) on ""Distance Without Permission"(Field 13)".


        //Unsupported feature: Property Deletion (DataClassification) on ""Days Without Permission"(Field 14)".


        //Unsupported feature: Property Deletion (DataClassification) on ""Costs Without Permission"(Field 15)".


        //Unsupported feature: Property Deletion (DataClassification) on "Range(Field 16)".


        //Unsupported feature: Property Deletion (DataClassification) on "Permissions(Field 17)".


        //Unsupported feature: Property Deletion (DataClassification) on "Authorization(Field 18)".


        //Unsupported feature: Property Deletion (DataClassification) on ""Viewing Right"(Field 19)".


        //Unsupported feature: Property Deletion (DataClassification) on ""Maximum Permission"(Field 20)".


        //Unsupported feature: Property Deletion (DataClassification) on ""Last Date Modified"(Field 101)".


        //Unsupported feature: Property Deletion (DataClassification) on ""Last Time Modified"(Field 102)".


        //Unsupported feature: Property Deletion (DataClassification) on ""Modified By"(Field 103)".

        field(30; "HISE-Mail"; Text[80])
        {
            Caption = 'E-Mail';
            Description = 'wenn hier gefüllt => nicht an E-Mail von Genehmiger';
            ExtendedDatatype = EMail;
        }
    }


    //Unsupported feature: Code Insertion (VariableCollection) on "OnDelete".

    //trigger (Variable: lTEPermGroupMember)()
    //Parameters and return type have not been exported.
    //begin
    /*
    */
    //end;


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    lTEEmployee.SetRange("Permission Group",Code);
    if lTEEmployee.FindFirst then
      Error(Text001,lTEEmployee."No.");

    lTEPermissionGroupMember.SetRange(Code,Code);
    lTEPermissionGroupMember.DeleteAll;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4
    lTEPermGroupMember.SetFilter(Code,Code);
    lTEPermGroupMember.DeleteAll;
    */
    //end;

    //Unsupported feature: Property Deletion (DataClassification).


    var
        lTEPermGroupMember: Record "CRK Permission Group Member";
}

