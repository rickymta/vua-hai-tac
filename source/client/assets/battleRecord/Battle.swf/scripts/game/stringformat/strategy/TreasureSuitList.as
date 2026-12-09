package game.stringformat.strategy
{
   import game.items.ItemQualityInfo;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.XmlManager;
   import game.xmlParsers.affix.AffixManager;
   import util.Globalization;
   
   public class TreasureSuitList extends AbstractStringFormatStrategy
   {
      
      public function TreasureSuitList()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var item:TreasureItem = null;
         var temp:Template_Treasure = null;
         var hasNum:int = 0;
         var suitId:int = 0;
         var suitXML:XML = null;
         var treasureList:Array = null;
         var totalNum:int = 0;
         var result:String = null;
         var affixId:int = 0;
         var affixValue:int = 0;
         var i:int = 0;
         var propertyInfo:String = null;
         var propertyInfoArr:Array = null;
         var property:String = null;
         var data:* = param1;
         item = data.item;
         temp = data.temp;
         hasNum = int(data.hasArr.length);
         suitId = temp.suit_id;
         suitXML = XmlManager.getXml("treasureSuit").children().(@id == suitId)[0];
         treasureList = String(suitXML.@treasure).split(",");
         totalNum = int(treasureList.length);
         result = "";
         i = 1;
         while(i <= totalNum)
         {
            propertyInfo = suitXML.attribute("property" + i);
            if(!(propertyInfo == "" || propertyInfo == "0"))
            {
               propertyInfoArr = propertyInfo.split(",");
               result += "[" + i + "]" + Globalization.getString("infoMc.81") + "\n";
               for each(property in propertyInfoArr)
               {
                  affixId = int(property.split("|")[0]);
                  affixValue = int(property.split("|")[1]);
                  if(i <= hasNum)
                  {
                     result += "<font color=\'" + this.parseColor(temp.quality) + "\'>" + AffixManager.creatAffix(affixId,affixValue).print() + "</font>\n";
                  }
                  else
                  {
                     result += "<font color=\'#999999\'>" + AffixManager.creatAffix(affixId,affixValue).print() + "</font>\n";
                  }
               }
               if(i < totalNum)
               {
                  result += "\n";
               }
            }
            i++;
         }
         return result;
      }
      
      private function parseColor(param1:int) : String
      {
         var _loc2_:int = int(ItemQualityInfo.getQualityColor(param1));
         return "#" + _loc2_.toString(16);
      }
   }
}

