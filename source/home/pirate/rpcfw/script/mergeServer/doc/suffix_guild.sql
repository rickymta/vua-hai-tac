#如果创建人不存在，则改为当前会长
update t_guild set creator_uid = president_uid where creator_uid not in (select uid from t_user);

#处理宴会时间(更新当天时间10点以后的数据)
#update t_guild set last_banquet_time = 0;
update t_guild set last_banquet_time = 0 where last_banquet_time >= UNIX_TIMESTAMP(concat(date_format(now(), '%Y%m%d'), '100000'))