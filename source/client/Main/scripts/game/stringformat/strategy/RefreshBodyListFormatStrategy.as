package game.stringformat.strategy
{
   import game.items.framework.templates.Template_Treasure;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class RefreshBodyListFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function RefreshBodyListFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc2_:* = param1.temp;
         var _loc3_:* = param1.item;
         var _loc4_:String = "";
         if(_loc2_.baseLife)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("infoMc.54"),_loc2_.baseLife,_loc3_ ? " + " + _loc3_.getStrengthenLife() : "") + "\n";
            if(!(_loc2_ is Template_Treasure))
            {
               _loc4_ += "<font color=\'#00FF00\'>" + Globalization.getString("info.5") + " " + _loc2_.lifePL + "</font>\n";
            }
         }
         if(_loc2_.basePhyAtt)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("infoMc.55"),_loc2_.basePhyAtt,_loc3_ ? " + " + _loc3_.getStrengthenPhyAtt() : "") + "\n";
            if(!(_loc2_ is Template_Treasure))
            {
               _loc4_ += "<font color=\'#00FF00\'>" + Globalization.getString("info.5") + " " + _loc2_.phyAttPL + "</font>\n";
            }
         }
         if(_loc2_.basePhyDef)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("infoMc.56"),_loc2_.basePhyDef,_loc3_ ? " + " + _loc3_.getStrengthenPhyDef() : "") + "\n";
            if(!(_loc2_ is Template_Treasure))
            {
               _loc4_ += "<font color=\'#00FF00\'>" + Globalization.getString("info.5") + " " + _loc2_.phyDefPL + "</font>\n";
            }
         }
         if(_loc2_.baseKilAtt)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("infoMc.57"),_loc2_.baseKilAtt,_loc3_ ? " + " + _loc3_.getStrengthenKilAtt() : "") + "\n";
            if(!(_loc2_ is Template_Treasure))
            {
               _loc4_ += "<font color=\'#00FF00\'>" + Globalization.getString("info.5") + " " + _loc2_.kilAttPL + "</font>\n";
            }
         }
         if(_loc2_.baseKilDef)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("infoMc.58"),_loc2_.baseKilDef,_loc3_ ? " + " + _loc3_.getStrengthenKilDef() : "") + "\n";
            if(!(_loc2_ is Template_Treasure))
            {
               _loc4_ += "<font color=\'#00FF00\'>" + Globalization.getString("info.5") + " " + _loc2_.kilDefPL + "</font>\n";
            }
         }
         if(_loc2_.baseMagAtt)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("infoMc.59"),_loc2_.baseMagAtt,_loc3_ ? " + " + _loc3_.getStrengthenMagAtt() : "") + "\n";
            if(!(_loc2_ is Template_Treasure))
            {
               _loc4_ += "<font color=\'#00FF00\'>" + Globalization.getString("info.5") + " " + _loc2_.magAttPL + "</font>\n";
            }
         }
         if(_loc2_.baseMagDef)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("infoMc.60"),_loc2_.baseMagDef,_loc3_ ? " + " + _loc3_.getStrengthenMagDef() : "") + "\n";
            if(!(_loc2_ is Template_Treasure))
            {
               _loc4_ += "<font color=\'#00FF00\'>" + Globalization.getString("info.5") + " " + _loc2_.magDefPL + "</font>\n";
            }
         }
         return _loc4_;
      }
   }
}

