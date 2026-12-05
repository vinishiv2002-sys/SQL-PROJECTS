USE db1 ;
INSERT t1 VALUES (1 , "Vinisha" , 24 , "abcd@gmail.com" , 6379600569) ;
INSERT t1 VALUES (2 , "Logs" , NULL , NULL , 7548821944) ;
INSERT t1 VALUES (3 , "Pavithra" , 24 , "cde@gmail.com", 7643568902) ;
INSERT t1 VALUES (4 , "Pooja" , 25 , "sdbe@gmail.com" , 983578067) ;
INSERT t1 VALUES (5 , "Keeru" , 27 , "rdef@gmail.com" , 9486510189) ;

UPDATE t1
SET age = 22
Where Id = 1 ; 

UPDATE t1
SET age = 19
WHERE id = 2 ;

DELETE FROM t1
WHERE ID = 4 ;

SELECT * FROM t1 ;




