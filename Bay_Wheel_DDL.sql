
CREATE DATABASE IF NOT EXISTS sf_baywheels;
USE sf_baywheels;


-- 1. DIM_ZIP
CREATE TABLE dim_zip (
    zip        VARCHAR(20) NOT NULL,
    po_name    VARCHAR(255),
    state      VARCHAR(50),
    area       DOUBLE,
    length     DOUBLE,
    geo        GEOMETRY,
    CONSTRAINT pk_dim_zip PRIMARY KEY (zip)
) ENGINE = InnoDB;

-- 2. DIM_DATE
CREATE TABLE dim_date (
    date_key      BIGINT       NOT NULL,
    full_date     DATE         NOT NULL,
    year          INT          NOT NULL,
    quarter       TINYINT      NOT NULL,
    month         TINYINT      NOT NULL,
    month_name    VARCHAR(20)  NOT NULL,
    day_of_month  TINYINT      NOT NULL,
    day_of_week   TINYINT      NOT NULL,
    day_name      VARCHAR(20)  NOT NULL,
    CONSTRAINT pk_dim_date PRIMARY KEY (date_key)
) ENGINE = InnoDB;

-- 3. DIM_AQI
CREATE TABLE dim_aqi (
    aqi_key                 BIGINT,
    daily_aqi_value         BIGINT,
    daily_mean_pm25_conc    DECIMAL(38,1),
    date_key                BIGINT,
    CONSTRAINT pk_dim_aqi  PRIMARY KEY (aqi_key),
    CONSTRAINT fk_aqi_date FOREIGN KEY (date_key)
        REFERENCES dim_date (date_key)
) ENGINE = InnoDB;

-- 4. DIM_BART
CREATE TABLE dim_bart (
    bart_key     BIGINT,
    station_name VARCHAR(255),
    latitude     DECIMAL(10,6),
    longitude    DECIMAL(10,6),
    zip_code     VARCHAR(20),
    CONSTRAINT pk_dim_bart PRIMARY KEY (bart_key),
    CONSTRAINT fk_bart_zip FOREIGN KEY (zip_code)
        REFERENCES dim_zip (zip)
) ENGINE = InnoDB;

-- 5. DIM_BUS
CREATE TABLE dim_bus (
    bus_key      BIGINT,
    station_name VARCHAR(255),
    latitude     DECIMAL(10,6),
    longitude    DECIMAL(10,6),
    zip_code     VARCHAR(20),
    CONSTRAINT pk_dim_bus PRIMARY KEY (bus_key),
    CONSTRAINT fk_bus_zip FOREIGN KEY (zip_code)
        REFERENCES dim_zip (zip)
) ENGINE = InnoDB;

-- 6. DIM_BUSINESS
CREATE TABLE dim_business (
    uniqueid                VARCHAR(64)  NOT NULL,
    business_account_number BIGINT,
    ownership_name          VARCHAR(255),
    dba_name                VARCHAR(255),
    city                    VARCHAR(100),
    state                   VARCHAR(50),
    business_location       VARCHAR(500),
    zip_code                VARCHAR(20),
    CONSTRAINT pk_dim_business PRIMARY KEY (uniqueid),
    CONSTRAINT fk_business_zip FOREIGN KEY (zip_code)
        REFERENCES dim_zip (zip)
) ENGINE = InnoDB;

-- 7. DIM_FOOD
CREATE TABLE dim_food (
    uniqueid                VARCHAR(64)  NOT NULL,
    business_account_number BIGINT,
    ownership_name          VARCHAR(255),
    dba_name                VARCHAR(255),
    city                    VARCHAR(100),
    state                   VARCHAR(50),
    business_location       VARCHAR(500),
    zip_code                VARCHAR(20),
    CONSTRAINT pk_dim_food PRIMARY KEY (uniqueid),
    CONSTRAINT fk_food_zip FOREIGN KEY (zip_code)
        REFERENCES dim_zip (zip)
) ENGINE = InnoDB;

