
  
ALTER TABLE gs_handicap_system ADD COLUMN is_custom CHAR(1) NOT NULL DEFAULT 'N' CHECK ( is_custom IN ('Y', 'N') );  
ALTER TABLE gs_handicap_system ADD COLUMN fk_partner varchar(30);  
ALTER TABLE gs_handicap_system ADD COLUMN fk_club bigint(20);  
ALTER TABLE gs_handicap_system ADD COLUMN system_type varchar(10);  
    ALTER TABLE gs_handicap_system ADD CONSTRAINT fk_handicap_system_ref_partner FOREIGN KEY (fk_partner) REFERENCES gs_discount_company (id) ON UPDATE Cascade ON DELETE Cascade;  
ALTER TABLE gs_handicap_system ADD CONSTRAINT fk_handicap_system_ref_club FOREIGN KEY (fk_club) REFERENCES gs_club (id) ON UPDATE Cascade ON DELETE Cascade;  
  
  
-- Handicap System Related Changes & Handicap/Idx for T-Booking  
SET FOREIGN_KEY_CHECKS = 0;  
  
ALTER TABLE gs_tee_time_booking_player ADD COLUMN handicap_index decimal(6,1);  
ALTER TABLE gs_tee_time_booking_player ADD COLUMN handicap smallint;  
ALTER TABLE gs_tee_time_booking_player ADD COLUMN handicap_system varchar(10);  
-- 2. Execute both the column addition and the foreign key in a SINGLE pass  
ALTER TABLE gs_tee_time_booking_player  
    ADD COLUMN fk_tee_box BIGINT(20),  
    ADD CONSTRAINT fk_tee_time_booking_player_ref_tbox  
        FOREIGN KEY (fk_tee_box) REFERENCES gs_tee_box (id)  
            ON UPDATE CASCADE  
            ON DELETE SET NULL;  
  
-- 3. Re-enable foreign key checks immediately  
SET FOREIGN_KEY_CHECKS = 1;  
  
  
  
START TRANSACTION ;  
-- 1. Remove duplicate rows keeping the newest id  
DELETE p1  
FROM gs_player_handicap_index p1  
         JOIN gs_player_handicap_index p2  
              ON p1.fk_player = p2.fk_player  
                  AND p1.fk_handicap_system = p2.fk_handicap_system  
                  AND p1.handicap_index_date = p2.handicap_index_date  
                  AND p1.id < p2.id;  
  
-- 2. Verify deletion count in output, then commit  
COMMIT;  
  
ALTER TABLE gs_player_handicap_index DROP INDEX idx_pidx_1;  
CREATE UNIQUE INDEX idx_pidx_1  
    ON gs_player_handicap_index (fk_player, fk_handicap_system, handicap_index_date);  
  
-- Partner Record For Club  
ALTER TABLE gs_discount_company ADD COLUMN fk_club bigint(20);  
ALTER TABLE gs_discount_company ADD CONSTRAINT fk_partner_ref_club FOREIGN KEY (fk_club) REFERENCES gs_club (id) ON UPDATE Cascade ON DELETE Set null;