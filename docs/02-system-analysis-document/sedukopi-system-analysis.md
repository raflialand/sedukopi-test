# System Analysis Document — Sedukopi Sales

> **Version:** 2.0  
> **Author:** docs-agent  
> **Date:** 2026-08-01  
> **Scope:** End-to-end system analysis of the Sedukopi coffee shop chain operational platform

---

## Table of Contents

1. [Introduction / System Overview](#1-introduction--system-overview)
2. [Business Process Description](#2-business-process-description)
3. [Architecture Overview](#3-architecture-overview)
4. [C4 Context Diagram](#4-c4-context-diagram)
5. [C4 Container Diagram](#5-c4-container-diagram)
6. [C4 Component Diagram — Order Service](#6-c4-component-diagram--order-service)
7. [Flowchart Diagram — Order Fulfillment Process](#7-flowchart-diagram--order-fulfillment-process)
8. [Sequence Diagram — End-to-End Order Processing](#8-sequence-diagram--end-to-end-order-processing)
9. [Entity Relationship Diagram (ERD)](#9-entity-relationship-diagram-erd)
10. [Data Model & Relationships](#10-data-model--relationships)
11. [Key Observations & Recommendations](#11-key-observations--recommendations)

---

## 1. Introduction / System Overview

Sedukopi is a coffee shop chain operating 20 outlets across 8 major Indonesian cities: Jakarta Pusat, Jakarta Selatan, Bandung, Surabaya, Yogyakarta, Medan, Makassar, and Depok. The chain serves a menu of 80 items spanning Coffee, Non-Coffee, Makanan (Food), and Snack categories.

The **Sedukopi Sales System** is the technology platform that manages end-to-end operations including:

- **Order Management** — Processing dine-in, takeaway, and delivery orders across all outlets
- **Payment Processing** — Accepting digital payments (QRIS, GoPay, OVO, Kartu Debit) and cash
- **Menu Management** — Maintaining product catalog with availability, pricing, and nutritional data
- **Staff Management** — Managing 120 staff across roles (Barista, Kasir, Supervisor, Manager)
- **Outlet Operations** — Tracking outlet status, capacity, and assignment
- **Customer & Membership Management** — Maintaining a customer registry (1,800 members), tiered loyalty program (Regular / Silver / Gold / Platinum), and order-to-customer linkage
- **Reporting & Analytics** — Providing business insights on sales, revenue, operations, and customer behavior

### Scale & Key Metrics

| Metric | Value |
|---|---|
| Active Outlets | 18 (of 20 total) |
| Staff (Active) | 100 (of 120 total) |
| Menu Items (Available) | 70 (of 80 total) |
| Total Orders | 5,000 |
| Total Line Items | 8,123 |
| Date Range | 2022-01-01 to 2025-03-31 |
| Total Revenue | 392,905,000 IDR |
| Average Order Value | ~78,581 IDR |
| Digital Payment Share | 84.1% |
| Registered Customers | 1,800 (1,528 active) |
| Orders Linked to a Customer | 3,301 (66.0% of orders) |
| Repeat Purchase Rate (linked customers) | 41.8% |
| Avg Orders per Linked Customer | ~2.44 |

---

## 2. Business Process Description

### 2.1 Core Business Processes

#### Order-to-Fulfillment Lifecycle

The primary business process is the **Order Fulfillment Lifecycle**, which varies slightly depending on order type:

1. **Order Placement** — Customer arrives (dine-in/takeaway) or orders via delivery partner, staff selects items via POS
2. **Customer Association** — Where the customer is a registered member, the POS links the order to a customer profile (orders may also be processed anonymously)
3. **Payment** — Customer pays via digital payment or cash; order is confirmed
4. **Order Preparation** — Barista/Kitchen staff prepares items based on order details (including modifiers like temperature, sweetness, ice level)
5. **Fulfillment** — Order is served (dine-in), packaged (takeaway), or handed to delivery partner (delivery)
6. **Completion** — Order is marked complete; transaction record is finalized

#### Customer Lifecycle & Membership

With the addition of the customer dimension, a membership lifecycle is now supported:

1. **Registration** — Customer enrolls with name, contact details (phone/email), and city; profile is stored in the customer registry
2. **Tier Assignment** — Each customer is assigned a membership tier (Regular → Silver → Gold → Platinum)
3. **Order Linking** — Customer profile is associated with orders placed at POS (e.g., by phone number or membership card)
4. **Repeat Purchases** — Registered customers accumulate orders; 41.8% of linked customers are repeat purchasers
5. **Account Maintenance** — Profiles may be set `inactive` (e.g., dormant accounts) while remaining in the registry

#### Staff Management

- **Four-tier hierarchy**: Manager → Supervisor → Kasir/Cashier → Barista
- **Staff-to-outlet assignment**: Each staff member is assigned to one outlet
- **Staff lifecycle**: Hired → Active → Resigned/Terminated

#### Menu Management

- Items categorized into Coffee (30), Non-Coffee (20), Makanan (20), Snack (10)
- Items can be toggled available/unavailable without deletion
- Pricing uses snapshot values stored in order_details at order time

### 2.2 Actor Identification

| Actor | Description |
|---|---|
| **Customer** | End consumer placing orders at Sedukopi outlets; may be a registered member with a loyalty tier |
| **Cashier/Barista** | Staff operating the POS system and processing orders |
| **Supervisor/Manager** | Staff overseeing operations and accessing reports |
| **Payment Providers** | External services: QRIS, GoPay, OVO, Kartu Debit |
| **Delivery Partners** | Third-party delivery services for delivery orders |
| **Kitchen Staff** | Staff preparing food and beverage items |
| **System Admin** | Technical administrator managing the system |

---

## 3. Architecture Overview

The Sedukopi Sales System follows a **microservices-oriented architecture** within a domain-driven design approach. The system is decomposed into autonomous services aligned with business capabilities:

| Service | Responsibility |
|---|---|
| **Order Service** | Order creation, lifecycle management, order orchestration |
| **Payment Service** | Payment processing, transaction recording, refund handling |
| **Menu Service** | Menu catalog, item availability, pricing, nutritional data |
| **Staff Service** | Staff records, role management, outlet assignments |
| **Outlet Service** | Outlet registry, status tracking, capacity management |
| **Customer Service** | Customer registry, membership tiers, order-to-customer linkage (CRM) |
| **Reporting/Analytics Service** | Business intelligence, revenue aggregation, trend analysis |
| **POS (Point of Sale)** | Frontend interface for staff to process customer orders |

### Architectural Principles

1. **Separation of Concerns** — Each service owns a distinct business domain
2. **Single Source of Truth** — Data is owned by the authoritative service
3. **API-First** — Services communicate via well-defined APIs
4. **Observability** — Reporting service aggregates across all domains

---

## 4. C4 Context Diagram

The System Context diagram (Level 1 of C4) shows the Sedukopi Sales System as a black box and its interactions with external actors.

```mermaid
C4Context
    title System Context Diagram — Sedukopi Sales Platform

    Person(customer, "Customer", "End consumer ordering coffee & food, registered member")
    Person(staff, "Cashier/Barista", "Staff operating the POS system")
    Person(manager, "Manager/Supervisor", "Outlet management & reporting")
    Person(admin, "System Admin", "Technical system administrator")

    System_Boundary(sedukopi, "Sedukopi Sales System") {
        System(pos, "POS Terminal", "Point-of-sale interface for order processing")
        System(backend, "Sales Platform", "Core order management, payment, and operations")
    }

    System_Ext(paymentProviders, "Payment Providers", "QRIS, GoPay, OVO, Kartu Debit, Tunai")
    System_Ext(deliveryPartners, "Delivery Partners", "Third-party delivery services")
    System_Ext(bankSystem, "Banking System", "Settlement & reconciliation")

    Rel(customer, pos, "Places order, makes payment")
    Rel(customer, backend, "Registers profile, manages membership tier")
    Rel(staff, pos, "Operates POS, processes orders")
    Rel(manager, backend, "Views reports & analytics")
    Rel(admin, backend, "Manages system configuration")
    Rel(pos, backend, "Sends orders, retrieves menu/pricing")
    Rel(backend, paymentProviders, "Processes digital payments")
    Rel(backend, deliveryPartners, "Sends delivery orders")
    Rel(backend, bankSystem, "Settlement & reconciliation")
    Rel(deliveryPartners, customer, "Delivers orders")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

---

## 5. C4 Container Diagram

The Container diagram (Level 2 of C4) decomposes the Sedukopi Sales System into high-level technical containers.

```mermaid
C4Container
    title Container Diagram — Sedukopi Sales System

    Person(customer, "Customer", "End consumer, registered member")
    Person(staff, "Cashier/Barista", "Staff operator")

    System_Boundary(sedukopi, "Sedukopi Sales System") {
        Container(pos_web, "Web/Mobile POS", "React / React Native", "Frontend interface for order processing, menu browsing, payment, and customer lookup")
        Container(api_gw, "API Gateway", "NGINX / Kong", "Central entry point for all client requests, authentication, routing")

        Container(order_svc, "Order Service", "Node.js / Go", "Order lifecycle: creation, status tracking, orchestration")
        Container(payment_svc, "Payment Service", "Node.js / Go", "Payment processing, transaction logging, refunds")
        Container(menu_svc, "Menu Service", "Node.js / Go", "Menu catalog, item availability, pricing, nutritional info")
        Container(staff_svc, "Staff Service", "Node.js / Go", "Staff records, roles, outlet assignments, authentication")
        Container(outlet_svc, "Outlet Service", "Node.js / Go", "Outlet registry, status, capacity, city/province mapping")
        Container(customer_svc, "Customer Service", "Node.js / Go", "Customer registry, membership tiers, order-to-customer linkage (CRM)")
        Container(reporting_svc, "Reporting Service", "Python / Node.js", "Business analytics, revenue reports, sales trends")

        ContainerDb(order_db, "Order Database", "PostgreSQL", "Stores orders, order_details & orders_customer_link tables")
        ContainerDb(menu_db, "Menu Database", "PostgreSQL", "Stores menu_items table")
        ContainerDb(staff_db, "Staff Database", "PostgreSQL", "Stores staff table")
        ContainerDb(outlet_db, "Outlet Database", "PostgreSQL", "Stores outlets table")
        ContainerDb(customer_db, "Customer Database", "PostgreSQL", "Stores customers table")
        ContainerDb(reporting_db, "Reporting Database", "PostgreSQL / ClickHouse", "Aggregated data for analytics")
    }

    System_Ext(paymentProviders, "Payment Providers", "QRIS, GoPay, OVO, Kartu Debit")
    System_Ext(deliveryPartners, "Delivery Partners", "Third-party delivery")

    Rel(customer, pos_web, "Interacts with, registers profile")
    Rel(staff, pos_web, "Operates POS")
    Rel(pos_web, api_gw, "API calls", "HTTPS/REST")
    Rel(api_gw, order_svc, "Routes order requests")
    Rel(api_gw, payment_svc, "Routes payment requests")
    Rel(api_gw, menu_svc, "Routes menu requests")
    Rel(api_gw, staff_svc, "Routes staff requests")
    Rel(api_gw, outlet_svc, "Routes outlet requests")
    Rel(api_gw, customer_svc, "Routes customer/membership requests")
    Rel(api_gw, reporting_svc, "Routes analytics requests")

    Rel(order_svc, order_db, "Read/Write")
    Rel(menu_svc, menu_db, "Read/Write")
    Rel(staff_svc, staff_db, "Read/Write")
    Rel(outlet_svc, outlet_db, "Read/Write")
    Rel(customer_svc, customer_db, "Read/Write")
    Rel(reporting_svc, reporting_db, "Read/Write")

    Rel(order_svc, payment_svc, "Initiates payment")
    Rel(order_svc, menu_svc, "Validates items/pricing")
    Rel(order_svc, outlet_svc, "Validates outlet")
    Rel(order_svc, customer_svc, "Validates & links customer")
    Rel(payment_svc, paymentProviders, "Processes transactions")
    Rel(order_svc, deliveryPartners, "Dispatches delivery orders")
    Rel(reporting_svc, order_db, "Reads order data")
    Rel(reporting_svc, menu_db, "Reads menu data")
    Rel(reporting_svc, outlet_db, "Reads outlet data")
    Rel(reporting_svc, staff_db, "Reads staff data")
    Rel(reporting_svc, customer_db, "Reads customer data")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

---

## 6. C4 Component Diagram — Order Service

The Component diagram (Level 3 of C4) breaks down the **Order Service** container into its internal components, showing the structural building blocks and their interactions.

```mermaid
C4Component
    title Component Diagram — Order Service

    Container_Boundary(order_svc, "Order Service") {
        Component(order_api, "Order API", "REST Endpoint", "Handles incoming order CRUD requests")
        Component(order_orch, "Order Orchestrator", "Service Logic", "Coordinates order lifecycle: create → validate → link customer → pay → prepare → fulfill")
        Component(order_validator, "Order Validator", "Validation Engine", "Validates items, pricing, outlet, staff references")
        Component(payment_client, "Payment Client", "HTTP Client", "Communicates with Payment Service for transaction processing")
        Component(menu_client, "Menu Client", "HTTP Client", "Fetches menu item details and pricing from Menu Service")
        Component(outlet_client, "Outlet Client", "HTTP Client", "Validates outlet status from Outlet Service")
        Component(customer_client, "Customer Client", "HTTP Client", "Resolves and validates customer profiles, records order-to-customer linkage")
        Component(delivery_client, "Delivery Dispatcher", "HTTP Client", "Dispatches delivery orders to external delivery partners")
        Component(order_repo, "Order Repository", "Data Access", "Persistence layer for orders, order_details, and orders_customer_link")
        Component(event_pub, "Event Publisher", "Message Queue", "Publishes order events (order.created, order.paid, order.fulfilled)")
    }

    ContainerDb(order_db, "Order Database", "PostgreSQL")

    Rel(order_api, order_orch, "Delegates to")
    Rel(order_orch, order_validator, "Uses")
    Rel(order_orch, payment_client, "Initiates payment")
    Rel(order_orch, menu_client, "Validates items")
    Rel(order_orch, outlet_client, "Validates outlet")
    Rel(order_orch, customer_client, "Validates & links customer")
    Rel(order_orch, delivery_client, "Dispatches delivery")
    Rel(order_orch, order_repo, "Persists order data")
    Rel(order_orch, event_pub, "Publishes events")
    Rel(order_repo, order_db, "Read/Write")

    Rel(payment_client, payment_svc, "HTTP", "Payment Service")
    Rel(menu_client, menu_svc, "HTTP", "Menu Service")
    Rel(outlet_client, outlet_svc, "HTTP", "Outlet Service")
    Rel(customer_client, customer_svc, "HTTP", "Customer Service")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

---

## 7. Flowchart Diagram — Order Fulfillment Process

This flowchart illustrates the complete order fulfillment process from customer arrival through to order completion, covering all three order types.

```mermaid
flowchart TD
    Start([Order Initiated]) --> OrderType{Order Type?}

    OrderType -->|Dine-In| DineInSeat[Customer Seated]
    OrderType -->|Takeaway| TakeawayQueue[Customer at Counter]
    OrderType -->|Delivery| DeliveryOrder[Delivery Order Received]

    DineInSeat --> StaffGreets[Staff Greets Customer]
    TakeawayQueue --> StaffGreets
    DeliveryOrder --> StaffGreets

    StaffGreets --> TakeOrder[Take Order via POS]
    TakeOrder --> SelectItems[Select Menu Items]
    SelectItems --> ApplyModifiers[Apply Modifiers<br>panas/dingin/less ice/<br>tanpa gula/extra shot]
    ApplyModifiers --> CalculateTotal[Calculate Total<br>quantity × unit_price]

    CalculateTotal --> CustomerIdentified{Customer Identified?}

    CustomerIdentified -->|Yes| LinkCustomer[Link Customer Profile]
    CustomerIdentified -->|No| PaymentStep[Process Payment]
    LinkCustomer --> PaymentStep

    PaymentStep --> PaymentMethod{Payment Method?}

    PaymentMethod -->|QRIS| QRISProcess[Scan QR / Customer Pays via QRIS]
    PaymentMethod -->|GoPay| GoPayProcess[Customer Pays via GoPay]
    PaymentMethod -->|OVO| OVOProcess[Customer Pays via OVO]
    PaymentMethod -->|Kartu Debit| DebitProcess[Process Card Payment]
    PaymentMethod -->|Tunai| CashProcess[Receive Cash, Give Change]

    QRISProcess --> PaymentConfirmed[Payment Confirmed]
    GoPayProcess --> PaymentConfirmed
    OVOProcess --> PaymentConfirmed
    DebitProcess --> PaymentConfirmed
    CashProcess --> PaymentConfirmed

    PaymentConfirmed --> SendToKitchen[Send Order to Kitchen/Barista]

    SendToKitchen --> PrepareItems[Prepare Items]

    PrepareItems --> CheckModifiers{Has Modifiers?}
    CheckModifiers -->|Yes| ApplyCustomizations[Apply Customizations<br>Temperature / Ice / Sweetness]
    CheckModifiers -->|No| StandardPrep[Standard Preparation]

    ApplyCustomizations --> CompletePrep
    StandardPrep --> CompletePrep[Preparation Complete]

    CompletePrep --> FulfillmentType{Order Type}

    FulfillmentType -->|Dine-In| ServeCustomer[Serve to Customer Table]
    FulfillmentType -->|Takeaway| PackageOrder[Package Order for Takeaway]
    FulfillmentType -->|Delivery| HandoverToPartner[Handover to Delivery Partner]

    ServeCustomer --> OrderComplete([Order Complete])
    PackageOrder --> CustomerPickup[Customer Picks Up] --> OrderComplete
    HandoverToPartner --> DeliveryInTransit[In Transit to Customer]
    DeliveryInTransit --> Delivered[Delivered to Customer] --> OrderComplete

    OrderComplete --> GenerateReceipt[Generate Receipt]
    GenerateReceipt --> End([End])
```

---

## 8. Sequence Diagram — End-to-End Order Processing

This sequence diagram shows the time-ordered interactions between all actors and system components during a typical dine-in order processing flow.

```mermaid
sequenceDiagram
    participant Customer as Customer
    participant Staff as Cashier/Barista
    participant POS as POS Terminal
    participant API as API Gateway
    participant OrderSvc as Order Service
    participant MenuSvc as Menu Service
    participant PaymentSvc as Payment Service
    participant OutletSvc as Outlet Service
    participant CustomerSvc as Customer Service
    participant DB as Order Database
    participant Kitchen as Kitchen/Barista

    Customer->>Staff: Arrives & places order
    Staff->>POS: Selects menu items & modifiers
    POS->>API: POST /orders (items, modifiers, outlet, customer_id?)
    API->>OrderSvc: Route order request
    OrderSvc->>MenuSvc: GET /menu/validate (item_ids)
    MenuSvc-->>OrderSvc: Return item details & pricing
    OrderSvc->>OutletSvc: GET /outlets/{id}/status
    OutletSvc-->>OrderSvc: Return outlet status (active)

    alt Customer identified
        OrderSvc->>CustomerSvc: GET /customers/{id} (validate & resolve tier)
        CustomerSvc-->>OrderSvc: Return customer profile & tier
    end

    OrderSvc->>OrderSvc: Calculate totals & validate
    OrderSvc-->>API: Return order summary with total
    API-->>POS: Display order total
    POS-->>Staff: Show total to customer
    Staff->>Customer: Request payment

    Customer->>Staff: Provides payment (e.g., QRIS)
    Staff->>POS: Submit payment
    POS->>API: POST /orders/{id}/pay
    API->>OrderSvc: Route payment request
    OrderSvc->>PaymentSvc: POST /payments (amount, method)
    PaymentSvc-->>OrderSvc: Payment confirmed
    OrderSvc->>DB: INSERT order record (status=paid)

    alt Customer linked
        OrderSvc->>DB: INSERT orders_customer_link record
    end

    OrderSvc-->>API: Return order confirmation
    API-->>POS: Display order confirmation
    POS-->>Staff: Order confirmed

    OrderSvc->>OrderSvc: Create order_details records
    OrderSvc->>DB: INSERT order_details records
    OrderSvc->>Kitchen: Send order to kitchen display
    Note over OrderSvc,Kitchen: Includes modifiers (panas, kurang gula, etc.)

    Kitchen->>Kitchen: Prepare items with customizations
    Kitchen-->>OrderSvc: Mark items as ready

    alt Dine-in
        Kitchen->>Staff: Ready for serving
        Staff->>Customer: Serve items to table
    else Takeaway
        Kitchen->>Staff: Packaged for takeaway
        Staff->>Customer: Hand over packaged order
    else Delivery
        Kitchen->>Staff: Packaged for delivery
        Staff->>Delivery Partner: Hand over to driver
        Delivery Partner->>Customer: Deliver order
    end

    Staff->>POS: Mark order as fulfilled
    POS->>API: PUT /orders/{id}/fulfill
    API->>OrderSvc: Update order status
    OrderSvc->>DB: UPDATE order status=fulfilled
    OrderSvc-->>API: Return success
    API-->>POS: Order completed
```

---

## 9. Entity Relationship Diagram (ERD)

The ERD below shows all seven entities with their columns, primary keys, foreign keys, relationships, cardinality, and data types.

```mermaid
erDiagram
    outlets ||--o{ staff : employs
    outlets ||--o{ orders : processes
    staff ||--o{ orders : handles
    orders ||--o{ order_details : contains
    menu_items ||--o{ order_details : includes
    customers ||--o{ orders_customer_link : owns
    orders ||--o| orders_customer_link : linked_by

    outlets {
        string outlet_id PK "OUT001-OUT020"
        string name "Outlet name/location"
        string city "City of operation"
        string province "Province"
        string address "Full street address"
        string manager_name "Manager (textual)"
        date opening_date "YYYY-MM-DD"
        string status "active | temporarily_closed"
        int seating_capacity "40-70 seats"
    }

    staff {
        string staff_id PK "STF001-STF120"
        string name "Full name"
        string role "Barista | Kasir | Supervisor | Manager"
        string outlet_id FK "References outlets.outlet_id"
        date hire_date "Employment start"
        int monthly_salary "IDR 2,801,000-7,953,000"
        string status "active | resigned | terminated"
    }

    menu_items {
        string item_id PK "ITEM001-ITEM080"
        string name "Display name"
        string category "Coffee | Non-Coffee | Makanan | Snack"
        int price "Selling price IDR 18,000-73,000"
        int cost_price "Cost price IDR 5,000-22,000"
        boolean is_available "true | false"
        int calories "kcal per serving"
    }

    orders {
        string order_id PK "ORD00001-ORD09999"
        string outlet_id FK "References outlets.outlet_id"
        date order_date "YYYY-MM-DD"
        time order_time "HH:mm:ss"
        int total_amount "Total in IDR"
        string payment_method "QRIS | GoPay | OVO | Tunai | Kartu Debit"
        string order_type "dine_in | takeaway | delivery"
        string staff_id FK "References staff.staff_id"
    }

    order_details {
        string detail_id PK "DTL00001-DTL09999"
        string order_id FK "References orders.order_id"
        string item_id FK "References menu_items.item_id"
        int quantity "1-3 units"
        int unit_price "Price snapshot in IDR"
        int subtotal "quantity x unit_price"
        string notes "Modifiers (optional)"
    }

    customers {
        string customer_id PK "CUS00001-CUS01800"
        string name "Full name"
        string phone "Contact (optional)"
        string email "Contact (optional)"
        string city "City of residence"
        string province "Province"
        string member_tier "Regular | Silver | Gold | Platinum"
        date registration_date "YYYY-MM-DD"
        string status "active | inactive"
    }

    orders_customer_link {
        string order_id PK, FK "References orders.order_id"
        string customer_id FK "References customers.customer_id"
    }
```

---

## 10. Data Model & Relationships

### 10.1 Entity Definitions

#### `outlets` — Branch/Outlet Registry

20 outlets across 8 cities. The `outlet_id` is a formatted string (`OUTNNN`). Manager names are stored as text rather than through a foreign key to the staff table.

| Column | Type | Constraints | Description |
|---|---|---|---|
| outlet_id | VARCHAR(6) | PK | Unique outlet identifier |
| name | VARCHAR(100) | NOT NULL | Outlet branded name |
| city | VARCHAR(50) | NOT NULL | Operating city |
| province | VARCHAR(50) | NOT NULL | Province |
| address | TEXT | NOT NULL | Full address |
| manager_name | VARCHAR(100) | NOT NULL | Current manager (textual) |
| opening_date | DATE | NOT NULL | Operations start date |
| status | VARCHAR(20) | NOT NULL | active / temporarily_closed |
| seating_capacity | INT | NOT NULL | 40–70 |

#### `staff` — Employee Records

120 staff members across roles. Each staff member belongs to exactly one outlet via the `outlet_id` foreign key.

| Column | Type | Constraints | Description |
|---|---|---|---|
| staff_id | VARCHAR(6) | PK | Unique staff identifier |
| name | VARCHAR(100) | NOT NULL | Full name |
| role | VARCHAR(20) | NOT NULL | Barista / Kasir / Supervisor / Manager |
| outlet_id | VARCHAR(6) | FK → outlets.outlet_id | Assigned outlet |
| hire_date | DATE | NOT NULL | Employment start date |
| monthly_salary | INT | NOT NULL | Salary in IDR |
| status | VARCHAR(20) | NOT NULL | active / resigned / terminated |

#### `menu_items` — Product Catalog

80 items across 4 categories. The `is_available` flag allows items to be removed from sale without deleting them from the catalog.

| Column | Type | Constraints | Description |
|---|---|---|---|
| item_id | VARCHAR(7) | PK | Unique item identifier |
| name | VARCHAR(100) | NOT NULL | Display name |
| category | VARCHAR(20) | NOT NULL | Coffee / Non-Coffee / Makanan / Snack |
| price | INT | NOT NULL | Selling price in IDR |
| cost_price | INT | NOT NULL | Cost price in IDR |
| is_available | BOOLEAN | NOT NULL | Available for sale |
| calories | INT | NOT NULL | Calories per serving |

#### `orders` — Sales Transactions

5,000 orders with a 3.25-year range. Links to `outlets`, `staff`, and (optionally) `customers` via the link table. The `total_amount` should equal the sum of linked `order_details.subtotal` values.

| Column | Type | Constraints | Description |
|---|---|---|---|
| order_id | VARCHAR(8) | PK | Unique order identifier |
| outlet_id | VARCHAR(6) | FK → outlets.outlet_id | Outlet where processed |
| order_date | DATE | NOT NULL | Calendar date |
| order_time | TIME | NOT NULL | Time of day |
| total_amount | INT | NOT NULL | Total transaction value in IDR |
| payment_method | VARCHAR(15) | NOT NULL | QRIS / GoPay / OVO / Tunai / Kartu Debit |
| order_type | VARCHAR(10) | NOT NULL | dine_in / takeaway / delivery |
| staff_id | VARCHAR(6) | FK → staff.staff_id | Processing staff |

#### `order_details` — Order Line Items

8,123 line items. Every order has at least one detail. Captures a snapshot of `unit_price` at order time rather than referencing the live menu price.

| Column | Type | Constraints | Description |
|---|---|---|---|
| detail_id | VARCHAR(8) | PK | Unique detail identifier |
| order_id | VARCHAR(8) | FK → orders.order_id | Parent order |
| item_id | VARCHAR(7) | FK → menu_items.item_id | Purchased item |
| quantity | INT | NOT NULL (1-3) | Units ordered |
| unit_price | INT | NOT NULL | Snapshot price in IDR |
| subtotal | INT | NOT NULL | quantity × unit_price |
| notes | VARCHAR(255) | NULLABLE | Customization modifiers |

#### `customers` — Customer & Membership Registry

1,800 registered customers across the 8 operating cities. Membership is tiered (Regular / Silver / Gold / Platinum). Contact data is partially populated — phone missing on 380 records (21.1%) and email missing on 725 records (40.3%). `registration_date` ranges from 2019-01-01 to 2025-12-21, spanning a broader window than the order data.

| Column | Type | Constraints | Description |
|---|---|---|---|
| customer_id | VARCHAR(8) | PK | Unique customer identifier |
| name | VARCHAR(100) | NOT NULL | Full name |
| phone | VARCHAR(20) | NULLABLE | Contact phone |
| email | VARCHAR(100) | NULLABLE | Contact email |
| city | VARCHAR(50) | NOT NULL | Customer city |
| province | VARCHAR(50) | NOT NULL | Customer province |
| member_tier | VARCHAR(15) | NOT NULL | Regular / Silver / Gold / Platinum |
| registration_date | DATE | NOT NULL | Enrollment date |
| status | VARCHAR(10) | NOT NULL | active / inactive |

**Member tier distribution** (1,800 total):

| Tier | Count | Share |
|---|---|---|
| Regular | 878 | 48.8% |
| Silver | 462 | 25.7% |
| Gold | 279 | 15.5% |
| Platinum | 181 | 10.1% |

**Customer status**: 1,528 active (84.9%), 272 inactive (15.1%).

**City distribution** (matches the outlet cities): Jakarta Selatan (504), Jakarta Pusat (396), Bandung (306), Surabaya (306), Yogyakarta (108), Medan (90), Makassar (54), Depok (36).

#### `orders_customer_link` — Order-to-Customer Link Table

3,301 rows linking orders to customers. This is a **pure join table** with exactly two columns — it carries no extra attributes. Each `order_id` appears **at most once** (no order is linked to more than one customer), while a single `customer_id` may appear many times. Effectively, this implements a **customers 1:N orders** relationship.

| Column | Type | Constraints | Description |
|---|---|---|---|
| order_id | VARCHAR(8) | PK, FK → orders.order_id | Linked order (unique per row) |
| customer_id | VARCHAR(8) | FK → customers.customer_id | Linked customer |

**Linkage coverage**:

| Metric | Value |
|---|---|
| Orders linked to a customer | 3,301 of 5,000 (66.0%) |
| Orders without a customer link | 1,699 (34.0%) |
| Distinct customers referenced | 1,355 (of 1,800 registered) |
| Customers with no linked order | 445 |
| Orders per linked customer — min / max / avg | 1 / 194 / ~2.44 |
| Repeat purchasers (customers with >1 order) | 566 (41.8% of linked customers) |
| Revenue from linked orders | 259,654,000 IDR (66.1% of total) |

### 10.2 Relationship Summary

| Parent | Child | FK Column | Cardinality | Business Meaning |
|---|---|---|---|---|
| `outlets` | `staff` | `staff.outlet_id` | 1:N | One outlet employs many staff |
| `outlets` | `orders` | `orders.outlet_id` | 1:N | One outlet processes many orders |
| `staff` | `orders` | `orders.staff_id` | 1:N | One staff processes many orders |
| `orders` | `order_details` | `order_details.order_id` | 1:N | One order contains many line items |
| `menu_items` | `order_details` | `order_details.item_id` | 1:N | One menu item appears in many orders |
| `customers` | `orders_customer_link` | `orders_customer_link.customer_id` | 1:N | One customer owns many order links |
| `orders` | `orders_customer_link` | `orders_customer_link.order_id` | 1:0..1 | An order has zero or one customer link |

**Effective relationship** (via the link table): `customers` 1:N `orders` — a customer may place many orders; an order may optionally be attributed to one customer.

### 10.3 Referential Integrity

All foreign key relationships are fully valid with no orphaned records:
- ✓ Every `staff.outlet_id` references a valid outlet
- ✓ Every `orders.outlet_id` references a valid outlet
- ✓ Every `orders.staff_id` references a valid staff member
- ✓ Every `order_details.order_id` references a valid order
- ✓ Every `order_details.item_id` references a valid menu item
- ✓ Every `orders_customer_link.order_id` references a valid order
- ✓ Every `orders_customer_link.customer_id` references a valid customer
- ✓ No order is linked to more than one customer (link table is functionally 1:0..1 on the order side)

---

## 11. Key Observations & Recommendations

### 11.1 Strengths

| Aspect | Finding |
|---|---|
| **Data Integrity** | All foreign key relationships are fully valid — no orphan records, including the new customer link table |
| **Completeness** | No missing critical values across the core transactional tables |
| **Snapshot Pricing** | `unit_price` in `order_details` captures price-at-time-of-order, ensuring historical accuracy |
| **Digital Adoption** | 84.1% digital payment adoption indicates strong tech readiness |
| **Menu Flexibility** | `is_available` flag enables seasonal/supply-driven menu changes without data deletion |
| **Customization Support** | 14.7% of orders carry modifiers, showing rich product customization capability |
| **Customer Dimension Established** | A full customer registry with membership tiers (Regular → Platinum) and order-to-customer linkage now enables loyalty, segmentation, and repeat-purchase analytics |
| **Repeat Purchase Signal** | 41.8% of linked customers are repeat purchasers, with an average of ~2.44 orders per linked customer |

### 11.2 Architecture Observations

| Observation | Detail | Severity |
|---|---|---|
| **Partial Customer Linkage** | Only 66.0% of orders (3,301 of 5,000) are linked to a customer; 34.0% of transactions cannot be attributed to a profile | Medium |
| **Dormant Customer Records** | 445 registered customers (24.7%) have no linked order at all — the registry includes profiles with no purchase history in the dataset window | Low |
| **Incomplete Contact Data** | 21.1% of customers have no phone and 40.3% have no email (165 lack both), which weakens CRM outreach and de-duplication | Medium |
| **Free-text Modifiers** | The `notes` column in `order_details` is unstructured — over time, inconsistent spellings may accumulate | Medium |
| **Textual Manager Reference** | `outlets.manager_name` is a text field rather than an FK to `staff.staff_id`, making cross-referencing fuzzy | Medium |
| **No Audit Timestamps** | Neither `orders` nor `order_details` have `created_at` / `updated_at` columns | Low |
| **No Currency Column** | All monetary values are implicitly IDR — expansion would require currency qualification | Low |
| **Monolithic-Like Reporting** | Reporting service reads directly from service databases rather than from an event-based data lake | Medium |

### 11.3 Recommendations

1. **Close the Customer Linkage Gap** — With the customer dimension now in place, extend POS flows to link orders to profiles (e.g., phone-number lookup for walk-in cash customers). Raising linkage beyond 66.0% unlocks full attribution of revenue and repeat-purchase analytics.

2. **Enrich Customer Contact Data** — Backfill the missing phone (380 records) and email (725 records) values through point-of-sale capture and targeted CRM campaigns; consider validation rules and unique constraints on contact fields.

3. **Standardize Order Modifiers** — Replace the free-text `notes` column with either a structured modifiers table (with `modifier_id`, `order_detail_id`, `modifier_type`, `modifier_value`) or a JSON column with validated values. This would enable analytics on modifier popularity.

4. **Formalize Outlet Manager Relationship** — Replace the textual `manager_name` column in `outlets` with a `manager_staff_id` foreign key referencing `staff.staff_id`. This would enable proper organizational chart reporting.

5. **Add Audit Timestamps** — Introduce `created_at` and `updated_at` columns to all transactional tables (`orders`, `order_details`) and to the customer registry for operational auditing and debugging.

6. **Automate Tier Progression** — The tier model (Regular → Silver → Gold → Platinum) is static in the data. Define spend- or order-based rules that automatically promote members between tiers, enabling a true loyalty engine.

7. **Implement Event-Driven Architecture** — Adopt an event bus (e.g., Kafka, RabbitMQ) for services to publish domain events, enabling the Reporting Service to consume events asynchronously instead of querying service databases directly.

8. **Decompose Reporting Database** — Consider deploying a dedicated analytical database (e.g., ClickHouse, PostgreSQL with columnar extensions) for the Reporting Service to isolate analytical workloads from transactional ones.

9. **Monitor Temporarily Closed Outlets** — Ensure outlet status updates are synchronized with order system cutoffs to prevent ambiguity when outlets are `temporarily_closed`.

10. **Add Currency Support** — Add a `currency` column (defaulting to `IDR`) to monetary columns in preparation for potential international expansion.

11. **Standardize Order ID Format** — The current order IDs use a zero-padded numeric pattern. As order volumes grow, consider UUID-based identifiers for distributed uniqueness.

12. **Enhance Modifier Analytics** — With 14.7% of orders having customizations, invest in analytics to understand popular modifications, which can inform menu development and inventory planning.

---

*End of System Analysis Document*
