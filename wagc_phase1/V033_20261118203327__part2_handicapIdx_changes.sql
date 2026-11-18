

-- 13-Nov-2026  
CREATE TABLE gs_handicap_index_format (  
    id                int(10) NOT NULL AUTO_INCREMENT,  
    name              varchar(100) NOT NULL,  
    format_definition longtext,  
    created_by_club   bigint,  
    created_by_partner varchar(30),  
    CONSTRAINT pk_handicap_index_format  
        PRIMARY KEY (id)) ENGINE=InnoDB CHARACTER SET UTF8;  
  
ALTER TABLE gs_handicap_system ADD COLUMN fk_input_format INT(10);  
ALTER TABLE gs_handicap_system ADD CONSTRAINT fk_handicap_system_ref_format FOREIGN KEY (fk_input_format) REFERENCES gs_handicap_index_format (id) ON UPDATE Cascade ON DELETE Set null;  
  
  
ALTER TABLE gs_player_handicap_index ADD COLUMN mode_of_change CHAR(1) DEFAULT 'A' CHECK ( mode_of_change IN ('A', 'M', 'I') );  
ALTER TABLE gs_player_handicap_index ADD COLUMN import_instance_id INT(10);  
  
CREATE TABLE gs_handicap_index_import (  
    id                 INT AUTO_INCREMENT PRIMARY KEY,  
    fk_handicap_system VARCHAR(10) NOT NULL,  
    imported_at        DATETIME    NOT NULL,  
    file_url           VARCHAR(1024),  
    file_name          VARCHAR(255),  
    fk_imported_by     INT,  
    fk_club            BIGINT,  
    fk_partner         VARCHAR(100),  
    total_records      INT     DEFAULT 0,  
    total_new          INT     DEFAULT 0,  
    total_updated      INT     DEFAULT 0,  
    total_ignored      INT     DEFAULT 0,  
    total_error        INT     DEFAULT 0,  
    is_reversed        CHAR(1) DEFAULT 'N',  
    reversed_at        DATETIME,  
    fk_reversed_by     INT,  
    status             VARCHAR(30),  
    fk_import_format   INT  
) ENGINE = InnoDB DEFAULT CHARSET utf8mb3;  
  
-- Foreign key references  
ALTER TABLE gs_handicap_index_import  
    MODIFY fk_handicap_system VARCHAR(10) CHARACTER SET utf8mb3 NOT NULL;  
  
ALTER TABLE gs_handicap_index_import  
    ADD CONSTRAINT fk_hidx_imp_handicap_system FOREIGN KEY (fk_handicap_system) REFERENCES gs_handicap_system (id) ON UPDATE CASCADE ON DELETE RESTRICT;  
  
ALTER TABLE gs_handicap_index_import  
    ADD CONSTRAINT fk_hidx_imp_imported_by FOREIGN KEY (fk_imported_by) REFERENCES gs_authentication (id) ON UPDATE CASCADE ON DELETE SET NULL;  
  
ALTER TABLE gs_handicap_index_import  
    ADD CONSTRAINT fk_hidx_imp_reversed_by FOREIGN KEY (fk_reversed_by) REFERENCES gs_authentication (id) ON UPDATE CASCADE ON DELETE SET NULL;  
  
ALTER TABLE gs_handicap_index_import  
    ADD CONSTRAINT fk_hidx_imp_format FOREIGN KEY (fk_import_format) REFERENCES gs_handicap_index_format (id) ON UPDATE CASCADE ON DELETE SET NULL;  
  
ALTER TABLE gs_handicap_index_import  
    MODIFY fk_club BIGINT;  
  
ALTER TABLE gs_handicap_index_import  
    ADD CONSTRAINT fk_hidx_imp_club FOREIGN KEY (fk_club) REFERENCES gs_club (id) ON UPDATE CASCADE ON DELETE SET NULL;  
  
ALTER TABLE gs_handicap_index_import  
    ADD CONSTRAINT fk_hidx_imp_partner FOREIGN KEY (fk_partner) REFERENCES gs_discount_company (id) ON UPDATE CASCADE ON DELETE SET NULL;  
  
-- Indexes for active/recent import lookups and chronological ordering  
CREATE INDEX idx_hidx_imp_sys_date ON gs_handicap_index_import (fk_handicap_system, imported_at DESC);  
  
CREATE INDEX idx_hidx_imp_club ON gs_handicap_index_import (fk_club);  
  
CREATE INDEX idx_hidx_imp_partner ON gs_handicap_index_import (fk_partner);  
  
CREATE TABLE gs_handicap_index_import_record (  
    id                       BIGINT AUTO_INCREMENT PRIMARY KEY,  
    fk_import_instance       INT NOT NULL,  
    fk_player                INT,  
    effective_date           DATE,  
    player_email             VARCHAR(255),  
    club_membership_no       VARCHAR(50),  
    nhs_number               VARCHAR(50),  
    import_player_name       VARCHAR(255),  
    handicap_index           DECIMAL(10, 1),  
    previous_handicap_index  DECIMAL(10, 1),  
    previous_mode_of_change  VARCHAR(10),  
    previous_import_instance INT,  
    is_new_record            CHAR(1),  
    status                   VARCHAR(30),  
    error_message            VARCHAR(500),  
    CONSTRAINT fk_hidx_rec_import_instance FOREIGN KEY (fk_import_instance) REFERENCES gs_handicap_index_import (id) ON UPDATE CASCADE ON DELETE CASCADE  
) ENGINE = InnoDB  
  DEFAULT CHARSET = utf8mb3;  
  
CREATE INDEX idx_hidx_rec_instance ON gs_handicap_index_import_record (fk_import_instance);  
CREATE INDEX idx_hidx_rec_player ON gs_handicap_index_import_record (fk_player);