ALTER TABLE gs_competition_stream ADD COLUMN max_handicap_index_men decimal(6, 1);
ALTER TABLE gs_competition_stream ADD COLUMN max_handicap_men smallint;

ALTER TABLE gs_competition_stream ADD COLUMN max_handicap_index_women decimal(6, 1);
ALTER TABLE gs_competition_stream ADD COLUMN max_handicap_women smallint;

ALTER TABLE gs_competition_prize_category ADD COLUMN excluded_streams varchar(100);