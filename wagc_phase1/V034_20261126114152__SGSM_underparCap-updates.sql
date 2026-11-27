-- ALTER TABLE gs_competition ADD COLUMN max_points smallint;
-- ALTER TABLE gs_player_round ADD COLUMN modified_net smallint;
-- ALTER TABLE gs_player_round ADD COLUMN modified_points smallint;
-- ALTER TABLE gs_competition_player ADD COLUMN modified_net smallint;
-- ALTER TABLE gs_competition_player ADD COLUMN modified_points smallint;

ALTER TABLE gs_league_competition_player_totals ADD COLUMN actual_total_net smallint;
ALTER TABLE gs_league_competition_player_totals ADD COLUMN actual_total_points smallint;

ALTER TABLE gs_league_player_totals ADD COLUMN actual_total_net smallint;
ALTER TABLE gs_league_player_totals ADD COLUMN actual_total_points smallint;

ALTER TABLE gs_league_season_team_totals ADD COLUMN actual_total_net smallint;
ALTER TABLE gs_league_season_team_totals ADD COLUMN actual_total_points smallint;

ALTER TABLE gs_league_season_player_day_total ADD COLUMN actual_total_net smallint;
ALTER TABLE gs_league_season_player_day_total ADD COLUMN actual_total_points smallint;
ALTER TABLE gs_league_season_team_day_total ADD COLUMN actual_total_net smallint;
ALTER TABLE gs_league_season_team_day_total ADD COLUMN actual_total_points smallint;
