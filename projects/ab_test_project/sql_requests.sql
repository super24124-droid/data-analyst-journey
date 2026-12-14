1)CREATE DATABASE ab_test; создание базы данных

2)USE ab_test; начало работы с базой

3)CREATE TABLE ab_data (     создание пустой таблицы
  user_id INT,
  timestamp DATETIME,
  group_name VARCHAR(20),
  landing_page VARCHAR(20),
  converted TINYINT
);           

4)SELECT COUNT(*) FROM ab_data;   вывод таблицы после импорта данных

5)SELECT user_id, COUNT(*) AS cnt   поиск дублей по user_id 
FROM ab_data
GROUP BY user_id
HAVING cnt > 1;

6)SELECT group_name, COUNT(*) AS cnt   сплит груп для сравнения (необходимо примерное равенство)
FROM ab_data
GROUP BY group_name;

7)SELECT group_name, landing_page, COUNT(*) AS cnt  проверка на соответствие группы и страницы 
FROM ab_data
GROUP BY group_name, landing_page;

8)DELETE FROM ab_data                                                удаление некорректных строк
WHERE (group_name = 'control' AND landing_page = 'new_page')
   OR (group_name = 'treatment' AND landing_page = 'old_page');

9)SELECT                                                           агрегация 
    group_name,
    COUNT(DISTINCT user_id) AS users_count,
    SUM(converted)          AS conversions
FROM ab_data
GROUP BY group_name;

