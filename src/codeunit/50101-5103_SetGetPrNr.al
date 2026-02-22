/// <summary>
/// Codeunit File Trans (ID 50100).
/// </summary>
codeunit 50101 "_SetGetPrNr"
{
    SingleInstance = true;

    var
        _AALFPNumber: code[20];

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterCopySellToCustomerAddressFieldsFromCustomer', '', true, true)]

    local procedure MyProc(var SalesHeader: Record "Sales Header")
    begin

        // SalesHeader.AALFProjektNr := Ajobs.AALFProjektNr;
    end;

}

codeunit 50102 SetGetPrNr
{
    SingleInstance = true;
    Var
    AALFPNumber: code[20];
    AALFPText: text[100];
    
    trigger OnRun();
    begin
        SPN(AALFPNumber);
    end;
 
    /// <summary>
    /// SPN.
    /// </summary>
    /// <param name="SPNR">VAR code[20].</param>
    procedure SPN(var SPNR : code[20])
    begin
            AALFPNumber := SPNR;
    end;


    /// <summary>
    /// RPN.
    /// </summary>
    /// <returns>Return value of type code[20].</returns>
    procedure RPN(): code[20];
    begin
            exit(AALFPNumber);
    end;
}

codeunit 50103 AALFPagesEditSave
{
     SingleInstance = true;
    Var
    AALFKundenEditSave: Boolean;

    /// <summary>
    /// APEdit.
    /// </summary>
    /// <param name="P">VAR text.</param>
    procedure APE(var P : text)
    begin
        case P of
            'KC':
                AALFKundenEditSave := true;


        end;
    end;

     /// <summary>
     /// APS.
     /// </summary>
     /// <param name="P">VAR text.</param>
    procedure APS(var P : text)
    begin
        case P of
            'KC':
                AALFKundenEditSave := false;


        end;
    end;

     /// <summary>
     /// RP.
     /// </summary>
     /// <param name="P">VAR text.</param>
     /// <returns>Return value of type Boolean.</returns>
     procedure RPES(var P : text): Boolean;
    begin
       case P of
            'KC':
                exit(AALFKundenEditSave);


        end;
    end;
}