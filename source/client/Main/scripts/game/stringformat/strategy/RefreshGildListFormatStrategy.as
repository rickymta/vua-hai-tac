package game.stringformat.strategy
{
   import game.items.framework.templates.Template_Equipment;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class RefreshGildListFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function RefreshGildListFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc2_:Template_Equipment = param1.template;
         var _loc3_:String = "";
         if(_loc2_.baseLife)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.54"),Math.floor(param1.getGildLife()),"") + "\n";
         }
         if(_loc2_.basePhyAtt)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.55"),Math.floor(param1.getGildPhyAtt()),"") + "\n";
         }
         if(_loc2_.basePhyDef)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.56"),Math.floor(param1.getGildPhyDef()),"") + "\n";
         }
         if(_loc2_.baseKilAtt)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.57"),Math.floor(param1.getGildKilAtt()),"") + "\n";
         }
         if(_loc2_.baseKilDef)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.58"),Math.floor(param1.getGildKilDef()),"") + "\n";
         }
         if(_loc2_.baseMagAtt)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.59"),Math.floor(param1.getGildMagAtt()),"") + "\n";
         }
         if(_loc2_.baseMagDef)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.60"),Math.floor(param1.getGildMagDef()),"") + "\n";
         }
         return _loc3_;
      }
   }
}

