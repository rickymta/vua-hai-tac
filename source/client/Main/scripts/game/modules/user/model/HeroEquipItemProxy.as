package game.modules.user.model
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.clientTrace;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.ship.ShipData;
   import game.data.skill.SkillInfoADT;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.ShipEquipment;
   import game.items.framework.items.TreasureItem;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.user.mediator.HeroPreciousPannelMediator;
   import game.modules.user.mediator.HeroesInfoMediator;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious.HeroPreciousePage;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class HeroEquipItemProxy extends Proxy
   {
      
      public static const NAME:String = "HeroEquipItemProxy";
      
      private var hasEquip:Boolean;
      
      private var exChangeData:Array;
      
      private var exChangexAllData:Array;
      
      private var sendList:Vector.<RequestSendGiftADT>;
      
      private var sendTime:int = 0;
      
      private var delayTimer:Timer;
      
      private var _iconSkin:UISkin;
      
      public function HeroEquipItemProxy()
      {
         super(NAME);
      }
      
      public function sendLearnRageSkillCommand(param1:Object = null) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_MASTER_LEARN_SKILL,new SocketCallback(NetConst.CS_HERO_MASTER_LEARN_SKILL,[param1]),int(param1.skill));
      }
      
      public function sendEquipRageSkillCommand(param1:Object = null) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_MASTER_USING_SKILL,new SocketCallback(NetConst.CS_HERO_MASTER_USING_SKILL,[param1]),int(param1.skill),param1.type);
      }
      
      public function sendHeroTranfer(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_MASTER_TRANSFER,new SocketCallback(NetConst.CS_HERO_MASTER_TRANSFER,[param1]));
      }
      
      public function sendAddArmingCommand(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RequestEquipItemADT = param1 as RequestEquipItemADT;
         if(_loc2_)
         {
            _loc3_ = MainData.getInstance().bagData.userBag.getItemGid(_loc2_.item);
            clientTrace("sendAddArmingCommand : hero:" + _loc2_.hid + "," + "," + "item gid:" + _loc3_);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_EQUIP_ITEM,new SocketCallback(NetConst.CS_HERO_EQUIP_ITEM,[_loc2_.hid,_loc2_.equipClass,_loc2_.itemid,_loc3_]),_loc2_.hid,_loc2_.equipClass,_loc2_.itemid);
            _loc2_.dispose();
            _loc2_ = null;
         }
      }
      
      public function sendAddPartnetDressCommand(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RequestEquipItemADT = param1 as RequestEquipItemADT;
         if(_loc2_)
         {
            _loc3_ = MainData.getInstance().bagData.userBag.getItemGid(_loc2_.item);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_ADDPARTNERDRESSITEM,new SocketCallback(NetConst.CS_HERO_ADDPARTNERDRESSITEM,[_loc2_.hid,_loc2_.equipClass,_loc2_.item.item_id,_loc3_]),_loc2_.hid,_loc2_.equipClass,_loc2_.item.item_id);
            _loc2_.dispose();
            _loc2_ = null;
         }
      }
      
      private function handleRefreshPartnerDressResult(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:HeroDetailData = null;
         var _loc4_:String = null;
         var _loc5_:game.items.framework.items.Item = null;
         if(param1.error == "ok")
         {
            for(_loc2_ in param1.data)
            {
               _loc3_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc2_);
               for(_loc4_ in param1.data[_loc2_])
               {
                  _loc5_ = ItemFactory.creatItem(param1.data[_loc2_][_loc4_],true);
                  _loc3_.partnerDress = _loc5_ as PartnerDress;
               }
            }
         }
      }
      
      private function handlePartnerDressResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:HeroDetailData = null;
         var _loc7_:PartnerDress = null;
         var _loc8_:PartnerDress = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(_loc2_["add_success"] == true && _loc2_.hasOwnProperty("gid"))
            {
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = int(_loc2_["gid"]);
               _loc6_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_[0]);
               if(_loc6_)
               {
                  _loc7_ = MainData.getInstance().bagData.getGridItem(_loc3_[3]) as PartnerDress;
                  _loc8_ = _loc6_.partnerDress;
                  if(_loc7_)
                  {
                     _loc6_.partnerDress = _loc7_;
                     MainData.getInstance().bagData.setGridItem(_loc3_[3],null);
                  }
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc8_);
               }
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               _loc6_.refreshGiftValue();
               _loc6_ && this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,_loc6_);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.78"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.78"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
      }
      
      public function sendRemoveParnterDressCommand(param1:Object) : void
      {
         var _loc2_:RequestUnEquipADT = param1 as RequestUnEquipADT;
         if(_loc2_)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_REMOVEPARTNERDRESSITEM,new SocketCallback(NetConst.CS_HERO_REMOVEPARTNERDRESSITEM,[_loc2_.hid,_loc2_.equipClass]),_loc2_.hid,_loc2_.equipClass);
         }
      }
      
      public function handleRemovePartnerDressResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:HeroDetailData = null;
         var _loc5_:PartnerDress = null;
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.data);
            if(_loc2_ > 0 && _loc2_ <= 300)
            {
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_[0]);
               _loc5_ = _loc4_.partnerDress;
               if(_loc5_)
               {
                  _loc4_.partnerDress = null;
                  MainData.getInstance().bagData.setGridItem(_loc2_,_loc5_);
               }
               clientTrace("handleRemoveEquipResult : add item to gid:" + _loc2_);
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               _loc4_ && this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,_loc4_);
            }
         }
      }
      
      public function sendAddDressCommand(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RequestEquipItemADT = param1 as RequestEquipItemADT;
         if(_loc2_)
         {
            _loc3_ = MainData.getInstance().bagData.userBag.getItemGid(_loc2_.item);
            clientTrace("sendAddArmingCommand : hero:" + _loc2_.hid + "," + "," + "item gid:" + _loc3_);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_EQUIP_FASHION_DRESS,new SocketCallback(NetConst.CS_HERO_EQUIP_FASHION_DRESS,[_loc2_.hid,_loc2_.equipClass,_loc2_.item.item_id,_loc3_]),_loc2_.hid,_loc2_.equipClass,_loc2_.item.item_id);
            _loc2_.dispose();
            _loc2_ = null;
         }
      }
      
      public function sendAddTreasureCommand(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RequestEquipItemADT = param1 as RequestEquipItemADT;
         if(_loc2_)
         {
            _loc3_ = MainData.getInstance().bagData.userBag.getItemGid(_loc2_.item);
            clientTrace("sendAddArmingCommand : hero:" + _loc2_.hid + "," + "," + "item gid:" + _loc3_);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_EQUIP_TREASURE,new SocketCallback(NetConst.RE_HERO_EQUIP_TREASURE,[_loc2_.hid,_loc2_.equipClass,_loc2_.itemid,_loc3_]),_loc2_.hid,_loc2_.equipClass,_loc2_.itemid);
            _loc2_.dispose();
            _loc2_ = null;
         }
      }
      
      public function sendAddElementCommand(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RequestEquipItemADT = param1 as RequestEquipItemADT;
         if(_loc2_)
         {
            _loc3_ = MainData.getInstance().bagData.userBag.getItemGid(_loc2_.item);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_EQUIP_ELEMENT,new SocketCallback(NetConst.RE_HERO_EQUIP_ELEMENT,[_loc2_.hid,_loc2_.equipClass,_loc2_.itemid,_loc3_]),_loc2_.hid,_loc2_.equipClass,_loc2_.itemid);
            _loc2_.dispose();
            _loc2_ = null;
         }
      }
      
      public function sendRemoveArmingCommand(param1:Object) : void
      {
         var _loc2_:RequestUnEquipADT = param1 as RequestUnEquipADT;
         if(_loc2_)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_REMOVE_EQUIP_ITEM,new SocketCallback(NetConst.CS_HERO_REMOVE_EQUIP_ITEM,[_loc2_.hid,_loc2_.equipClass,_loc2_.itemid]),_loc2_.hid,_loc2_.equipClass);
         }
      }
      
      public function sendRemoveDressCommand(param1:Object) : void
      {
         var _loc2_:RequestUnEquipADT = param1 as RequestUnEquipADT;
         if(_loc2_)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_REMOVE_FASHION_DRESS,new SocketCallback(NetConst.CS_HERO_REMOVE_FASHION_DRESS,[_loc2_.hid,_loc2_.equipClass,_loc2_.itemid]),_loc2_.hid,_loc2_.equipClass);
         }
      }
      
      public function sendRemoveTreasureCommand(param1:Object) : void
      {
         var _loc2_:RequestUnEquipADT = param1 as RequestUnEquipADT;
         if(_loc2_)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_REMOVE_TREASURE,new SocketCallback(NetConst.RE_HERO_REMOVE_TREASURE,[_loc2_.hid,_loc2_.equipClass,_loc2_.itemid]),_loc2_.hid,_loc2_.equipClass);
         }
      }
      
      public function sendRemoveElementCommand(param1:Object) : void
      {
         var _loc2_:RequestUnEquipADT = param1 as RequestUnEquipADT;
         if(_loc2_)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_REMOVE_ELEMENT,new SocketCallback(NetConst.RE_HERO_REMOVE_ELEMENT,[_loc2_.hid,_loc2_.equipClass,_loc2_.itemid]),_loc2_.hid,_loc2_.equipClass);
         }
      }
      
      public function sendExhcangeArmingCommand(param1:Object) : void
      {
         this.exChangeData = param1 as Array;
         if(Boolean(this.exChangeData) && this.exChangeData.length >= 3)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_EQUIP_EXCHANGE,new SocketCallback(NetConst.CS_HERO_EQUIP_EXCHANGE),this.exChangeData[0],this.exChangeData[1],this.exChangeData[2]);
         }
      }
      
      public function sendExhcangeTreasureCommand(param1:Object) : void
      {
         var _loc2_:Array = param1 as Array;
         if(Boolean(_loc2_) && _loc2_.length >= 3)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_TREASURE_EXCHANGE,new SocketCallback(NetConst.CS_HERO_TREASURE_EXCHANGE,_loc2_),_loc2_[0],_loc2_[1],_loc2_[2]);
         }
      }
      
      public function sendExhcangeElementCommand(param1:Object) : void
      {
         var _loc2_:Array = param1 as Array;
         if(Boolean(_loc2_) && _loc2_.length >= 3)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_ELEMENT_EXCHANGE,new SocketCallback(NetConst.RE_HERO_ELEMENT_EXCHANGE,_loc2_),_loc2_[0],_loc2_[1],_loc2_[2]);
         }
      }
      
      public function sendExhcangeAllArmingCommand(param1:Object) : void
      {
         this.exChangexAllData = param1 as Array;
         if(Boolean(this.exChangexAllData) && this.exChangexAllData.length >= 2)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_EQUIP_EXCHANGE_ALL,new SocketCallback(NetConst.CS_HERO_EQUIP_EXCHANGE_ALL),this.exChangexAllData[0],this.exChangexAllData[1]);
         }
      }
      
      public function sendExhcangeAllTreasureCommand(param1:Object) : void
      {
         var _loc2_:Array = param1 as Array;
         if(Boolean(_loc2_) && _loc2_.length >= 2)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_TREASURE_EXCHANGE_ALL,new SocketCallback(NetConst.CS_HERO_TREASURE_EXCHANGE_ALL,_loc2_),_loc2_[0],_loc2_[1]);
         }
      }
      
      public function sendExhcangeAllTreasureEquipCommand(param1:Object) : void
      {
         var _loc2_:Array = param1 as Array;
         if(Boolean(_loc2_) && _loc2_.length >= 2)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_TREASURE_AND_EQUIP_EXCHANGE_ALL,new SocketCallback(NetConst.CS_HERO_TREASURE_AND_EQUIP_EXCHANGE_ALL,_loc2_),_loc2_[0],_loc2_[1]);
         }
      }
      
      public function sendEquipDevilFruitCommand(param1:uint, param2:uint, param3:uint, param4:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_ADD_DEVILFRUIT,new SocketCallback(NetConst.CS_HERO_ADD_DEVILFRUIT,[param1,param3,param4]),param1,param2,param4);
      }
      
      public function sendRemoveDevilFruitCommand(param1:uint, param2:int, param3:int) : void
      {
         var tips:String;
         var _friutData:DevilFruit = null;
         var hid:uint = param1;
         var position:int = param2;
         var type:int = param3;
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.89"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         tips = "";
         _friutData = MainData.getInstance().groupData.getHeroDataByHeroID(hid).getFruitAt(position);
         if(type == 2)
         {
            tips = StringUtil.substitute(Globalization.getString("fruitInfo.2"),_friutData.getRemoveNeedBelly());
         }
         if(type == 3)
         {
            tips = StringUtil.substitute(Globalization.getString("fruitInfo.5"),_friutData.getRemoveNeedGold());
         }
         if(type == 1)
         {
            tips = MessageReceive.getItemColorName(_friutData.getRemoveNeedItem());
            tips = StringUtil.substitute(Globalization.getString("fruitInfo.1"),tips,_friutData.getRemoveNeedItemNum());
         }
         PopUpCenter.confirmWin(tips,function():void
         {
            if(type == 2 && _friutData.getRemoveNeedBelly() > MainData.getInstance().userData.belly_num)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("fruitInfo.3"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(type == 3 && _friutData.getRemoveNeedGold() > MainData.getInstance().userData.gold_num)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("fruitInfo.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(type == 1 && MainData.getInstance().bagData.userBag.numItems(_friutData.getRemoveNeedItem()) < _friutData.getRemoveNeedItemNum())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("fruitInfo.6"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_REMOVE_DEVILFRUIT,new SocketCallback(NetConst.CS_HERO_REMOVE_DEVILFRUIT,[hid,position,type]),hid,position,type);
         },null,0,true);
      }
      
      public function openDaimonAppleByItem(param1:int, param2:uint) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_OPENDAIMONAPPLEBYITEM,this.openDaimonAppleByItemHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_OPENDAIMONAPPLEBYITEM,new SocketCallback(NetConst.RE_HERO_OPENDAIMONAPPLEBYITEM,[param1,param2]),param1,param2);
      }
      
      private function openDaimonAppleByItemHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(param1.data.ret == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().groupData.getHeroDataByHeroID(_loc2_).setFruitAt(null,param1.callbackParames[1]);
            for(_loc3_ in param1.data.grid)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc3_),ItemFactory.creatItem(param1.data.grid[_loc3_]));
            }
            sendNotification(NoticeConst.SC_OPENDAIMONAPPLEBYITEM);
         }
      }
      
      public function sendShowDress(param1:int) : void
      {
         if(param1 == 0 || param1 == 1)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_EQUIP_SHOW_FASHION_DRESS,new SocketCallback(NetConst.CS_HERO_EQUIP_SHOW_FASHION_DRESS,[param1]),param1);
         }
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_EQUIP_ITEM,this.handleEquipResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_EQUIP_FASHION_DRESS,this.handleFashionDressResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_EQUIP_TREASURE,this.handleTreasureResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_REMOVE_FASHION_DRESS,this.handleRemoveFashionDressResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_REMOVE_TREASURE,this.handleRemoveTreasureResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_EQUIP_ELEMENT,this.handleElementResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_REMOVE_ELEMENT,this.handleRemoveElementResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_ELEMENT_EXCHANGE,this.handleExchangeElementResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_ADDPARTNERDRESSITEM,this.handlePartnerDressResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_REFRESHPARTNERDRESS,this.handleRefreshPartnerDressResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_REMOVEPARTNERDRESSITEM,this.handleRemovePartnerDressResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_REMOVE_EQUIP_ITEM,this.handleRemoveEquipResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_EQUIP_EXCHANGE,this.handleExchangeEquipResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_EQUIP_EXCHANGE_ALL,this.handleExchangeAllEquipResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_TREASURE_EXCHANGE,this.handleExchangeTreasureResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_TREASURE_EXCHANGE_ALL,this.handleExchangeAllTreasureResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_TREASURE_AND_EQUIP_EXCHANGE_ALL,this.handleExchangeAllTreasureAndEquipResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_ADD_DEVILFRUIT,this.handleAddDevilFruitResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_REMOVE_DEVILFRUIT,this.handleRemoveDevilFruitResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_SHIP_EQUIP_ITEM,this.handleEquipShipEquipmentResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_MASTER_LEARN_SKILL,this.handleRoleHeroLearnNewSkill);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_MASTER_TRANSFER,this.handleRoleHeroTransfor);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_MASTER_USING_SKILL,this.handleRoleHeroEuqipNewRageSkill);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_ADDGOODWILLBYITEM,this.handleAddGoodWillByItem);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_ADDGOODWILLBYGOLD,this.handleAddGoodWillByGold);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_LEART_GOOD_WILL_SKILL,this.handleLearnGoodWillSkill);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_HERO_EQUIP_SHOW_FASHION_DRESS,this.handleDressShowChange);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USE_PILL_EXP,this.addPillExpBack);
      }
      
      public function sendFashionRoom() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FASHION_ROOM,this.fashionRoomHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FASHION_ROOM,new SocketCallback(NetConst.RE_FASHION_ROOM));
      }
      
      private function fashionRoomHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FASHION_ROOM,this.fashionRoomHandler);
         if(param1.error == "ok")
         {
            _loc2_ = new Object();
            _loc2_ = param1.data;
            sendNotification(NoticeConst.SC_FASHION_INFO_UPDATA,_loc2_);
         }
         else
         {
            trace("FashionRoomSocketBackError!");
         }
      }
      
      private function handleRemoveTreasureResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:HeroDetailData = null;
         var _loc5_:TreasureItem = null;
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.data);
            if(_loc2_ > 0 && _loc2_ <= 300)
            {
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_[0]);
               _loc5_ = _loc4_.getTreasureAt(_loc3_[1]) as TreasureItem;
               if(_loc5_)
               {
                  _loc4_.setTreasureAt(null,_loc3_[1]);
                  MainData.getInstance().bagData.setGridItem(_loc2_,_loc5_);
               }
               clientTrace("handleRemoveEquipResult : add item to gid:" + _loc2_);
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               _loc4_ && this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,_loc4_);
            }
         }
      }
      
      private function handleTreasureResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:HeroDetailData = null;
         var _loc7_:TreasureItem = null;
         var _loc8_:TreasureItem = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(_loc2_["add_success"] == true && _loc2_.hasOwnProperty("gid"))
            {
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = int(_loc2_["gid"]);
               _loc6_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_[0]);
               if(_loc6_)
               {
                  _loc7_ = MainData.getInstance().bagData.getGridItem(_loc3_[3]) as TreasureItem;
                  _loc8_ = _loc6_.getTreasureAt(_loc3_[1]) as TreasureItem;
                  if(_loc7_)
                  {
                     _loc6_.setTreasureAt(_loc7_,_loc3_[1]);
                     MainData.getInstance().bagData.setGridItem(_loc3_[3],null);
                  }
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc8_);
               }
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               _loc6_ && this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,_loc6_);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.78"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.78"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
      }
      
      private function handleElementResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:HeroDetailData = null;
         var _loc7_:ElementItem = null;
         var _loc8_:ElementItem = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(_loc2_["add_success"] == true && _loc2_.hasOwnProperty("gid"))
            {
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = int(_loc2_["gid"]);
               _loc6_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_[0]);
               if(_loc6_)
               {
                  _loc7_ = MainData.getInstance().bagData.getGridItem(_loc3_[3]) as ElementItem;
                  _loc8_ = _loc6_.getElementAt(_loc3_[1]) as ElementItem;
                  if(_loc7_)
                  {
                     _loc6_.setElementAt(_loc7_,_loc3_[1]);
                     MainData.getInstance().bagData.setGridItem(_loc3_[3],null);
                  }
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc8_);
               }
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               _loc6_ && this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,_loc6_);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.199"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.199"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
      }
      
      private function handleRemoveElementResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:HeroDetailData = null;
         var _loc5_:ElementItem = null;
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.data);
            if(_loc2_ > 0 && _loc2_ <= 300)
            {
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_[0]);
               _loc5_ = _loc4_.getElementAt(_loc3_[1]) as ElementItem;
               if(_loc5_)
               {
                  _loc4_.setElementAt(null,_loc3_[1]);
                  MainData.getInstance().bagData.setGridItem(_loc2_,_loc5_);
               }
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               _loc4_ && this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,_loc4_);
            }
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_EQUIP_ITEM,this.handleEquipResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_EQUIP_FASHION_DRESS,this.handleFashionDressResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_REMOVE_FASHION_DRESS,this.handleRemoveFashionDressResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HERO_EQUIP_ELEMENT,this.handleElementResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HERO_REMOVE_ELEMENT,this.handleRemoveElementResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_ADDPARTNERDRESSITEM,this.handlePartnerDressResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_REFRESHPARTNERDRESS,this.handleRefreshPartnerDressResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_REMOVE_EQUIP_ITEM,this.handleRemoveEquipResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_EQUIP_EXCHANGE,this.handleExchangeEquipResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_EQUIP_EXCHANGE_ALL,this.handleExchangeAllEquipResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_TREASURE_EXCHANGE,this.handleExchangeEquipResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_TREASURE_AND_EQUIP_EXCHANGE_ALL,this.handleExchangeAllTreasureAndEquipResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_ADD_DEVILFRUIT,this.handleAddDevilFruitResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_REMOVE_DEVILFRUIT,this.handleRemoveDevilFruitResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_SHIP_EQUIP_ITEM,this.handleEquipShipEquipmentResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_MASTER_LEARN_SKILL,this.handleRoleHeroLearnNewSkill);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_MASTER_TRANSFER,this.handleRoleHeroTransfor);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_MASTER_USING_SKILL,this.handleRoleHeroEuqipNewRageSkill);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_ADDGOODWILLBYITEM,this.handleAddGoodWillByItem);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_ADDGOODWILLBYGOLD,this.handleAddGoodWillByGold);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_LEART_GOOD_WILL_SKILL,this.handleLearnGoodWillSkill);
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_HERO_EQUIP_SHOW_FASHION_DRESS,this.handleDressShowChange);
      }
      
      private function handleLearnGoodWillSkill(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:uint = 0;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(_loc2_.ret == "ok")
            {
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = uint(_loc3_[0]);
               MainData.getInstance().groupData.roleModle.addLearnedSkill(_loc4_);
               sendNotification(HeroPreciousPannelMediator.HeroPreciousPannelRefreshGoodWill);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.121"),
                  "textFormat":TextFormatLib.greenBig_14px
               });
            }
         }
      }
      
      private function handleAddGoodWillByGold(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:AutoLoadSwfAnimationADT = null;
         var _loc4_:Array = null;
         var _loc5_:RequestSendGoldADT = null;
         var _loc6_:HeroDetailData = null;
         var _loc7_:Point = null;
         var _loc8_:HeroPreciousPannelMediator = null;
         var _loc9_:String = null;
         var _loc10_:HeroPreciousePage = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(_loc2_.ret == "ok")
            {
               _loc3_ = new AutoLoadSwfAnimationADT();
               _loc4_ = param1.callbackParames as Array;
               _loc5_ = _loc4_[0];
               if(MainData.getInstance().userData.fressSendGoldLeftTime > 0)
               {
                  MainData.getInstance().userData.freeSendGoldUsedTime = MainData.getInstance().userData.freeSendGoldUsedTime + 1;
                  --MainData.getInstance().userData.fressSendGoldLeftTime;
               }
               else
               {
                  MainData.getInstance().userData.canSendGoldUsedTime = MainData.getInstance().userData.canSendGoldUsedTime + 1;
                  --MainData.getInstance().userData.canSendGoldLeftTime;
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc5_.goldNum;
               }
               _loc6_ = MainData.getInstance().groupData.indexHeroByid(_loc5_.hid);
               if(_loc6_)
               {
                  _loc6_.addExpToGoodWill(_loc5_.goodWillValue);
                  _loc8_ = AppFacade.instance.retrieveMediator(HeroPreciousPannelMediator.NAME) as HeroPreciousPannelMediator;
                  if(_loc8_)
                  {
                     _loc10_ = _loc8_.getViewComponent() as HeroPreciousePage;
                  }
                  _loc9_ = "";
                  if(!_loc6_.isRole)
                  {
                     _loc9_ = StringUtil.substitute(Globalization.getString("hero.124"),_loc5_.goodWillValue);
                  }
                  else
                  {
                     _loc9_ = StringUtil.substitute(Globalization.getString("hero.125"),_loc5_.goodWillValue);
                  }
                  if(_loc8_)
                  {
                     if(_loc10_.ui.heroStand.standMC)
                     {
                        _loc7_ = _loc10_.ui.heroStand.localToGlobal(new Point(_loc10_.ui.heroStand.standMC.x,_loc10_.ui.heroStand.standMC.y));
                        _loc7_.y -= _loc10_.ui.heroStand.standMC.height;
                     }
                     else
                     {
                        _loc7_ = _loc10_.ui.heroStand.localToGlobal(new Point(60,200));
                        _loc7_.y -= 122;
                     }
                     _loc7_.x -= 60;
                  }
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc9_,
                     "textFormat":TextFormatLib.greenbig_12px,
                     "point":_loc7_
                  });
               }
               sendNotification(HeroPreciousPannelMediator.HeroPreciousPannelRefreshGoodWill);
               sendNotification(HeroPreciousPannelMediator.HeroPreciousExpUp,_loc5_.hid);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.108"),
                  "textFormat":TextFormatLib.red_12px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.108"),
               "textFormat":TextFormatLib.red_12px
            });
         }
      }
      
      private function handleAddGoodWillByItem(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:RequestSendGiftADT = null;
         var _loc5_:HeroDetailData = null;
         var _loc6_:Point = null;
         var _loc7_:game.items.framework.items.Item = null;
         var _loc8_:HeroPreciousPannelMediator = null;
         var _loc9_:String = null;
         var _loc10_:HeroPreciousePage = null;
         var _loc11_:Object = null;
         var _loc12_:game.items.framework.items.Item = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(_loc2_.ret == "ok")
            {
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = _loc3_[0];
               _loc5_ = MainData.getInstance().groupData.indexHeroByid(_loc4_.hid);
               if(_loc5_)
               {
                  _loc5_.addExpToGoodWill(_loc4_.goodWillValue);
                  _loc8_ = AppFacade.instance.retrieveMediator(HeroPreciousPannelMediator.NAME) as HeroPreciousPannelMediator;
                  if(_loc8_)
                  {
                     _loc10_ = _loc8_.getViewComponent() as HeroPreciousePage;
                  }
                  _loc9_ = "";
                  if(!_loc5_.isRole)
                  {
                     _loc9_ = StringUtil.substitute(Globalization.getString("hero.124"),_loc4_.goodWillValue);
                  }
                  else
                  {
                     _loc9_ = StringUtil.substitute(Globalization.getString("hero.125"),_loc4_.goodWillValue);
                  }
                  if(_loc8_)
                  {
                     if(_loc10_.ui.heroStand.standMC)
                     {
                        _loc6_ = _loc10_.ui.heroStand.localToGlobal(new Point(_loc10_.ui.heroStand.standMC.x,_loc10_.ui.heroStand.standMC.y));
                        _loc6_.y -= _loc10_.ui.heroStand.standMC.height;
                     }
                     else
                     {
                        _loc6_ = _loc10_.ui.heroStand.localToGlobal(new Point(60,200));
                        _loc6_.y -= 122;
                     }
                     _loc6_.x -= 60;
                  }
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc9_,
                     "textFormat":TextFormatLib.greenbig_12px,
                     "point":_loc6_
                  });
               }
               _loc7_ = MainData.getInstance().bagData.userBag.getGridByIndex(_loc4_.gid);
               if(_loc7_)
               {
                  if(_loc7_.item_num > _loc4_.itemNum)
                  {
                     _loc11_ = _loc2_.grid[_loc4_.gid];
                     _loc12_ = ItemFactory.creatItem(_loc11_,true,true);
                     MainData.getInstance().bagData.setGridItem(_loc4_.gid,_loc12_);
                  }
                  else
                  {
                     MainData.getInstance().bagData.setGridItem(_loc4_.gid,null);
                  }
               }
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_.gold;
               sendNotification(HeroPreciousPannelMediator.HeroPreciousPannelRefreshGoodWillBox);
               sendNotification(HeroPreciousPannelMediator.HeroPreciousExpUp,_loc4_.hid);
               if(_loc4_.continueSend)
               {
                  this.handleNextSendGift();
               }
            }
         }
      }
      
      private function handleEquipShipEquipmentResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:ShipData = null;
         var _loc7_:ShipEquipment = null;
         var _loc8_:ShipEquipment = null;
         clientTrace(param1);
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(_loc2_["add_success"] == true && _loc2_.hasOwnProperty("gid"))
            {
               _loc3_ = int(_loc2_["gid"]);
               _loc5_ = param1.callbackParames as Array;
               _loc6_ = MainData.getInstance().shipData;
               if(_loc6_)
               {
                  _loc4_ = int(_loc5_[2]);
                  _loc7_ = MainData.getInstance().bagData.getGridItem(_loc4_) as ShipEquipment;
                  _loc8_ = _loc6_.getEquipAt(_loc5_[1]);
                  if(_loc7_)
                  {
                     _loc6_.setEquipAt(_loc7_,_loc5_[1]);
                  }
                  if(_loc7_)
                  {
                     MainData.getInstance().bagData.setGridItem(_loc4_,null);
                  }
                  MainData.getInstance().bagData.setGridItem(_loc3_,_loc8_ as game.items.framework.items.Item);
               }
               clientTrace("handleEquipResult  hero:" + _loc5_[0] + "," + "item id:" + _loc5_[1] + ",背包添加:" + _loc3_,"背包删除:" + _loc4_);
               this.sendNotification(NoticeConst.UPDATE_HEROES_PANEL);
            }
            else
            {
               clientTrace("武器操作失败");
            }
         }
      }
      
      private function handleRemoveDevilFruitResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:HeroDetailData = null;
         var _loc7_:String = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(_loc2_["remove_success"] == true)
            {
               _loc3_ = uint(param1.callbackParames[0]);
               _loc4_ = uint(param1.callbackParames[1]);
               _loc5_ = uint(param1.callbackParames[2]);
               _loc6_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_);
               if(_loc5_ == 2)
               {
                  MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc6_.getFruitAt(_loc4_).getRemoveNeedBelly();
               }
               else if(_loc5_ == 3)
               {
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc6_.getFruitAt(_loc4_).getRemoveNeedGold();
               }
               if(_loc6_)
               {
                  _loc6_.setFruitAt(null,_loc4_);
               }
               for(_loc7_ in _loc2_.bag_modify)
               {
                  MainData.getInstance().bagData.setGridItem(int(_loc7_),ItemFactory.creatItem(_loc2_.bag_modify[_loc7_]));
               }
               sendNotification(NoticeConst.POP_IMG_TIPS,{
                  "text":Globalization.getString("fruitInfo.7"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               sendNotification(NoticeConst.SC_FRUIT_OPERATE,_loc6_);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.75"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
         }
      }
      
      private function handleAddDevilFruitResult(param1:SocketDataEvent) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:HeroDetailData = null;
         var _loc6_:game.items.framework.items.Item = null;
         var _loc7_:DevilFruit = null;
         if(param1.error == "ok" && param1.data == true)
         {
            _loc2_ = uint(param1.callbackParames[0]);
            _loc3_ = uint(param1.callbackParames[1]);
            _loc4_ = uint(param1.callbackParames[2]);
            _loc5_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc2_);
            _loc6_ = MainData.getInstance().bagData.userBag.getGridByIndex(_loc3_);
            _loc7_ = _loc6_ as DevilFruit;
            if(Boolean(_loc5_) && Boolean(_loc7_))
            {
               _loc5_.setFruitAt(_loc7_,_loc4_);
               MainData.getInstance().bagData.setGridItem(_loc3_,null);
               sendNotification(NoticeConst.SC_FRUIT_OPERATE,_loc5_);
            }
            else
            {
               PopUpCenter.alertWin("HeroEquipItemProxy-->装备恶魔果实失败::bug id : 2012-1-20 15:53:13");
            }
         }
         else
         {
            PopUpCenter.alertWin("HeroEquipItemProxy-->装备恶魔果实失败::bug id : 2012-1-20 15:28:30");
         }
         sendNotification(NoticeConst.HIDE_CHOOSE_DEVIL_FRUIT_UI);
      }
      
      private function handleExchangeAllEquipResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            for(_loc3_ in _loc2_)
            {
               if(_loc2_[_loc3_] == false)
               {
                  return;
               }
            }
            if(this.exChangexAllData)
            {
               MainData.getInstance().groupData.swapHeorAllEquip(this.exChangexAllData[0],this.exChangexAllData[1]);
               this.exChangexAllData = null;
               sendNotification(NoticeConst.HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.76"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.78"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
      }
      
      private function handleExchangeAllTreasureResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         if(param1.data == "ok")
         {
            _loc2_ = param1.data;
            for(_loc3_ in _loc2_)
            {
               if(_loc2_[_loc3_] == false)
               {
                  return;
               }
            }
            _loc4_ = param1.callbackParames as Array;
            if(_loc4_)
            {
               MainData.getInstance().groupData.swapHeorAllTreasure(_loc4_[0],_loc4_[1]);
               sendNotification(NoticeConst.HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.143"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.144"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function handleExchangeAllTreasureAndEquipResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         if(param1.data == "ok")
         {
            _loc2_ = param1.data;
            for(_loc3_ in _loc2_)
            {
               if(_loc2_[_loc3_] == false)
               {
                  return;
               }
            }
            _loc4_ = param1.callbackParames as Array;
            if(_loc4_)
            {
               MainData.getInstance().groupData.swapHeorAllTreasure(_loc4_[0],_loc4_[1]);
               MainData.getInstance().groupData.swapHeorAllEquip(_loc4_[0],_loc4_[1]);
               MainData.getInstance().groupData.swapHeorAllElement(_loc4_[0],_loc4_[1]);
               sendNotification(NoticeConst.HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS);
            }
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step63))
            {
               _loc5_ = uint(_loc4_[0]);
               _loc6_ = uint(_loc4_[1]);
               this.updateSpiritData(_loc5_,_loc6_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.189"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.190"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function updateSpiritData(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRITINFO_GET,this.reUpdateSpiritData);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRITINFO_GET,new SocketCallback(NetConst.RE_SPIRITINFO_GET,[param1,param2]));
      }
      
      private function reUpdateSpiritData(param1:SocketDataEvent) : void
      {
         var _loc5_:HeroDetailData = null;
         var _loc6_:HeroDetailData = null;
         var _loc7_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRITINFO_GET,this.reUpdateSpiritData);
         var _loc2_:Array = param1.callbackParames as Array;
         var _loc3_:int = int(_loc2_[0]);
         var _loc4_:int = int(_loc2_[1]);
         if(param1.data)
         {
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data);
            _loc5_ = MainData.getInstance().groupData.indexHeroByid(_loc3_);
            _loc6_ = MainData.getInstance().groupData.indexHeroByid(_loc4_);
            _loc7_ = int(_loc5_.elveInfo.elveid);
            _loc5_.elveInfo.elveid = _loc6_.elveInfo.elveid;
            _loc6_.elveInfo.elveid = _loc7_;
            sendNotification(NoticeConst.HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS);
         }
      }
      
      private function handleExchangeEquipResult(param1:SocketDataEvent) : void
      {
         if(Boolean(param1.error == "ok" && param1.data == true) && Boolean(this.exChangeData) && this.exChangeData.length >= 3)
         {
            MainData.getInstance().groupData.swapHeorEquipWithClass(this.exChangeData[0],this.exChangeData[1],this.exChangeData[2]);
            this.exChangeData = null;
            sendNotification(NoticeConst.HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.76"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.78"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
      }
      
      private function handleExchangeTreasureResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = param1.callbackParames as Array;
         if(Boolean(param1.data == true) && Boolean(_loc2_) && _loc2_.length >= 3)
         {
            MainData.getInstance().groupData.swapHeorTreasureWithClass(_loc2_[0],_loc2_[1],_loc2_[2]);
            sendNotification(NoticeConst.HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.143"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.144"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function handleExchangeElementResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = param1.callbackParames as Array;
         if(Boolean(param1.data == true) && Boolean(_loc2_) && _loc2_.length >= 3)
         {
            MainData.getInstance().groupData.swapHeorElementWithClass(_loc2_[0],_loc2_[1],_loc2_[2]);
            sendNotification(NoticeConst.HERO_PANNEL_EXCHANGE_EQUIP_SUCCESS);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.186"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.187"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function handleDressShowChange(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:FashionDress = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.callbackParames as Array;
            MainData.getInstance().userData.show_dress = _loc2_[0];
            _loc3_ = [];
            if(MainData.getInstance().userData.show_dress)
            {
               _loc4_ = MainData.getInstance().groupData.roleModle.dressList;
               for each(_loc5_ in _loc4_)
               {
                  _loc3_.push({"template_id":_loc5_.itemTemplateID});
               }
            }
            GlobalDataManager.instance.heroInfo.dress = _loc3_;
            this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,MainData.getInstance().groupData.roleModle);
            this.sendNotification(NoticeConst.HERO_DRESS_CHANGE);
         }
      }
      
      private function handleFashionDressResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:HeroDetailData = null;
         var _loc8_:FashionDress = null;
         var _loc9_:FashionDress = null;
         if(param1.error == "ok")
         {
            _loc2_ = MainData.getInstance().bagData.userBag.getItemsByCondition(this.bagDataFilter);
            _loc3_ = param1.data;
            if(_loc3_["add_success"] == true && _loc3_.hasOwnProperty("gid"))
            {
               GuideManager.getInstance().nextStep(Step.FRIEND,1);
               _loc4_ = param1.callbackParames as Array;
               _loc5_ = int(_loc3_["gid"]);
               _loc7_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc4_[0]);
               if(_loc7_)
               {
                  _loc8_ = MainData.getInstance().bagData.getGridItem(_loc4_[3]) as FashionDress;
                  _loc9_ = _loc7_.getDress();
                  if(_loc8_)
                  {
                     _loc7_.setDress(_loc8_);
                     MainData.getInstance().bagData.setGridItem(_loc4_[3],null);
                  }
                  MainData.getInstance().bagData.setGridItem(_loc5_,_loc9_);
               }
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               _loc7_.refreshGiftValue();
               _loc7_ && this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,_loc7_);
               this.sendNotification(NoticeConst.HERO_DRESS_CHANGE);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.78"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.78"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
         sendNotification(NoticeConst.CS_UPDATA_FASHION_ROOM);
      }
      
      private function handleRemoveFashionDressResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:HeroDetailData = null;
         var _loc5_:FashionDress = null;
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.data);
            if(_loc2_ > 0 && _loc2_ <= 300)
            {
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_[0]);
               _loc5_ = _loc4_.getDress();
               if(_loc5_)
               {
                  _loc4_.setDress(null);
                  MainData.getInstance().bagData.setGridItem(_loc2_,_loc5_);
               }
               clientTrace("handleRemoveEquipResult : add item to gid:" + _loc2_);
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               _loc4_ && this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,_loc4_);
               this.sendNotification(NoticeConst.HERO_DRESS_CHANGE);
            }
         }
      }
      
      private function handleEquipResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:HeroDetailData = null;
         var _loc7_:Equipment = null;
         var _loc8_:Equipment = null;
         clientTrace(param1);
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(_loc2_["add_success"] == true && _loc2_.hasOwnProperty("gid"))
            {
               GuideManager.getInstance().nextStep(Step.FRIEND,1);
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = int(_loc2_["gid"]);
               _loc6_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_[0]);
               if(_loc6_)
               {
                  _loc7_ = MainData.getInstance().bagData.getGridItem(_loc3_[3]) as Equipment;
                  _loc8_ = _loc6_.getEquipmentAt(_loc3_[1]) as Equipment;
                  if(_loc7_)
                  {
                     _loc6_.setEquipmentAt(_loc7_,_loc3_[1]);
                     MainData.getInstance().bagData.setGridItem(_loc3_[3],null);
                  }
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc8_);
               }
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               _loc6_ && this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,_loc6_);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.78"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.78"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
      }
      
      private function handleRemoveEquipResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:HeroDetailData = null;
         var _loc5_:Equipment = null;
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.data);
            if(_loc2_ > 0 && _loc2_ <= 300)
            {
               _loc3_ = param1.callbackParames as Array;
               _loc4_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc3_[0]);
               _loc5_ = _loc4_.getEquipmentAt(_loc3_[1]) as Equipment;
               if(_loc5_)
               {
                  _loc4_.setEquipmentAt(null,_loc3_[1]);
                  MainData.getInstance().bagData.setGridItem(_loc2_,_loc5_);
               }
               clientTrace("handleRemoveEquipResult : add item to gid:" + _loc2_);
               this.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               _loc4_ && this.sendNotification(NoticeConst.HERO_PANNEL_EQUIP_ITEM_SUCCESS,_loc4_);
            }
         }
      }
      
      private function handleRoleHeroLearnNewSkill(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:SkillInfoADT = null;
         if(param1.error == "ok" && param1.data == "ok")
         {
            GuideManager.getInstance().nextStep(Step.SKILL);
            _loc2_ = param1.callbackParames[0];
            _loc3_ = MainData.getInstance().userData.belly_num;
            _loc4_ = Number(_loc2_.moneyCost);
            _loc5_ = _loc3_ - _loc4_;
            MainData.getInstance().userData.belly_num = _loc5_;
            _loc6_ = new SkillInfoADT();
            _loc6_.id = uint(_loc2_.skill);
            MainData.getInstance().groupData.roleModle.addLearnedRageSkill(_loc6_);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.79"),
               "textFormat":TextFormatLib.greenbig_14px
            });
            this.sendNotification(NoticeConst.HERO_LEARN_SKILL_REFRESH,true);
         }
      }
      
      private function handleRoleHeroEuqipNewRageSkill(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         if(param1.error == "ok" && param1.data == "ok")
         {
            GuideManager.getInstance().nextStep(Step.SKILL);
            _loc2_ = param1.callbackParames[0];
            _loc3_ = MainData.getInstance().userData.belly_num;
            _loc4_ = Number(_loc2_.moneyCost);
            _loc5_ = _loc3_ - _loc4_;
            MainData.getInstance().userData.belly_num = _loc5_;
            if(_loc2_.type == 1)
            {
               MainData.getInstance().groupData.roleModle.changeNormalSkill(_loc2_.skill);
            }
            else
            {
               MainData.getInstance().groupData.roleModle.emquipSkill(_loc2_.skill);
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.80"),
               "textFormat":TextFormatLib.greenbig_14px
            });
            this.sendNotification(NoticeConst.HERO_LEARN_SKILL_REFRESH,true);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.81"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
      }
      
      private function handleRoleHeroTransfor(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         if(param1.error == "ok" && param1.data.ret == "ok")
         {
            GuideManager.getInstance().nextStep(Step.TRANSFER,2);
            _loc2_ = param1.callbackParames[0];
            if(_loc2_ == null)
            {
               throw new Error("主角英雄转职出错::bug id : 2012-2-11 16:19:16");
            }
            _loc3_ = param1.data.grid;
            if(Boolean(_loc3_) && _loc3_.length > 0)
            {
            }
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc2_.moneyCost;
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - _loc2_.experienceCost;
            MainData.getInstance().groupData.roleModle.transfer_num = _loc2_.tranferNumFrome + 1;
            this.sendNotification(NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO_SUCCESS);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.82"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.83"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
      }
      
      protected function bagDataFilter(param1:game.items.framework.items.Item) : Boolean
      {
         var _loc2_:Array = [1,2,3,4,5,6,7,8];
         var _loc3_:Array = [9,10,11,12,13];
         if(param1.template is IEquipmentInterface)
         {
            return true;
         }
         return false;
      }
      
      public function sendAllGiftToHero(param1:RequestSendAllGiftADT) : void
      {
         this.removeSendingStateImg();
         this.addSendingStateImg();
         Core.stg.addEventListener(MouseEvent.CLICK,this.onStageClick);
         Core.stg.addEventListener(KeyboardEvent.KEY_DOWN,this.onStageKeyDown);
         this.sendList = new Vector.<RequestSendGiftADT>();
         this.sendTime = param1.sendGiftNum;
         this.sendList = param1.getSendGiftList();
         this.handleNextSendGift();
      }
      
      private function addSendingStateImg() : void
      {
         var _loc2_:Point = null;
         if(this._iconSkin == null)
         {
            this._iconSkin = UIManager.getUISkin("sendingAllGiftImg");
            Core.topView.addChild(this._iconSkin);
         }
         var _loc1_:HeroPreciousPannelMediator = AppFacade.instance.retrieveMediator(HeroPreciousPannelMediator.NAME) as HeroPreciousPannelMediator;
         if(_loc1_)
         {
            _loc2_ = _loc1_.getHeroStandFeetPosition();
            this._iconSkin.x = _loc2_.x - 40;
            this._iconSkin.y = _loc2_.y - 270;
         }
      }
      
      private function removeSendingStateImg() : void
      {
         if(this._iconSkin)
         {
            this._iconSkin.dispose();
            DisplayHelper.removeFromStage(this._iconSkin);
            this._iconSkin = null;
         }
      }
      
      private function handleNextSendGift(param1:Boolean = true) : void
      {
         this.removeDelayTimer();
         --this.sendTime;
         if(this.sendTime >= 0)
         {
            if(param1)
            {
               this.addDelayTimer();
            }
            else
            {
               this.addGoodWillByItem(this.sendList[this.sendTime]);
            }
         }
         else
         {
            this.removeSendingStateImg();
         }
      }
      
      private function showItemFly(param1:game.items.framework.items.Item) : void
      {
         var start:Point = null;
         var end:Point = null;
         var bmp:Bitmap = null;
         var item:game.items.framework.items.Item = param1;
         var mediator:HeroPreciousPannelMediator = AppFacade.instance.retrieveMediator(HeroPreciousPannelMediator.NAME) as HeroPreciousPannelMediator;
         if(mediator)
         {
            start = mediator.getItemPostion(item.item_id);
            end = mediator.getHeroStandPoint();
            bmp = mediator.getItemImg(item.item_id);
            bmp.x = start.x;
            bmp.y = start.y;
            Core.topView.addChild(bmp);
            TweenLite.to(bmp,0.5,{
               "x":end.x,
               "y":end.y,
               "onComplete":function():void
               {
                  if(bmp)
                  {
                     DisplayHelper.removeFromStage(bmp);
                     bmp.bitmapData.dispose();
                     bmp = null;
                  }
               }
            });
         }
      }
      
      private function addDelayTimer() : void
      {
         this.delayTimer = new Timer(500,1);
         this.delayTimer.addEventListener(TimerEvent.TIMER_COMPLETE,this.onDelayTimerComplete);
         this.delayTimer.start();
      }
      
      private function removeDelayTimer() : void
      {
         if(this.delayTimer)
         {
            this.delayTimer.stop();
            this.delayTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.onDelayTimerComplete);
            this.delayTimer = null;
         }
      }
      
      private function onDelayTimerComplete(param1:TimerEvent) : void
      {
         this.removeDelayTimer();
         this.addGoodWillByItem(this.sendList[this.sendTime]);
      }
      
      public function rideInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_RIDE_INFO,this.getRideInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_RIDE_INFO,new SocketCallback(NetConst.RE_RIDE_INFO));
      }
      
      public function getRideInfo(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.RIDPETWINDOW,ModuleParams.act_Open,param1.data,true,true));
         }
      }
      
      private function removeSteopListeners() : void
      {
         Core.stg.removeEventListener(KeyboardEvent.KEY_DOWN,this.onStageKeyDown);
         Core.stg.removeEventListener(MouseEvent.CLICK,this.onStageClick);
         this.removeDelayTimer();
         this.removeSendingStateImg();
         this.sendTime = -1;
         this.sendList = new Vector.<RequestSendGiftADT>();
      }
      
      private function onStageKeyDown(param1:KeyboardEvent) : void
      {
         this.removeSteopListeners();
      }
      
      private function onStageClick(param1:MouseEvent) : void
      {
         this.removeSteopListeners();
      }
      
      public function addGoodWillByItem(param1:RequestSendGiftADT) : void
      {
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(param1.hid);
         if(!_loc2_.isPreciousLevelOverMax)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ADDGOODWILLBYITEM,new SocketCallback(NetConst.CS_ADDGOODWILLBYITEM,[param1]),param1.hid,param1.gid,param1.itemid,param1.itemNum,param1.gold);
         }
         else
         {
            if(!_loc2_.isRole)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.149"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.150"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
            this.removeSteopListeners();
         }
      }
      
      public function addGoodWillByGold(param1:RequestSendGoldADT) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ADDGOODWILLBYGOLD,new SocketCallback(NetConst.CS_ADDGOODWILLBYGOLD,[param1]),param1.hid);
      }
      
      public function learnGoodWillSkill(param1:uint, param2:uint) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LEART_GOOD_WILL_SKILL,new SocketCallback(NetConst.CS_LEART_GOOD_WILL_SKILL,[param2]),param1,param2);
      }
      
      public function addPillExp(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USE_PILL_EXP,new SocketCallback(NetConst.RE_USE_PILL_EXP),param2,param1);
      }
      
      private function addPillExpBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:HeroDetailData = null;
         var _loc4_:Object = null;
         var _loc5_:* = undefined;
         var _loc6_:game.items.framework.items.Item = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = MainData.getInstance().groupData.indexHeroByid(_loc2_.hid);
            _loc3_.exp = _loc2_.exp;
            _loc3_.level = _loc2_.lv;
            _loc4_ = _loc2_.baginfo;
            for(_loc5_ in _loc4_)
            {
               _loc6_ = ItemFactory.creatItem(_loc4_[_loc5_]);
               MainData.getInstance().bagData.setGridItem(_loc5_,_loc6_);
            }
            sendNotification(NoticeConst.SC_PILL_EXP,_loc2_.hid);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.22"),
               "textFormat":TextFormatLib.red_14px
            });
         }
      }
   }
}

