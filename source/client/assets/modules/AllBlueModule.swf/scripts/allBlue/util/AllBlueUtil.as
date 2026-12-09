package allBlue.util
{
   import flash.display.InteractiveObject;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import mmo.ext.filter.FilterLib;
   import util.Globalization;
   
   public class AllBlueUtil
   {
      
      public static const MATERIAL_MAX_NUM:int = 5;
      
      public static const GET_ITEM_TIME:int = 5000;
      
      public static const GET_ITEM_TIME_SPACE:int = 150;
      
      public static const GOLD_NUM_GRADE1:int = 9;
      
      public static const GOLD_NUM_GRADE2:int = 12;
      
      public static const MARKET_DEAL_NUM:int = 6;
      
      public static const SC_HIT_MONSTERS:String = "SomeMonsters";
      
      public static const ATTACK_New_MONSTER:String = "AttackNewMonster";
      
      public static const ITEM_TOBAG_COMPLETE:String = "ItemToBagComplete";
      
      public static const UPDATE_ALLBLUE_UPGRADE:String = "UpdataAllblueUpgrade";
      
      public static const SHOW_ALLBLUE_LEVELUP:String = "ShowAllblueLevelUp";
      
      public function AllBlueUtil()
      {
         super();
      }
      
      public static function getMaterialPoint(param1:int) : Point
      {
         switch(param1)
         {
            case 1:
               return new Point(310,142);
            case 2:
               return new Point(272,392);
            case 3:
               return new Point(602,442);
            case 4:
               return new Point(890,426);
            case 5:
               return new Point(734,172);
            default:
               return new Point(0,0);
         }
      }
      
      public static function getMaterialNameById(param1:int) : String
      {
         switch(param1)
         {
            case 1:
               return Globalization.getString("AllBlue.16");
            case 2:
               return Globalization.getString("AllBlue.17");
            case 3:
               return Globalization.getString("AllBlue.18");
            case 4:
               return Globalization.getString("AllBlue.19");
            case 5:
               return Globalization.getString("AllBlue.20");
            default:
               return "";
         }
      }
      
      public static function getIconUrlById(param1:int) : String
      {
         return "bitmaps/userHeads/luoli.png";
      }
      
      public static function getTextFilterByQuality(param1:int) : GlowFilter
      {
         switch(param1)
         {
            case 1:
               return FilterLib.glow_0x3c3c3c;
            case 2:
               return FilterLib.glow_0x005902;
            case 3:
               return FilterLib.glow_0x001eff;
            default:
               return FilterLib.glow_0x3c3c3c;
         }
      }
      
      public static function getSmallFishSizeById(param1:int) : Array
      {
         switch(param1)
         {
            case 200010:
               return [120,39];
            case 200008:
               return [84,47];
            case 200004:
               return [65,45];
            case 200005:
               return [54,37];
            case 200002:
               return [70,39];
            case 200006:
               return [53,37];
            case 200007:
               return [110,26];
            case 200009:
               return [103,37];
            case 200003:
               return [74,48];
            case 200001:
               return [58,34];
            default:
               return [];
         }
      }
      
      public static function setBtnBehavier(param1:Boolean, param2:InteractiveObject) : void
      {
         if(param1)
         {
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,param2);
         }
         else
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,param2,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
         }
      }
   }
}

