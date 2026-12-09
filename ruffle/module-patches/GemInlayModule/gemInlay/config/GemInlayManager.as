package gemInlay.config
{
   import game.data.MainData;
   import game.items.framework.items.Gem;
   import game.items.framework.templates.Template_Gem;
   import game.manager.XmlManager;
   import game.xmlParsers.upgrade.UpgradeManager;
   import util.Globalization;
   
   public class GemInlayManager
   {
      
      public static const OPEN_POUR_LEVEL:int = 0;
      
      public function GemInlayManager()
      {
         super();
      }
      
      public static const LEVEL_CAP:int = 200;
      
      public static function levelCap(param1:Gem) : int
      {
         var _loc2_:int = int(Template_Gem(param1.template).maxLevel);
         var _loc3_:int = int(MainData.getInstance().groupData.roleModle.level);
         if(_loc3_ < _loc2_)
         {
            _loc2_ = _loc3_;
         }
         if(_loc2_ > LEVEL_CAP)
         {
            _loc2_ = LEVEL_CAP;
         }
         if(_loc2_ < 1)
         {
            _loc2_ = 1;
         }
         return _loc2_;
      }
      
      public static function totalExpForLevel(param1:Gem, param2:int) : Number
      {
         var _loc3_:XML = UpgradeManager.instance.getUpgradeInfoByID(Template_Gem(param1.template).upgradeID);
         var _loc4_:Number = 0;
         var _loc5_:int = 2;
         while(_loc5_ <= param2)
         {
            _loc4_ += Number(_loc3_.attribute("lv_" + _loc5_));
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function capTip(param1:Gem) : String
      {
         return " (Lv tối đa = cấp nhân vật, tối đa " + LEVEL_CAP + ": Lv." + levelCap(param1) + ")";
      }
      
      public static function getBuyExpInfo(param1:int) : Array
      {
         var buyXmlList:XMLList = null;
         var gradeId:int = param1;
         buyXmlList = XmlManager.gemExp.children().(@id == gradeId);
         switch(gradeId)
         {
            case 1:
               return ["buyGemBg1","button_big",Globalization.getString("gem.27"),buyXmlList.@buyExp,buyXmlList.@buyExpNeedGold];
            case 2:
               return ["buyGemBg2","battleHelp_Btn_change",Globalization.getString("AstrolabeBuyStone.7"),buyXmlList.@buyExp,buyXmlList.@buyExpNeedGold];
            case 3:
               return ["buyGemBg3","button_purple",Globalization.getString("AstrolabeBuyStone.8"),buyXmlList.@buyExp,buyXmlList.@buyExpNeedGold];
            default:
               return ["buyGemBg1","button_big",Globalization.getString("gem.27"),buyXmlList.@buyExp,buyXmlList.@buyExpNeedGold];
         }
      }
   }
}

