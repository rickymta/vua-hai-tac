package game.data.group
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Element;
   import game.items.framework.templates.Template_Equipment;
   import game.manager.XmlManager;
   import mmo.ui.control.infoMC.IconInfoMC;
   
   public class HeroEquipmens
   {
      
      public var weapon:Equipment;
      
      public var ring:Equipment;
      
      public var book:Equipment;
      
      public var clothes:Equipment;
      
      public var hat:Equipment;
      
      public var cloak:Equipment;
      
      public var necklace:Equipment;
      
      public var earring:Equipment;
      
      public function HeroEquipmens()
      {
         super();
      }
      
      public static function showEquipSuit(param1:Equipment, param2:int, param3:Point, param4:DisplayObject) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc5_:Template_Equipment = param1.template as Template_Equipment;
         var _loc6_:int = _loc5_.suit_id;
         if(_loc6_ <= 0)
         {
            return;
         }
         var _loc7_:Array = getEquipSuitArr(_loc6_,param2);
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
      
      public static function getEquipSuitArr(param1:int, param2:int) : Array
      {
         var hasArr:Array = null;
         var suitXML:XML = null;
         var model:HeroDetailData = null;
         var equipsList:Array = null;
         var treasureSuit:Array = null;
         var equipItem:Equipment = null;
         var suitId:int = param1;
         var heroId:int = param2;
         hasArr = [];
         suitXML = XmlManager.getXml("allblue_darkgoldequip").children().(@id == suitId)[0];
         if(!suitXML)
         {
            return hasArr;
         }
         model = MainData.getInstance().groupData.indexHeroByid(heroId);
         if(model == null)
         {
            return hasArr;
         }
         equipsList = model.equipsList;
         treasureSuit = String(suitXML.@equipmentId).split(",");
         for each(equipItem in equipsList)
         {
            hasArr.push({
               "id":equipItem.template.id,
               "lv":Template_Equipment(equipItem.template).lvLimit
            });
         }
         return hasArr;
      }
      
      public static function indexEquipSuitProperty(param1:Array, param2:int) : Number
      {
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:Array = getSuitData(param1);
         var _loc4_:Number = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc5_].suit.split(",");
            _loc9_ = 0;
            while(_loc9_ < _loc6_.length)
            {
               _loc7_ = int(String(_loc6_[_loc9_]).split("|")[0]);
               _loc8_ = int(String(_loc6_[_loc9_]).split("|")[1]);
               if(_loc7_ == param2)
               {
                  _loc4_ += _loc8_;
               }
               _loc9_++;
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function setArr(param1:Object, param2:Object) : Number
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
      
      public static function getSuitData(param1:Array) : Array
      {
         var equipItem:Equipment = null;
         var arrSet:Array = null;
         var suitData:Array = null;
         var i:int = 0;
         var suitXML:XML = null;
         var treasureList:Array = null;
         var propertyInfo:String = null;
         var arr:Array = param1;
         var nowArr:Array = [];
         for each(equipItem in arr)
         {
            nowArr.push({
               "id":equipItem.template.id,
               "lv":Template_Equipment(equipItem.template).lvLimit
            });
         }
         arrSet = nowArr.sort(setArr);
         suitData = [];
         i = 1;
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
            }
            i++;
         }
         return suitData;
      }
      
      public static function showElement(param1:ElementItem, param2:int, param3:Point, param4:DisplayObject) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc5_:Template_Element = param1.template as Template_Element;
         IconInfoMC.setContrastObjectContent([{
            "txt":"",
            "temp":_loc5_,
            "item":param1
         },{
            "txt":"",
            "temp":_loc5_,
            "item":param1,
            "append":false
         }]);
         param3 = param4.parent.localToGlobal(param3);
         param3.x += param4.width;
         IconInfoMC.showInfoMcs(param3,param4.width);
      }
      
      public function removeAll() : void
      {
         this.weapon = null;
         this.ring = null;
         this.book = null;
         this.clothes = null;
         this.hat = null;
         this.cloak = null;
         this.necklace = null;
         this.earring = null;
      }
      
      public function getEquipmenAt(param1:int) : game.items.framework.items.Item
      {
         switch(param1)
         {
            case 1:
               return this.weapon;
            case 2:
               return this.ring;
            case 3:
               return this.book;
            case 4:
               return this.clothes;
            case 5:
               return this.hat;
            case 6:
               return this.cloak;
            case 7:
               return this.necklace;
            case 8:
               return this.earring;
            default:
               throw new Error("错误的装备位");
         }
      }
      
      public function setEquipmentAt(param1:Equipment, param2:int) : void
      {
         switch(param2)
         {
            case 1:
               this.weapon = param1;
               break;
            case 2:
               this.ring = param1;
               break;
            case 3:
               this.book = param1;
               break;
            case 4:
               this.clothes = param1;
               break;
            case 5:
               this.hat = param1;
               break;
            case 6:
               this.cloak = param1;
               break;
            case 7:
               this.necklace = param1;
               break;
            case 8:
               this.earring = param1;
               break;
            default:
               throw new Error("错误的装备位");
         }
      }
      
      public function get hasEquip() : Boolean
      {
         return this.weapon != null || this.ring != null || this.book != null || this.clothes != null || this.hat != null || this.cloak != null || this.necklace != null || this.earring != null;
      }
      
      public function get equipsList() : Array
      {
         var _loc1_:Array = [];
         this.weapon != null && _loc1_.push(this.weapon);
         this.ring != null && _loc1_.push(this.ring);
         this.book != null && _loc1_.push(this.book);
         this.clothes != null && _loc1_.push(this.clothes);
         this.hat != null && _loc1_.push(this.hat);
         this.cloak != null && _loc1_.push(this.cloak);
         this.necklace != null && _loc1_.push(this.necklace);
         this.earring != null && _loc1_.push(this.earring);
         return _loc1_;
      }
      
      public function isHasEquipmentByTempId(param1:int) : Boolean
      {
         if(Boolean(this.weapon) && this.weapon.itemTemplateID == param1)
         {
            return true;
         }
         if(Boolean(this.ring) && this.ring.itemTemplateID == param1)
         {
            return true;
         }
         if(Boolean(this.book) && this.book.itemTemplateID == param1)
         {
            return true;
         }
         if(Boolean(this.clothes) && this.clothes.itemTemplateID == param1)
         {
            return true;
         }
         if(Boolean(this.hat) && this.hat.itemTemplateID == param1)
         {
            return true;
         }
         if(Boolean(this.cloak) && this.cloak.itemTemplateID == param1)
         {
            return true;
         }
         if(Boolean(this.necklace) && this.necklace.itemTemplateID == param1)
         {
            return true;
         }
         return false;
      }
   }
}

