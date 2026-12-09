package game.items.framework.consts
{
   import util.Globalization;
   
   public final class EquipmentsType
   {
      
      public static const WEAPON:int = 1;
      
      public static const RING:int = 2;
      
      public static const BOOK:int = 3;
      
      public static const CLOTHES:int = 4;
      
      public static const HAT:int = 5;
      
      public static const CLOAK:int = 6;
      
      public static const NECKLACE:int = 7;
      
      public static const EARRING:int = 8;
      
      public static const DRESS:int = 1;
      
      public static const TREASURE_1:int = 1;
      
      public static const TREASURE_2:int = 2;
      
      public static const TREASURE_3:int = 3;
      
      public static const TREASURE_4:int = 4;
      
      public static const TREASURE_5:int = 5;
      
      public static const TREASURE_6:int = 6;
      
      public static const ELEMENT_1:int = 1;
      
      public static const ELEMENT_2:int = 2;
      
      public static const ELEMENT_3:int = 3;
      
      public static const ELEMENT_4:int = 4;
      
      public static const ELEMENT_5:int = 5;
      
      public static const ELEMENT_6:int = 6;
      
      public static const ELEMENT_7:int = 7;
      
      public static const ELEMENT_8:int = 8;
      
      public static const SHIP_CANNON:int = 101;
      
      public static const SHIP_WALLPIECE:int = 102;
      
      public static const SHIP_ARMOUR:int = 103;
      
      public static const SHIP_SAILS:int = 104;
      
      public static const SHIP_FIGUREHEAD:int = 105;
      
      public function EquipmentsType()
      {
         super();
      }
      
      public static function getDressNameByType(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 1:
               _loc2_ = Globalization.getString("user.99");
         }
         return _loc2_;
      }
      
      public static function getPartnerDressNameByType(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 1:
               _loc2_ = Globalization.getString("Strengthen.181");
         }
         return _loc2_;
      }
      
      public static function getTreasureNameByType(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case TREASURE_1:
               _loc2_ = Globalization.getString("treasureItem.1");
               break;
            case TREASURE_2:
               _loc2_ = Globalization.getString("treasureItem.2");
               break;
            case TREASURE_3:
               _loc2_ = Globalization.getString("treasureItem.3");
               break;
            case TREASURE_4:
               _loc2_ = Globalization.getString("treasureItem.4");
               break;
            case TREASURE_5:
               _loc2_ = Globalization.getString("treasureItem.7");
               break;
            case TREASURE_6:
               _loc2_ = Globalization.getString("treasureItem.8");
         }
         return _loc2_;
      }
      
      public static function getNameByType(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case WEAPON:
               _loc2_ = Globalization.wuqi;
               break;
            case RING:
               _loc2_ = Globalization.jiezhi;
               break;
            case BOOK:
               _loc2_ = Globalization.moqi;
               break;
            case CLOTHES:
               _loc2_ = Globalization.yifu;
               break;
            case HAT:
               _loc2_ = Globalization.maozi;
               break;
            case CLOAK:
               _loc2_ = Globalization.pifeng;
               break;
            case NECKLACE:
               _loc2_ = Globalization.xianglian;
               break;
            case EARRING:
               _loc2_ = "";
               break;
            case SHIP_CANNON:
               _loc2_ = Globalization.huopao;
               break;
            case SHIP_WALLPIECE:
               _loc2_ = Globalization.chuanxian;
               break;
            case SHIP_FIGUREHEAD:
               _loc2_ = Globalization.chuangshouxiang;
               break;
            case SHIP_SAILS:
               _loc2_ = Globalization.fengfan;
               break;
            case SHIP_ARMOUR:
               _loc2_ = Globalization.jiaban;
         }
         return _loc2_;
      }
      
      public static function getElementNameByType(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case ELEMENT_1:
               _loc2_ = Globalization.getString("hero.191");
               break;
            case ELEMENT_2:
               _loc2_ = Globalization.getString("hero.192");
               break;
            case ELEMENT_3:
               _loc2_ = Globalization.getString("hero.193");
               break;
            case ELEMENT_4:
               _loc2_ = Globalization.getString("hero.194");
               break;
            case ELEMENT_5:
               _loc2_ = Globalization.getString("hero.195");
               break;
            case ELEMENT_6:
               _loc2_ = Globalization.getString("hero.196");
               break;
            case ELEMENT_7:
               _loc2_ = Globalization.getString("hero.197");
               break;
            case ELEMENT_8:
               _loc2_ = Globalization.getString("hero.198");
         }
         return _loc2_;
      }
   }
}

