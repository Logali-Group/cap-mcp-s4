const cds = require('@sap/cds');

module.exports = async function() {
  console.log('[sapbackend-service.js] Service implementation loaded!');

  // Workaround for OData v2 datetime format bug
  // CAP generates: datetime'2025-08-01T00:00:00ZT00:00:00' (INVALID)
  // Should be:     datetime'2025-08-01T00:00:00' (VALID)
  // This hooks into the axios request interceptor
  const purchaseOrderService = await cds.connect.to('API_PURCHASEORDER');

  // Patch the service's HTTP client to fix datetime format
  if (purchaseOrderService && purchaseOrderService.client && purchaseOrderService.client.interceptors) {
    purchaseOrderService.client.interceptors.request.use((config) => {
      if (config.url && config.url.includes('datetime')) {
        // Fix malformed datetime strings: datetime'YYYY-MM-DDTHH:MM:SSZT...' -> datetime'YYYY-MM-DDTHH:MM:SS'
        const originalUrl = config.url;
        config.url = config.url.replace(/datetime'([^']+)ZT[^']+'/g, "datetime'$1'");
        if (originalUrl !== config.url) {
          console.log('[sapbackend] Fixed datetime format in URL');
          console.log('[sapbackend] Before:', originalUrl);
          console.log('[sapbackend] After:', config.url);
        }
      }
      return config;
    }, (error) => {
      return Promise.reject(error);
    });
  }

  console.log('[sapbackend-service.js] Connected to API_PURCHASEORDER with datetime fix');

  // List of all entities to handle
  const entities = [
    'PurchaseOrders',
    'PurchaseOrderItems',
    'PurchaseOrderNotes',
    'PurchaseOrderItemNotes',
    'PurchaseOrderScheduleLines',
    'PurchaseOrderAccountAssignments',
    'PurchaseOrderPricingElements',
    'POSubcontractingComponents'
  ];

  // Generic handler for all CRUD operations - delegate to backend
  entities.forEach(entity => {
    // READ
    this.on('READ', entity, async (req) => {
      console.log(`[sapbackend] READ ${entity}`);
      return await purchaseOrderService.run(req.query);
    });

    // CREATE
    this.on('CREATE', entity, async (req) => {
      console.log(`[sapbackend] CREATE ${entity}`);
      return await purchaseOrderService.run(req.query);
    });

    // UPDATE
    this.on('UPDATE', entity, async (req) => {
      console.log(`[sapbackend] UPDATE ${entity}`);
      return await purchaseOrderService.run(req.query);
    });

    // DELETE
    this.on('DELETE', entity, async (req) => {
      console.log(`[sapbackend] DELETE ${entity}`);
      return await purchaseOrderService.run(req.query);
    });
  });

  // Custom function implementations
  this.on('searchPurchaseOrdersBySupplier', async (req) => {
    const { supplier, dateFrom, dateTo } = req.data;
    const { PurchaseOrders } = purchaseOrderService.entities;

    let query = SELECT.from(PurchaseOrders).where({ Supplier: supplier });

    if (dateFrom) {
      query = query.and({ PurchaseOrderDate: { '>=': dateFrom } });
    }
    if (dateTo) {
      query = query.and({ PurchaseOrderDate: { '<=': dateTo } });
    }

    return await purchaseOrderService.run(query);
  });

  this.on('getPurchaseOrderTotal', async (req) => {
    const { purchaseOrder } = req.data;
    const { PurchaseOrders, PurchaseOrderItems } = purchaseOrderService.entities;

    // Get purchase order header
    const poHeader = await purchaseOrderService.run(
      SELECT.one.from(PurchaseOrders).where({ PurchaseOrder: purchaseOrder })
    );

    if (!poHeader) {
      req.error(404, `Purchase order ${purchaseOrder} not found`);
    }

    // Get all items
    const items = await purchaseOrderService.run(
      SELECT.from(PurchaseOrderItems).where({ PurchaseOrder: purchaseOrder })
    );

    // Calculate total
    const totalAmount = items.reduce((sum, item) => {
      return sum + (item.NetPriceAmount * item.OrderQuantity || 0);
    }, 0);

    return {
      PurchaseOrder: purchaseOrder,
      Currency: poHeader.DocumentCurrency,
      TotalAmount: totalAmount,
      ItemCount: items.length
    };
  });

  this.on('getPendingPurchaseOrders', async (req) => {
    const { purchasingOrganization, limit = 50 } = req.data;
    const { PurchaseOrders } = purchaseOrderService.entities;

    let query = SELECT.from(PurchaseOrders)
      .where({
        or: [
          { ReleaseIsNotCompleted: true },
          { PurchasingCompletenessStatus: true }
        ]
      })
      .limit(limit);

    if (purchasingOrganization) {
      query = query.and({ PurchasingOrganization: purchasingOrganization });
    }

    return await purchaseOrderService.run(query);
  });
};