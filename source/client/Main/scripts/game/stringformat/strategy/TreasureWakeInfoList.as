package game.stringformat.strategy
{
   import game.data.group.HeroDataUtil;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.xmlParsers.cachet.CachetPropertyManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TreasureWakeInfoList extends AbstractStringFormatStrategy
   {
      
      public function TreasureWakeInfoList()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc11_:int = 0;
         var _loc12_:XML = null;
         var _loc13_:int = 0;
         var _loc2_:TreasureItem = param1.item;
         var _loc3_:Template_Treasure = param1.temp;
         var _loc4_:int = _loc3_.max_sealLayer;
         var _loc5_:String = "";
         var _loc6_:String = "";
         var _loc7_:Array = _loc3_.wakeNeedSealOpenNum;
         var _loc8_:Array = _loc3_.wakeProperties;
         var _loc9_:int = int(_loc8_.length);
         var _loc10_:int = 0;
         while(_loc10_ < _loc9_)
         {
            if(Boolean(_loc2_) && Boolean(_loc7_[_loc10_] <= _loc2_.hasInfoLayerNum) && _loc2_.hasInfoLayerNum != 0)
            {
               _loc11_ = int(_loc8_[_loc10_]);
               _loc12_ = CachetPropertyManager.instance.getXMLBySealID(_loc11_);
               _loc13_ = int(_loc12_.@affixID);
               if(int(_loc12_.@bindHero) != 0)
               {
                  _loc5_ += HeroDataUtil.indexHeroNameBytid(_loc12_.@bindHero);
               }
               if(int(_loc12_.@star_lv) >= 10)
               {
                  _loc6_ += int(_loc12_.@star_lv) + ":]" + "\n";
               }
               else
               {
                  _loc6_ += int(_loc12_.@star_lv) + "  :]" + "\n";
               }
               if(_loc13_ != 0)
               {
                  _loc5_ += _loc2_.getSealPropertyBySealID(_loc11_).print() + "\n";
               }
               else
               {
                  _loc5_ += StringUtil.substitute(Globalization.getString("infoMc.65"),Math.floor(int(_loc12_.@noun_addRate) / 100)) + "\n";
               }
            }
            else
            {
               _loc5_ += StringUtil.substitute(Globalization.getString("infoMc.66"),_loc7_[_loc10_]) + "\n";
            }
            _loc5_ += "</font>";
            _loc10_++;
         }
         return _loc5_ + "|" + _loc6_;
      }
   }
}

