table 50605 GroupedTransfer
{
    fields
    {
        field(1; ItemNo; Code[20]) { }
        field(2; Description; Text[100]) { }
        field(3; UnitofMeasureCode; Code[10]) { }
        field(4; TransferfromCode; Code[10]) { }
        field(5; TotalQtyToShip; Decimal) { }
        field(6; InventoryByLocation; Decimal) { }
        // field(7; UserId; Code[20]) { }
    }

    keys
    {
        key(PK; ItemNo, TransferfromCode)
        {
            Clustered = true;
        }
    }
}