pageextension 50211 HISKVSPSAPostedJobEvalTemplate extends KVSPSAPostedJobEvalTemplate
{
    layout
    {
        addlast(General)
        {
            field("HISResponsibility Center"; Rec."HISResponsibility Center")
            {
                ApplicationArea = All;
            }
        }
    }
}

