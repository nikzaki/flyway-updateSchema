-- Create the unique index
ALTER TABLE gs_player_round ADD UNIQUE INDEX UNQ_PLAYER_ROUND (fk_game_round, fk_player);