-- 8. DIM_ENTERTAINMENT
CREATE TABLE dim_entertainment (
    entertainment_key   BIGINT,
    permit_number       BIGINT,
    dba_name            VARCHAR(255),
    license_type        VARCHAR(255),
    permit_status       VARCHAR(255),
    city                VARCHAR(100),
    state               VARCHAR(50),
    zip_code            VARCHAR(20),
    police_district     VARCHAR(255),
    supervisor_district INT,
    CONSTRAINT pk_dim_entertainment PRIMARY KEY (entertainment_key),
    CONSTRAINT fk_entertainment_zip FOREIGN KEY (zip_code)
        REFERENCES dim_zip (zip)
) ENGINE = InnoDB;

-- 9. DIM_CRIME
CREATE TABLE dim_crime (
    crime_key         BIGINT,
    incident_id       BIGINT,
    incident_datetime VARCHAR(255),
    date_key          BIGINT,
    incident_category VARCHAR(255),
    point             VARCHAR(255),
    police_district   VARCHAR(255),
    zip_code          VARCHAR(20),
    CONSTRAINT pk_dim_crime PRIMARY KEY (crime_key),
    CONSTRAINT fk_crime_zip FOREIGN KEY (zip_code)
        REFERENCES dim_zip (zip),
    CONSTRAINT fk_crime_date FOREIGN KEY (date_key)
        REFERENCES dim_date (date_key)
) ENGINE = InnoDB;

-- 10. DIM_SLOPES
CREATE TABLE dim_slopes (
    slope_key   BIGINT,
    the_geom    VARCHAR(255),
    provision1  VARCHAR(255),
    CONSTRAINT pk_dim_slopes PRIMARY KEY (slope_key)
) ENGINE = InnoDB;

-- 11. DIM_ZONING
CREATE TABLE dim_zoning (
    zoning_key    BIGINT,
    district_name VARCHAR(255),
    gen           VARCHAR(255),
    geo           GEOMETRY,
    the_geom      VARCHAR(255),
    CONSTRAINT pk_dim_zoning PRIMARY KEY (zoning_key)
) ENGINE = InnoDB;

-- 12. DIM_STATION
CREATE TABLE dim_station (
    station_id   VARCHAR(50) NOT NULL,
    station_name VARCHAR(255),
    station_lat  DECIMAL(18,15),
    station_lng  DECIMAL(18,15),
    zip_code     VARCHAR(20),
    CONSTRAINT pk_dim_station PRIMARY KEY (station_id),
    CONSTRAINT fk_station_zip FOREIGN KEY (zip_code)
        REFERENCES dim_zip (zip)
) ENGINE = InnoDB;

-- 13. DIM_WEATHER
CREATE TABLE dim_weather (
    date_key                  BIGINT,
    precipitation             DECIMAL(38,2),
    max_temperature           INT,
    min_temperature           INT,
    temperature_at_observation INT,
    CONSTRAINT pk_dim_weather PRIMARY KEY (date_key),
    CONSTRAINT fk_weather_date FOREIGN KEY (date_key)
        REFERENCES dim_date (date_key)
) ENGINE = InnoDB;

-- 14. FACT_TRIP
CREATE TABLE fact_trip (
    ride_id          VARCHAR(100) NOT NULL,
    rideable_type    VARCHAR(50),
    started_at       DATETIME,
    ended_at         DATETIME,
    start_station_id VARCHAR(50),
    end_station_id   VARCHAR(50),
    member_casual    VARCHAR(50),
    start_date_key   BIGINT,
    end_date_key     BIGINT,
    CONSTRAINT pk_fact_trip PRIMARY KEY (ride_id),
    CONSTRAINT fk_trip_start_date FOREIGN KEY (start_date_key)
        REFERENCES dim_date (date_key),
    CONSTRAINT fk_trip_end_date FOREIGN KEY (end_date_key)
        REFERENCES dim_date (date_key),
    CONSTRAINT fk_trip_start_station FOREIGN KEY (start_station_id)
        REFERENCES dim_station (station_id),
    CONSTRAINT fk_trip_end_station FOREIGN KEY (end_station_id)
        REFERENCES dim_station (station_id)
) ENGINE = InnoDB;
