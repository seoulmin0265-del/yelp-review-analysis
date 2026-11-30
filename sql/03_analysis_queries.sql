-- Yelp Review Analysis
-- MySQL basic analysis

-- 1. 평점분포
SELECT
    stars,
    COUNT(*) AS review_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM reviews), 2) AS percentage
FROM reviews
GROUP BY stars
ORDER BY stars DESC;

-- 2. 평점별 평균 반응 수
SELECT
    stars,
    COUNT(*) AS review_count,
    ROUND(AVG(useful), 2) AS avg_useful,
    ROUND(AVG(funny), 2) AS avg_funny,
    ROUND(AVG(cool), 2) AS avg_cool,
    ROUND(AVG(useful + funny + cool), 2) AS avg_total_response
FROM reviews
GROUP BY stars
ORDER BY stars DESC;

-- 3. 도시별 리뷰수/평점평균
SELECT
    city,
    state,
    COUNT(*) AS business_count,
    SUM(review_count) AS total_business_reviews,
    ROUND(AVG(stars), 2) AS avg_business_stars
FROM businesses
GROUP BY city, state
HAVING COUNT(*) >= 10
ORDER BY avg_business_stars DESC;

-- 4. 업체별 리뷰수/평점평균
SELECT
    business_id,
    name AS business_name,
    city,
    state,
    review_count,
    stars
FROM businesses
WHERE review_count >= 20
ORDER BY review_count DESC;

-- 5. 리뷰 수가 많은 업체는 평점도 높은가?
SELECT
    CASE
        WHEN review_count < 50 THEN 'under_50'
        WHEN review_count < 100 THEN '50_99'
        WHEN review_count < 500 THEN '100_499'
        ELSE '500_plus'
    END AS review_count_group,
    COUNT(*) AS business_count,
    ROUND(AVG(stars), 2) AS avg_stars
FROM businesses
GROUP BY review_count_group
ORDER BY avg_stars DESC;

-- 6. 유저별 리뷰성향
SELECT
    r.user_id,
    COUNT(r.review_id) AS sample_review_count,
    ROUND(AVG(r.stars), 2) AS sample_avg_stars,
    CASE
        WHEN AVG(r.stars) >= 4 THEN 'generous'
        WHEN AVG(r.stars) <= 2.5 THEN 'critical'
        ELSE 'neutral'
    END AS reviewer_type,
    ROUND(AVG(r.useful + r.funny + r.cool), 2) AS avg_response
FROM reviews r
GROUP BY r.user_id
HAVING COUNT(r.review_id) >= 1
ORDER BY avg_response DESC;

-- 7. 유저 전체(샘플말고) 활동량 그룹별 샘플평점
SELECT
    CASE
        WHEN u.review_count < 50 THEN 'under_50'
        WHEN u.review_count < 200 THEN '50_199'
        WHEN u.review_count < 1000 THEN '200_999'
        ELSE '1000_plus'
    END AS user_activity_group,
    COUNT(DISTINCT u.user_id) AS user_count,
    COUNT(r.review_id) AS sample_review_count,
    ROUND(AVG(u.average_stars), 2) AS avg_user_profile_stars,
    ROUND(AVG(r.stars), 2) AS avg_sample_review_stars,
    ROUND(AVG(r.useful + r.funny + r.cool), 2) AS avg_response
FROM users u
JOIN reviews r
    ON u.user_id = r.user_id
GROUP BY user_activity_group
ORDER BY avg_sample_review_stars;

-- 8. 유저 평소 별점성향 별 샘플리뷰 반응
SELECT
    CASE
        WHEN u.average_stars <= 3.5 THEN 'critical_user'
        WHEN u.average_stars < 4 THEN 'neutral_user'
        ELSE 'generous_user'
    END AS user_rating_type,
    COUNT(DISTINCT u.user_id) AS user_count,
    COUNT(r.review_id) AS sample_review_count,
    ROUND(AVG(u.average_stars), 2) AS avg_user_profile_stars,
    ROUND(AVG(r.stars), 2) AS avg_sample_review_stars,
    ROUND(AVG(r.useful), 2) AS avg_useful,
    ROUND(AVG(r.funny), 2) AS avg_funny,
    ROUND(AVG(r.cool), 2) AS avg_cool,
    ROUND(AVG(r.useful + r.funny + r.cool), 2) AS avg_total_response
FROM users u
JOIN reviews r
    ON u.user_id = r.user_id
GROUP BY user_rating_type
ORDER BY avg_sample_review_stars;

-- 9. 유저 전체 별점 평균 분포
SELECT
    ROUND(average_stars, 1) AS avg_star_bin,
    COUNT(*) AS user_count
FROM users
GROUP BY ROUND(average_stars, 1)
ORDER BY avg_star_bin;

-- 10. 영향력있는 유저는 반응을 더 많이 받는가?
SELECT
    CASE
        WHEN u.fans = 0 THEN '0_fans'
        WHEN u.fans < 10 THEN '1_9_fans'
        WHEN u.fans < 50 THEN '10_49_fans'
        ELSE '50_plus_fans'
    END AS fan_group,
    COUNT(DISTINCT u.user_id) AS user_count,
    COUNT(r.review_id) AS sample_review_count,
    ROUND(AVG(r.stars), 2) AS avg_sample_review_stars,
    ROUND(AVG(r.useful + r.funny + r.cool), 2) AS avg_response
FROM users u
JOIN reviews r
    ON u.user_id = r.user_id
GROUP BY fan_group
ORDER BY avg_response DESC;

-- 11. 부정/중립/긍정 리뷰 비율
SELECT
    CASE
        WHEN stars <= 2 THEN 'negative'
        WHEN stars = 3 THEN 'neutral'
        ELSE 'positive'
    END AS rating_group,
    COUNT(*) AS review_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM reviews), 2) AS percentage
FROM reviews
GROUP BY rating_group
ORDER BY review_count DESC;
