report 50065 "HISEquipment per Resource"
{
    // HIS?
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/EquipmentperResource.rdlc';


    dataset
    {
        dataitem(Resource; Resource)
        {
            RequestFilterFields = "No.";
            column(Res_No; "No.")
            {
            }
            column(Res_Name; Name)
            {
            }
            column(Res_CostCenter; "Global Dimension 1 Code")
            {
            }
            dataitem(Equipment; Equipment)
            {
                DataItemLink = Responsible = FIELD("No.");
                column(Eq_ID; ID)
                {
                }
                column(Wq_Category; "Category Code")
                {
                }
                column(Eq_Model; Model)
                {
                }
                column(Eq_SerialNo; "Serial No. Manufacturer")
                {
                }
                column(Eq_TestMandatory; Format("Test Mandatory"))
                {
                }
                column(Eq_LatestTestDate; "Latest Test Date")
                {
                }
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

