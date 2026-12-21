SET NAMES utf8mb4;

-- ============ 新增菜品（图片使用指定路径） ============
INSERT INTO dish (name, category_id, price, image, description, status, create_time, update_time, create_user, update_user) VALUES
('毛血旺', 20, 48.00, 'D:\\yu\\Pictures\\Camera Roll\\微信图片_20251006165430_1_33.jpg', '川味经典，麻辣鲜香，配菜丰富', 1, NOW(), NOW(), 1, 1),
('干锅有机花菜', 19, 28.00, 'D:\\yu\\Pictures\\Camera Roll\\微信图片_20251006165430_1_33.jpg', '下饭神菜，干香爽脆', 1, NOW(), NOW(), 1, 1);

-- ============ 新增套餐（4个，3个起售 + 1个停售） ============
INSERT INTO setmeal (category_id, name, price, status, description, image, create_time, update_time, create_user, update_user) VALUES
(13, '超值双人套餐', 68.00, 1, '老坛酸菜鱼为主菜，荤素搭配，双人用餐超值之选', 'D:\\yu\\Pictures\\Camera Roll\\微信图片_20251006165430_1_33.jpg', NOW(), NOW(), 1, 1);
SET @s1 = LAST_INSERT_ID();

INSERT INTO setmeal (category_id, name, price, status, description, image, create_time, update_time, create_user, update_user) VALUES
(13, '家庭聚餐套餐', 79.00, 1, '经典鮰鱼配时蔬，分量足，适合全家共享', 'D:\\yu\\Pictures\\Camera Roll\\微信图片_20251006165430_1_33.jpg', NOW(), NOW(), 1, 1);
SET @s2 = LAST_INSERT_ID();

INSERT INTO setmeal (category_id, name, price, status, description, image, create_time, update_time, create_user, update_user) VALUES
(15, '商务尊享套餐', 238.00, 1, '清蒸鲈鱼搭配东坡肘子，商务宴请品质之选', 'D:\\yu\\Pictures\\Camera Roll\\微信图片_20251006165430_1_33.jpg', NOW(), NOW(), 1, 1);
SET @s3 = LAST_INSERT_ID();

INSERT INTO setmeal (category_id, name, price, status, description, image, create_time, update_time, create_user, update_user) VALUES
(13, '特惠工作餐', 20.00, 0, '一人食简餐，配炒时蔬和汤，经济实惠', 'D:\\yu\\Pictures\\Camera Roll\\微信图片_20251006165430_1_33.jpg', NOW(), NOW(), 1, 1);
SET @s4 = LAST_INSERT_ID();

-- ============ 新增套餐-菜品关联关系 ============
INSERT INTO setmeal_dish (setmeal_id, dish_id, name, price, copies) VALUES
-- 超值双人套餐
(@s1, 51, '老坛酸菜鱼', 56.00, 1),
(@s1, 49, '米饭', 2.00, 2),
(@s1, 54, '清炒小油菜', 18.00, 1),
-- 家庭聚餐套餐
(@s2, 52, '经典酸菜鮰鱼', 66.00, 1),
(@s2, 55, '蒜蓉娃娃菜', 18.00, 1),
(@s2, 50, '馒头', 1.00, 3),
(@s2, 69, '平菇豆腐汤', 6.00, 1),
-- 商务尊享套餐
(@s3, 58, '清蒸鲈鱼', 98.00, 1),
(@s3, 59, '东坡肘子', 138.00, 1),
(@s3, 56, '清炒西兰花', 18.00, 1),
(@s3, 68, '鸡蛋汤', 4.00, 1),
-- 特惠工作餐（停售状态）
(@s4, 50, '馒头', 1.00, 2),
(@s4, 57, '炝炒圆白菜', 18.00, 1),
(@s4, 68, '鸡蛋汤', 4.00, 1);