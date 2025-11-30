SET TIMEZONE = 'UTC';

SELECT 
  f.route_no,
  r.departure_airport,
  r.arrival_airport,
  a.airport_name->>'ru' as departure_airport_name,
  f.actual_arrival
FROM bookings.flights as f
JOIN bookings.routes as r 
  ON f.route_no = r.route_no
JOIN bookings.airports_data as a 
  ON a.airport_code = r.departure_airport
WHERE f.status LIKE 'Arrived%'
ORDER BY f.actual_arrival DESC
LIMIT 20;