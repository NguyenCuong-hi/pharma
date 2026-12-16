-- Xóa các bảng nếu đã tồn tại
DROP TABLE IF EXISTS wp_commentmeta CASCADE;
DROP TABLE IF EXISTS wp_comments CASCADE;
DROP TABLE IF EXISTS wp_links CASCADE;
DROP TABLE IF EXISTS wp_options CASCADE;
DROP TABLE IF EXISTS wp_postmeta CASCADE;
DROP TABLE IF EXISTS wp_posts CASCADE;
DROP TABLE IF EXISTS wp_term_relationships CASCADE;
DROP TABLE IF EXISTS wp_term_taxonomy CASCADE;
DROP TABLE IF EXISTS wp_termmeta CASCADE;
DROP TABLE IF EXISTS wp_terms CASCADE;
DROP TABLE IF EXISTS wp_usermeta CASCADE;
DROP TABLE IF EXISTS wp_users CASCADE;

-- 1. Bảng wp_commentmeta
CREATE TABLE wp_commentmeta (
  meta_id BIGSERIAL PRIMARY KEY,
  comment_id BIGINT NOT NULL DEFAULT 0,
  meta_key VARCHAR(255) DEFAULT NULL,
  meta_value TEXT
);
CREATE INDEX idx_wp_commentmeta_comment_id ON wp_commentmeta (comment_id);
CREATE INDEX idx_wp_commentmeta_meta_key ON wp_commentmeta (meta_key);

-- 2. Bảng wp_comments
CREATE TABLE wp_comments (
  comment_ID BIGSERIAL PRIMARY KEY,
  comment_post_ID BIGINT NOT NULL DEFAULT 0,
  comment_author TEXT NOT NULL,
  comment_author_email VARCHAR(100) NOT NULL DEFAULT '',
  comment_author_url VARCHAR(200) NOT NULL DEFAULT '',
  comment_author_IP VARCHAR(100) NOT NULL DEFAULT '',
  comment_date TIMESTAMP NULL DEFAULT NULL,
  comment_date_gmt TIMESTAMP NULL DEFAULT NULL,
  comment_content TEXT NOT NULL,
  comment_karma INTEGER NOT NULL DEFAULT 0,
  comment_approved VARCHAR(20) NOT NULL DEFAULT '1',
  comment_agent VARCHAR(255) NOT NULL DEFAULT '',
  comment_type VARCHAR(20) NOT NULL DEFAULT '',
  comment_parent BIGINT NOT NULL DEFAULT 0,
  user_id BIGINT NOT NULL DEFAULT 0
);
CREATE INDEX idx_wp_comments_post_id ON wp_comments (comment_post_ID);
CREATE INDEX idx_wp_comments_approved_date_gmt ON wp_comments (comment_approved, comment_date_gmt);
CREATE INDEX idx_wp_comments_date_gmt ON wp_comments (comment_date_gmt);
CREATE INDEX idx_wp_comments_parent ON wp_comments (comment_parent);
CREATE INDEX idx_wp_comments_author_email ON wp_comments (comment_author_email);

-- 3. Bảng wp_links
CREATE TABLE wp_links (
  link_id BIGSERIAL PRIMARY KEY,
  link_url VARCHAR(255) NOT NULL DEFAULT '',
  link_name VARCHAR(255) NOT NULL DEFAULT '',
  link_image VARCHAR(255) NOT NULL DEFAULT '',
  link_target VARCHAR(25) NOT NULL DEFAULT '',
  link_description VARCHAR(255) NOT NULL DEFAULT '',
  link_visible VARCHAR(20) NOT NULL DEFAULT 'Y',
  link_owner BIGINT NOT NULL DEFAULT 1,
  link_rating INTEGER NOT NULL DEFAULT 0,
  link_updated TIMESTAMP NULL DEFAULT NULL,
  link_rel VARCHAR(255) NOT NULL DEFAULT '',
  link_notes TEXT NOT NULL,
  link_rss VARCHAR(255) NOT NULL DEFAULT ''
);
CREATE INDEX idx_wp_links_visible ON wp_links (link_visible);

-- 4. Bảng wp_options
CREATE TABLE wp_options (
  option_id BIGSERIAL PRIMARY KEY,
  option_name VARCHAR(191) NOT NULL DEFAULT '' UNIQUE,
  option_value TEXT NOT NULL,
  autoload VARCHAR(20) NOT NULL DEFAULT 'yes'
);

-- 5. Bảng wp_postmeta
CREATE TABLE wp_postmeta (
  meta_id BIGSERIAL PRIMARY KEY,
  post_id BIGINT NOT NULL DEFAULT 0,
  meta_key VARCHAR(255) DEFAULT NULL,
  meta_value TEXT
);
CREATE INDEX idx_wp_postmeta_post_id ON wp_postmeta (post_id);
CREATE INDEX idx_wp_postmeta_meta_key ON wp_postmeta (meta_key);

