-- =============================================================================
-- CATEGORIES
-- =============================================================================
INSERT INTO category (id, name, color, emoji) VALUES (1, 'Géographie', '#3b82f6', '🌍');
INSERT INTO category (id, name, color, emoji) VALUES (2, 'Science', '#10b981', '🧪');
INSERT INTO category (id, name, color, emoji) VALUES (3, 'Histoire', '#f59e0b', '📜');
INSERT INTO category (id, name, color, emoji) VALUES (4, 'Cinéma', '#ef4444', '🎬');
INSERT INTO category (id, name, color, emoji) VALUES (5, 'Sport', '#8b5cf6', '⚽');

-- =============================================================================
-- GÉOGRAPHIE (ID 1-20)
-- =============================================================================
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (1, 'Quelle est la capitale de l''Islande ?', 0, 1);
INSERT INTO question_options (question_id, options) VALUES (1, 'Reykjavik'), (1, 'Oslo'), (1, 'Helsinki'), (1, 'Stockholm');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (2, 'Quel est le plus grand océan du monde ?', 2, 1);
INSERT INTO question_options (question_id, options) VALUES (2, 'Atlantique'), (2, 'Indien'), (2, 'Pacifique'), (2, 'Arctique');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (3, 'Quel fleuve traverse l''Égypte ?', 0, 1);
INSERT INTO question_options (question_id, options) VALUES (3, 'Le Nil'), (3, 'L''Amazone'), (3, 'Le Mississippi'), (3, 'Le Congo');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (4, 'Dans quel pays se trouve le mont Fuji ?', 2, 1);
INSERT INTO question_options (question_id, options) VALUES (4, 'Chine'), (4, 'Corée du Sud'), (4, 'Japon'), (4, 'Thaïlande');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (5, 'Quelle est la capitale du Canada ?', 1, 1);
INSERT INTO question_options (question_id, options) VALUES (5, 'Toronto'), (5, 'Ottawa'), (5, 'Montréal'), (5, 'Vancouver');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (6, 'Quel est le plus petit pays du monde ?', 3, 1);
INSERT INTO question_options (question_id, options) VALUES (6, 'Monaco'), (6, 'Malte'), (6, 'Saint-Marin'), (6, 'Le Vatican');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (7, 'Quel désert est le plus vaste au monde ?', 0, 1);
INSERT INTO question_options (question_id, options) VALUES (7, 'Sahara'), (7, 'Gobi'), (7, 'Kalahari'), (7, 'Atacama');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (8, 'Sur quel continent se trouve le Kenya ?', 1, 1);
INSERT INTO question_options (question_id, options) VALUES (8, 'Asie'), (8, 'Afrique'), (8, 'Amérique du Sud'), (8, 'Océanie');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (9, 'Quelle est la monnaie officielle du Japon ?', 2, 1);
INSERT INTO question_options (question_id, options) VALUES (9, 'Yuan'), (9, 'Won'), (9, 'Yen'), (9, 'Ringgit');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (10, 'Quel pays possède la plus longue frontière avec la France ?', 3, 1);
INSERT INTO question_options (question_id, options) VALUES (10, 'Espagne'), (10, 'Allemagne'), (10, 'Belgique'), (10, 'Brésil');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (11, 'Quelle est la capitale de l''Australie ?', 2, 1);
INSERT INTO question_options (question_id, options) VALUES (11, 'Sydney'), (11, 'Melbourne'), (11, 'Canberra'), (11, 'Perth');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (12, 'Quel est le point le plus élevé de la Terre ?', 0, 1);
INSERT INTO question_options (question_id, options) VALUES (12, 'Mont Everest'), (12, 'K2'), (12, 'Mont Blanc'), (12, 'Kilimandjaro');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (13, 'Quel pays est surnommé l''Hexagone ?', 1, 1);
INSERT INTO question_options (question_id, options) VALUES (13, 'Italie'), (13, 'France'), (13, 'Espagne'), (13, 'Belgique');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (14, 'Quel est le plus grand lac d''Afrique ?', 2, 1);
INSERT INTO question_options (question_id, options) VALUES (14, 'Lac Tanganyika'), (14, 'Lac Malawi'), (14, 'Lac Victoria'), (14, 'Lac Tchad');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (15, 'Dans quelle ville se trouve le Colisée ?', 3, 1);
INSERT INTO question_options (question_id, options) VALUES (15, 'Athènes'), (15, 'Naples'), (15, 'Milan'), (15, 'Rome');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (16, 'Quel pays a le plus d''habitants au monde ?', 1, 1);
INSERT INTO question_options (question_id, options) VALUES (16, 'Chine'), (16, 'Inde'), (16, 'USA'), (16, 'Indonésie');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (17, 'Quelle mer borde la ville de Marseille ?', 0, 1);
INSERT INTO question_options (question_id, options) VALUES (17, 'Méditerranée'), (17, 'Mer Rouge'), (17, 'Mer Noire'), (17, 'Mer Morte');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (18, 'Quelle est la capitale de la Turquie ?', 1, 1);
INSERT INTO question_options (question_id, options) VALUES (18, 'Istanbul'), (18, 'Ankara'), (18, 'Izmir'), (18, 'Antalya');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (19, 'Quel pays possède le plus d''îles au monde ?', 2, 1);
INSERT INTO question_options (question_id, options) VALUES (19, 'Philippines'), (19, 'Indonésie'), (19, 'Suède'), (19, 'Norvège');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (20, 'Quel fleuve passe par Paris ?', 0, 1);
INSERT INTO question_options (question_id, options) VALUES (20, 'La Seine'), (20, 'La Loire'), (20, 'Le Rhône'), (20, 'La Garonne');

