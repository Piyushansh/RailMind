-- Idempotent RailMind DEMO dataset.
-- RailMind-prefixed train numbers and DEMO train categories are not real railway services.

WITH station_data(code, name, city, state) AS (VALUES
 ('RM1501','Dadar Station','Mumbai','Maharashtra'),
 ('RM1502','Thane Station','Thane','Maharashtra'),
 ('RM1503','Panvel Station','Panvel','Maharashtra'),
 ('RM1504','Nashik Road','Nashik','Maharashtra'),
 ('RM1505','Aurangabad Station','Aurangabad','Maharashtra'),
 ('RM1506','Solapur Station','Solapur','Maharashtra'),
 ('RM1507','Kolhapur Station','Kolhapur','Maharashtra'),
 ('RM1508','Surat Station','Surat','Gujarat'),
 ('RM1509','Vadodara Junction','Vadodara','Gujarat'),
 ('RM1510','Rajkot Junction','Rajkot','Gujarat'),
 ('RM1511','Jamnagar Station','Jamnagar','Gujarat'),
 ('RM1512','Bhuj Station','Bhuj','Gujarat'),
 ('RM1513','Udaipur City','Udaipur','Rajasthan'),
 ('RM1514','Ajmer Junction','Ajmer','Rajasthan'),
 ('RM1515','Jodhpur Junction','Jodhpur','Rajasthan'),
 ('RM1516','Kota Junction','Kota','Rajasthan'),
 ('RM1517','Alwar Junction','Alwar','Rajasthan'),
 ('RM1518','Bikaner Junction','Bikaner','Rajasthan'),
 ('RM1519','Gwalior Junction','Gwalior','Madhya Pradesh'),
 ('RM1520','Jabalpur Junction','Jabalpur','Madhya Pradesh'),
 ('RM1521','Indore Junction','Indore','Madhya Pradesh'),
 ('RM1522','Ujjain Junction','Ujjain','Madhya Pradesh'),
 ('RM1523','Rewa Station','Rewa','Madhya Pradesh'),
 ('RM1524','Satna Junction','Satna','Madhya Pradesh'),
 ('RM1525','Jhansi Junction','Jhansi','Uttar Pradesh'),
 ('RM1526','Kanpur Central','Kanpur','Uttar Pradesh'),
 ('RM1527','Prayagraj Junction','Prayagraj','Uttar Pradesh'),
 ('RM1528','Varanasi Junction','Varanasi','Uttar Pradesh'),
 ('RM1529','Gorakhpur Junction','Gorakhpur','Uttar Pradesh'),
 ('RM1530','Agra Cantonment','Agra','Uttar Pradesh'),
 ('RM1531','Bareilly Junction','Bareilly','Uttar Pradesh'),
 ('RM1532','Aligarh Junction','Aligarh','Uttar Pradesh'),
 ('RM1533','Meerut City','Meerut','Uttar Pradesh'),
 ('RM1534','Dehradun Terminal','Dehradun','Uttarakhand'),
 ('RM1535','Haridwar Junction','Haridwar','Uttarakhand'),
 ('RM1536','Kathgodam Station','Kathgodam','Uttarakhand'),
 ('RM1537','Ambala Cantonment','Ambala','Haryana'),
 ('RM1538','Hisar Junction','Hisar','Haryana'),
 ('RM1539','Kurukshetra Junction','Kurukshetra','Haryana'),
 ('RM1540','Chandigarh Junction','Chandigarh','Chandigarh'),
 ('RM1541','Amritsar Junction','Amritsar','Punjab'),
 ('RM1542','Ludhiana Junction','Ludhiana','Punjab'),
 ('RM1543','Jalandhar City','Jalandhar','Punjab'),
 ('RM1544','Bathinda Junction','Bathinda','Punjab'),
 ('RM1545','Pathankot Cantonment','Pathankot','Punjab'),
 ('RM1546','Shimla Station','Shimla','Himachal Pradesh'),
 ('RM1547','Jammu Tawi','Jammu','Jammu and Kashmir'),
 ('RM1548','Srinagar Station','Srinagar','Jammu and Kashmir'),
 ('RM1549','Katra Station','Katra','Jammu and Kashmir'),
 ('RM1550','Ranchi Junction','Ranchi','Jharkhand'),
 ('RM1551','Dhanbad Junction','Dhanbad','Jharkhand'),
 ('RM1552','Jamshedpur Station','Jamshedpur','Jharkhand'),
 ('RM1553','Bokaro Steel City','Bokaro','Jharkhand'),
 ('RM1554','Kolkata Chitpur','Kolkata','West Bengal'),
 ('RM1555','Siliguri Junction','Siliguri','West Bengal'),
 ('RM1556','Durgapur Station','Durgapur','West Bengal'),
 ('RM1557','Asansol Junction','Asansol','West Bengal'),
 ('RM1558','Malda Town','Malda','West Bengal'),
 ('RM1559','Kharagpur Junction','Kharagpur','West Bengal'),
 ('RM1560','Cuttack Junction','Cuttack','Odisha'),
 ('RM1561','Puri Station','Puri','Odisha'),
 ('RM1562','Rourkela Junction','Rourkela','Odisha'),
 ('RM1563','Sambalpur Junction','Sambalpur','Odisha'),
 ('RM1564','Berhampur Station','Berhampur','Odisha'),
 ('RM1565','Darbhanga Junction','Darbhanga','Bihar'),
 ('RM1566','Muzaffarpur Junction','Muzaffarpur','Bihar'),
 ('RM1567','Gaya Junction','Gaya','Bihar'),
 ('RM1568','Bhagalpur Junction','Bhagalpur','Bihar'),
 ('RM1569','Purnea Junction','Purnea','Bihar'),
 ('RM1570','Rajendra Nagar','Patna','Bihar'),
 ('RM1571','Raipur Junction','Raipur','Chhattisgarh'),
 ('RM1572','Bilaspur Junction','Bilaspur','Chhattisgarh'),
 ('RM1573','Durg Junction','Durg','Chhattisgarh'),
 ('RM1574','Hyderabad Deccan','Hyderabad','Telangana'),
 ('RM1575','Secunderabad Junction','Secunderabad','Telangana'),
 ('RM1576','Warangal Station','Warangal','Telangana'),
 ('RM1577','Kazipet Junction','Kazipet','Telangana'),
 ('RM1578','Vijayawada Junction','Vijayawada','Andhra Pradesh'),
 ('RM1579','Visakhapatnam Junction','Visakhapatnam','Andhra Pradesh'),
 ('RM1580','Tirupati Station','Tirupati','Andhra Pradesh'),
 ('RM1581','Guntur Junction','Guntur','Andhra Pradesh'),
 ('RM1582','Rajahmundry Station','Rajahmundry','Andhra Pradesh'),
 ('RM1583','Bengaluru Cantonment','Bengaluru','Karnataka'),
 ('RM1584','Mysuru Junction','Mysuru','Karnataka'),
 ('RM1585','Hubballi Junction','Hubballi','Karnataka'),
 ('RM1586','Mangaluru Central','Mangaluru','Karnataka'),
 ('RM1587','Belagavi Station','Belagavi','Karnataka'),
 ('RM1588','Kalaburagi Station','Kalaburagi','Karnataka'),
 ('RM1589','Chennai Egmore','Chennai','Tamil Nadu'),
 ('RM1590','Tambaram Station','Tambaram','Tamil Nadu'),
 ('RM1591','Madurai Junction','Madurai','Tamil Nadu'),
 ('RM1592','Tiruchirappalli Junction','Tiruchirappalli','Tamil Nadu'),
 ('RM1593','Salem Junction','Salem','Tamil Nadu'),
 ('RM1594','Coimbatore Junction','Coimbatore','Tamil Nadu'),
 ('RM1595','Tirunelveli Junction','Tirunelveli','Tamil Nadu'),
 ('RM1596','Thoothukudi Station','Thoothukudi','Tamil Nadu'),
 ('RM1597','Ernakulam Junction','Ernakulam','Kerala'),
 ('RM1598','Thiruvananthapuram Central','Thiruvananthapuram','Kerala'),
 ('RM1599','Kozhikode Station','Kozhikode','Kerala'),
 ('RM1600','Kannur Station','Kannur','Kerala'),
 ('RM1601','Thrissur Station','Thrissur','Kerala'),
 ('RM1602','Alappuzha Station','Alappuzha','Kerala'),
 ('RM1603','Kollam Junction','Kollam','Kerala'),
 ('RM1604','Palakkad Junction','Palakkad','Kerala'),
 ('RM1605','Guwahati Railway Station','Guwahati','Assam'),
 ('RM1606','Silchar Station','Silchar','Assam'),
 ('RM1607','Dibrugarh Station','Dibrugarh','Assam'),
 ('RM1608','Jorhat Town','Jorhat','Assam'),
 ('RM1609','Tezpur Station','Tezpur','Assam'),
 ('RM1610','New Jalpaiguri','Siliguri','West Bengal'),
 ('RM1611','Agartala Station','Agartala','Tripura'),
 ('RM1612','Imphal Station','Imphal','Manipur'),
 ('RM1613','Dimapur Station','Dimapur','Nagaland'),
 ('RM1614','Shillong Station','Shillong','Meghalaya'),
 ('RM1615','Aizawl Station','Aizawl','Mizoram'),
 ('RM1616','Kohima Station','Kohima','Nagaland'),
 ('RM1617','Gangtok Station','Gangtok','Sikkim'),
 ('RM1618','Itanagar Station','Itanagar','Arunachal Pradesh'),
 ('RM1619','Panaji Station','Panaji','Goa'),
 ('RM1620','Margao Station','Margao','Goa'),
 ('RM1621','Vasco da Gama Station','Vasco da Gama','Goa'),
 ('RM1622','Leh Station','Leh','Ladakh'),
 ('RM1623','Kargil Station','Kargil','Ladakh'),
 ('RM1624','Palampur Station','Palampur','Himachal Pradesh'),
 ('RM1625','Una Himachal Station','Una','Himachal Pradesh'),
 ('RM1626','Nangal Dam','Nangal','Punjab'),
 ('RM1627','Rohtak Junction','Rohtak','Haryana'),
 ('RM1628','Sonipat Junction','Sonipat','Haryana'),
 ('RM1629','Faridabad Station','Faridabad','Haryana'),
 ('RM1630','Gurugram Station','Gurugram','Haryana'),
 ('RM1631','Ghaziabad Junction','Ghaziabad','Uttar Pradesh'),
 ('RM1632','Moradabad Junction','Moradabad','Uttar Pradesh'),
 ('RM1633','Rampur Junction','Rampur','Uttar Pradesh'),
 ('RM1634','Shahjahanpur Station','Shahjahanpur','Uttar Pradesh'),
 ('RM1635','Faizabad Junction','Ayodhya','Uttar Pradesh')
)
INSERT INTO stations(code, name, city, state)
SELECT code, name, city, state FROM station_data
ON CONFLICT(code) DO NOTHING;

