# Event Hive - Database Design

  Event & booking management database design with PostgreSQL.

## Description of the project

  Here, you can analyse revenue from well-attended events and display events that have never been reserved. You are able to identify sluggish events and determine which performances generate the highest revenue from ticket sales. Group orders are made simple by the ability to purchase many tickets at once. When someone cancels, their seats are immediately released, allowing for future sales and preventing duplicate booking.

### 01. Showed three table booking history

  The booked ID, attendee’s name, event ID, event title, ticket quantity, original booking total, and status for every booking. Included cancelled bookings and orders by booking ID from lowest to highest.

### 02. Events with no booking history

  Here we find events that have never received a booking. An event with only cancelled bookings still has booking history. Return the event ID, title, and category in ascending event ID order.



