SELECT
    e.* ,count(*)
FROM
    tblexpert e
JOIN
    tblexpertreview b ON e.expertnum = b.expertnum
GROUP BY
    e.expertnum, e.expertname
HAVING
    COUNT(*) = (
        -- 전체 리뷰 수 중에서 가장 큰 값을 찾기
        SELECT MAX(review_count)
        FROM (
            SELECT COUNT(*) AS review_count
            FROM tblexpertreview
            GROUP BY expertnum
        )
    );
--리뷰많이 단 사람    
SELECT audienceID, COUNT(audienceReviewNum) AS 리뷰많은사람순
FROM tblAudienceReview
GROUP BY audienceID
ORDER BY 리뷰많은사람순 DESC;  

--리뷰많은 영화
select m.movienum, m.movietitle,count(a.audienceReview) as 리뷰수 from tblmovie m
join tblaudienceReview a on m.movienum = a.movienum
    group by m.movienum, m.movietitle
    order by 리뷰수 desc;

desc tblaudiencereview;

select
   *
from tblMovie
    where directorNum = (select directorNum from tblDirector 
        where directorName = '봉준호');

select
    *
from tblMovie
    where runningTime <=120;
    
select 
    *
from tblMovie
    where movieRatingNum = (select movieRatingNum from tblRating
                                where rating = '15세이상관람가');
                                
select 
   *
from tblMovie
    where movieNum = (select movieNum from tblExpertReview where round(avg(expertStar)) >= 6)
                        and (select movieNum from tblAudienceReview where round(avg(audienceStar)) >= 6);   
                        
DROP TABLE tblAudienceReview CASCADE CONSTRAINTS;
DROP TABLE tblMovieStaff CASCADE CONSTRAINTS;
DROP TABLE tblStaffRoles CASCADE CONSTRAINTS;
DROP TABLE tblStaffName CASCADE CONSTRAINTS;
DROP TABLE tblMovieService CASCADE CONSTRAINTS;
DROP TABLE tblService CASCADE CONSTRAINTS;
DROP TABLE tblExpertReview CASCADE CONSTRAINTS;
DROP TABLE tblExpert CASCADE CONSTRAINTS;
DROP TABLE tblCompany CASCADE CONSTRAINTS;
DROP TABLE tblCompanyname CASCADE CONSTRAINTS;
DROP TABLE tblCompanyType CASCADE CONSTRAINTS;
DROP TABLE tblAppear CASCADE CONSTRAINTS;
DROP TABLE tblActor CASCADE CONSTRAINTS;
DROP TABLE tblMovieGenre CASCADE CONSTRAINTS;
DROP TABLE tblMGenre CASCADE CONSTRAINTS;
DROP TABLE tblMovie CASCADE CONSTRAINTS;
DROP TABLE tblDirector CASCADE CONSTRAINTS;
DROP TABLE tblRating CASCADE CONSTRAINTS;
DROP TABLE tblMovieCountry CASCADE CONSTRAINTS;                        