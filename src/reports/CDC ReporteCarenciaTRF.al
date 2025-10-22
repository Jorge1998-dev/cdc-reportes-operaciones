
report 50604 "CDC Reporte Carencia TRF"
{
    ApplicationArea = All;
    Caption = 'CDC Reporte Carencia TRF';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layouts/CDCReporteCarenciaTRF.rdlc';

    dataset
    {
        dataitem(GroupedTransferTmp; GroupedTransfer)
        {
            DataItemTableView = SORTING(ItemNo, TransferfromCode);
            RequestFilterFields = ItemNo, TransferfromCode;
            column(COMPANYNAME; CompanyName) { }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4)) { }
            // column(GETFILTERS; GetFilters) { }
            column(Item; ItemNo) { }
            column(Descripcion; Description) { }
            column(UnitofMeasureCode; UnitofMeasureCode) { }
            column(Bodega; TransferfromCode) { }
            column(TotalEnviar; TotalQtyToShip) { }
            column(InventoryByLocation; InventoryByLocation) { }
            column(Necesita; InventoryByLocation - TotalQtyToShip) { }
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName) { }
            }
        }
        actions
        {
            area(Processing) { }
        }
    }

    var
        GroupedTransfer: Record GroupedTransfer;
        TransferLine: Record "Transfer Line";

    trigger OnPreReport()
    var
        FirstDay: Date;
        LastDay: Date;
    begin
        // Limpia la tabla física antes de llenarla
        GroupedTransfer.DeleteAll();

        // Calcula el primer y último día del mes actual
        FirstDay := DMY2Date(1, Date2DMY(Today, 2), Date2DMY(Today, 3));
        LastDay := CALCDATE('<CM>', FirstDay);

        // Filtra las líneas por el mes actual
        TransferLine.SetRange("Shipment Date", FirstDay, LastDay);

        if TransferLine.FindSet() then
            repeat
                if GroupedTransfer.Get(TransferLine."Item No.", TransferLine."Transfer-from Code") then begin
                    GroupedTransfer.TotalQtyToShip += TransferLine."Qty. to Ship";
                    GroupedTransfer.Modify();
                end else begin
                    GroupedTransfer.Init();
                    GroupedTransfer.ItemNo := TransferLine."Item No.";
                    GroupedTransfer.Description := TransferLine.Description;
                    GroupedTransfer.UnitofMeasureCode := TransferLine."Unit of Measure Code";
                    GroupedTransfer.TransferfromCode := TransferLine."Transfer-from Code";
                    GroupedTransfer.TotalQtyToShip := TransferLine."Qty. to Ship";
                    GroupedTransfer.Insert();
                end;
            until TransferLine.Next() = 0;

        // Calcula inventario por ubicación para cada grupo
        if GroupedTransfer.FindSet() then
            repeat
                GroupedTransfer.InventoryByLocation := GetInventoryByLocation(GroupedTransfer.ItemNo, GroupedTransfer.TransferfromCode);
                GroupedTransfer.Modify();
            until GroupedTransfer.Next() = 0;
    end;

    local procedure GetInventoryByLocation(ItemNo: Code[20]; LocationCode: Code[10]): Decimal
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        Inventory: Decimal;
    begin
        Inventory := 0;
        ItemLedgerEntry.SetRange("Item No.", ItemNo);
        ItemLedgerEntry.SetRange("Location Code", LocationCode);
        // ItemLedgerEntry.SetRange(Open, true);
        if ItemLedgerEntry.FindSet() then
            repeat
                Inventory += ItemLedgerEntry.Quantity;
            until ItemLedgerEntry.Next() = 0;
        exit(Inventory);
    end;
}