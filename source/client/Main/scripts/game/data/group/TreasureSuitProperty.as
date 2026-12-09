package game.data.group
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.XmlManager;
   import mmo.ui.control.infoMC.IconInfoMC;
   
   public class TreasureSuitProperty
   {
      
      private static var _treasureTypeArr:Array = [];
      
      private static var _xmlDic:Dictionary = new Dictionary();
      
      public function TreasureSuitProperty()
      {
         super();
      }
      
      public static function getTreasureSuitArr(param1:int, param2:int) : Array
      {
         var model:HeroDetailData;
         var treasureList:Array;
         var treasureSuit:Array;
         var suitXML:XML = null;
         var treasure:TreasureItem = null;
         var suitId:int = param1;
         var heroId:int = param2;
         var hasArr:Array = [];
         if(_xmlDic[suitId])
         {
            suitXML = _xmlDic[suitId];
         }
         else
         {
            suitXML = XmlManager.getXml("treasureSuit").children().(@id == suitId)[0];
            _xmlDic[suitId] = suitXML;
         }
         if(!suitXML)
         {
            return hasArr;
         }
         model = MainData.getInstance().groupData.indexHeroByid(heroId);
         if(model == null)
         {
            return hasArr;
         }
         treasureList = model.treasureList;
         treasureSuit = String(suitXML.@treasure).split(",");
         for each(treasure in treasureList)
         {
            if(treasureSuit.indexOf(String(treasure.template.id)) != -1)
            {
               hasArr.push(String(treasure.template.id));
            }
         }
         return hasArr;
      }
      
      public static function showTreasureSuit(param1:TreasureItem, param2:int, param3:Point, param4:DisplayObject) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc5_:Template_Treasure = param1.template as Template_Treasure;
         var _loc6_:int = _loc5_.suit_id;
         if(_loc6_ <= 0)
         {
            return;
         }
         var _loc7_:Array = getTreasureSuitArr(_loc6_,param2);
         IconInfoMC.setContrastObjectContent([{
            "txt":"",
            "temp":_loc5_,
            "item":param1
         },{
            "txt":"",
            "temp":_loc5_,
            "item":param1,
            "append":true,
            "hasArr":_loc7_
         }]);
         param3 = param4.parent.localToGlobal(param3);
         param3.x += param4.width;
         IconInfoMC.showInfoMcs(param3,param4.width);
      }
      
      public static function indexTreausrSuitProperty(param1:Array, param2:int) : Number
      {
         var suitXML:XML = null;
         var typeArr:Array = null;
         var suitId:int = 0;
         var len:int = 0;
         var i:int = 0;
         var propertyStr:String = null;
         var propertyArr:Array = null;
         var propertyInfo:String = null;
         var property:Array = null;
         var treasureList:Array = param1;
         var propertyType:int = param2;
         var listCopy:Array = treasureList.slice();
         var totalValue:Number = 0;
         _treasureTypeArr.length = 0;
         findTreasureType(listCopy);
         for each(typeArr in _treasureTypeArr)
         {
            suitId = int(typeArr[0]);
            if(_xmlDic[suitId])
            {
               suitXML = _xmlDic[suitId];
            }
            else
            {
               suitXML = XmlManager.getXml("treasureSuit").children().(@id == suitId)[0];
               _xmlDic[suitId] = suitXML;
            }
            if(suitXML)
            {
               len = int(typeArr.length);
               i = 1;
               while(i <= len)
               {
                  propertyStr = suitXML.attribute("property" + i);
                  if(!(propertyStr == null || propertyStr == "0"))
                  {
                     propertyArr = propertyStr.split(",");
                     for each(propertyInfo in propertyArr)
                     {
                        property = propertyInfo.split("|");
                        if(int(property[0]) == propertyType)
                        {
                           totalValue += int(property[1]);
                        }
                     }
                  }
                  i++;
               }
            }
         }
         return totalValue;
      }
      
      private static function findTreasureType(param1:Array) : void
      {
         var _loc4_:* = 0;
         var _loc2_:Template_Treasure = (param1.shift() as TreasureItem).template as Template_Treasure;
         var _loc3_:Array = [];
         if(_loc2_.suit_id > 0)
         {
            _loc3_.push(_loc2_.suit_id);
            _loc4_ = 0;
            while(_loc4_ < param1.length)
            {
               _loc2_ = (param1[_loc4_] as TreasureItem).template as Template_Treasure;
               if(_loc3_.indexOf(_loc2_.suit_id) != -1)
               {
                  _loc3_.push(_loc2_.suit_id);
                  param1.splice(_loc4_,1);
                  _loc4_--;
               }
               _loc4_++;
            }
            _treasureTypeArr.push(_loc3_);
         }
         if(param1.length > 0)
         {
            findTreasureType(param1);
         }
      }
   }
}

