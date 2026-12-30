CREATE TABLE user_user_group (

  user_id INT NOT NULL,
  user_group_id INT NOT NULL,

  PRIMARY KEY idx (user_id, user_group_id),

  KEY user_id_idx (user_id)

);

CREATE TABLE file_file_group (

  file_id INT NOT NULL,
  file_group_id INT NOT NULL,

  PRIMARY KEY idx (file_id, file_group_id),

  KEY file_id_idx (file_id)

);

CREATE TABLE user_group_method_file_group (

  user_group_id INT NOT NULL,
  method ENUM('POST', 'GET', 'PATCH', 'DELETE') NOT NULL,
  file_group_id INT NOT NULL,

  PRIMARY KEY idx (user_group_id, method, file_group_id)

);

