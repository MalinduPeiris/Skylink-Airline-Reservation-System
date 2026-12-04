-- Fictional portfolio data. Loaded only by the explicit showcase profile into in-memory H2.
-- Every insert is repeat-safe and the schedule moves with the current date.
INSERT INTO "USER" (id, username, password, email, role, phonenumber, address)
 SELECT 9001, 'showcase.traveler', '$2a$10$emzllJ2O6RhlfgbXR.kOWOLfdvuIR59B3qmsoFrMTMsGjTQ9pm7xW', 'traveler@showcase.invalid', 'FREQUENT_TRAVELER', '0770000001', 'Colombo' WHERE NOT EXISTS (SELECT 1 FROM "USER" WHERE id=9001);
INSERT INTO "USER" (id, username, password, email, role, phonenumber, address)
 SELECT 9002, 'showcase.finance', '$2a$10$emzllJ2O6RhlfgbXR.kOWOLfdvuIR59B3qmsoFrMTMsGjTQ9pm7xW', 'finance@showcase.invalid', 'FINANCE_EXECUTIVE', '0770000002', 'Colombo' WHERE NOT EXISTS (SELECT 1 FROM "USER" WHERE id=9002);
INSERT INTO "USER" (id, username, password, email, role, phonenumber, address)
 SELECT 9003, 'showcase.marketing', '$2a$10$emzllJ2O6RhlfgbXR.kOWOLfdvuIR59B3qmsoFrMTMsGjTQ9pm7xW', 'marketing@showcase.invalid', 'MARKETING_EXECUTIVE', '0770000003', 'Colombo' WHERE NOT EXISTS (SELECT 1 FROM "USER" WHERE id=9003);
INSERT INTO "USER" (id, username, password, email, role, phonenumber, address)
 SELECT 9004, 'showcase.reservations', '$2a$10$emzllJ2O6RhlfgbXR.kOWOLfdvuIR59B3qmsoFrMTMsGjTQ9pm7xW', 'reservations@showcase.invalid', 'RESERVATION_MANAGER', '0770000004', 'Colombo' WHERE NOT EXISTS (SELECT 1 FROM "USER" WHERE id=9004);
INSERT INTO "USER" (id, username, password, email, role, phonenumber, address)
 SELECT 9005, 'showcase.support', '$2a$10$emzllJ2O6RhlfgbXR.kOWOLfdvuIR59B3qmsoFrMTMsGjTQ9pm7xW', 'support@showcase.invalid', 'CUSTOMER_SUPPORT_OFFICER', '0770000005', 'Colombo' WHERE NOT EXISTS (SELECT 1 FROM "USER" WHERE id=9005);
INSERT INTO "USER" (id, username, password, email, role, phonenumber, address)
 SELECT 9006, 'showcase.engineer', '$2a$10$emzllJ2O6RhlfgbXR.kOWOLfdvuIR59B3qmsoFrMTMsGjTQ9pm7xW', 'engineer@showcase.invalid', 'IT_SYSTEM_ENGINEER', '0770000006', 'Colombo' WHERE NOT EXISTS (SELECT 1 FROM "USER" WHERE id=9006);

INSERT INTO flight (id, flight_number, departure_date, arrival_date, origin, destination, price, cabin_class, seats_available, aircraft_type, status)
 SELECT 9101, 'SL101', DATEADD('DAY', 14, CURRENT_TIMESTAMP), DATEADD('HOUR', 4, DATEADD('DAY', 14, CURRENT_TIMESTAMP)), 'Colombo', 'Singapore', 42500, 'ECONOMY', 48, 'Airbus A320neo', 'SCHEDULED' WHERE NOT EXISTS (SELECT 1 FROM flight WHERE id=9101);
INSERT INTO flight (id, flight_number, departure_date, arrival_date, origin, destination, price, cabin_class, seats_available, aircraft_type, status)
 SELECT 9102, 'SL205', DATEADD('DAY', 19, CURRENT_TIMESTAMP), DATEADD('HOUR', 5, DATEADD('DAY', 19, CURRENT_TIMESTAMP)), 'Colombo', 'Dubai', 78000, 'BUSINESS', 22, 'Boeing 787-9', 'SCHEDULED' WHERE NOT EXISTS (SELECT 1 FROM flight WHERE id=9102);
