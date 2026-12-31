CREATE TABLE IF NOT EXISTS user_user_group_template (

  user_id INT NOT NULL,
  user_group_id INT NOT NULL,

  KEY user_id_idx (user_id)

);

CREATE TABLE IF NOT EXISTS file_file_group_template (

  file_id INT NOT NULL,
  file_group_id INT NOT NULL,

  KEY file_id_idx (file_id)

);

CREATE TABLE IF NOT EXISTS user_group_method_file_group_template (

  user_group_id INT NOT NULL,
  method ENUM('POST', 'GET', 'PATCH', 'DELETE') NOT NULL,
  file_group_id INT NOT NULL,

  KEY idx (user_group_id, method, file_group_id)

);