-- 6. Bảng wp_posts
CREATE TABLE wp_posts (
  ID BIGSERIAL PRIMARY KEY,
  post_author BIGINT NOT NULL DEFAULT 0,
  post_date TIMESTAMP NULL DEFAULT NULL,
  post_date_gmt TIMESTAMP NULL DEFAULT NULL,
  post_content TEXT NOT NULL,
  post_title TEXT NOT NULL,
  post_excerpt TEXT NOT NULL,
  post_status VARCHAR(20) NOT NULL DEFAULT 'publish',
  comment_status VARCHAR(20) NOT NULL DEFAULT 'open',
  ping_status VARCHAR(20) NOT NULL DEFAULT 'open',
  post_password VARCHAR(255) NOT NULL DEFAULT '',
  post_name VARCHAR(200) NOT NULL DEFAULT '',
  to_ping TEXT NOT NULL,
  pinged TEXT NOT NULL,
  post_modified TIMESTAMP NULL DEFAULT NULL,
  post_modified_gmt TIMESTAMP NULL DEFAULT NULL,
  post_content_filtered TEXT NOT NULL,
  post_parent BIGINT NOT NULL DEFAULT 0,
  guid VARCHAR(255) NOT NULL DEFAULT '',
  menu_order INTEGER NOT NULL DEFAULT 0,
  post_type VARCHAR(20) NOT NULL DEFAULT 'post',
  post_mime_type VARCHAR(100) NOT NULL DEFAULT '',
  comment_count BIGINT NOT NULL DEFAULT 0
);
CREATE INDEX idx_wp_posts_name ON wp_posts (post_name);
CREATE INDEX idx_wp_posts_type_status_date ON wp_posts (post_type, post_status, post_date, ID);
CREATE INDEX idx_wp_posts_parent ON wp_posts (post_parent);
CREATE INDEX idx_wp_posts_author ON wp_posts (post_author);

-- 7. Bảng wp_term_relationships
CREATE TABLE wp_term_relationships (
  object_id BIGINT NOT NULL DEFAULT 0,
  term_taxonomy_id BIGINT NOT NULL DEFAULT 0,
  term_order INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (object_id, term_taxonomy_id)
);
CREATE INDEX idx_wp_term_relationships_taxonomy_id ON wp_term_relationships (term_taxonomy_id);

-- 8. Bảng wp_term_taxonomy
CREATE TABLE wp_term_taxonomy (
  term_taxonomy_id BIGSERIAL PRIMARY KEY,
  term_id BIGINT NOT NULL DEFAULT 0,
  taxonomy VARCHAR(32) NOT NULL DEFAULT '',
  description TEXT NOT NULL,
  parent BIGINT NOT NULL DEFAULT 0,
  count BIGINT NOT NULL DEFAULT 0,
  UNIQUE (term_id, taxonomy)
);
CREATE INDEX idx_wp_term_taxonomy_taxonomy ON wp_term_taxonomy (taxonomy);

-- 9. Bảng wp_termmeta
CREATE TABLE wp_termmeta (
  meta_id BIGSERIAL PRIMARY KEY,
  term_id BIGINT NOT NULL DEFAULT 0,
  meta_key VARCHAR(255) DEFAULT NULL,
  meta_value TEXT
);
CREATE INDEX idx_wp_termmeta_term_id ON wp_termmeta (term_id);
CREATE INDEX idx_wp_termmeta_meta_key ON wp_termmeta (meta_key);

-- 10. Bảng wp_terms
CREATE TABLE wp_terms (
  term_id BIGSERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL DEFAULT '',
  slug VARCHAR(200) NOT NULL DEFAULT '',
  term_group BIGINT NOT NULL DEFAULT 0
);
CREATE INDEX idx_wp_terms_slug ON wp_terms (slug);
CREATE INDEX idx_wp_terms_name ON wp_terms (name);

-- 11. Bảng wp_usermeta
CREATE TABLE wp_usermeta (
  umeta_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL DEFAULT 0,
  meta_key VARCHAR(255) DEFAULT NULL,
  meta_value TEXT
);
CREATE INDEX idx_wp_usermeta_user_id ON wp_usermeta (user_id);
CREATE INDEX idx_wp_usermeta_meta_key ON wp_usermeta (meta_key);

-- 12. Bảng wp_users
CREATE TABLE wp_users (
  ID BIGSERIAL PRIMARY KEY,
  user_login VARCHAR(60) NOT NULL DEFAULT '',
  user_pass VARCHAR(255) NOT NULL DEFAULT '',
  user_nicename VARCHAR(50) NOT NULL DEFAULT '',
  user_email VARCHAR(100) NOT NULL DEFAULT '',
  user_url VARCHAR(100) NOT NULL DEFAULT '',
  user_registered TIMESTAMP NULL DEFAULT NULL,
  user_activation_key VARCHAR(255) NOT NULL DEFAULT '',
  user_status INTEGER NOT NULL DEFAULT 0,
  display_name VARCHAR(250) NOT NULL DEFAULT ''
);
CREATE INDEX idx_wp_users_login_key ON wp_users (user_login);
CREATE INDEX idx_wp_users_nicename ON wp_users (user_nicename);
CREATE INDEX idx_wp_users_email ON wp_users (user_email);
