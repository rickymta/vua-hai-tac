package modules.activeStatistics.view
{
   public class ActiveType
   {
      
      public static const type2:int = 2;
      
      public static const type3:int = 3;
      
      public static const type4:int = 4;
      
      public static const type5:int = 5;
      
      public static const type6:int = 6;
      
      public static const type7:int = 7;
      
      public static const type8:int = 8;
      
      public static const type9:int = 9;
      
      public static const type10:int = 10;
      
      public static const type11:int = 11;
      
      public static const type12:int = 12;
      
      public static const type13:int = 13;
      
      public static const type14:int = 14;
      
      public static const type15:int = 15;
      
      public static const type16:int = 16;
      
      public static const type17:int = 17;
      
      public static const type18:int = 18;
      
      public static const type19:int = 19;
      
      public static const type20:int = 20;
      
      public static const type22:int = 22;
      
      public static const type23:int = 23;
      
      public static const type24:int = 24;
      
      public static const type25:int = 25;
      
      public static const type26:int = 26;
      
      public static const type27:int = 27;
      
      public static const type28:int = 28;
      
      public static const type29:int = 29;
      
      public static const type30:int = 30;
      
      public static const type31:int = 31;
      
      public static const type32:int = 32;
      
      public static const type33:int = 33;
      
      public static const type34:int = 34;
      
      public static const type35:int = 35;
      
      public static const type36:int = 36;
      
      public static const type37:int = 37;
      
      public function ActiveType()
      {
         super();
      }
      
      public static function getValue(param1:Object, param2:int) : int
      {
         var _loc3_:int = 0;
         switch(param2)
         {
            case type2:
               _loc3_ = int(param1.sail_times);
               break;
            case type3:
               _loc3_ = int(param1.cook_times);
               break;
            case type4:
               _loc3_ = int(param1.order_times);
               break;
            case type5:
               _loc3_ = int(param1.day_task_times);
               break;
            case type6:
               _loc3_ = int(param1.fetch_salary);
               break;
            case type7:
               _loc3_ = int(param1.play_slave_times);
               break;
            case type8:
               _loc3_ = int(param1.reinforce_times);
               break;
            case type9:
               _loc3_ = int(param1.elite_atk_times);
               break;
            case type10:
               _loc3_ = int(param1.explore_times);
               break;
            case type11:
               _loc3_ = int(param1.arena_times);
               break;
            case type12:
               _loc3_ = int(param1.rob_times);
               break;
            case type13:
               _loc3_ = int(param1.port_atk_times);
               break;
            case type14:
               _loc3_ = int(param1.donate_times);
               break;
            case type15:
               _loc3_ = int(param1.resource_times);
               break;
            case type16:
               _loc3_ = int(param1.talks_times);
               break;
            case type17:
               _loc3_ = int(param1.treasure_times);
               break;
            case type18:
               _loc3_ = int(param1.smelting_times);
               break;
            case type19:
               _loc3_ = int(param1.hero_rapid_times);
               break;
            case type20:
               _loc3_ = int(param1.goodwill_gift_times);
               break;
            case type22:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.astro_exp_times) ? int(param1.va_active_info.astro_exp_times) : 0;
               break;
            case type23:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.gold_soul_times) ? int(param1.va_active_info.gold_soul_times) : 0;
               break;
            case type24:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.impel_prize_times) ? int(param1.va_active_info.impel_prize_times) : 0;
               break;
            case type25:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.card_salary_times) ? int(param1.va_active_info.card_salary_times) : 0;
               break;
            case type25:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.card_salary_times) ? int(param1.va_active_info.card_salary_times) : 0;
               break;
            case type26:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.bejeweled_times) ? int(param1.va_active_info.bejeweled_times) : 0;
               break;
            case type27:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.summon_crystal) ? int(param1.va_active_info.summon_crystal) : 0;
               break;
            case type28:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.allblue_collect_times) ? int(param1.va_active_info.allblue_collect_times) : 0;
               break;
            case type29:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.cruise_times) ? int(param1.va_active_info.cruise_times) : 0;
               break;
            case type30:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.haki_times) ? int(param1.va_active_info.haki_times) : 0;
               break;
            case type31:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.dailyworship_times) ? int(param1.va_active_info.dailyworship_times) : 0;
               break;
            case type32:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.reforceworldboat_times) ? int(param1.va_active_info.reforceworldboat_times) : 0;
               break;
            case type33:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.buyguildtechpoint_times) ? int(param1.va_active_info.buyguildtechpoint_times) : 0;
               break;
            case type34:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.buyelementpoint_times) ? int(param1.va_active_info.buyelementpoint_times) : 0;
               break;
            case type35:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.allblue_catchfish_times) ? int(param1.va_active_info.allblue_catchfish_times) : 0;
               break;
            case type36:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.elves_feed) ? int(param1.va_active_info.elves_feed) : 0;
               break;
            case type37:
               _loc3_ = Boolean(param1.va_active_info) && Boolean(param1.va_active_info.tm_get_hero_income) ? int(param1.va_active_info.tm_get_hero_income) : 0;
         }
         return _loc3_;
      }
   }
}

