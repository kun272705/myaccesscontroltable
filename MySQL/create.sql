CREATE TABLE IF NOT EXISTS user_group_method_file_group_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  user_group_name char(37) NOT NULL,
  method enum('POST', 'GET', 'PATCH', 'DELETE') NOT NULL,
  file_group_name char(37) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY user_group_name_method_file_group_name_idx (user_group_name, method, file_group_name)

);

CREATE TABLE IF NOT EXISTS user_user_group_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  user_name char(37) NOT NULL,
  user_group_name char(37) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY user_name_user_group_name_idx (user_name, user_group_name)

);

CREATE TABLE IF NOT EXISTS file_file_group_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  file_path char(181) NOT NULL,
  file_group_name char(37) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY file_path_file_group_name_idx (file_path, file_group_name)

);

