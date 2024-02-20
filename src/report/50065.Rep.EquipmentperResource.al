report 50065 "HISEquipment per Resource"
{
    ApplicationArea = All;
    Caption = 'HISEquipment per Resource';
    // HIS?
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/EquipmentperResource.rdlc';
    dataset
    {
        dataitem(Resource; Resource)
        {
            RequestFilterFields = "No.";
            column(Res_CostCenter; "Global Dimension 1 Code")
            {
            }
            column(Res_Name; Name)
            {
            }
            column(Res_No; "No.")
            {
            }
            dataitem(Equipment; HISEquipment)
            {
                DataItemLink = Responsible = field("No.");
                column(Eq_ID; ID) { }
                column(Eq_LatestTestDate; "Latest Test Date") { }
                column(Eq_Model; Model) { }
                column(Eq_SerialNo; "Serial No. Manufacturer") { }
                column(Eq_TestMandatory; Format("Test Mandatory")) { }
                column(Wq_Category; "Category Code") { }
            }
        }
    }

    labels
    {
    }
}
