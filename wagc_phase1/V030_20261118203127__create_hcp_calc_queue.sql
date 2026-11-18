-- Handicap Calculation Queue for persistent request processing across restarts  
CREATE TABLE IF NOT EXISTS gs_handicap_calculation_queue (  
    id BIGINT AUTO_INCREMENT PRIMARY KEY,  
    fk_player INT NOT NULL,  
    for_date DATE NOT NULL,  
    calculate_next_day CHAR(1) NOT NULL DEFAULT 'N',  
    immediate CHAR(1) NOT NULL DEFAULT 'N',  
    created_at DATETIME NULL,  
    CONSTRAINT uq_hcalc_queue_player_date UNIQUE (fk_player, for_date)  
);  