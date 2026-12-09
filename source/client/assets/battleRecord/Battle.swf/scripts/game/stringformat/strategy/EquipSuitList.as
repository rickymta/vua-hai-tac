package game.stringformat.strategy
{
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Equipment;
   import game.items.framework.templates.Template_Equipment;
   import game.manager.XmlManager;
   import game.xmlParsers.affix.AffixManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class EquipSuitList extends AbstractStringFormatStrategy
   {
      
      public function EquipSuitList()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:Array = null;
         var _loc12_:int = 0;
         var _loc2_:Equipment = param1.item;
         var _loc3_:Template_Equipment = param1.temp;
         var _loc4_:int = int(param1.hasArr.length);
         var _loc5_:int = _loc3_.suit_id;
         var _loc6_:Array = this.getSuitData(param1.hasArr,_loc3_.lvLimit);
         var _loc7_:String = "";
         var _loc10_:int = 0;
         while(_loc10_ < _loc6_.length)
         {
            _loc11_ = _loc6_[_loc10_].suit.split(",");
            _loc7_ += "[" + _loc6_[_loc10_].suitID + "]" + "  " + _loc6_[_loc10_].name + "(" + StringUtil.substitute(Globalization.getString("Globalization.345"),_loc6_[_loc10_].lv) + ")" + "\n";
            _loc12_ = 0;
            while(_loc12_ < _loc11_.length)
            {
               _loc8_ = int(String(_loc11_[_loc12_]).split("|")[0]);
               _loc9_ = int(String(_loc11_[_loc12_]).split("|")[1]);
               if(Boolean(_loc6_[_loc10_].hasOwnProperty("isColor")) && Boolean(_loc6_[_loc10_].isColor))
               {
                  _loc7_ += "<font color=\'" + this.parseColor(_loc3_.quality) + "\'>" + AffixManager.creatAffix(_loc8_,_loc9_).print() + "</font>\n";
               }
               else
               {
                  _loc7_ += "<font color=\'#999999\'>" + AffixManager.creatAffix(_loc8_,_loc9_).print() + "</font>\n";
               }
               _loc12_++;
            }
            if(_loc10_ < _loc6_.length)
            {
               _loc7_ += "\n";
            }
            _loc10_++;
         }
         return _loc7_;
      }
      
      public function setArr(param1:Object, param2:Object) : Number
      {
         var _loc3_:int = int(param1.lv);
         var _loc4_:int = int(param2.lv);
         if(_loc3_ > _loc4_)
         {
            return -1;
         }
         if(_loc3_ == _loc4_)
         {
            return 0;
         }
         return 1;
      }
      
      public function getSuitData(param1:Array, param2:int) : Array
      {
         var suitXML:XML = null;
         var treasureList:Array = null;
         var propertyInfo:String = null;
         var arr:Array = param1;
         var lv:int = param2;
         var arrSet:Array = arr.sort(this.setArr);
         var suitData:Array = [];
         var i:int = 1;
         while(i < 7)
         {
            if(i < arrSet.length)
            {
               suitXML = XmlManager.getXml("allblue_darkgoldequip").children().(@level == arrSet[i].lv)[0];
               if(suitXML)
               {
                  treasureList = String(suitXML.@equipmentId).split(",");
                  if(treasureList.indexOf(String(arrSet[i].id)) != -1)
                  {
                     propertyInfo = suitXML.attribute("property" + (i + 1));
                     if(propertyInfo)
                     {
                        suitData.push({
                           "suit":propertyInfo,
                           "suitID":i + 1,
                           "isColor":true,
                           "lv":arrSet[i].lv,
                           "name":String(suitXML.@name)
                        });
                     }
                  }
               }
               else
               {
                  suitXML = XmlManager.getXml("allblue_darkgoldequip").children().(@level == lv)[0];
                  propertyInfo = suitXML.attribute("property" + (i + 1));
                  if(propertyInfo)
                  {
                     suitData.push({
                        "suit":propertyInfo,
                        "suitID":i + 1,
                        "isColor":false,
                        "lv":lv,
                        "name":String(suitXML.@name)
                     });
                  }
               }
            }
            else
            {
               suitXML = XmlManager.getXml("allblue_darkgoldequip").children().(@level == lv)[0];
               propertyInfo = suitXML.attribute("property" + (i + 1));
               if(propertyInfo)
               {
                  suitData.push({
                     "suit":propertyInfo,
                     "suitID":i + 1,
                     "isColor":false,
                     "lv":lv,
                     "name":String(suitXML.@name)
                  });
               }
            }
            i++;
         }
         return suitData;
      }
      
      private function parseColor(param1:int) : String
      {
         var _loc2_:int = int(ItemQualityInfo.getQualityColor(param1));
         return "#" + _loc2_.toString(16);
      }
   }
}