-- =============================================================================
-- SCIENCE (ID 21-40)
-- =============================================================================
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (21, 'Quel gaz les plantes absorbent-elles ?', 1, 2);
INSERT INTO question_options (question_id, options) VALUES (21, 'Oxygène'), (21, 'Dioxyde de carbone'), (21, 'Azote'), (21, 'Hydrogène');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (22, 'Combien de planètes dans le système solaire ?', 2, 2);
INSERT INTO question_options (question_id, options) VALUES (22, '7'), (22, '9'), (22, '8'), (22, '10');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (23, 'L''organe le plus lourd du corps ?', 1, 2);
INSERT INTO question_options (question_id, options) VALUES (23, 'Cerveau'), (23, 'Foie'), (23, 'Cœur'), (23, 'Peau');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (24, 'Planète surnommée la planète rouge ?', 0, 2);
INSERT INTO question_options (question_id, options) VALUES (24, 'Mars'), (24, 'Vénus'), (24, 'Jupiter'), (24, 'Mercure');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (25, 'Symbole chimique de l''eau ?', 2, 2);
INSERT INTO question_options (question_id, options) VALUES (25, 'CO2'), (25, 'NaCl'), (25, 'H2O'), (25, 'O2');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (26, 'Qui a découvert la gravité ?', 1, 2);
INSERT INTO question_options (question_id, options) VALUES (26, 'Einstein'), (26, 'Newton'), (26, 'Galilée'), (26, 'Tesla');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (27, 'Métal liquide à température ambiante ?', 1, 2);
INSERT INTO question_options (question_id, options) VALUES (27, 'Fer'), (27, 'Mercure'), (27, 'Or'), (27, 'Plomb');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (28, 'Nombre de dents d''un adulte ?', 2, 2);
INSERT INTO question_options (question_id, options) VALUES (28, '28'), (28, '30'), (28, '32'), (28, '34');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (29, 'Gaz le plus abondant dans l''air ?', 0, 2);
INSERT INTO question_options (question_id, options) VALUES (29, 'Azote'), (29, 'Oxygène'), (29, 'Argon'), (29, 'CO2');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (30, 'Unité de mesure de la tension ?', 1, 2);
INSERT INTO question_options (question_id, options) VALUES (30, 'Ampère'), (30, 'Volt'), (30, 'Watt'), (30, 'Ohm');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (31, 'Quelle vitamine est produite par le soleil ?', 3, 2);
INSERT INTO question_options (question_id, options) VALUES (31, 'Vitamine A'), (31, 'Vitamine B'), (31, 'Vitamine C'), (31, 'Vitamine D');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (32, 'Quelle est la planète la plus proche du Soleil ?', 0, 2);
INSERT INTO question_options (question_id, options) VALUES (32, 'Mercure'), (32, 'Vénus'), (32, 'Terre'), (32, 'Mars');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (33, 'Quelle est la plus grande planète du système solaire ?', 1, 2);
INSERT INTO question_options (question_id, options) VALUES (33, 'Saturne'), (33, 'Jupiter'), (33, 'Neptune'), (33, 'Uranus');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (34, 'De quoi sont faits les diamants ?', 2, 2);
INSERT INTO question_options (question_id, options) VALUES (34, 'Or'), (34, 'Argent'), (34, 'Carbone'), (34, 'Quartz');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (35, 'Quel est l''élément le plus léger ?', 0, 2);
INSERT INTO question_options (question_id, options) VALUES (35, 'Hydrogène'), (35, 'Hélium'), (35, 'Lithium'), (35, 'Oxygène');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (36, 'Qui a inventé l''ampoule électrique ?', 1, 2);
INSERT INTO question_options (question_id, options) VALUES (36, 'Graham Bell'), (36, 'Thomas Edison'), (36, 'Nikola Tesla'), (36, 'James Watt');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (37, 'Quelle est la température d''ébullition de l''eau ?', 2, 2);
INSERT INTO question_options (question_id, options) VALUES (37, '50°C'), (37, '90°C'), (37, '100°C'), (37, '120°C');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (38, 'Quel scientifique a découvert la pénicilline ?', 3, 2);
INSERT INTO question_options (question_id, options) VALUES (38, 'Pasteur'), (38, 'Curie'), (38, 'Darwin'), (38, 'Fleming');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (39, 'Combien d''os a un corps humain adulte ?', 1, 2);
INSERT INTO question_options (question_id, options) VALUES (39, '106'), (39, '206'), (39, '306'), (39, '406');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (40, 'Quelle est la partie centrale d''un atome ?', 0, 2);
INSERT INTO question_options (question_id, options) VALUES (40, 'Le noyau'), (40, 'L''électron'), (40, 'Le neutron'), (40, 'Le proton');

