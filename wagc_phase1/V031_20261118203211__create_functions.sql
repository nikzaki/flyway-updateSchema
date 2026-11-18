
DROP FUNCTION IF EXISTS `age_years`;  
DELIMITER $$  
  
CREATE FUNCTION `age_years`(  
    p_dob DATE,  
    p_reference_date DATE  
) RETURNS INT  
    DETERMINISTIC    COMMENT 'Calculates age in years between DOB and reference date (defaults to CURDATE() if null)'  
BEGIN  
    IF p_dob IS NULL THEN  
        RETURN NULL;  
    END IF;  
  
    RETURN TIMESTAMPDIFF(YEAR, p_dob, COALESCE(p_reference_date, CURDATE()));  
END$$  
  
DELIMITER ;  
  
  
DROP FUNCTION IF EXISTS `course_handicap`;  
  
DELIMITER $$  
  
CREATE FUNCTION `course_handicap`(  
    p_handicap_index DECIMAL(5, 2),  
    p_course_rating  DECIMAL(5, 2),  
    p_slope_rating   INT,  
    p_total_par      INT  
) RETURNS DECIMAL(5, 1)  
    DETERMINISTIC  
    NO SQL    COMMENT 'WHS 2020 Course Handicap calculation'  
BEGIN  
    IF p_handicap_index IS NULL OR p_course_rating IS NULL OR p_slope_rating IS NULL OR p_total_par IS NULL THEN  
        RETURN NULL;  
    END IF;  
  
    RETURN ROUND(  
            (p_handicap_index * (p_slope_rating / 113.0)) + (p_course_rating - p_total_par)  
           );  
END$$  
  
DELIMITER ;  
