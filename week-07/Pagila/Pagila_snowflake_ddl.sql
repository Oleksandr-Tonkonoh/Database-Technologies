CREATE TABLE sdim_actor (
    actor_id INT PRIMARY KEY,
    first_name VARCHAR(45),
    last_name VARCHAR(45),
    last_update DATETIME
);

CREATE TABLE sdim_language (
    language_id INT PRIMARY KEY,
    name VARCHAR(20),
    last_update DATETIME
);

CREATE TABLE dim_film (
    film_id INT PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    release_year YEAR,
    rental_duration SMALLINT,
    rental_rate DECIMAL(4,2),
    length SMALLINT,
    replacement_cost DECIMAL(5,2),
    rating DOUBLE,
    last_update DATETIME,
    special_features TEXT,
    revenue_projection DECIMAL(5,2),
    sdim_language_language_id INT,
    FOREIGN KEY (sdim_language_language_id) REFERENCES sdim_language(language_id)
);

CREATE TABLE actor_bridge (
    actor_id INT,
    film_id INT,
    last_update DATETIME,
    PRIMARY KEY (actor_id, film_id),
    FOREIGN KEY (actor_id) REFERENCES sdim_actor(actor_id),
    FOREIGN KEY (film_id) REFERENCES dim_film(film_id)
);

CREATE TABLE sdim_category (
    category_id INT PRIMARY KEY,
    name VARCHAR(25),
    last_update DATETIME
);

CREATE TABLE category_bridge (
    film_id INT,
    category_id INT,
    last_update DATETIME,
    PRIMARY KEY (film_id, category_id),
    FOREIGN KEY (film_id) REFERENCES dim_film(film_id),
    FOREIGN KEY (category_id) REFERENCES sdim_category(category_id)
);

CREATE TABLE sdim_customer_city (
    city_id INT PRIMARY KEY,
    city_name VARCHAR(45),
    last_update DATETIME
);

CREATE TABLE sdim_customer_country (
    country_id INT PRIMARY KEY,
    country_name VARCHAR(50),
    last_update DATETIME
);

CREATE TABLE sdim_customer_address (
    address_id INT PRIMARY KEY,
    address_name VARCHAR(50),
    district VARCHAR(50),
    postal_code VARCHAR(10),
    last_update DATETIME
);

CREATE TABLE dim_customer (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(45),
    last_name VARCHAR(45),
    active TINYINT,
    created_at DATE,
    last_update DATETIME,
    customer_city_id INT,
    customr_country_id INT,
    customers_address_id INT,
    FOREIGN KEY (customer_city_id) REFERENCES sdim_customer_city(city_id),
    FOREIGN KEY (customr_country_id) REFERENCES sdim_customer_country(country_id),
    FOREIGN KEY (customers_address_id) REFERENCES sdim_customer_address(address_id)
);

CREATE TABLE sdim_staff_city (
    city_id INT PRIMARY KEY,
    city_name VARCHAR(45),
    last_update DATETIME
);

CREATE TABLE sdim_staff_country (
    country_id INT PRIMARY KEY,
    country_name VARCHAR(50),
    last_update DATETIME
);

CREATE TABLE sdim_staff_address (
    address_id INT PRIMARY KEY,
    address_name VARCHAR(50),
    district VARCHAR(50),
    postal_code VARCHAR(10),
    last_update DATETIME
);

CREATE TABLE dim_staff (
    staff_id INT PRIMARY KEY,
    first_name VARCHAR(45),
    last_name VARCHAR(50),
    last_update DATETIME,
    staff_city_id INT,
    staff_country_id INT,
    staff_address_id INT,
    FOREIGN KEY (staff_city_id) REFERENCES sdim_staff_city(city_id),
    FOREIGN KEY (staff_country_id) REFERENCES sdim_staff_country(country_id),
    FOREIGN KEY (staff_address_id) REFERENCES sdim_staff_address(address_id)
);

CREATE TABLE sdim_store_city (
    city_id INT PRIMARY KEY,
    city_name VARCHAR(45),
    last_update DATETIME
);

CREATE TABLE sdim_store_country (
    country_id INT PRIMARY KEY,
    country_name VARCHAR(50),
    last_update DATETIME
);

CREATE TABLE sdim_store_address (
    address_id INT PRIMARY KEY,
    address_name VARCHAR(50),
    district VARCHAR(50),
    postal_code VARCHAR(10),
    last_update DATETIME
);

CREATE TABLE dim_store (
    store_id INT PRIMARY KEY,
    last_update DATETIME,
    store_city_id INT,
    store_country_id INT,
    store_address_id INT,
    FOREIGN KEY (store_city_id) REFERENCES sdim_store_city(city_id),
    FOREIGN KEY (store_country_id) REFERENCES sdim_store_country(country_id),
    FOREIGN KEY (store_address_id) REFERENCES sdim_store_address(address_id)
);

CREATE TABLE dim_inventory (
    inventory_id INT PRIMARY KEY,
    last_update DATETIME
);

CREATE TABLE sdim_hour (
    hour_id INT PRIMARY KEY,
    hour INT,
    hour12 INT
);

CREATE TABLE sdim_part_of_day (
    part_of_day_id INT PRIMARY KEY,
    part_of_day VARCHAR(45)
);

CREATE TABLE dim_time (
    time_id INT PRIMARY KEY,
    hour_id INT,
    part_of_day_id INT,
    FOREIGN KEY (hour_id) REFERENCES sdim_hour(hour_id),
    FOREIGN KEY (part_of_day_id) REFERENCES sdim_part_of_day(part_of_day_id)
);

CREATE TABLE sdim_day (
    day_id INT PRIMARY KEY,
    day INT,
    day_of_week VARCHAR(45)
);

CREATE TABLE sdim_month (
    month_id INT PRIMARY KEY,
    month INT,
    month_name VARCHAR(45)
);

CREATE TABLE sdim_quarter (
    quarter_id INT PRIMARY KEY,
    quarter INT,
    quarter_name VARCHAR(45)
);

CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    week INT,
    year INT,
    day_id INT,
    month_id INT,
    quarter_id INT,
    FOREIGN KEY (day_id) REFERENCES sdim_day(day_id),
    FOREIGN KEY (month_id) REFERENCES sdim_month(month_id),
    FOREIGN KEY (quarter_id) REFERENCES sdim_quarter(quarter_id)
);

CREATE TABLE fact_rental (
    rental_id INT PRIMARY KEY,
    dim_film_film_id INT,
    dim_inventory_inventory_id INT,
    dim_customer_customer_id INT,
    dim_staff_staff_id INT,
    dim_store_store_id INT,
    rental_start_date_id INT,
    rental_end_date_id INT,
    rental_start_time_id INT,
    rental_end_time_id INT,
    FOREIGN KEY (dim_film_film_id) REFERENCES dim_film(film_id),
    FOREIGN KEY (dim_inventory_inventory_id) REFERENCES dim_inventory(inventory_id),
    FOREIGN KEY (dim_customer_customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (dim_staff_staff_id) REFERENCES dim_staff(staff_id),
    FOREIGN KEY (dim_store_store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (rental_start_date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (rental_end_date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (rental_start_time_id) REFERENCES dim_time(time_id),
    FOREIGN KEY (rental_end_time_id) REFERENCES dim_time(time_id)
);