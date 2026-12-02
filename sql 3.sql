create database joins ; 
use joins; 
create table movies ( movie_id int auto_increment primary key ,
title varchar(100) not null  ,
budget  int  not null  
) ; 
select * from movies ;
drop table credits ;
create table credits (credit_id int auto_increment primary key  ,
movie_id int , 
foreign key(movie_id) references movies (movie_id) ,
person_name varchar(100) not null ,
role_type  varchar(100) not null check(role_type in('actor' , 'director') ) ,
character_name  varchar(100) ,  
department varchar (100) ,
gender varchar(6) not null check (gender in ('male' , 'female' )),
nationality varchar(100) not null , 
salary int not null ,
credit_order char(1) 
);
insert into credits (movie_id , person_name , role_type , character_name , department ,
 gender , nationality , salary , credit_order) 
 values 
(1,'frank darabont' ,'director','','crew','male','usa',5000000,1),
(2,'francis ford coppola','director','','crew','male','usa',6000000,1),
(3,'christopher nolan','director','','crew','male','uk',20000000,1),
(3,'christian bale','actor','batman','cast','male','uk',15000000,2),
(4,'quentin tarantino','director','','crew','male','usa',8000000,1),
(6,'christopher nolan','director','','crew','male','uk',20000000,1),
(6,'leonardo dicaprio','actor','dom cobb','cast','male','usa',20000000,2),
(7,'david fincher','director','','crew','male','usa',9000000,1),
(7,'brad pitt','actor','tyler durden','cast','male','usa',12000000,2),
(8,'lana wachowski','director','','crew','female','usa',10000000,1),
(8,'keanu reeves','actor','neo','cast','male','canada',10000000,2),
(9,'martin scorsese','director','','crew','male','usa',12000000,1),
(10,'christopher nolan','director','','crew','male','uk',20000000,1),
(10,'matthew mcconaughey','actor','cooper','cast','male','usa',15000000,2),
(12,'peter jackson','director','','crew','male','new zealand',15000000,1),
(12,'elijah wood','actor','frodo','cast','male','usa',5000000,2),
(15,'george lucas','director','','crew','male','usa',5000000,1),
(15,'harrison ford','actor','han solo','cast','male','usa',10000000,2),
(18,'jonathan demme','director','','crew','male','usa',4000000,1),
(19,'steven spielberg','director','','crew','male','usa',20000000,1),
(21,'james cameron','director','','crew','male','canada',20000000,1),
(21,'kate winslet','actor','rose','cast','female','uk',8000000,2),
(22,'james cameron','director','','crew','male','canada',25000000,1),
(23,'anthony russo','director','','crew','male','usa',10000000,1),
(24,'joe russo','director','','crew','male','usa',10000000,1),
(25,'jon favreau','director','','crew','male','usa',5000000,1),
(28,'todd phillips','director','','crew','male','usa',8000000,1),
(28,'joaquin phoenix','actor','arthur fleck','cast','male','usa',10000000,2),
(29,'bong joon ho','director','','crew','male','south korea',5000000,1),
(30,'damien chazelle','director','','crew','male','usa',3000000,1),
(30,'j.k. simmons','actor','fletcher','cast','male','usa',2000000,2),
(31,'david fincher','director','','crew','male','usa',8000000,1),
(32,'christopher nolan','director','','crew','male','uk',15000000,1),
(33,'george miller','director','','crew','male','australia',10000000,1),
(34,'mel gibson','director','','crew','male','australia',5000000,1),
(35,'frank darabont','director','','crew','male','usa',5000000,1),
(36,'david fincher','director','','crew','male','usa',7000000,1),
(37,'roger allers','director','','crew','male','usa',4000000,1),
(38,'john lasseter','director','','crew','male','usa',5000000,1),
(39,'andrew stanton','director','','crew','male','usa',5000000,1),
(40,'pete docter','director','','crew','male','usa',6000000,1),
(41,'lee unkrich','director','','crew','male','usa',6000000,1),
(42,'pete docter','director','','crew','male','usa',6000000,1),
(43,'andrew adamson','director','','crew','male','canada',3000000,1),
(44,'brad bird','director','','crew','male','usa',8000000,1),
(45,'brad bird','director','','crew','male','usa',8000000,1),
(46,'martin scorsese','director','','crew','male','usa',12000000,1),
(47,'quentin tarantino','director','','crew','male','usa',10000000,1),
(50,'michael curtiz','director','','crew','male','usa',1000000,1),
(51,'orson welles','director','','crew','male','usa',500000,1),
(52,'alfred hitchcock','director','','crew','male','uk',2000000,1),
(53,'alfred hitchcock','director','','crew','male','uk',2000000,1),
(54,'stanley kubrick','director','','crew','male','uk',5000000,1),
(55,'francis ford coppola','director','','crew','male','usa',8000000,1),
(56,'ridley scott','director','','crew','male','uk',5000000,1),
(57,'james cameron','director','','crew','male','canada',8000000,1),
(58,'ridley scott','director','','crew','male','uk',8000000,1),
(59,'james cameron','director','','crew','male','canada',15000000,1),
(60,'james cameron','director','','crew','male','canada',2000000,1),
(61,'john mctiernan','director','','crew','male','usa',5000000,1),
(62,'luc besson','director','','crew','male','france',3000000,1),
(63,'christopher nolan','director','','crew','male','uk',10000000,1),
(64,'christopher nolan','director','','crew','male','uk',3000000,1),
(65,'martin scorsese','director','','crew','male','usa',10000000,1),
(66,'martin scorsese','director','','crew','male','usa',10000000,1),
(67,'david fincher','director','','crew','male','usa',8000000,1),
(68,'sam mendes','director','','crew','male','uk',5000000,1),
(69,'mary harron','director','','crew','female','canada',3000000,1),
(70,'joel coen','director','','crew','male','usa',8000000,1);


