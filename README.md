# Salesforce Opportunity Product Cascade Automation

## Overview

This project demonstrates a Salesforce automation pattern where backend operational records are automatically generated based on Opportunity products.

When an Opportunity progresses through stages, the system evaluates the products added to the Opportunity and creates corresponding operational records.

For every product associated with an Opportunity:

• One Product Package record is created
• One Treasury Service record is created

This automation ensures that backend treasury operations are provisioned automatically based on the products sold in a deal.

---

## Architecture

Opportunity
↓
Opportunity Products (OpportunityLineItem)
↓
Trigger Framework
↓
Service Layer Logic
↓
Product Package Creation
↓
Treasury Service Creation

---

## What It Does

When an Opportunity reaches a specific stage (for example **Closed Won**):

1. The Opportunity Trigger executes.
2. The trigger calls a Trigger Handler class.
3. The handler invokes a Service Layer.
4. The service queries Opportunity Products.
5. For each product:

   * A Product Package record is created.
   * A Treasury Service record is created.
6. The records are linked back to the Opportunity.

Example:

Opportunity with 1 product
→ 1 Product Package + 1 Treasury Service

Opportunity with 2 products
→ 2 Product Packages + 2 Treasury Services

---

## Key Features

Product-driven automation
Bulk safe Apex trigger framework
SOQL relationship queries
Service layer architecture
Backend operational provisioning

---

## Objects Used

Standard Objects

Opportunity
OpportunityLineItem (Opportunity Products)

Custom Objects

Product_Package__c
Treasury_Service__c

---

## Technology Stack

Apex Trigger Framework
SOQL Queries
Bulk Processing Collections
Custom Objects

---

## Repository Structure

force-app
└── main
    └── default
        ├── classes
        ├── triggers
        ├── objects
        └── permissionsets

---

## Example Workflow

Sales user creates an Opportunity
↓
Products are added to the Opportunity
↓
Opportunity stage updated to Closed Won
↓
Automation triggers backend processing
↓
Product Package records created for each product
↓
Treasury Service records created for each product
↓
Operations teams receive ready-to-process records

---

## Author

Abi
Salesforce Developer

LinkedIn
linkedin.com/in/abilash-s-a48725368
