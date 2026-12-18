
-- Update the table with new columns  
ALTER TABLE gs_player_app_visit  
    ADD COLUMN last_visit_at datetime NULL,  
    ADD COLUMN last_app_version varchar(10) NULL;
    
  
-- Delete the duplicate  
DELETE t1  
FROM gs_player_app_visit AS t1  
         INNER JOIN gs_player_app_visit AS t2  
                    ON t1.fk_player = t2.fk_player  
                        AND (  
                           COALESCE(t2.last_visit_at, t2.first_visit_at) > COALESCE(t1.last_visit_at, t1.first_visit_at)  
                               OR (  
                               COALESCE(t2.last_visit_at, t2.first_visit_at) = COALESCE(t1.last_visit_at, t1.first_visit_at)  
                                   AND (  
                                   t2.first_visit_at > t1.first_visit_at  
                                       OR (t2.first_visit_at = t1.first_visit_at AND t2.app_version > t1.app_version)  
                                   )  
                               )  
                           );  
    
-- Update primary key  
ALTER TABLE gs_player_app_visit  
    DROP PRIMARY KEY,  
    ADD PRIMARY KEY (fk_player);  