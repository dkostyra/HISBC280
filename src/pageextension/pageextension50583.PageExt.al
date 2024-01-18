pageextension 50583 HISpageextension50583 extends "EmployeeControlEquipCard/TM"
{
    layout
    {
        modify(AttachmentExisting7)
        {
            ApplicationArea = All;
        }
        modify(ProcessingType7)
        {
            ApplicationArea = All;
        }
        modify(PropertyType7)
        {
            ApplicationArea = All;
        }
        modify(PropertyNo7)
        {
            ApplicationArea = All;
        }
        modify(PropertyLineNo7)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription7)
        {
            ApplicationArea = All;
        }
        modify(DimensionFromDate7)
        {
            ApplicationArea = All;
        }
        modify(DimensionToDate7)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode7)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue7)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription7)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyNo7)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyLineNo7)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyDescr7)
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

            //Unsupported feature: Property Modification (ImplicitType) on "EquipPayVendorName(Control 1113500033)".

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
        modify(Comment7)
        {
            ApplicationArea = All;
        }
        modify(DateOfEntry7)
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
        modify(EmployeeToDoSub)
        {
            ApplicationArea = All;
        }
        modify("<GtDropZone>")
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action46>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action47>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }
    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Modification on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..10
        if LbExit then begin
          Error(TgError997);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..13
        */
        //end;


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..10
        if LbExit then begin
          Error(TgError997);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..13
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056812');

        GrSetupTM.Get('1');

        #5..36
        if GrSetupTM.DropZoneInactive then begin
          GbDropZone := false;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;
        #2..39
        */
        //end;


        //Unsupported feature: Code Modification on "CreateReason(PROCEDURE 1113500014)".

        //procedure CreateReason();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmplControl.Reset;
        GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
        GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Property");
        #4..9
          LiLineNumber := 1;
          GrEmplControl.Reset;
          GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
          if GrEmplControl.Find('+') then begin
            LiLineNumber := GrEmplControl."Line No." + 1;
          end;
          GrEmplControl.Reset;
        #17..25
          GrEmplControl.PropertyLineNo := PiLine;
          GrEmplControl.Modify(true);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12
          if GrEmplControl.FindLast then begin
        #14..28
        */
        //end;
}

