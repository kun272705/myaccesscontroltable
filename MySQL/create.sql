CREATE TABLE IF NOT EXISTS user_group_method_file_group_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  user_group char(37) NOT NULL,
  method enum('POST', 'HEAD', 'GET', 'PATCH', 'DELETE') NOT NULL,
  file_group char(37) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY user_group_method_file_group_idx (user_group, method, file_group)

);

CREATE TABLE IF NOT EXISTS user_group_user_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  user_group char(37) NOT NULL,
  user char(37) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY user_group_user_idx (user_group, user),

  KEY user_idx (user)

);

CREATE TABLE IF NOT EXISTS file_group_file_1 (

  pk int unsigned NOT NULL AUTO_INCREMENT,

  file_group char(37) NOT NULL,
  file char(131) NOT NULL,

  PRIMARY KEY (pk),

  UNIQUE KEY file_group_file_idx (file_group, file),

  KEY file_idx (file)

);