WITH station_ids AS (
    SELECT id, row_number() OVER (ORDER BY id) AS rn
    FROM stations
),
train_series AS (
    SELECT i,
           (SELECT id FROM station_ids WHERE rn = ((i - 1) % (SELECT count(*) FROM station_ids)) + 1) AS source_id,
           (SELECT id FROM station_ids WHERE rn = (i % (SELECT count(*) FROM station_ids)) + 1) AS destination_id
    FROM generate_series(1, 90) i
)
INSERT INTO trains(number, name, train_type, source_station_id, destination_station_id)
SELECT 'RM9'||lpad(i::text, 3, '0'),
       'RailMind Demo Corridor '||i,
       'DEMO',
       source_id,
       destination_id
FROM train_series
ON CONFLICT(number) DO NOTHING;

INSERT INTO routes(train_id)
SELECT t.id FROM trains t
WHERE t.train_type = 'DEMO'
  AND NOT EXISTS (SELECT 1 FROM routes r WHERE r.train_id = t.id);

WITH demo_routes AS (
    SELECT r.id AS route_id, t.id AS train_id, t.source_station_id, t.destination_station_id
    FROM routes r JOIN trains t ON t.id = r.train_id
    WHERE t.train_type = 'DEMO'
),
station_ids AS (
    SELECT id, row_number() OVER (ORDER BY id) AS rn
    FROM stations
),
route_rows AS (
    SELECT route_id, train_id, source_station_id AS station_id, 1 AS seq, 0 AS arrival, 0 AS departure, 0 AS distance
    FROM demo_routes
    UNION ALL
    SELECT dr.route_id, dr.train_id,
           (SELECT id FROM station_ids WHERE rn = (((dr.train_id - 1) % (SELECT count(*) FROM station_ids)) + 1)),
           2, 180, 195, 300
    FROM demo_routes dr
    UNION ALL
    SELECT dr.route_id, dr.train_id,
           (SELECT id FROM station_ids WHERE rn = (((dr.train_id * 3) % (SELECT count(*) FROM station_ids)) + 1)),
           3, 420, 435, 650
    FROM demo_routes dr
    UNION ALL
    SELECT dr.route_id, dr.train_id,
           (SELECT id FROM station_ids WHERE rn = (((dr.train_id * 5) % (SELECT count(*) FROM station_ids)) + 1)),
           4, 660, 675, 1000
    FROM demo_routes dr
    UNION ALL
    SELECT route_id, train_id, destination_station_id, 5, 900, 900, 1400
    FROM demo_routes
)
INSERT INTO route_stations(route_id, station_id, sequence_no, arrival_offset_minutes, departure_offset_minutes, distance_km)
SELECT route_id, station_id, seq, arrival, departure, distance
FROM route_rows rr
WHERE NOT EXISTS (
    SELECT 1 FROM route_stations rs
    WHERE rs.route_id = rr.route_id AND rs.sequence_no = rr.seq
);

