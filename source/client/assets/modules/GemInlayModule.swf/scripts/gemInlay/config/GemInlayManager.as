package gemInlay.config
{
   import game.manager.XmlManager;
   import util.Globalization;
   
   public class GemInlayManager
   {
      
      public static const OPEN_POUR_LEVEL:int = 0;
      
      public function GemInlayManager()
      {
         super();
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

