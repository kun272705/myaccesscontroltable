CREATE TABLE IF NOT EXISTS user_user_group_1 (

  pk INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,

  user_id CHAR(11) NOT NULL,
  user_group_id CHAR(11) NOT NULL,

  UNIQUE (user_id, user_group_id),

  KEY user_id_idx (user_id)

);

CREATE TABLE IF NOT EXISTS file_file_group_1 (

  pk INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,

  file_id CHAR(64) NOT NULL,
  file_group_id CHAR(11) NOT NULL,

  UNIQUE (file_id, file_group_id),

  KEY file_id_idx (file_id)

);

CREATE TABLE IF NOT EXISTS user_group_method_file_group_1 (

  pk INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,

  user_group_id CHAR(11) NOT NULL,
  method ENUM('POST', 'GET', 'PATCH', 'DELETE') NOT NULL,
  file_group_id CHAR(11) NOT NULL,

  UNIQUE (user_group_id, method, file_group_id)

);

