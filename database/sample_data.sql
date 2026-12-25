-- Demo data. Every account below uses the password  Demo@1234
-- For local testing only: delete these accounts before any real deployment.
USE travel_guide;

INSERT INTO users (id, name, email, password_hash, role, is_verified) VALUES
(1, 'Demo Admin', 'admin@example.com', '$2y$10$e1WnMn7nwKGdxGpfKtqZ8.1SDWMM.lDAlmTLtaCYVlaDK2Xw0RAOS', 'admin', 1),
(2, 'Demo Scout', 'scout@example.com', '$2y$10$e1WnMn7nwKGdxGpfKtqZ8.1SDWMM.lDAlmTLtaCYVlaDK2Xw0RAOS', 'scout', 1),
(3, 'Demo Traveller', 'user@example.com', '$2y$10$e1WnMn7nwKGdxGpfKtqZ8.1SDWMM.lDAlmTLtaCYVlaDK2Xw0RAOS', 'user', 1),
(4, 'New Visitor', 'visitor@example.com', '$2y$10$e1WnMn7nwKGdxGpfKtqZ8.1SDWMM.lDAlmTLtaCYVlaDK2Xw0RAOS', 'user', 0);

INSERT INTO posts (id, scout_id, title, short_history, country, genre, cost_level, travel_medium_info, image_path, status, created_at) VALUES
(1, 2, 'Cox''s Bazar', 'A long, unbroken sandy beach on the Bay of Bengal, known for wide sunsets, fishing boats and fresh seafood. Early morning is the calmest time to walk the shore.', 'Bangladesh', 'beach', 'medium', 'Bus or flight from Dhaka to Cox''s Bazar, then a short rickshaw ride to the beach.', 'public/uploads/posts/sample-coxs-bazar.jpg', 'approved', NOW() - INTERVAL 1 DAY),
(2, 2, 'Sajek Valley', 'A hilltop valley in Rangamati where clouds settle between the ridges at sunrise. Small cottages line the road through Ruilui Para.', 'Bangladesh', 'mountain', 'medium', 'Bus from Dhaka to Khagrachhari, then a local jeep up to Sajek.', 'public/uploads/posts/sample-sajek-valley.jpg', 'approved', NOW() - INTERVAL 2 DAY),
(3, 2, 'Lalbagh Fort', 'An unfinished Mughal fort in Old Dhaka, started in 1678. The grounds hold a mosque, the tomb of Pari Bibi and an audience hall that is now a museum.', 'Bangladesh', 'historical', 'low', 'Rickshaw or CNG from anywhere in Old Dhaka.', 'public/uploads/posts/sample-lalbagh-fort.jpg', 'approved', NOW() - INTERVAL 3 DAY),
(4, 2, 'Sreemangal Tea Gardens', 'Rolling green tea estates in Moulvibazar, close to Lawachara National Park. A quiet place for cycling and tea tasting.', 'Bangladesh', 'other', 'low', 'Train from Dhaka to Sreemangal, then a CNG to the gardens.', 'public/uploads/posts/sample-sreemangal.jpg', 'approved', NOW() - INTERVAL 4 DAY),
(5, 2, 'Pokhara', 'A lakeside city under the Annapurna range and a common starting point for Himalayan treks. Phewa Lake reflects the peaks on clear mornings.', 'Nepal', 'mountain', 'medium', 'Flight from Dhaka to Kathmandu, then a bus or short flight to Pokhara.', 'public/uploads/posts/sample-pokhara.jpg', 'approved', NOW() - INTERVAL 5 DAY),
(6, 2, 'Istanbul Old City', 'A historic city between two continents, with domes, bazaars and ferries crossing the Bosphorus all day.', 'Turkey', 'city', 'high', 'Flight from Dhaka to Istanbul, then the metro and tram.', 'public/uploads/posts/sample-istanbul.jpg', 'approved', NOW() - INTERVAL 6 DAY);

INSERT INTO post_requests (scout_id, post_data, status) VALUES
(2, '{"title": "Paharpur Vihara", "short_history": "The ruins of a large Buddhist monastery from the 8th century, listed by UNESCO as a World Heritage Site.", "country": "Bangladesh", "genre": "historical", "cost_level": "low", "travel_medium_info": "Train to Joypurhat, then a local bus to Paharpur."}', 'pending');

INSERT INTO comments (post_id, user_id, content) VALUES
(1, 3, 'The beach was quiet early in the morning. Worth waking up for.');

INSERT INTO wishlist (user_id, post_id) VALUES (3, 5);
INSERT INTO cost_estimates (post_id, base_cost) VALUES (1, 220.00), (2, 180.00);
