package gemExplore.util
{
   import game.items.ItemManager;
   import game.items.framework.templates.Template_Gem;
   import game.manager.XmlManager;
   import game.xmlParsers.upgrade.UpgradeManager;
   import gemExplore.view.ui.component.IntegralGem;
   import util.Globalization;
   
   public class ExploreUtil
   {
      
      public static const EXPLODE_SPACE_NUM:int = 4;
      
      public static const EXPLODE_SIZE:uint = 8;
      
      public static const GEM_IMG_SIZE:uint = 48;
      
      public static const SENIOR_GEM_LEVEL:int = 7;
      
      public function ExploreUtil()
      {
         super();
      }
      
      public static function getSceneColor(param1:int) : String
      {
         switch(param1)
         {
            case 0:
               return "\'#00ff00\'";
            case 1:
               return "\'#00A8FF\'";
            case 2:
               return "\'#ffcc00\'";
            case 3:
               return "\'#FF0000\'";
            case 4:
               return "\'#7A00C8\'";
            default:
               return "\'#00ff00\'";
         }
      }
      
      public static function isRubbishGem(param1:int) : Boolean
      {
         if(param1 < 40001 || param1 > 50000)
         {
            return true;
         }
         return false;
      }
      
      public static function getExplodeImgBySpace(param1:int) : Array
      {
         switch(param1)
         {
            case 3:
               return ["gembomb1",27];
            case 5:
               return ["gembomb2",24];
            case 7:
               return ["gembomb3",35];
            case EXPLODE_SIZE:
               return ["gembomb4",33];
            default:
               return ["gembomb1",27];
         }
      }
      
      public static function getCostBySpace(param1:int, param2:int) : Array
      {
         var xml:XML = null;
         var id:int = param1;
         var space:int = param2;
         xml = XmlManager.getXml("gem_up").children().(@id == id)[0];
         if(!xml)
         {
            return null;
         }
         switch(space)
         {
            case 3:
               return [int(xml.@bellySpace3),int(xml.@goldSpace3)];
            case 5:
               return [int(xml.@bellySpace5),int(xml.@goldSpace5)];
            case 7:
               return [int(xml.@bellySpace7),int(xml.@goldSpace7)];
            case EXPLODE_SIZE:
               return [int(xml.@bellyAll),int(xml.@goldAll)];
            default:
               return null;
         }
      }
      
      public static function getGemIntegralInfoById(param1:int) : Object
      {
         var xml:XML = null;
         var data:Object = null;
         var id:int = param1;
         xml = XmlManager.getXml("gem_jifen").children().(@id == id)[0];
         if(!xml)
         {
            return null;
         }
         data = {};
         data.type = int(xml.@type);
         data.baseIntegral = int(xml.@baseIntegral);
         data.iconUrl = xml.@iconUrl;
         data.bombSpace = int(xml.@bombSpace);
         data.getExp = int(xml.@getExp);
         data.luckilyColor = int(xml.@luckilyColor);
         data.gemCream = int(xml.@baseEssence);
         data.isSpecial = int(xml.@isSpecial);
         return data;
      }
      
      public static function getColorByLuckilyId(param1:int) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case 1:
               _loc2_ = Globalization.getString("explore.105");
               break;
            case 2:
               _loc2_ = Globalization.getString("explore.106");
               break;
            case 3:
               _loc2_ = Globalization.getString("explore.107");
               break;
            case 4:
               _loc2_ = Globalization.getString("explore.108");
               break;
            case 5:
               _loc2_ = Globalization.getString("explore.109");
               break;
            case 6:
               _loc2_ = Globalization.getString("explore.110");
               break;
            case 7:
               _loc2_ = Globalization.getString("explore.111");
               break;
            default:
               _loc2_ = Globalization.getString("explore.105");
         }
         return _loc2_ + Globalization.getString("explore.88");
      }
      
      public static function getCanSeeTotalScoreVip() : int
      {
         var xml:XML = null;
         xml = XmlManager.getXml("gem_up").children().(@id == 1)[0];
         if(!xml)
         {
            return 0;
         }
         return int(xml.@scoreViewVip);
      }
      
      public static function getCanSeeAreaVip() : int
      {
         var xml:XML = null;
         xml = XmlManager.getXml("gem_up").children().(@id == 1)[0];
         if(!xml)
         {
            return 0;
         }
         return int(xml.@areaViewVip);
      }
      
      public static function getDisapperScore(param1:Array) : Array
      {
         var _loc5_:IntegralGem = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         for each(_loc5_ in param1)
         {
            _loc2_ += Math.floor(_loc5_.baseIntegral * _loc5_.luckilyRate);
            _loc3_ += _loc5_.exp;
            _loc4_ += _loc5_.gemCream;
         }
         return [_loc2_,_loc3_,_loc4_];
      }
      
      public static function getLevelByExp(param1:Number, param2:String) : int
      {
         var _loc3_:Template_Gem = ItemManager.getInstance().getItemTemplate(param2) as Template_Gem;
         var _loc4_:XML = UpgradeManager.instance.getUpgradeInfoByID(_loc3_.upgradeID);
         var _loc5_:int = int(_loc3_.maxLevel);
         var _loc6_:int = 2;
         while(param1 >= 0)
         {
            if(_loc6_ - 1 >= _loc5_)
            {
               break;
            }
            param1 -= int(_loc4_.attribute("lv_" + _loc6_));
            if(param1 < 0)
            {
               break;
            }
            _loc6_++;
         }
         return --_loc6_;
      }
      
      public static function getUpgradeNeedLevel(param1:int) : int
      {
         var xml:XML = null;
         var id:int = param1;
         xml = XmlManager.getXml("gem_up").children().(@id == id)[0];
         if(!xml)
         {
            return 999;
         }
         return int(xml.@upgradeNeedLevel);
      }
      
      public static function isMaxMazeLevel(param1:int) : Boolean
      {
         var xml:XML = null;
         var id:int = param1;
         xml = XmlManager.getXml("gem_up").children().(@id == id)[0];
         if(!xml)
         {
            return true;
         }
         return int(xml.@upgradeNeedLevel) >= 999;
      }
   }
}

