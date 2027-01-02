CREATE TABLE IF NOT EXISTS user_group_method_file_group_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  user_group_name char(37) NOT NULL,
  method enum('POST', 'HEAD', 'GET', 'PATCH', 'DELETE') NOT NULL,
  file_group_name char(37) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY user_group_name_method_file_group_name_idx (user_group_name, method, file_group_name)

);

CREATE TABLE IF NOT EXISTS user_group_user_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  user_group_name char(37) NOT NULL,
  user_name char(37) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY user_group_name_user_name_idx (user_group_name, user_name),

  KEY user_name_idx (user_name)

);

CREATE TABLE IF NOT EXISTS file_group_file_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  file_group_name char(37) NOT NULL,
  file_path char(131) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY file_group_name_file_path_idx (file_group_name, file_path),

  KEY file_path_idx (file_path)

);

