CREATE TABLE IF NOT EXISTS user_user_group_1 (

  user_id INT NOT NULL,
  user_group_id INT NOT NULL,

  PRIMARY KEY idx (user_id, user_group_id),

  KEY user_id_idx (user_id)

);

CREATE TABLE IF NOT EXISTS user_user_group_2 LIKE user_user_group_1;
CREATE TABLE IF NOT EXISTS user_user_group_3 LIKE user_user_group_1;
CREATE TABLE IF NOT EXISTS user_user_group_4 LIKE user_user_group_1;
CREATE TABLE IF NOT EXISTS user_user_group_5 LIKE user_user_group_1;

CREATE TABLE IF NOT EXISTS file_file_group_1 (

  file_id INT NOT NULL,
  file_group_id INT NOT NULL,

  PRIMARY KEY idx (file_id, file_group_id),

  KEY file_id_idx (file_id)

);

CREATE TABLE IF NOT EXISTS file_file_group_2 LIKE file_file_group_1;
CREATE TABLE IF NOT EXISTS file_file_group_3 LIKE file_file_group_1;
CREATE TABLE IF NOT EXISTS file_file_group_4 LIKE file_file_group_1;
CREATE TABLE IF NOT EXISTS file_file_group_5 LIKE file_file_group_1;

CREATE TABLE IF NOT EXISTS user_group_method_file_group_1 (

  user_group_id INT NOT NULL,
  method ENUM('POST', 'GET', 'PATCH', 'DELETE') NOT NULL,
  file_group_id INT NOT NULL,

  PRIMARY KEY idx (user_group_id, method, file_group_id)

);

CREATE TABLE IF NOT EXISTS user_group_method_file_group_2 LIKE user_group_method_file_group_1;
CREATE TABLE IF NOT EXISTS user_group_method_file_group_3 LIKE user_group_method_file_group_1;
CREATE TABLE IF NOT EXISTS user_group_method_file_group_4 LIKE user_group_method_file_group_1;
CREATE TABLE IF NOT EXISTS user_group_method_file_group_5 LIKE user_group_method_file_group_1;

