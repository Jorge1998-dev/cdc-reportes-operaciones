report 50602 "CDC Ventas por Producto"
{
    //LS-03.AD++
    ApplicationArea = All;
    Caption = 'CDC Ventas por Producto';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layouts/CDCVentasXProducto.rdlc';
    AdditionalSearchTerms = 'ventas,producto,reporte,CDC,sales,items';

    dataset
    {
        dataitem("Trans. Sales Entry"; "LSC Trans. Sales Entry")
        {
            DataItemTableView = SORTING("Store No.", "POS Terminal No.", "Transaction No.", "Line No.");
            RequestFilterFields = "Store No.", "Trans. Date";
            column(COMPANYNAME; CompanyName)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(GETFILTERS; GetFilters)
            {
            }
            //Ordenado por Tienda, Terminal
            column(Store_No; "Store No.")
            {
            }
            column(Store_Name; store.Name)
            {
            }
            column(POS_TerminalNo; "POS Terminal No.")
            {
            }
            column(Receipt_No_; "Receipt No.")
            {
            }
            column(Trans_Date; "Trans. Date")
            {
            }
            column(Trans__Time; "Trans. Time")
            {
            }
            //Codigo de Producto
            column(Item_No; "Item No.")
            {
            }
            column(Item_Description; Item.Description)
            {
            }
            column(Quantity; Quantity * -1)
            {
            }
            column(Trans_UoM; "Unit of Measure")
            {
            }
            // Factor de Conversion
            dataitem("Item Unit of Measure"; "Item Unit of Measure")
            {
                DataItemLink = "Item No." = field("Item No."), "Code" = field("Unit of Measure");
                column(Qty__per_Unit_of_Measure; "Qty. per Unit of Measure")
                {
                }
                column(Code;Code)
                {
                }
            }
            dataitem("BOM Component"; "BOM Component")
            {
                DataItemLink = "Parent Item No." = field("Item No.");
                // DataItemTableView = where("Unit of Measure Code" = const('ENT'));
                column(LSC_Item_No_;"LSC Item No.")
                {
                }
                column(Quantity_per; "Quantity per")
                {
                }
                column(Unit_of_Measure_Code; "Unit of Measure Code")
                {
                }
            }
            // column(F_Conversion; Conversion)
            // {
            // }
            // column(UOM; UOM)
            // {
            // }

            //Unidad Base
            // column(Base; Item."Base Unit of Measure")
            // {
            // }
            //Importe Neto de la tabla Sales Entry
            column(Net_Amount; "Net Amount" * -1)
            {
            }
            //Importe de Costo de la tabla Value Entry
            // column(Cost_Amount; CostAmount * -1)
            // {
            // }
            column(Costo; Item."Unit Cost")
            {
            }
            column(CostoUnitario; CostAmount)
            {
                DecimalPlaces = 5;
            }
            column(Periodic_Disc__Group;"Periodic Disc. Group") 
            {
                
            }
            // column(CostoTotal; CostAmount * (Quantity * -1))
            // {
            // }

            //Esta funcion nos permite calcular el importe de costo en dependencia del Item No., si no se encuentra el Item No. en la tabla Value Entry, se asigna 0
            // trigger OnAfterGetRecord()
            // var
            //     FechaDesde: Date;
            //     FechaHasta: Date;
            // begin
            //     Item.Get("Item No.");
            //     Store.Get("Store No.");
            //     // UnidadesMedida.Get("Item No.", "Unit of Measure");
            //     // Ensamblados.Get("Item No.", "Unit of Measure");

            //     // 2. Preparar filtros en Value Entry
            //     // ValueEntry.Reset();
            //     // ValueEntry.SetCurrentKey("Item No.", "Posting Date");
            //     // ValueEntry.SetRange("Item No.", "Item No.");
            //     // ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Sale);

            //     // FechaDesde := "Trans. Date";
            //     // if GetRangeMin("Trans. Date") <> 0D then
            //     //     FechaDesde := GetRangeMin("Trans. Date");
            //     // FechaHasta := "Trans. Date";
            //     // if GetRangeMax("Trans. Date") <> 0D then
            //     //     FechaHasta := GetRangeMax("Trans. Date");

            //     // if (FechaDesde <> 0D) and (FechaHasta <> 0D) then
            //     //     ValueEntry.SetRange("Posting Date", FechaDesde, FechaHasta);

            //     // // 4. Sumar el costo total
            //     // ValueEntry.CalcSums("Cost Posted to G/L", "Valued Quantity");
            //     // if ValueEntry."Cost Posted to G/L" <> 0 then begin
            //     //     CostAmount := ValueEntry."Cost Posted to G/L" / ValueEntry."Valued Quantity";
            //     // end else begin
            //     //     CostAmount := 0;
            //     // end;

            //     if ("Net Amount" <> 0) then begin
            //         // Guardar referencia del principal
            //         PrevReceiptNo := "Receipt No.";
            //         PrevTransTime := "Trans. Time";
            //         PrevItemNo := "Item No.";
            //         TotalCost := Item."Unit Cost";
            //         IsMainItem := true;
            //     end
            //     else begin
            //         // Posible subcomponente si coincide transacción con el último principal
            //         if ("Receipt No." = PrevReceiptNo) then begin
            //             TotalCost += Item."Unit Cost";
            //             CurrReport.Skip(); // No mostrar esta línea
            //         end;
            //     end;

            //     // Solo para principal: actualizar el costo total acumulado
            //     if IsMainItem then
            //         CostAmount := TotalCost;

            //     // Valor por defecto
            //     // Conversion := 1;

            //     // 1) Intentar con Item Unit of Measure
            //     // UnidadesMedida.Reset();
            //     // UnidadesMedida.SetRange("Item No.", "Item No.");
            //     // UnidadesMedida.SetRange("Code", "Unit of Measure");
            //     // if UnidadesMedida.FindFirst() then
            //     //     if UnidadesMedida."Qty. per Unit of Measure" <> 1 then
            //     //         Conversion := UnidadesMedida."Qty. per Unit of Measure";
            //     // UOM := UnidadesMedida.Code;

            //     // // 2) Si sigue en 1, intentamos con BOM Component (clave: Parent Item + Line No.)
            //     // if Conversion = 1 then begin
            //     //     Ensamblados.Reset();
            //     //     Ensamblados.SetRange("Parent Item No.", "Item No.");
            //     //     // Hay un campo "Unit of Measure Code" en BOM Component
            //     //     // Ensamblados.SetRange("Unit of Measure Code", "Unit of Measure");
            //     //     if Ensamblados.FindFirst() then
            //     //         Conversion := Ensamblados."Quantity per";
            //     //     UOM := Ensamblados."Unit of Measure Code";
            //     // end;
            // end;

            trigger OnAfterGetRecord()
            var
                SumCost: Decimal;
            begin
                // Carga datos básicos
                Item.Get("Item No.");
                Store.Get("Store No.");

                // // Calcular Costo del Producto segun la tabla movimiento al Valor (Value Entry)
                ValueEntry.Reset();
                ValueEntry.SetRange("Posting Date", "Trans. Date");
                // // ValueEntry.SetRange("Location Code", "Store No.");
                ValueEntry.SetRange("Item No.", "Item No.");
                ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Sale);

                // // SumCost := 0;
                ValueEntry.CalcSums("Cost Posted to G/L", "Item Ledger Entry Quantity");

                IF ValueEntry."Item Ledger Entry Quantity" = 0 THEN
                    ValueEntry."Item Ledger Entry Quantity" := 1
                ELSE

                if ValueEntry."Cost Posted to G/L" <> 0 then begin
                    CostAmount := ValueEntry."Cost Posted to G/L" / ValueEntry."Item Ledger Entry Quantity";
                end else begin
                    CostAmount := 0;
                end;

                // ValueEntry.SetFilter("Item Ledger Entry Type",  "SALE");

                // // Si es subcomponente (Net Amount = 0), NO se muestra
                // if "Net Amount" = 0 then begin
                //     CurrReport.Skip();
                //     exit;
                // end;

                // // --- Inicializa la Variable para Costo Acumulado ---
                // SumCost := 0;

                // // 1) costo del principal
                // if Item.Get("Item No.") then
                //     SumCost := Item."Unit Cost";

                // // 2) look-ahead: mismas claves + siguientes Line No.
                // SalesEntry2.Reset();
                // SalesEntry2.SetRange("Store No.", "Store No.");
                // SalesEntry2.SetRange("POS Terminal No.", "POS Terminal No.");
                // SalesEntry2.SetRange("Transaction No.", "Transaction No.");
                // SalesEntry2.SetRange("Receipt No.", "Receipt No."); // quita esta línea si tu dataset no usa Receipt No.
                // SalesEntry2.SetFilter("Line No.", '>%1', "Line No.");

                // if SalesEntry2.FindSet() then
                //     repeat
                //         // Si aparece OTRO principal, paro (los subcomponentes del siguiente ya no son míos)
                //         if SalesEntry2."Net Amount" <> 0 then
                //             break;

                //         // Sumar sólo subcomponentes con Item
                //         if SalesEntry2."Item No." <> '' then
                //             if Item2.Get(SalesEntry2."Item No.") then
                //                 SumCost += Item2."Unit Cost" * SalesEntry2.Quantity * -1; // multiplicar por cantidad vendida
                //     until SalesEntry2.Next() = 0;

                // // 3) asignar costo acumulado para el principal actual
                // CostAmount := SumCost;
            end;


            trigger OnPreDataItem()
            begin
                LastFieldNo := FieldNo("Item No.");
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
        }
    }

    labels
    {
        l_ReportName = 'Sales By Items';
        l_Page = 'Page';
        l_Date = 'Date';
        l_StoreNo = 'Store No.';
        l_storeName = 'Store Name';
        l_itemNo = 'Item No.';
        l_itemDescription = 'Item Description';
        l_quantity = 'Quantity';
        l_uoM = 'Unit of Measure';
    }


    var
        Store: Record "LSC Store";
        Item: Record Item;
        ValueEntry: Record "Value Entry";
        // SalesEntry2: Record "LSC Trans. Sales Entry";
        // Item2: Record Item;

        LastFieldNo: Integer;
        // PrevReceiptNo: Code[50];
        // PrevTransTime: Time;
        // PrevItemNo: Code[20];
        // TotalCost: Decimal;
        // IsMainItem: Boolean;
        CostAmount: Decimal;

}