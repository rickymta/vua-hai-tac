package game.data.spirit
{
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import org.puremvc.as3.patterns.facade.Facade;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SpiritManager
   {
      
      private static var _instance:SpiritManager;
      
      private var spiritXml:XML;
      
      private var spiritExtraPropertyXml:XML;
      
      private var spiritStoreXml:XML;
      
      private var spiritSkillXml:XML;
      
      private var extraOrder:Array = [25,27,29,2,26,28,30,1];
      
      public function SpiritManager()
      {
         super();
         this.spiritXml = XmlManager.geniusXml;
         this.spiritExtraPropertyXml = XmlManager.genius_extra_propertyXml;
         this.spiritSkillXml = XmlManager.geniusSkillXml;
         this.spiritStoreXml = XmlManager.geniusStoreXml;
      }
      
      public static function get instance() : SpiritManager
      {
         _instance = _instance || new SpiritManager();
         return _instance;
      }
      
      public function getSpiritXml(param1:String) : XML
      {
         var tid:String = param1;
         return this.spiritXml.children().(@id == tid)[0];
      }
      
      public function getSpiritExtraPropertyXml(param1:String) : XML
      {
         var tid:String = param1;
         return this.spiritExtraPropertyXml.children().(@id == tid)[0];
      }
      
      public function getSpiritStoreXml() : XML
      {
         return this.spiritStoreXml.children()[0];
      }
      
      public function getSpiritExtraPropertyList(param1:SpiritData) : Array
      {
         var _loc7_:XML = null;
         var _loc8_:String = null;
         var _loc9_:Number = NaN;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc2_:Array = param1.extra_pro_need_level;
         var _loc3_:Array = param1.extra_property_num;
         var _loc4_:Dictionary = new Dictionary();
         var _loc5_:Array = [];
         var _loc6_:uint = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            if(int(_loc2_[_loc6_]) <= param1.level)
            {
               _loc7_ = this.getSpiritExtraPropertyXml(_loc3_[_loc6_]);
               _loc8_ = String(_loc7_.@affix_id);
               _loc9_ = Number(_loc7_.@affix_num);
               _loc4_[_loc8_] = _loc4_[_loc8_] == null ? _loc9_ : _loc4_[_loc8_] + _loc9_;
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < this.extraOrder.length)
         {
            _loc10_ = this.extraOrder[_loc6_].toString();
            _loc11_ = _loc4_[_loc10_] ? int(_loc4_[_loc10_]) : 0;
            _loc5_.push({
               "affix_id":this.extraOrder[_loc6_],
               "affix_num":_loc11_
            });
            _loc6_++;
         }
         return _loc5_;
      }
      
      public function getNextSpiritExtraPropertyLevel(param1:SpiritData) : Object
      {
         var _loc4_:int = 0;
         var _loc5_:XML = null;
         var _loc2_:Array = param1.extra_pro_need_level;
         var _loc3_:Array = param1.extra_property_num;
         var _loc6_:uint = 0;
         while(_loc6_ < _loc2_.length)
         {
            if(int(_loc2_[_loc6_]) > param1.level)
            {
               _loc4_ = int(_loc2_[_loc6_]);
               _loc5_ = this.getSpiritExtraPropertyXml(_loc3_[_loc6_]);
               break;
            }
            _loc6_++;
         }
         if(_loc4_ > 0)
         {
            return {
               "level":_loc4_,
               "xml":_loc5_
            };
         }
         return null;
      }
      
      public function getColorChangedStr(param1:String, param2:Number, param3:int, param4:int) : void
      {
      }
      
      public function getSpiritForestMaxSlots() : int
      {
         var _loc1_:XML = this.getSpiritStoreXml();
         return _loc1_.@max_num;
      }
      
      public function getOpenSlotNeedGold(param1:int) : int
      {
         var _loc2_:XML = this.getSpiritStoreXml();
         var _loc3_:Array = String(_loc2_.@open_need_gold).split("|");
         return param1 < _loc3_.length ? int(_loc3_[param1]) : 0;
      }
      
      public function getTotalExpBylevel(param1:String, param2:int) : int
      {
         var _loc3_:XML = this.getSpiritXml(param1);
         return UpgradeManager.instance.getTotalExpBylevel(_loc3_.@expUpgradeID,param2);
      }
      
      public function showGoldNotice(param1:int, param2:String, param3:Function) : void
      {
         var _check:Function;
         var mediator:Mediator = null;
         var pop:ConfirmSwitchShowWindow = null;
         var node:int = param1;
         var text:String = param2;
         var okFun:Function = param3;
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node))
         {
            okFun && okFun();
         }
         else
         {
            _check = function():void
            {
               var _loc1_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,pop.cbAlertAgain.isCheck);
               Facade.getInstance().sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc1_);
            };
            mediator = Facade.getInstance().retrieveMediator("MainViewMediator") as Mediator;
            pop = PopUpCenter.confirmSwitchShowWin(mediator.getViewComponent() as Sprite,node.toString(),text + "\r\n",okFun,null,0,true,null,true);
            pop.cbAlertAgain.addEventListener(ButtonEvent.Button_Update,_check);
         }
      }
      
      public function getBagInfoChangeNum(param1:Object) : Object
      {
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc5_:game.items.framework.items.Item = null;
         var _loc6_:game.items.framework.items.Item = null;
         var _loc2_:Object = new Object();
         for(_loc3_ in param1)
         {
            _loc5_ = MainData.getInstance().bagData.getGridItem(_loc3_);
            if((Boolean(_loc5_)) && Boolean(_loc5_.itemTemplateID))
            {
               _loc4_ = int(_loc2_[_loc5_.itemTemplateID]);
               _loc2_[_loc5_.itemTemplateID] = _loc4_ - _loc5_.item_num;
            }
            _loc6_ = ItemFactory.creatItem(param1[_loc3_]);
            if((Boolean(_loc6_)) && Boolean(_loc6_.itemTemplateID))
            {
               _loc4_ = int(_loc2_[_loc6_.itemTemplateID]);
               _loc2_[_loc6_.itemTemplateID] = _loc4_ + _loc6_.item_num;
            }
         }
         return _loc2_;
      }
      
      public function getHeritageItemCost() : String
      {
         var _loc1_:XML = this.getSpiritStoreXml();
         return String(_loc1_.@inheritance_need_goods);
      }
      
      public function getHeritageGoldCost() : int
      {
         var _loc1_:XML = this.getSpiritStoreXml();
         return int(_loc1_.@inheritance_need_gold);
      }
      
      public function getSpiritOverExp(param1:SpiritData, param2:int) : int
      {
         var _loc3_:int = SpiritManager.instance.getTotalExpBylevel(param1.tid,param1.level);
         var _loc4_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc5_:int = SpiritManager.instance.getTotalExpBylevel(param1.tid,_loc4_);
         var _loc6_:int = _loc3_ + param1.exp + param2 - _loc5_;
         return _loc6_ > 0 ? _loc6_ : 0;
      }
   }
}

