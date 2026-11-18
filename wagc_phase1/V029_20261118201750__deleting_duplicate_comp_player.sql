## There are few DDL/SQL for deleting duplicate rows amd creating unique Indexes. These unique indexes are very important. Make sure that, they are created successfully
  

-- Changes until this are already merged into PRODUCTION ON 15-OCT-2026.  
DROP TEMPORARY TABLE IF EXISTS duplicate_comp_player;  
CREATE TEMPORARY TABLE IF NOT EXISTS duplicate_comp_player AS (  
    SELECT id  
    FROM gs_competition_player cp_out  
    WHERE id NOT IN (  
        SELECT MIN(id)  
        FROM gs_competition_player cp_in  
        WHERE cp_in.fk_competition = cp_out.fk_competition AND cp_out.fk_player = cp_in.fk_player  
        GROUP BY fk_competition, fk_player  
    )  
);  
delete from gs_competition_player where id in (SELECT id FROM duplicate_comp_player);  
-- ALTER TABLE gs_competition_player ADD UNIQUE INDEX UNQ_COMPETITION_PLAYER (fk_competition, fk_player);  