-- =============================================================================
-- HISTOIRE (ID 41-60)
-- =============================================================================
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (41, 'Année de la Révolution Française ?', 1, 3);
INSERT INTO question_options (question_id, options) VALUES (41, '1776'), (41, '1789'), (41, '1804'), (41, '1792');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (42, 'Empereur romain tué par Brutus ?', 0, 3);
INSERT INTO question_options (question_id, options) VALUES (42, 'Jules César'), (42, 'Néron'), (42, 'Auguste'), (42, 'Caligula');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (43, 'Premier président des USA ?', 2, 3);
INSERT INTO question_options (question_id, options) VALUES (43, 'Jefferson'), (43, 'Lincoln'), (43, 'Washington'), (43, 'Adams');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (44, 'Début 2nde Guerre Mondiale ?', 0, 3);
INSERT INTO question_options (question_id, options) VALUES (44, '1939'), (44, '1914'), (44, '1941'), (44, '1945');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (45, 'Reine d''Égypte célèbre ?', 3, 3);
INSERT INTO question_options (question_id, options) VALUES (45, 'Victoria'), (45, 'Élisabeth'), (45, 'Marie-Antoinette'), (45, 'Cléopâtre');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (46, 'Découverte de l''Amérique (an) ?', 1, 3);
INSERT INTO question_options (question_id, options) VALUES (46, '1482'), (46, '1492'), (46, '1502'), (46, '1472');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (47, 'Qui a construit les pyramides ?', 0, 3);
INSERT INTO question_options (question_id, options) VALUES (47, 'Égyptiens'), (47, 'Mayas'), (47, 'Aztèques'), (47, 'Romains');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (48, 'Pays ayant offert la Stat. de la Liberté ?', 2, 3);
INSERT INTO question_options (question_id, options) VALUES (48, 'UK'), (48, 'Espagne'), (48, 'France'), (48, 'Italie');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (49, 'Vrai nom du "Che" ?', 1, 3);
INSERT INTO question_options (question_id, options) VALUES (49, 'Fidel'), (49, 'Ernesto'), (49, 'Simon'), (49, 'Raul');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (50, 'Époque de Jeanne d''Arc ?', 3, 3);
INSERT INTO question_options (question_id, options) VALUES (50, 'Antiquité'), (50, 'Renaissance'), (50, 'Moderne'), (50, 'Moyen Âge');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (51, 'Qui était Napoléon Bonaparte ?', 1, 3);
INSERT INTO question_options (question_id, options) VALUES (51, 'Un roi'), (51, 'Un empereur'), (51, 'Un président'), (51, 'Un pape');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (52, 'Quel mur est tombé en 1989 ?', 2, 3);
INSERT INTO question_options (question_id, options) VALUES (52, 'Mur de Chine'), (52, 'Mur de Jérusalem'), (52, 'Mur de Berlin'), (52, 'Mur de l''Atlantique');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (53, 'Qui a peint la Joconde ?', 0, 3);
INSERT INTO question_options (question_id, options) VALUES (53, 'De Vinci'), (53, 'Picasso'), (53, 'Van Gogh'), (53, 'Monet');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (54, 'Quel pays a été dirigé par les Tsars ?', 3, 3);
INSERT INTO question_options (question_id, options) VALUES (54, 'France'), (54, 'Allemagne'), (54, 'Pologne'), (54, 'Russie');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (55, 'En quel siècle a vécu Louis XIV ?', 1, 3);
INSERT INTO question_options (question_id, options) VALUES (55, '16ème'), (55, '17ème'), (55, '18ème'), (55, '19ème');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (56, 'Quel explorateur a fait le tour du monde en premier ?', 2, 3);
INSERT INTO question_options (question_id, options) VALUES (56, 'Colomb'), (56, 'Vasco de Gama'), (56, 'Magellan'), (56, 'Cook');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (57, 'Quelle cité antique a été ensevelie par le Vésuve ?', 0, 3);
INSERT INTO question_options (question_id, options) VALUES (57, 'Pompéi'), (57, 'Troie'), (57, 'Spartes'), (57, 'Carthage');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (58, 'Quel pays a inventé la démocratie ?', 1, 3);
INSERT INTO question_options (question_id, options) VALUES (58, 'Égypte'), (58, 'Grèce'), (58, 'Rome'), (58, 'Chine');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (59, 'Qui était Nelson Mandela ?', 2, 3);
INSERT INTO question_options (question_id, options) VALUES (59, 'Un chanteur'), (59, 'Un boxeur'), (59, 'Un président'), (59, 'Un explorateur');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (60, 'Quelle était la capitale de l''Empire romain ?', 3, 3);
INSERT INTO question_options (question_id, options) VALUES (60, 'Athènes'), (60, 'Paris'), (60, 'Constantinople'), (60, 'Rome');

