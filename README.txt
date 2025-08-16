====================================
       2025201070_LAB2 ASSIGNMENT
====================================

GitHub Repository link- https://github.com/rockstar-127/2025201070_lab2

NOTE - i have written the script to create a database (MovieData) if you don't have any data base which contains the same 
       table provided by the Assignment then please do uncomment it and run on MySQL server for the database creation

Description:
-------------
This project is base on the database "MovieData" which i have created by the provided tables in Assignment_lab2 and created 5 
procedure for the given 5 questions as per the instructions. folder contains q1.sql, q2.sql, q3.sql, q4.sql, q5.sql & README.txt


Installation(Required):
--------------------------
1. Setup MySQL server and workbench
2. Step created the database if you didn't (as i am unaware of the server contains if database exist or not so i put the database 
 creation script in q1 so if you run q1.sql file first then it will create the data base or if it exist it will drop the old one and 
 create the new database)
3. Also select the database first(if your following the above instructions then select "MovieData" by setting it by default).

files:
---------------
1. q1.sql -> ListAllSubscribers() – Stored procedure that uses a cursor to iterate through all Subscribers and prints their names.
2. q2.sql -> GetWatchHistoryBySubscriber(IN sub_id INT) - Write a procedure GetWatchHistoryBySubscriber(IN sub_id INT) that returns all
            shows watched by the subscriber along with watch time.
3. q3.sql -> AddSubscriberIfNotExists(IN subName VARCHAR(100)) – Adds a new subscriber
            into the Subscribers table, checking if the subscriber name already exists.
4. q4.sql -> SendWatchTimeReport() - Make a procedure SendWatchTimeReport() which internally calls GetWatchHistoryBySubscriber() for all subscribers, 
            but only if they have watched something.
5. q5.sql -> WatchHistoryofall() – Write a procedure with a cursor that loops through each subscriber and for each subscriber 
            GetWatchHistoryBySubscriber() to print their watch history.
6. README.txt