INSERT INTO coaches(train_id, coach_code, travel_class, total_seats)
SELECT t.id, 'S1', 'SL', 48 FROM trains t WHERE t.train_type='DEMO'
ON CONFLICT(train_id, coach_code) DO NOTHING;
INSERT INTO coaches(train_id, coach_code, travel_class, total_seats)
SELECT t.id, 'B1', 'AC3', 32 FROM trains t WHERE t.train_type='DEMO'
ON CONFLICT(train_id, coach_code) DO NOTHING;
INSERT INTO coaches(train_id, coach_code, travel_class, total_seats)
SELECT t.id, 'A1', 'AC2', 16 FROM trains t WHERE t.train_type='DEMO'
ON CONFLICT(train_id, coach_code) DO NOTHING;

INSERT INTO seats(coach_id, seat_number, berth_type)
SELECT c.id,
       n::text,
       (ARRAY['LOWER','MIDDLE','UPPER','SIDE_LOWER','SIDE_UPPER'])[((n-1)%5)+1]
FROM coaches c
JOIN lateral generate_series(1, c.total_seats) n ON true
WHERE c.travel_class IN ('SL','AC3','AC2')
  AND NOT EXISTS (SELECT 1 FROM seats s WHERE s.coach_id=c.id);

INSERT INTO fares(train_id, travel_class, base_fare, per_km_rate)
SELECT t.id, 'SL', 150, 0.55 FROM trains t WHERE t.train_type='DEMO'
ON CONFLICT(train_id, travel_class) DO NOTHING;
INSERT INTO fares(train_id, travel_class, base_fare, per_km_rate)
SELECT t.id, 'AC3', 450, 1.35 FROM trains t WHERE t.train_type='DEMO'
ON CONFLICT(train_id, travel_class) DO NOTHING;
INSERT INTO fares(train_id, travel_class, base_fare, per_km_rate)
SELECT t.id, 'AC2', 750, 2.05 FROM trains t WHERE t.train_type='DEMO'
ON CONFLICT(train_id, travel_class) DO NOTHING;

INSERT INTO train_schedules(train_id, departure_date, departure_time, status, delay_minutes)
SELECT t.id,
       CURRENT_DATE + d.day_offset,
       (TIME '05:00' + (((t.id * 37) % 1080) * INTERVAL '1 minute')),
       'SCHEDULED',
       0
FROM trains t
JOIN lateral generate_series(0,29) d(day_offset) ON true
WHERE t.train_type='DEMO'
ON CONFLICT(train_id, departure_date) DO NOTHING;

INSERT INTO seat_availability(schedule_id, seat_id, status, version)
SELECT ts.id, s.id, 'AVAILABLE', 0
FROM train_schedules ts
JOIN trains t ON t.id=ts.train_id
JOIN coaches c ON c.train_id=t.id
JOIN seats s ON s.coach_id=c.id
WHERE t.train_type='DEMO'
ON CONFLICT(schedule_id, seat_id) DO NOTHING;
