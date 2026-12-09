package game.stringformat.strategy
{
   import game.items.framework.items.PartnerDress;
   import game.items.framework.templates.Template_PartnerDress;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class PartnerDressSecret_propertyListFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function PartnerDressSecret_propertyListFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc2_:PartnerDress = param1.item;
         var _loc3_:Template_PartnerDress = param1.temp;
         var _loc4_:String = "";
         var _loc5_:Array = _loc3_.mist_level_open;
         var _loc6_:Array = _loc3_.mist_level_open_num;
         var _loc7_:int = _loc3_.mist_level;
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            switch(int(_loc5_[_loc8_]))
            {
               case 1:
                  if(!_loc2_)
                  {
                     _loc4_ += "<font color=\'#999999\'>" + "【" + (_loc8_ + 1) + "】" + _loc3_["mist_dem" + (_loc8_ + 1)] + StringUtil.substitute(Globalization.getString("Strengthen.178"),_loc6_[_loc8_]) + "</font>" + "\n";
                  }
                  else if(_loc2_.reinforce_level >= _loc6_[_loc8_])
                  {
                     _loc4_ += "【" + (_loc8_ + 1) + "】" + _loc3_["mist_dem" + (_loc8_ + 1)] + "\n";
                  }
                  else
                  {
                     _loc4_ += "<font color=\'#999999\'>" + "【" + (_loc8_ + 1) + "】" + _loc3_["mist_dem" + (_loc8_ + 1)] + StringUtil.substitute(Globalization.getString("Strengthen.178"),_loc6_[_loc8_]) + "</font>" + "\n";
                  }
                  _loc4_ += "</font>";
                  break;
               case 2:
                  if(!_loc2_)
                  {
                     _loc4_ += "<font color=\'#999999\'>" + "【" + (_loc8_ + 1) + "】" + _loc3_["mist_dem" + (_loc8_ + 1)] + StringUtil.substitute(Globalization.getString("Strengthen.179"),_loc6_[_loc8_]) + "</font>" + "\n";
                  }
                  else if(_loc2_.fight_num >= _loc6_[_loc8_])
                  {
                     _loc4_ += "【" + (_loc8_ + 1) + "】" + _loc3_["mist_dem" + (_loc8_ + 1)] + "\n";
                  }
                  else
                  {
                     _loc4_ += "<font color=\'#999999\'>" + "【" + (_loc8_ + 1) + "】" + _loc3_["mist_dem" + (_loc8_ + 1)] + StringUtil.substitute(Globalization.getString("Strengthen.179"),_loc6_[_loc8_] - _loc2_.fight_num) + "</font>" + "\n";
                  }
                  _loc4_ += "</font>";
                  break;
               case 0:
                  _loc4_ += "<font color=\'#999999\'>" + Globalization.getString("Strengthen.180") + "</font>" + "\n";
            }
            _loc8_++;
         }
         return _loc4_;
      }
   }
}

