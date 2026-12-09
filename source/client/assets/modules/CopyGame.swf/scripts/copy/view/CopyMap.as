package copy.view
{
   import game.data.MainData;
   import game.data.copy.CopyInfo;
   import game.manager.XmlManager;
   import game.xmlParsers.copy.Copy;
   
   public class CopyMap extends AbstractCopyMap
   {
      
      public function CopyMap(param1:XML = null)
      {
         super(param1);
      }
      
      override protected function retriveBornList() : Array
      {
         var _loc1_:CopyInfo = MainData.getInstance().copyData.getCurrentCopyInfo();
         return _loc1_.getBornList();
      }
      
      override protected function armieshasPrize(param1:int) : Boolean
      {
         var arrPrize:Array;
         var allPrizesArmyHas:XMLList;
         var copyInfo:CopyInfo = null;
         var prizeXml:XML = null;
         var id:int = param1;
         copyInfo = MainData.getInstance().copyData.getCurrentCopyInfo();
         if(copyInfo == null)
         {
            return false;
         }
         arrPrize = Copy(copyInfo.copy).prizeId;
         allPrizesArmyHas = XmlManager.copyPrizeType.prize.(@armyId == id);
         if(Boolean(allPrizesArmyHas) && allPrizesArmyHas.toXMLString() != "")
         {
            for each(prizeXml in allPrizesArmyHas)
            {
               if(prizeXml.@defeatNum != "")
               {
                  if(arrPrize.indexOf(int(prizeXml.@prizeId)) == -1)
                  {
                     if(copyInfo.getDefeatArmyTimes(id) < prizeXml.@defeatNum)
                     {
                        return true;
                     }
                  }
               }
            }
         }
         return false;
      }
   }
}