INSERT INTO flight (id, flight_number, departure_date, arrival_date, origin, destination, price, cabin_class, seats_available, aircraft_type, status)
 SELECT 9103, 'SL310', DATEADD('DAY', 25, CURRENT_TIMESTAMP), DATEADD('HOUR', 4, DATEADD('DAY', 25, CURRENT_TIMESTAMP)), 'Singapore', 'Colombo', 39500, 'ECONOMY', 36, 'Airbus A320neo', 'SCHEDULED' WHERE NOT EXISTS (SELECT 1 FROM flight WHERE id=9103);
INSERT INTO flight (id, flight_number, departure_date, arrival_date, origin, destination, price, cabin_class, seats_available, aircraft_type, status)
 SELECT 9104, 'SL412', DATEADD('DAY', 31, CURRENT_TIMESTAMP), DATEADD('HOUR', 3, DATEADD('DAY', 31, CURRENT_TIMESTAMP)), 'Colombo', 'Male', 28500, 'ECONOMY', 58, 'Airbus A321', 'SCHEDULED' WHERE NOT EXISTS (SELECT 1 FROM flight WHERE id=9104);
INSERT INTO flight (id, flight_number, departure_date, arrival_date, origin, destination, price, cabin_class, seats_available, aircraft_type, status)
 SELECT 9105, 'SL516', DATEADD('DAY', 38, CURRENT_TIMESTAMP), DATEADD('HOUR', 6, DATEADD('DAY', 38, CURRENT_TIMESTAMP)), 'Colombo', 'Bangkok', 51500, 'ECONOMY', 41, 'Airbus A321', 'SCHEDULED' WHERE NOT EXISTS (SELECT 1 FROM flight WHERE id=9105);
INSERT INTO flight (id, flight_number, departure_date, arrival_date, origin, destination, price, cabin_class, seats_available, aircraft_type, status)
 SELECT 9106, 'SL620', DATEADD('DAY', 44, CURRENT_TIMESTAMP), DATEADD('HOUR', 6, DATEADD('DAY', 44, CURRENT_TIMESTAMP)), 'Dubai', 'Colombo', 68500, 'BUSINESS', 17, 'Boeing 787-9', 'SCHEDULED' WHERE NOT EXISTS (SELECT 1 FROM flight WHERE id=9106);
INSERT INTO flight (id, flight_number, departure_date, arrival_date, origin, destination, price, cabin_class, seats_available, aircraft_type, status)
 SELECT 9107, 'SL730', DATEADD('DAY', 52, CURRENT_TIMESTAMP), DATEADD('HOUR', 2, DATEADD('DAY', 52, CURRENT_TIMESTAMP)), 'Colombo', 'Chennai', 31000, 'ECONOMY', 67, 'Airbus A320neo', 'SCHEDULED' WHERE NOT EXISTS (SELECT 1 FROM flight WHERE id=9107);
INSERT INTO flight (id, flight_number, departure_date, arrival_date, origin, destination, price, cabin_class, seats_available, aircraft_type, status)
 SELECT 9108, 'SL845', DATEADD('DAY', 61, CURRENT_TIMESTAMP), DATEADD('HOUR', 5, DATEADD('DAY', 61, CURRENT_TIMESTAMP)), 'Colombo', 'Kuala Lumpur', 47000, 'ECONOMY', 53, 'Airbus A321', 'SCHEDULED' WHERE NOT EXISTS (SELECT 1 FROM flight WHERE id=9108);

INSERT INTO promotion (id, discount, validity_start, validity_end, target_criteria, promo_code, scope, active)
 SELECT 9201, 10, DATEADD('DAY', -2, CURRENT_DATE), DATEADD('DAY', 120, CURRENT_DATE), 'Island escape', 'ISLAND10', 'GENERAL', TRUE WHERE NOT EXISTS (SELECT 1 FROM promotion WHERE id=9201);