-- =============================================================================
-- CINÉMA (ID 61-80)
-- =============================================================================
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (61, 'Réalisateur d''Inception ?', 3, 4);
INSERT INTO question_options (question_id, options) VALUES (61, 'Spielberg'), (61, 'Tarantino'), (61, 'Scorsese'), (61, 'Nolan');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (62, 'Record d''Oscars (film) ?', 0, 4);
INSERT INTO question_options (question_id, options) VALUES (62, 'Titanic'), (62, 'Avatar'), (62, 'Forrest Gump'), (62, 'Le Parrain');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (63, 'Acteur d''Iron Man ?', 0, 4);
INSERT INTO question_options (question_id, options) VALUES (63, 'Robert Downey Jr.'), (63, 'Evans'), (63, 'Ruffalo'), (63, 'Hemsworth');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (64, 'Réalisateur Jurassic Park ?', 1, 4);
INSERT INTO question_options (question_id, options) VALUES (64, 'Lucas'), (64, 'Spielberg'), (64, 'Cameron'), (64, 'Scott');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (65, 'Ville de Ratatouille ?', 2, 4);
INSERT INTO question_options (question_id, options) VALUES (65, 'Londres'), (65, 'Rome'), (65, 'Paris'), (65, 'New York');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (66, 'Robot jaune Transformers ?', 3, 4);
INSERT INTO question_options (question_id, options) VALUES (66, 'Optimus'), (66, 'Megatron'), (66, 'Starscream'), (66, 'Bumblebee');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (67, 'Nombre films Star Wars trilogie orig. ?', 0, 4);
INSERT INTO question_options (question_id, options) VALUES (67, '3'), (67, '6'), (67, '9'), (67, '4');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (68, 'Voix Génie Aladdin (1992) ?', 1, 4);
INSERT INTO question_options (question_id, options) VALUES (68, 'Hanks'), (68, 'Robin Williams'), (68, 'Murphy'), (68, 'Will Smith');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (69, 'Film avec la poupée Chucky ?', 2, 4);
INSERT INTO question_options (question_id, options) VALUES (69, 'Halloween'), (69, 'Scream'), (69, 'Child''s Play'), (69, 'Annabelle');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (70, 'Actrice de Hermione Granger ?', 3, 4);
INSERT INTO question_options (question_id, options) VALUES (70, 'Lawrence'), (70, 'Scarlett'), (70, 'Hathaway'), (70, 'Emma Watson');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (71, 'Comment s''appelle l''ogre vert de Dreamworks ?', 0, 4);
INSERT INTO question_options (question_id, options) VALUES (71, 'Shrek'), (71, 'Fiona'), (71, 'L''Âne'), (71, 'Bourriquet');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (72, 'Quel acteur joue Jack dans Titanic ?', 1, 4);
INSERT INTO question_options (question_id, options) VALUES (72, 'Brad Pitt'), (72, 'DiCaprio'), (72, 'Johnny Depp'), (72, 'Tom Cruise');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (73, 'Quel est le nom du lion dans Narnia ?', 2, 4);
INSERT INTO question_options (question_id, options) VALUES (73, 'Simba'), (73, 'Mufasa'), (73, 'Aslan'), (73, 'Alex');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (74, 'Quel film se passe sur la planète Pandora ?', 3, 4);
INSERT INTO question_options (question_id, options) VALUES (74, 'Star Wars'), (74, 'Star Trek'), (74, 'Dune'), (74, 'Avatar');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (75, 'Qui est le maître de Luke Skywalker ?', 1, 4);
INSERT INTO question_options (question_id, options) VALUES (75, 'Vador'), (75, 'Yoda'), (75, 'Solo'), (75, 'Palpatine');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (76, 'Dans quel film trouve-t-on la ville de Gotham ?', 0, 4);
INSERT INTO question_options (question_id, options) VALUES (76, 'Batman'), (76, 'Superman'), (76, 'Spider-Man'), (76, 'Iron Man');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (77, 'Quel acteur incarne James Bond le plus souvent ?', 2, 4);
INSERT INTO question_options (question_id, options) VALUES (77, 'Daniel Craig'), (77, 'Sean Connery'), (77, 'Roger Moore'), (77, 'Pierce Brosnan');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (78, 'Quel est le premier long-métrage de Disney ?', 3, 4);
INSERT INTO question_options (question_id, options) VALUES (78, 'Bambi'), (78, 'Cendrillon'), (78, 'Pinocchio'), (78, 'Blanche-Neige');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (79, 'Qui a réalisé Pulp Fiction ?', 1, 4);
INSERT INTO question_options (question_id, options) VALUES (79, 'Spielberg'), (79, 'Tarantino'), (79, 'Nolan'), (79, 'Fincher');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (80, 'Quel film d''animation suit un poisson clown ?', 2, 4);
INSERT INTO question_options (question_id, options) VALUES (80, 'Cars'), (80, 'Shrek'), (80, 'Le Monde de Nemo'), (80, 'Toy Story');

