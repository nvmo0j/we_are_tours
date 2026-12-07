# We Are Tours — Relational Database Design

**CMPSC 431W (Database Management Systems), Penn State — Project 2**
Author: Jasmine Jacobs

A fully normalized (3NF) relational database for *We Are Tours*, a fictional company running land-based guided tours across the United States. The schema tracks employees, certifications, vehicles, tours, routes, customers, and bookings. It also covers safety and operations: crew substitutions mid-tour, nearby medical facilities, vehicle accessibility features, and last-minute tour extensions that depend on drivers' overtime eligibility.

![3NF relational schema](docs/diagrams/schema_3nf.png)

## What the database supports

- **Core records:** employees and their supervisors (self-referencing), vehicles, tours, cities, customers, and bookings with amount paid and satisfaction rating.
- **On-the-road problems:** each employee's CDL class and first aid/CPR certifications show who can take over driving. Substitutions record who stepped in, for which role, and why. Medical facilities are indexed by city so staff can find help at the current or next stop.
- **Fleet and scheduling:** service mileage and dates for maintenance, accommodations per vehicle (Wi-Fi, wheelchair lift, etc.), and tour extensions gated on supervisor overtime approval and hours worked.

## Schema (3NF)

| Table | Primary key | Purpose |
|---|---|---|
| `EMPLOYEE` | `Employee_id` | Staff, job category, overtime approval, tour hours, `Supervisor_id` → EMPLOYEE |
| `CERTIFICATION` | `Cert_number` | CDL (A/B/C) and first aid/CPR credentials per employee |
| `VEHICLE` | `Vehicle_id` | Fleet details, mileage, service history, status |
| `VEHICLE_TYPE` | `Vehicle_type` | Required CDL class per vehicle type (added for 3NF) |
| `ACCOMMODATION` | `Accommodation_name` | Vehicle features catalog |
| `EQUIPPED_WITH` | (`Vehicle_id`, `Accommodation_name`) | M:N vehicle ↔ accommodation |
| `TOUR` | `Tour_id` | Tour dates, price, assigned vehicle, start city/state |
| `CITY` | (`City_name`, `State`) | Cities and small towns, including ones not on a tour yet |
| `STOPS_AT` | (`Tour_id`, `City_name`, `State`) | Route order, arrival date, overnight flag |
| `WORKS_ON` | (`Employee_id`, `Tour_id`) | Crew role, dates, worked-overtime flag |
| `SUBSTITUTION` | `Sub_id` | Mid-tour crew replacements |
| `TOUR_EXTENSION` | `Extension_id` | Requests to add 1–7 days to a tour |
| `CUSTOMER` | `Customer_id` | Past/booked customers and accessibility needs |
| `BOOKS` | (`Customer_id`, `Tour_id`) | Booking date, room type, amount paid, rating |
| `MEDICAL_FACILITY` | `Facility_id` | Hospitals, urgent care, clinics, pharmacies by city |

### Normalization note

The original `VEHICLE` table held `Required_cdl_class`, which depends on `Vehicle_type` rather than on the key (`Vehicle_type → Required_cdl_class`), a transitive dependency. Moving it into its own `VEHICLE_TYPE` table, with `VEHICLE.Vehicle_type` as a foreign key, brings the whole schema to Third Normal Form. Full reasoning is in [`docs/04_3nf_normalization.pdf`](docs/04_3nf_normalization.pdf).

## Repository layout

```
we_are_tours/
├── README.md
├── sql/
│   └── WeAreTours_CMPSC431W.sql     # DDL (tables, keys, constraints) and sample data
└── docs/
    ├── 01_project_proposal.pdf
    ├── 02_requirements_and_domains.pdf
    ├── 03_er_diagram_and_schema.pdf
    ├── 04_3nf_normalization.pdf
    └── diagrams/
        └── schema_3nf.png
```

## Running it

Built and tested with **Apache Derby (Java DB)** in **Apache NetBeans**.

**In NetBeans**
1. Open the **Services** tab, expand **Databases**, right-click **Java DB**, and choose **Start Server**.
2. Right-click **Java DB**, choose **Create Database…**, and name it `WeAreTours`.
3. Right-click the new `jdbc:derby://localhost:1527/WeAreTours` connection and choose **Connect**.
4. Open `sql/WeAreTours_CMPSC431W.sql` with that connection selected, then click **Run SQL**.

**From the command line (Derby `ij`)**
```bash
java -jar $DERBY_HOME/lib/derbyrun.jar ij
```
```sql
CONNECT 'jdbc:derby://localhost:1527/WeAreTours;create=true';
RUN 'sql/WeAreTours_CMPSC431W.sql';
```

## Design documents

1. [Project proposal](docs/01_project_proposal.pdf)
2. [Requirements, attribute domains, and assumptions](docs/02_requirements_and_domains.pdf)
3. [ER diagram and relational schema](docs/03_er_diagram_and_schema.pdf)
4. [3NF normalization](docs/04_3nf_normalization.pdf)
