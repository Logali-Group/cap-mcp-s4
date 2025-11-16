# SAP S/4HANA Purchase Order MCP Server

A Model Context Protocol (MCP) server built with SAP Cloud Application Programming Model (CAP) that exposes SAP S/4HANA Purchase Order APIs for AI agents like Claude Desktop.

## Overview

This project provides an MCP server that connects to SAP S/4HANA backend systems and exposes Purchase Order data and operations through the Model Context Protocol. It enables AI agents to query, create, update, and delete purchase orders directly from conversational interfaces.

## Features

- **Full CRUD Operations**: Query, create, update, and delete purchase orders
- **Multiple Entities**: Access to purchase orders, items, notes, schedule lines, account assignments, pricing elements, and subcontracting components
- **Custom Functions**: Pre-built functions for common operations like searching by supplier, calculating totals, and finding pending orders
- **MCP Prompts**: Ready-to-use prompt templates for complex purchase order analysis
- **OData v2 Support**: Compatible with SAP S/4HANA OData v2 APIs with automatic datetime format fixing
- **Cloud Foundry Ready**: Deployable to SAP BTP Cloud Foundry environment

## Architecture

```
┌─────────────────┐
│  Claude Desktop │
│   (AI Agent)    │
└────────┬────────┘
         │ MCP Protocol
         │
┌────────▼────────┐
│   CAP MCP       │
│    Server       │
└────────┬────────┘
         │ OData v2
         │
┌────────▼────────┐
│  SAP S/4HANA    │
│   Backend       │
└─────────────────┘
```

## Prerequisites

- Node.js 18+ and npm
- SAP Cloud Application Programming Model CLI (`@sap/cds-dk`)
- MTA Build Tool (`mbt`)
- Cloud Foundry CLI (`cf`)
- Access to SAP S/4HANA system with Purchase Order API
- Claude Desktop (for testing with AI agents)

## Installation

1. Clone the repository:
```bash
git clone https://github.com/Logali-Group/cap-mcp-s4.git
cd cap-mcp-s4
```

2. Install dependencies:
```bash
npm install
```

3. Configure your SAP S/4HANA destination in `package.json`:
```json
{
  "cds": {
    "requires": {
      "API_PURCHASEORDER": {
        "kind": "odata-v2",
        "model": "srv/external/API_PURCHASEORDER",
        "[development]": {
          "credentials": {
            "destination": "YOUR_DESTINATION_NAME",
            "path": "/sap/opu/odata/sap/API_PURCHASEORDER_PROCESS_SRV"
          }
        }
      }
    }
  }
}
```

## Local Development

1. Start the CAP server locally:
```bash
npm start
```

2. Test the MCP server with the MCP Inspector:
```bash
npm run inspect
```

3. For development with auto-reload:
```bash
npm run watch
```

## Deployment to Cloud Foundry

1. Build the MTA archive:
```bash
mbt build -t ./mta_archives
```

2. Deploy to Cloud Foundry:
```bash
cf deploy ./mta_archives/mcp_cap2_1.0.0.mtar
```

3. Check deployment logs:
```bash
cf logs mcp_cap-srv --recent
```

## Claude Desktop Integration

1. Install Claude Desktop from [claude.ai](https://claude.ai/download)

2. Configure the MCP server in Claude Desktop settings:
```json
{
  "mcpServers": {
    "s4-purchase-orders": {
      "url": "https://your-app.cfapps.region.hana.ondemand.com/mcp"
    }
  }
}
```

3. Restart Claude Desktop to connect to the MCP server

## Available Entities

- **PurchaseOrders**: Main purchase order header data
- **PurchaseOrderItems**: Line items within purchase orders
- **PurchaseOrderNotes**: Header-level notes
- **PurchaseOrderItemNotes**: Item-level notes
- **PurchaseOrderScheduleLines**: Delivery schedules
- **PurchaseOrderAccountAssignments**: Cost accounting assignments
- **PurchaseOrderPricingElements**: Pricing conditions
- **POSubcontractingComponents**: Subcontracting component data

## Custom Functions

### searchPurchaseOrdersBySupplier
Search for purchase orders by supplier with optional date range filtering.

```javascript
// Example usage
searchPurchaseOrdersBySupplier({
  supplier: "0000100000",
  dateFrom: "2024-01-01",
  dateTo: "2024-12-31"
})
```

### getPurchaseOrderTotal
Calculate the total amount for a specific purchase order including all items.

```javascript
// Example usage
getPurchaseOrderTotal({
  purchaseOrder: "4500000132"
})
```

### getPendingPurchaseOrders
Retrieve purchase orders pending approval or with incomplete status.

```javascript
// Example usage
getPendingPurchaseOrders({
  purchasingOrganization: "1000",
  limit: 50
})
```

## MCP Prompt Templates

The server includes pre-built prompt templates for:
- Analyzing purchase orders with full details
- Comparing supplier performance
- Generating summary reports
- Finding pending approvals
- Material procurement analysis
- Price variance analysis
- Creating new purchase orders

## Technical Implementation

### OData v2 Datetime Fix

The server includes a workaround for OData v2 datetime format issues when converting from OData v4. An axios interceptor automatically fixes malformed datetime strings:

```javascript
// Fixes: datetime'2025-08-01T00:00:00ZT00:00:00' (invalid)
// To:    datetime'2025-08-01T00:00:00' (valid)
```

### Authentication

The project supports multiple authentication modes:
- **Development**: Mocked authentication
- **Production**: XSUAA-based authentication with JWT tokens

## Project Structure

```
.
├── app/                    # UI applications (optional)
├── db/                     # Database models (optional)
├── srv/
│   ├── sapbackend.cds     # Service definitions and MCP annotations
│   ├── sapbackend.js      # Service implementation
│   └── external/          # External service definitions
├── mta.yaml               # Multi-Target Application descriptor
├── package.json           # Project configuration
└── xs-security.json       # XSUAA security configuration
```

## Configuration

### MCP Server Settings (package.json)

```json
{
  "cds": {
    "mcp": {
      "name": "s4-purchase-order-mcp",
      "version": "1.0.0",
      "auth": "none",
      "instruction": "Use this MCP server to query and retrieve purchase orders from SAP S/4 HANA backend system.",
      "wrap_entities_to_actions": true,
      "wrap_entity_modes": ["query", "get", "create", "update", "delete"]
    }
  }
}
```

## Troubleshooting

### 401 Unauthorized Errors
- Check your destination configuration
- Verify authentication credentials
- Ensure XSUAA service is properly bound

### Datetime Format Errors
- The server automatically fixes OData v2 datetime issues
- Check logs for `[sapbackend] Fixed datetime format in URL`

### MCP Connection Issues
- Restart Claude Desktop to reload configuration
- Verify the MCP server URL is accessible
- Check Cloud Foundry application logs

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This project is licensed under the UNLICENSED license - see the project metadata for details.

## Resources

- [SAP Cloud Application Programming Model](https://cap.cloud.sap/docs/)
- [Model Context Protocol](https://modelcontextprotocol.io/)
- [CAP MCP Plugin](https://www.npmjs.com/package/@gavdi/cap-mcp)
- [SAP API Business Hub](https://api.sap.com/)
- [Claude Desktop](https://claude.ai/download)

## Support

For issues and questions:
- Open an issue in this repository
- Visit [Logali Group](https://logaligroup.com)