select * from credits ;
select * from ratings; 
select * from movies; 

create table ratings ( user_id int primary key, 
movie_id int , 
foreign key(movie_id) references movies (movie_id) ,
rating decimal (2 , 1)
) ;
select * from ratings; 

#1 Display all movie IDs that appear in the ratings table 
 
select m.movie_id from movies m join ratings r 
on m.movie_id = r.movie_id ; 
 

#2 Display movie titles along with their ratings

select m.title , r.rating from movies m join ratings r on 
m.movie_id = r.movie_id ; 


#3 Display movie titles and their budgets for movies that have ratings
select distinct(m.title) , m.budget  from movies m join ratings r 
on m.movie_id = r.movie_id  ; 

#4 Display movies that appear in both Movies and Credits tables

select distinct (m.title) from movies m join credits c 
on m.movie_id = c.movie_id ;

#5 Display all movies and their ratings (include movies with no ratings)

select m.title , r.rating  from movies m left join ratings r
on m.movie_id = r.movie_id ;  

#6 Display movies that have no ratings
select m.title , r.rating from movies m left join ratings r 
on m.movie_id = r.movie_id  where rating= null ;

#7 Display movie title and average rating (Include movies with no ratings)

select m.title  , avg(rating) as average from ratings r 
left join movies m on  m.movie_id = r.movie_id  group by m.title  ; 

#8 Display all movie IDs from Movies and Ratings, matched where possible

select m.movie_id , r.rating  from movies m join ratings r 
on m.movie_id = r.movie_id order by m.movie_id, r.rating  ;



#9 Identify movies that exist in Movies but not in Ratings 
select m.title from movies m left join ratings r 
on r.movie_id = m.movie_id 
except 
select m.title from movies m  right join ratings r 
on m.movie_id = r.movie_id ;   

#  movies that exist in Ratings but not in Movies.
select m.title from ratings r left join movies m 
on r.movie_id = m.movie_id 
except 
select m.title from movies m left join ratings r 
on m.movie_id = r.movie_id ; 

#10 Display a list of all movie IDs from Movies and Ratings without duplicates
 
select m.movie_id  from movies m join ratings r 
on m.movie_id = r.movie_id group by m.movie_id ;


#11 Display a list of all movie IDs from Movies and Ratings, including duplicates.
select m.movie_id from movies m join ratings r 
on m.movie_id = r.movie_id ;



#12 Display all movie titles and all user IDs in a single column
 
select concat (m.title , '' , r.rating ) from movies m join ratings r 
on m.movie_id = r.movie_id;

#13 Display movies that have ratings from more than 10 different users
select m.title , count(r.user_id) from movies m join ratings r 
on m.movie_id = r.movie_id group by m.title having count(r.user_id) > 10 ;

#14 Display movies whose average rating is higher than the overall average rating.

select m.title , avg(rating) from movies m join 
ratings r on m.movie_id = r.movie_id group by m.title
 having avg(r.rating) > (select (( sum(rating) / count(rating)))) ;
 
 
#15  Display movies that appear in Credits but have no ratings.
select m.title from movies m join credits c on
m.movie_id = c.movie_id left join ratings r on m.movie_id =r.movie_id where rating is null; 