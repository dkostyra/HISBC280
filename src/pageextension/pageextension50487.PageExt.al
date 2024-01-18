pageextension 50487 HISpageextension50487 extends "EmployeeControlEquipSub/TM"
{
    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify(DimensionFromDate)
        {
            ApplicationArea = All;
        }
        modify(DimensionToDate)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyNo)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyDescr)
        {
            ApplicationArea = All;
        }
        modify(EquipPayManufacturer)
        {
            ApplicationArea = All;
        }
        modify(EquipPayModel)
        {
            ApplicationArea = All;
        }
        modify(EquipPaySerialNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayLicenseNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayInventoryNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayPINCode)
        {
            ApplicationArea = All;
        }
        modify(EquipPayPUKCode)
        {
            ApplicationArea = All;
        }
        modify(EquipPayPINCode2)
        {
            ApplicationArea = All;
        }
        modify(EquipPayPUKCode2)
        {
            ApplicationArea = All;
        }
        modify(EquipPayFixedAssetNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayStatusNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayStatusLineNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayStatusDescr)
        {
            ApplicationArea = All;
        }
        modify(EquipPayExclusiveAssignment)
        {
            ApplicationArea = All;
        }
        modify(EquipPayLocationNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayLocationLineNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayLocationDescr)
        {
            ApplicationArea = All;
        }
        modify(EquipPayPurchaseDate)
        {
            ApplicationArea = All;
        }
        modify(EquipPayWarrantyExpiryDate)
        {
            ApplicationArea = All;
        }
        modify(EquipPayVendorNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayVendorName)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "EquipPayVendorName(Control 1113500086)".

            ApplicationArea = All;
        }
        modify(EquipPayParkingArea)
        {
            ApplicationArea = All;
        }
        modify(EquipPayIdentKey)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNoHandingOut)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNameHandingOut)
        {
            ApplicationArea = All;
        }
        modify(EquipPayDateOfHandingOut)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNoApprove)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNameApprove)
        {
            ApplicationArea = All;
        }
        modify(EquipPayDateOfApprove)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNoTakeBack)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNameTakeBack)
        {
            ApplicationArea = All;
        }
        modify(EquipPayDateOfTakeBack)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify(DateOfEntry)
        {
            ApplicationArea = All;
        }
        modify(RecordDateModify)
        {
            ApplicationArea = All;
        }
        modify(RecordTimeModify)
        {
            ApplicationArea = All;
        }
        modify(RecordUserNoModify)
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Code Modification on "OnInsertRecord".

    //trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    //>>>> ORIGINAL CODE:
    //begin
    /*
    LbExit := false;
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
    #4..27
    LiLineNumber := 1;
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
    if GrEmplControl.Find('+') then begin
      LiLineNumber := GrEmplControl."Line No." + 1;
    end;
    Rec."Line No." := LiLineNumber;
    if Rec.DateOfEntry = 0D then begin
      Rec.DateOfEntry := Today;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..30
    if GrEmplControl.FindLast then begin
    #32..37
    */
    //end;
}

