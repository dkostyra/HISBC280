pageextension 50608 HISpageextension50608 extends "EmployeeCardLicence/TM"
{
    layout
    {
        modify("No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify("Last Name")
        {
            ApplicationArea = All;
        }
        modify("First Name")
        {
            ApplicationArea = All;
        }
        modify("Licence-Check")
        {
            ApplicationArea = All;
        }
        modify(Street)
        {
            ApplicationArea = All;
        }
        modify("Post Code")
        {
            ApplicationArea = All;
        }
        modify(City)
        {
            ApplicationArea = All;
        }
        modify(County)
        {
            ApplicationArea = All;
        }
        modify(CountryRegionCode)
        {
            ApplicationArea = All;
        }
        modify(CountryRegionName)
        {
            ApplicationArea = All;
        }
        modify("c/o")
        {
            ApplicationArea = All;
        }
        modify(StreetAlternative)
        {
            ApplicationArea = All;
        }
        modify(PostCodeAlternative)
        {
            ApplicationArea = All;
        }
        modify(CityAlternative)
        {
            ApplicationArea = All;
        }
        modify("Company Phone No.")
        {
            ApplicationArea = All;
        }
        modify(CompanyPhoneNoExtension)
        {
            ApplicationArea = All;
        }
        modify(CompanyMobilePhoneNo)
        {
            ApplicationArea = All;
        }
        modify(Fax)
        {
            ApplicationArea = All;
        }
        modify("E-Mail")
        {
            ApplicationArea = All;
        }
        modify(Homepage)
        {
            ApplicationArea = All;
        }
        modify(OfficeRoom)
        {
            ApplicationArea = All;
        }
        modify("Private Phone No.")
        {
            ApplicationArea = All;
        }
        modify(PrivateMobilePhoneNo)
        {
            ApplicationArea = All;
        }
        modify(PrivateEMail)
        {
            ApplicationArea = All;
        }
        modify(PrivateHomepage)
        {
            ApplicationArea = All;
        }
        modify("Employment Date")
        {
            ApplicationArea = All;
        }
        modify(SeniorityDate)
        {
            ApplicationArea = All;
        }
        modify(Seniority)
        {
            ApplicationArea = All;
        }
        modify("Leaving Date")
        {
            ApplicationArea = All;
        }
        modify("Fixed-term Contract until")
        {
            ApplicationArea = All;
        }
        modify("Begin Time of Probation")
        {
            ApplicationArea = All;
        }
        modify("End Time of Probation")
        {
            ApplicationArea = All;
        }
        modify(WorkPermit)
        {
            ApplicationArea = All;
        }
        modify("Begin Work Permit")
        {
            ApplicationArea = All;
        }
        modify("End Work Permit")
        {
            ApplicationArea = All;
        }
        modify(WorkPermitExposed)
        {
            ApplicationArea = All;
        }
        modify(ResidencePermit)
        {
            ApplicationArea = All;
        }
        modify(BeginResidencePermit)
        {
            ApplicationArea = All;
        }
        modify(EndResidencePermit)
        {
            ApplicationArea = All;
        }
        modify(ResidencePermitExposed)
        {
            ApplicationArea = All;
        }
        modify("Date of Birth")
        {
            ApplicationArea = All;
        }
        modify(PlaceOfBirth)
        {
            ApplicationArea = All;
        }
        modify(Age)
        {
            ApplicationArea = All;
        }
        modify(NationalityCode)
        {
            ApplicationArea = All;
        }
        modify(Sex)
        {
            ApplicationArea = All;
        }
        modify(LanguageCode)
        {
            ApplicationArea = All;
        }
        modify("Department No.")
        {
            ApplicationArea = All;
        }
        modify("Division No.")
        {
            ApplicationArea = All;
        }
        modify("Activity No.")
        {
            ApplicationArea = All;
        }
        modify("Company No.")
        {
            ApplicationArea = All;
        }
        modify("Pay Group No.")
        {
            ApplicationArea = All;
        }
        modify("Group No. 1")
        {
            ApplicationArea = All;
        }
        modify("Group No. 2")
        {
            ApplicationArea = All;
        }
        modify("Group No. 3")
        {
            ApplicationArea = All;
        }
        modify("Time Object No.")
        {
            ApplicationArea = All;
        }
        modify(CurrentDimCodeDept1)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimValueDept1)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimValueDescrDept1)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimValueDescr2Dept1)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimCodeCompany1)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimValueCompany1)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimValueDescrCompany1)
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500091)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056837');

        GrSetup.Get('1');
        GrSetup2.Get('1');
        #5..152
          Rec.SetRange(Rec."No.",GcEmplNo);
          FilterGroup(0);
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
        #2..155
        */
        //end;
}

