ALTER TABLE gs_competition_prize ADD COLUMN fk_competition_team bigint;  
ALTER TABLE gs_competition_prize ADD CONSTRAINT fk_comp_prize_ref_comp_team  
    FOREIGN KEY (fk_competition_team) REFERENCES gs_competition_team (id)  
    ON UPDATE Cascade ON DELETE Set null;