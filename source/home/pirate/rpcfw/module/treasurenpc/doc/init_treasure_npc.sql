drop procedure if exists Init_Treasure_Npc;

delimiter //

create procedure Init_Treasure_Npc(
begin_boat_id int,
end_boat_id int,
init_rob_cnt int)
begin
	
	declare step int;
	set step = begin_boat_id;
	
	-- 初始化寻宝NPC表，
	while step <= end_boat_id do
		insert into t_treasure_npc values (step,0,0,init_rob_cnt,0);
		set step = step + 1;
	end while;
	
end //

delimiter ;

-- call init procedure
call Init_Treasure_Npc(1,10,0);