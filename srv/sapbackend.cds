using {API_PURCHASEORDER as PurchaseOrder} from './external/API_PURCHASEORDER';

service SAPBackendService {

    // Expose all entities from the external service
    @cds.persistence : { table, skip : false }
    @cds.autoexpose
    entity PurchaseOrders as projection on PurchaseOrder.A_PurchaseOrder;

    @cds.persistence : { table, skip : false }
    @cds.autoexpose
    entity PurchaseOrderItems as projection on PurchaseOrder.A_PurchaseOrderItem;

    @cds.persistence : { table, skip : false }
    @cds.autoexpose
    entity PurchaseOrderNotes as projection on PurchaseOrder.A_PurchaseOrderNote;

    @cds.persistence : { table, skip : false }
    @cds.autoexpose
    entity PurchaseOrderItemNotes as projection on PurchaseOrder.A_PurchaseOrderItemNote;

    @cds.persistence : { table, skip : false }
    @cds.autoexpose
    entity PurchaseOrderScheduleLines as projection on PurchaseOrder.A_PurchaseOrderScheduleLine;

    @cds.persistence : { table, skip : false }
    @cds.autoexpose
    entity PurchaseOrderAccountAssignments as projection on PurchaseOrder.A_PurOrdAccountAssignment;

    @cds.persistence : { table, skip : false }
    @cds.autoexpose
    entity PurchaseOrderPricingElements as projection on PurchaseOrder.A_PurOrdPricingElement;

    @cds.persistence : { table, skip : false }
    @cds.autoexpose
    entity POSubcontractingComponents as projection on PurchaseOrder.A_POSubcontractingComponent;

    // MCP Annotations - unfortunately there's no wildcard, each entity needs individual annotations
    annotate PurchaseOrders with @mcp: {
        name: 'purchase-orders',
        description: 'S/4 HANA Purchase Orders from backend system',
        resource: ['filter', 'select', 'top', 'skip', 'orderby']
    };
    annotate PurchaseOrders with @mcp.wrap: {
        tools: true,
        modes: ['query', 'get', 'create', 'update', 'delete'],
        hint: 'Use this to query, create, update, delete and retrieve purchase orders from S/4 HANA system'
    };

    // Add hints for PurchaseOrders fields
    annotate PurchaseOrders with {
        PurchaseOrder           @(mcp.hint: 'Unique purchase order number identifier');
        CompanyCode             @(mcp.hint: 'Company code in SAP system');
        Supplier                @(mcp.hint: 'Vendor/supplier account number');
        PurchaseOrderType       @(mcp.hint: 'Document type code (e.g., NB for standard PO)');
        PurchasingOrganization  @(mcp.hint: 'Purchasing organization code');
        PurchasingGroup         @(mcp.hint: 'Purchasing group responsible for the PO');
        DocumentCurrency        @(mcp.hint: 'Currency key (e.g., EUR, USD)');
        PurchaseOrderDate       @(mcp.hint: 'Date when purchase order was created');
    };

    annotate PurchaseOrderItems with @mcp: {
        name: 'purchase-order-items',
        description: 'S/4 HANA Purchase Order Items from backend system',
        resource: ['filter', 'select', 'top', 'skip', 'orderby']
    };
    annotate PurchaseOrderItems with @mcp.wrap: {
        tools: true,
        modes: ['query', 'get', 'create', 'update', 'delete'],
        hint: 'Use this to query, create, update, delete and retrieve purchase order items from S/4 HANA system'
    };

    // Add hints for PurchaseOrderItems fields
    annotate PurchaseOrderItems with {
        PurchaseOrder               @(mcp.hint: 'Purchase order number this item belongs to');
        PurchaseOrderItem           @(mcp.hint: 'Line item number within the purchase order');
        Material                    @(mcp.hint: 'Material/product number');
        Plant                       @(mcp.hint: 'Plant/facility code where goods will be received');
        OrderQuantity               @(mcp.hint: 'Quantity ordered');
        PurchaseOrderQuantityUnit   @(mcp.hint: 'Unit of measure for quantity (e.g., PC, KG)');
        NetPriceAmount              @(mcp.hint: 'Net price per unit in document currency');
        PurchaseOrderItemText       @(mcp.hint: 'Short text description of the item');
    };

    annotate PurchaseOrderNotes with @mcp: {
        name: 'purchase-order-notes',
        description: 'S/4 HANA Purchase Order Header Notes from backend system',
        resource: ['filter', 'select', 'top', 'skip', 'orderby']
    };
    annotate PurchaseOrderNotes with @mcp.wrap: {
        tools: true,
        modes: ['query', 'get', 'create', 'update', 'delete'],
        hint: 'Use this to query, create, update, delete and retrieve purchase order header notes from S/4 HANA system'
    };

    annotate PurchaseOrderItemNotes with @mcp: {
        name: 'purchase-order-item-notes',
        description: 'S/4 HANA Purchase Order Item Notes from backend system',
        resource: ['filter', 'select', 'top', 'skip', 'orderby']
    };
    annotate PurchaseOrderItemNotes with @mcp.wrap: {
        tools: true,
        modes: ['query', 'get', 'create', 'update', 'delete'],
        hint: 'Use this to query, create, update, delete and retrieve purchase order item notes from S/4 HANA system'
    };

    annotate PurchaseOrderScheduleLines with @mcp: {
        name: 'purchase-order-schedule-lines',
        description: 'S/4 HANA Purchase Order Schedule Lines from backend system',
        resource: ['filter', 'select', 'top', 'skip', 'orderby']
    };
    annotate PurchaseOrderScheduleLines with @mcp.wrap: {
        tools: true,
        modes: ['query', 'get', 'create', 'update', 'delete'],
        hint: 'Use this to query, create, update, delete and retrieve purchase order schedule lines from S/4 HANA system'
    };

    annotate PurchaseOrderAccountAssignments with @mcp: {
        name: 'purchase-order-account-assignments',
        description: 'S/4 HANA Purchase Order Account Assignments from backend system',
        resource: ['filter', 'select', 'top', 'skip', 'orderby']
    };
    annotate PurchaseOrderAccountAssignments with @mcp.wrap: {
        tools: true,
        modes: ['query', 'get', 'create', 'update', 'delete'],
        hint: 'Use this to query, create, update, delete and retrieve purchase order account assignments from S/4 HANA system'
    };

    annotate PurchaseOrderPricingElements with @mcp: {
        name: 'purchase-order-pricing-elements',
        description: 'S/4 HANA Purchase Order Pricing Elements from backend system',
        resource: ['filter', 'select', 'top', 'skip', 'orderby']
    };
    annotate PurchaseOrderPricingElements with @mcp.wrap: {
        tools: true,
        modes: ['query', 'get', 'create', 'update', 'delete'],
        hint: 'Use this to query, create, update, delete and retrieve purchase order pricing elements from S/4 HANA system'
    };

    annotate POSubcontractingComponents with @mcp: {
        name: 'po-subcontracting-components',
        description: 'S/4 HANA PO Subcontracting Components from backend system',
        resource: ['filter', 'select', 'top', 'skip', 'orderby']
    };
    annotate POSubcontractingComponents with @mcp.wrap: {
        tools: true,
        modes: ['query', 'get', 'create', 'update', 'delete'],
        hint: 'Use this to query, create, update, delete and retrieve PO subcontracting components from S/4 HANA system'
    };

    // Custom functions/actions
    @mcp: {
        name       : 'search-purchase-orders-by-supplier',
        description: 'Search for purchase orders by supplier number with optional date range',
        tool       : true
    }
    function searchPurchaseOrdersBySupplier(
        supplier: String @mcp.hint: 'Supplier/vendor account number (10 characters)',
        dateFrom: Date @mcp.hint: 'Start date for search range (optional)',
        dateTo: Date @mcp.hint: 'End date for search range (optional)'
    ) returns array of PurchaseOrders;

    @mcp: {
        name       : 'get-purchase-order-total',
        description: 'Calculate total amount for a specific purchase order with all items',
        tool       : true
    }
    function getPurchaseOrderTotal(
        purchaseOrder: String @mcp.hint: 'Purchase order number to calculate total for'
    ) returns {
        PurchaseOrder: String;
        Currency: String;
        TotalAmount: Decimal;
        ItemCount: Integer;
    };

    @mcp: {
        name       : 'get-pending-purchase-orders',
        description: 'Retrieve all purchase orders that are pending approval or have incomplete status',
        tool       : true
    }
    function getPendingPurchaseOrders(
        purchasingOrganization: String @mcp.hint: 'Filter by purchasing organization (optional)',
        limit: Integer @mcp.hint: 'Maximum number of records to return (default 50)'
    ) returns array of PurchaseOrders;

 // MCP Prompts for Purchase Order operations
    annotate SAPBackendService with @mcp.prompts: [
        {
            name: 'analyze-purchase-order',
            title: 'Analyze Purchase Order',
            description: 'Provides a comprehensive analysis of a purchase order including items, pricing, and delivery schedules',
            template: 'Please analyze purchase order {{po-number}} from the S/4 HANA system. Include: 1) Header information (supplier, organization, dates), 2) All line items with materials and quantities, 3) Pricing breakdown, 4) Delivery schedule, and 5) Any notes or special conditions.',
            role: 'user',
            inputs: [{
                key: 'po-number',
                type: 'String'
            }]
        },
        {
            name: 'compare-suppliers',
            title: 'Compare Supplier Performance',
            description: 'Compares purchase orders across different suppliers for analysis',
            template: 'Compare purchase orders from supplier {{supplier-1}} and supplier {{supplier-2}} for the period from {{date-from}} to {{date-to}}. Analyze: 1) Total order volume, 2) Number of purchase orders, 3) Average order value, 4) Common materials purchased, and 5) Provide recommendations.',
            role: 'user',
            inputs: [
                {
                    key: 'supplier-1',
                    type: 'String'
                },
                {
                    key: 'supplier-2',
                    type: 'String'
                },
                {
                    key: 'date-from',
                    type: 'String'
                },
                {
                    key: 'date-to',
                    type: 'String'
                }
            ]
        },
        {
            name: 'purchase-order-summary',
            title: 'Purchase Order Summary Report',
            description: 'Generates a summary report for purchase orders by purchasing group or organization',
            template: 'Generate a summary report for purchase orders in purchasing {{filter-type}} {{filter-value}} for the month of {{month-year}}. Include: 1) Total number of POs, 2) Total value by currency, 3) Top 5 suppliers, 4) Top 5 materials, 5) Average PO value, and 6) Status breakdown (pending, completed, etc.).',
            role: 'user',
            inputs: [
                {
                    key: 'filter-type',
                    type: 'String'
                },
                {
                    key: 'filter-value',
                    type: 'String'
                },
                {
                    key: 'month-year',
                    type: 'String'
                }
            ]
        },
        {
            name: 'pending-approvals-report',
            title: 'Pending Purchase Orders Report',
            description: 'Lists all purchase orders pending approval or completion',
            template: 'Retrieve all purchase orders that are pending approval or incomplete for purchasing organization {{org-code}}. For each PO, show: 1) PO number and date, 2) Supplier name, 3) Total value and currency, 4) Current status, 5) Days pending, and 6) Suggest actions to expedite.',
            role: 'user',
            inputs: [{
                key: 'org-code',
                type: 'String'
            }]
        },
        {
            name: 'material-procurement-analysis',
            title: 'Material Procurement Analysis',
            description: 'Analyzes procurement patterns for a specific material across all purchase orders',
            template: 'Analyze procurement for material {{material-number}} over the last {{time-period}}. Provide: 1) Total quantity ordered, 2) Number of purchase orders, 3) List of suppliers and quantities from each, 4) Price trend analysis, 5) Average lead time, and 6) Recommendations for optimization.',
            role: 'user',
            inputs: [
                {
                    key: 'material-number',
                    type: 'String'
                },
                {
                    key: 'time-period',
                    type: 'String'
                }
            ]
        },
        {
            name: 'create-purchase-order-guide',
            title: 'Guide to Create Purchase Order',
            description: 'Provides step-by-step guidance to create a new purchase order',
            template: 'I need to create a new purchase order for supplier {{supplier-number}} with the following requirements: Material: {{material}}, Quantity: {{quantity}}, Plant: {{plant}}, Delivery Date: {{delivery-date}}. Please guide me through: 1) Required fields and their values, 2) Pricing information needed, 3) Account assignment details, 4) Any special conditions or notes, and 5) The complete JSON structure to create this PO.',
            role: 'user',
            inputs: [
                {
                    key: 'supplier-number',
                    type: 'String'
                },
                {
                    key: 'material',
                    type: 'String'
                },
                {
                    key: 'quantity',
                    type: 'String'
                },
                {
                    key: 'plant',
                    type: 'String'
                },
                {
                    key: 'delivery-date',
                    type: 'String'
                }
            ]
        },
        {
            name: 'price-variance-analysis',
            title: 'Purchase Order Price Variance Analysis',
            description: 'Analyzes price variances across purchase orders for the same materials',
            template: 'Analyze price variances for material {{material}} across all recent purchase orders from the last {{months}} months. Show: 1) All POs with this material, 2) Price per unit from each supplier, 3) Highest and lowest prices, 4) Price trend over time, 5) Identify potential savings opportunities.',
            role: 'user',
            inputs: [
                {
                    key: 'material',
                    type: 'String'
                },
                {
                    key: 'months',
                    type: 'String'
                }
            ]
        }
    ];
}