INSERT INTO promotion (id, discount, validity_start, validity_end, target_criteria, promo_code, scope, active)
 SELECT 9202, 12, DATEADD('DAY', -2, CURRENT_DATE), DATEADD('DAY', 120, CURRENT_DATE), 'Discover new horizons', 'SKY12', 'GENERAL', TRUE WHERE NOT EXISTS (SELECT 1 FROM promotion WHERE id=9202);
INSERT INTO promotion (id, discount, validity_start, validity_end, target_criteria, promo_code, scope, active)
 SELECT 9203, 8, DATEADD('DAY', -2, CURRENT_DATE), DATEADD('DAY', 120, CURRENT_DATE), 'Traveler exclusive', 'TRAVEL8', 'TARGETED', TRUE WHERE NOT EXISTS (SELECT 1 FROM promotion WHERE id=9203);
INSERT INTO promotion_users (promotion_id, user_id)
 SELECT 9203, 9001 WHERE NOT EXISTS (SELECT 1 FROM promotion_users WHERE promotion_id=9203 AND user_id=9001);

-- One unpaid booking supports a direct payment-page demo. The paid records are fictional finance examples.
INSERT INTO booking (id, booking_date, status, passengers, user_id, flight_id, total_price, booking_extras)
 SELECT 9301, DATEADD('DAY', -1, CURRENT_TIMESTAMP), 'PENDING', 1, 9001, 9101, 42500, 0 WHERE NOT EXISTS (SELECT 1 FROM booking WHERE id=9301);
INSERT INTO booking (id, booking_date, status, passengers, user_id, flight_id, total_price, booking_extras)
 SELECT 9302, DATEADD('DAY', -2, CURRENT_TIMESTAMP), 'PENDING', 1, 9001, 9104, 28500, 0 WHERE NOT EXISTS (SELECT 1 FROM booking WHERE id=9302);
INSERT INTO booking (id, booking_date, status, passengers, user_id, flight_id, total_price, booking_extras)
 SELECT 9303, DATEADD('DAY', -5, CURRENT_TIMESTAMP), 'CONFIRMED', 1, 9001, 9105, 51500, 0 WHERE NOT EXISTS (SELECT 1 FROM booking WHERE id=9303);
INSERT INTO passenger (id, booking_id, first_name, last_name, email, phone, date_of_birth, country)
 SELECT 9401, 9301, 'Maya', 'Perera', 'traveler@showcase.invalid', '0770000001', '1998-07-12', 'Sri Lanka' WHERE NOT EXISTS (SELECT 1 FROM passenger WHERE id=9401);
INSERT INTO passenger (id, booking_id, first_name, last_name, email, phone, date_of_birth, country)
 SELECT 9402, 9302, 'Maya', 'Perera', 'traveler@showcase.invalid', '0770000001', '1998-07-12', 'Sri Lanka' WHERE NOT EXISTS (SELECT 1 FROM passenger WHERE id=9402);
INSERT INTO passenger (id, booking_id, first_name, last_name, email, phone, date_of_birth, country)
 SELECT 9403, 9303, 'Maya', 'Perera', 'traveler@showcase.invalid', '0770000001', '1998-07-12', 'Sri Lanka' WHERE NOT EXISTS (SELECT 1 FROM passenger WHERE id=9403);
INSERT INTO payment (id, booking_id, amount, payment_date, status, payment_method, transaction_id)
 SELECT 9502, 9302, 28545, DATEADD('DAY', -2, CURRENT_TIMESTAMP), 'PENDING', 'EZ_CASH', 'DEMO-PENDING-9502' WHERE NOT EXISTS (SELECT 1 FROM payment WHERE id=9502);
INSERT INTO payment (id, booking_id, amount, payment_date, status, payment_method, transaction_id)
 SELECT 9503, 9303, 51545, DATEADD('DAY', -4, CURRENT_TIMESTAMP), 'COMPLETED', 'EZ_CASH', 'DEMO-APPROVED-9503' WHERE NOT EXISTS (SELECT 1 FROM payment WHERE id=9503);
UPDATE booking SET payment_id=9502 WHERE id=9302 AND payment_id IS NULL;
UPDATE booking SET payment_id=9503 WHERE id=9303 AND payment_id IS NULL;
