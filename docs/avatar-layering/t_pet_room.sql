-- Phòng pet trên thuyền (Ảnh sưu tầm pet / pet phụ): bộ sưu tập và pet đang "hiển thị hình tượng".
-- Bản gốc không có bảng này (pet.getUserPetCollectionInfo, setShowPetID... chỉ là hàm rỗng). DB: pirate20002.
CREATE TABLE IF NOT EXISTS `t_pet_room` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `cur_show_pet` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'tid pet chính dùng làm hình tượng trong thành phố, 0 = pet đang trang bị',
  `cur_show_copet` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'tid pet phụ dùng làm hình tượng, 0 = pet phụ đang trang bị',
  `va_room` blob NOT NULL COMMENT 'pet => tid pet chính đã từng có, copet => tid pet phụ đã từng có',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
