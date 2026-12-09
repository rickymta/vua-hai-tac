package game.xmlParsers.elementLevelUp
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import util.Globalization;
   
   public class ElementLevelUpManager
   {
      
      public function ElementLevelUpManager()
      {
         super();
      }
      
      public static function getBuyItemNum(param1:int) : int
      {
         var num:int = 0;
         var buyXml:XML = null;
         var numArr:Array = null;
         var len:int = 0;
         var i:int = 0;
         var vip:int = param1;
         num = 1;
         buyXml = XmlManager.getXml("vip").children().(@level == vip)[0];
         if(!buyXml)
         {
            return num;
         }
         numArr = String(buyXml.@elementExpNum).split("|");
         len = int(numArr.length);
         i = 0;
         while(i < len)
         {
            if(int(numArr[i]) != 0)
            {
               num++;
            }
            i++;
         }
         return num;
      }
      
      public static function getBuyExpInfo(param1:int) : Array
      {
         var elementXML:XML = null;
         var bellyCostArr:Array = null;
         var juniorCostArr:Array = null;
         var seniorCostArr:Array = null;
         var batchCostArr:Array = null;
         var bellyNums:int = 0;
         var userVip:int = 0;
         var vipXML:XML = null;
         var numArr:Array = null;
         var gradeId:int = param1;
         elementXML = XmlManager.getXml("element").children()[0];
         bellyCostArr = String(elementXML.@bellyCost).split("|");
         juniorCostArr = String(elementXML.@juniorGold).split("|");
         seniorCostArr = String(elementXML.@seniorGold).split("|");
         batchCostArr = String(elementXML.@batchGold).split("|");
         bellyNums = int(elementXML.@bellyBuyNum);
         userVip = MainData.getInstance().userData.vip;
         vipXML = XmlManager.getXml("vip").children().(@level == userVip)[0];
         numArr = String(vipXML.@elementExpNum).split("|");
         switch(gradeId)
         {
            case 1:
               return ["elementExpBuy1","button_big",Globalization.getString("gem.27"),bellyCostArr[0],bellyCostArr[1],"belly",bellyNums];
            case 2:
               return ["elementExpBuy2","button_big",Globalization.getString("AstrolabeBuyStone.6"),juniorCostArr[0],juniorCostArr[1],"gold",numArr[0]];
            case 3:
               return ["elementExpBuy3","battleHelp_Btn_change",Globalization.getString("AstrolabeBuyStone.7"),seniorCostArr[0],seniorCostArr[1],"gold",numArr[1]];
            case 4:
               return ["elementExpBuy4","button_purple",Globalization.getString("AstrolabeBuyStone.8"),batchCostArr[0],batchCostArr[1],"gold",numArr[2]];
            default:
               return ["elementExpBuy1","button_big",Globalization.getString("gem.27"),bellyCostArr[0],bellyCostArr[1],"gold",bellyNums];
         }
      }
   }
}

