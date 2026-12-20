# EventHive — Event Management & Booking System

> **B8A3 · Batch 8 · Assignment 3 · PostgreSQL**

## Overview

EventHive is a PostgreSQL database project for managing users, events, and ticket bookings.

It stores event information, manages ticket reservations and cancellations, and generates reports about booking history, available events, ticket sales, and revenue.

---

## Design Considerations

- The database has three tables: `users`, `events`, and `bookings`.
- One organizer can organize multiple events, and each event belongs to one organizer.
- One user can book the same event multiple times.
- Users and events have a many-to-many attendance relationship through the `bookings` table.
- User roles are `attendee` or `organizer`, with `attendee` as the default.
- An organizer cannot book their own event.
- Cancelled bookings remain in booking history but are excluded from sales and revenue.
- Booking totals preserve the ticket price at the time of booking.
- Available seats must stay between zero and total capacity.
- Every table has automatically populated `created_at` and `updated_at` timestamps.

---

## Database Tables

### Users Table

Stores attendee and organizer information.

Attributes:
- `id` (Primary Key, auto-generated)
- `name` (required)
- `email` (Unique, required)
- `password` (required, hashed)
- `role` (attendee or organizer, default attendee)
- `created_at`, `updated_at`

### Events Table

Stores event details and seat availability.

Attributes:
- `id` (Primary Key, auto-generated)
- `title` (required, not unique)
- `description` (required)
- `category` (required)
- `date` (required, date and time)
- `location` (required)
- `total_seats` (greater than 0)
- `available_seats` (between 0 and total_seats)
- `price` (0 or more, two decimal places)
- `organizer_id` (Foreign Key referencing users)
- `created_at`, `updated_at`

### Bookings Table

Stores ticket reservations and cancellation history.

Attributes:
- `id` (Primary Key, auto-generated)
- `event_id` (Foreign Key referencing events)
- `attendee_id` (Foreign Key referencing users)
- `tickets_booked` (at least 1)
- `total_price` (booking-time price, two decimal places)
- `status` (confirmed or cancelled, default confirmed)
- `created_at`, `updated_at`

---

## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|:---:|:---:|---|
| User → Events | 1:N | N:1 | One organizer can organize multiple events. |
| User → Bookings | 1:N | N:1 | One user can make multiple bookings. |
| Event → Bookings | 1:N | N:1 | One event can receive multiple bookings. |
| Users ↔ Events | M:N | M:N | Users can book multiple events through bookings. |

---

## ERD

**EventHive Entity Relationship Diagram**

*Add your Lucidchart or diagrams.net ERD link here.*

---

## queries.sql Explanation

All four SQL queries are written in `queries.sql`, in order, with comments.

### Query 1: INNER JOIN

**Requirement:** Show every booking with attendee and event information, including cancelled bookings.

**Explanation:** INNER JOIN connects bookings with users and events. All booking records are included, and results are ordered by booking ID.

### Query 2: NOT EXISTS

**Requirement:** Find events that have never received a booking.

**Explanation:** NOT EXISTS checks whether an event has any booking record. Events with only cancelled bookings are also considered to have booking history.

### Query 3: WHERE

**Requirement:** Find available tech events starting on or after February 1, 2027, at 09:00 Dhaka time.

**Explanation:** WHERE and AND filter events by category, available seats, and the fixed date-time cutoff. Results are sorted by event date and event ID.

### Query 4: GROUP BY and HAVING

**Requirement:** Report events with more than two confirmed bookings, including total tickets sold and revenue.

**Explanation:** WHERE excludes cancelled bookings before grouping. GROUP BY event ID keeps events with identical titles separate. COUNT calculates confirmed bookings, SUM calculates tickets and revenue, and HAVING filters events with more than two confirmed bookings.

---

## Key Features

- Three-table relational database design.
- Primary keys, foreign keys, and data constraints.
- Booking and cancellation management.
- Seat availability tracking.
- Historical booking price preservation.
- SQL reports using JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT, and SUM.

---
## GitHub Repository

**Repository Link:** [EventHiveQueries on GitHub](https://github.com/Ashaduzzaman099/EventHiveQueries)
## ER Diagram

**Diagram Link:** [View EventHive ER Diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&highlight=0000ff&edit=_blank&layers=1&nav=1&title=EventHiveER.drawio&dark=auto#Uhttps%3A%2F%2Fdrive.google.com%2Fuc%3Fid%3D11ZQqW2MQqDbgKOQAoa-MbOisWGQwUCsY%26export%3Ddownload)

## Viva Video

**Submission Link:** [Watch Viva Video](https://drive.google.com/file/d/1Dzck_FLGkpDxArEN7RFKt1jY0qb1J_7K/view?usp=drivesdk)

---

## Conclusion

EventHive demonstrates relational database design and practical PostgreSQL queries for event management, ticket booking, cancellation handling, and revenue reporting.
