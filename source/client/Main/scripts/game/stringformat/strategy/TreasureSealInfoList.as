package game.stringformat.strategy
{
   import game.data.group.HeroDataUtil;
   import game.items.SealInfo;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.xmlParsers.cachet.CachetPropertyManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TreasureSealInfoList extends AbstractStringFormatStrategy
   {
      
      public function TreasureSealInfoList()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc11_:String = null;
         var _loc12_:int = 0;
         var _loc13_:XML = null;
         var _loc14_:int = 0;
         var _loc15_:String = null;
         var _loc16_:Array = null;
         var _loc17_:int = 0;
         var _loc2_:TreasureItem = param1.item;
         var _loc3_:Template_Treasure = param1.temp;
         var _loc4_:int = _loc2_ ? _loc2_.openSealNum : 0;
         var _loc5_:int = _loc2_ ? _loc2_.hasInfoLayerNum : 0;
         var _loc6_:int = _loc3_.max_sealLayer;
         var _loc7_:String = "";
         var _loc8_:String = "";
         var _loc9_:int = 0;
         if(_loc2_)
         {
            for(_loc11_ in _loc2_.seal)
            {
               _loc12_ = int(_loc2_.seal[_loc11_]);
               _loc13_ = CachetPropertyManager.instance.getXMLBySealID(_loc12_);
               _loc14_ = int(_loc13_.@affixID);
               if(int(_loc13_.@star_lv) >= _loc3_.layerStarMax[int(_loc11_) - 1])
               {
                  _loc8_ += Globalization.getString("infoMc.69") + " ";
               }
               else if(int(_loc13_.@star_lv) >= 10)
               {
                  _loc8_ += int(_loc13_.@star_lv);
               }
               else
               {
                  _loc8_ += int(_loc13_.@star_lv) + "  ";
               }
               _loc8_ += ":]" + "\n";
               _loc7_ += "<font color=\'" + this.parseColor(int(_loc13_.@star_lv),_loc3_.layerStarMax[int(_loc11_) - 1]) + "\'>";
               if(int(_loc13_.@bindHero) != 0)
               {
                  _loc7_ += HeroDataUtil.indexHeroNameBytid(_loc13_.@bindHero);
               }
               if(_loc14_ != 0)
               {
                  _loc15_ = _loc2_.getSealPropertyBySealID(_loc12_).print();
                  _loc16_ = String(_loc15_).split("+");
                  _loc17_ = String(_loc16_[1]).length;
                  if(String(_loc16_[1]).indexOf("%") != -1)
                  {
                     _loc17_ += 1;
                  }
                  _loc17_ = 5 - _loc17_;
                  _loc7_ += _loc15_ + "\n";
               }
               else
               {
                  _loc7_ += StringUtil.substitute(Globalization.getString("infoMc.65"),Math.floor(int(_loc13_.@noun_addRate) / 100)) + "\n";
               }
               _loc7_ += "</font>";
               _loc9_++;
            }
         }
         _loc8_ += "";
         var _loc10_:int = _loc9_;
         while(_loc10_ < _loc6_)
         {
            if(_loc10_ < _loc4_)
            {
               if(_loc10_ == _loc5_)
               {
                  _loc7_ += StringUtil.substitute(Globalization.getString("infoMc.68"),_loc10_ + 1) + "\n";
               }
               else
               {
                  _loc7_ += StringUtil.substitute(Globalization.getString("infoMc.62"),_loc10_ + 1) + "\n";
               }
            }
            else
            {
               _loc7_ += StringUtil.substitute(Globalization.getString("infoMc.63"),_loc10_ + 1) + "\n";
            }
            _loc10_++;
         }
         return _loc7_ + "|" + _loc8_;
      }
      
      private function parseColor(param1:int, param2:int) : String
      {
         var _loc3_:int = int(SealInfo.getSealInfoColorByQuality(param1,param2));
         return "#" + _loc3_.toString(16);
      }
   }
}

