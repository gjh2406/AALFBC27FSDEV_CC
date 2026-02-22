
codeunit 50100 "Ext_Subscribers"
{
    [EventSubscriber(ObjectType::Table, Database::"Option Lookup Buffer", 'OnBeforeIncludeOption', '', true, true)]
    local procedure OnBeforeIncludeOption(LookupType: Option; Option: Integer; OptionLookupBuffer: Record "Option Lookup Buffer"; RecRef: RecordRef; var Handled: Boolean; var Result: Boolean)
    begin
        if (LookupType = 0) and (Option = 50135) and (RecRef.Number = 37) then begin
            Handled := true;
            Result := true;
        end;
        if (LookupType = 0) and (Option = 50136) and (RecRef.Number = 37) then begin
            Handled := true;
            Result := true;
        end;
        if (LookupType = 0) and (Option = 50137) and (RecRef.Number = 37) then begin
            Handled := true;
            Result := true;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnBeforeValidateNo', '', true, true)]
    local procedure SalesLine_OnBeforeValidateNo(CurrentFieldNo: Integer; var IsHandled: Boolean; var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        if SalesLine.Type = SalesLine.type::ZWSumme then IsHandled := true;
        if SalesLine.Type = SalesLine.type::Titel then IsHandled := true;
        if SalesLine.Type = SalesLine.type::SItem then IsHandled := true;
    end;
}