-- =============================================================================
-- SPORT (ID 81-100)
-- =============================================================================
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (81, 'Vainqueur Coupe Monde Foot 2022 ?', 2, 5);
INSERT INTO question_options (question_id, options) VALUES (81, 'France'), (81, 'Brésil'), (81, 'Argentine'), (81, 'Croatie');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (82, 'Joueurs basket sur terrain ?', 1, 5);
INSERT INTO question_options (question_id, options) VALUES (82, '6'), (82, '5'), (82, '7'), (82, '11');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (83, 'Joueurs foot sur terrain ?', 0, 5);
INSERT INTO question_options (question_id, options) VALUES (83, '11'), (83, '10'), (83, '12'), (83, '9');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (84, 'Cycliste 5 fois Tour de France ?', 1, 5);
INSERT INTO question_options (question_id, options) VALUES (84, 'Alaphilippe'), (84, 'Merckx'), (84, 'Armstrong'), (84, 'Froome');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (85, 'Sport avec un palet (puck) ?', 2, 5);
INSERT INTO question_options (question_id, options) VALUES (85, 'Lacrosse'), (85, 'Handball'), (85, 'Hockey sur glace'), (85, 'Water-polo');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (86, 'Recordman 100m ?', 3, 5);
INSERT INTO question_options (question_id, options) VALUES (86, 'Lewis'), (86, 'Gay'), (86, 'Blake'), (86, 'Bolt');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (87, 'Ville JO 2024 ?', 0, 5);
INSERT INTO question_options (question_id, options) VALUES (87, 'Paris'), (87, 'Londres'), (87, 'Tokyo'), (87, 'LA');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (88, 'Score zéro au tennis ?', 1, 5);
INSERT INTO question_options (question_id, options) VALUES (88, 'Null'), (88, 'Love'), (88, 'Zero'), (88, 'Nada');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (89, 'Pays d''origine du judo ?', 2, 5);
INSERT INTO question_options (question_id, options) VALUES (89, 'Chine'), (89, 'Corée'), (89, 'Japon'), (89, 'Thaïlande');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (90, 'Équipe rugby Nouvelle-Zélande ?', 3, 5);
INSERT INTO question_options (question_id, options) VALUES (90, 'Springboks'), (90, 'Wallabies'), (90, 'XV de la Rose'), (90, 'All Blacks');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (91, 'Combien de sets faut-il gagner pour remporter un match de tennis masculin en Grand Chelem ?', 2, 5);
INSERT INTO question_options (question_id, options) VALUES (91, '2'), (91, '4'), (91, '3'), (91, '5');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (92, 'Dans quel pays a eu lieu la première Coupe du Monde de football en 1930 ?', 0, 5);
INSERT INTO question_options (question_id, options) VALUES (92, 'Uruguay'), (92, 'Brésil'), (92, 'Italie'), (92, 'France');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (93, 'Quel est le surnom de l''équipe de France de football ?', 1, 5);
INSERT INTO question_options (question_id, options) VALUES (93, 'Les Lions'), (93, 'Les Bleus'), (93, 'Les Coqs'), (93, 'Les Aigles');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (94, 'Quelle est la distance d''un marathon ?', 2, 5);
INSERT INTO question_options (question_id, options) VALUES (94, '21,1 km'), (94, '40 km'), (94, '42,195 km'), (94, '45 km');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (95, 'Quel est le sport de Michael Jordan ?', 3, 5);
INSERT INTO question_options (question_id, options) VALUES (95, 'Baseball'), (95, 'Football'), (95, 'Golf'), (95, 'Basketball');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (96, 'Combien de points vaut un essai au rugby à XV ?', 0, 5);
INSERT INTO question_options (question_id, options) VALUES (96, '5'), (96, '3'), (96, '7'), (96, '2');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (97, 'Quel est le nom du stade du Real Madrid ?', 1, 5);
INSERT INTO question_options (question_id, options) VALUES (97, 'Camp Nou'), (97, 'Santiago Bernabéu'), (97, 'Old Trafford'), (97, 'San Siro');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (98, 'Quel nageur détient le record du nombre de médailles d''or olympiques ?', 2, 5);
INSERT INTO question_options (question_id, options) VALUES (98, 'Ian Thorpe'), (98, 'Mark Spitz'), (98, 'Michael Phelps'), (98, 'Florent Manaudou');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (99, 'Quelle couleur de maillot porte le leader du classement par points au Tour de France ?', 3, 5);
INSERT INTO question_options (question_id, options) VALUES (99, 'Jaune'), (99, 'Blanc à pois rouges'), (99, 'Blanc'), (99, 'Vert');
INSERT INTO question (id, text, correct_option_index, category_id) VALUES (100, 'Quel sport se pratique à Wimbledon ?', 0, 5);
INSERT INTO question_options (question_id, options) VALUES (100, 'Tennis'), (100, 'Golf'), (100, 'Cricket'), (100, 'Rugby');