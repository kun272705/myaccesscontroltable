CREATE TABLE IF NOT EXISTS user_user_group_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  user_id char(11) NOT NULL,
  user_group_id char(11) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY user_id_user_group_id_idx (user_id, user_group_id)

);

CREATE TABLE IF NOT EXISTS file_file_group_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  file_id char(64) NOT NULL,
  file_group_id char(11) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY file_id_file_group_id_idx (file_id, file_group_id)

);

CREATE TABLE IF NOT EXISTS file_file_path_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  file_id char(64) NOT NULL,
  file_path char(211) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY file_id_idx (file_id)

);

CREATE TABLE IF NOT EXISTS user_group_method_file_group_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  user_group_id char(11) NOT NULL,
  method enum('POST', 'GET', 'PATCH', 'DELETE') NOT NULL,
  file_group_id char(11) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY user_group_id_method_file_group_id_idx (user_group_id, method, file_group_id)

);

