tableextension 50022 HIStableextension50022 extends "Item Vendor"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     1594         New Field Vendor NAme
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 002 HIS216  2021-02-26  DAKO    200046442    Fieldlength of "Vendor Item No." = 30
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 7)".



        //Unsupported feature: Code Modification on ""Vendor No."(Field 2).OnValidate".

        //trigger "(Field 2)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Vend.Get("Vendor No.");
        "Lead Time Calculation" := Vend."Lead Time Calculation";
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Vend.Get("Vendor No.");
        "Lead Time Calculation" := Vend."Lead Time Calculation";

        // START KVS001.stw
        CalcFields("Vendor Name");
        // STOP KVS001.stw
        */
        //end;
        field(50000; "HISVendor Name"; Text[100])
        {
            CalcFormula = Lookup (Vendor.Name WHERE ("No." = FIELD ("Vendor No.")));
            Caption = 'Vendor Name';
            Description = 'KVS NEw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

