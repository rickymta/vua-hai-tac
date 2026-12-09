package astrolabe.proxy
{
   import astrolabe.utill.AstrolabeUtill;
   import astrolabe.view.utils.TextStyle;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.user.AstrolabeConst;
   import game.data.user.AstrolabeNode;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class AstrolabeProxy extends Proxy
   {
      
      public static var NAME:String = "astrolabe.proxy.AstrolabeProxy";
      
      private var _currentTrayId:int = 0;
      
      public function AstrolabeProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ASTROLABE_INIT,this.onResponseInit);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ASTROLABE_UPGRADE_MAIN,this.onResponseUpgradeMain);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ASTROLABE_UPGRADE_DOWER,this.onResponseUpgradeDower);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ASTROLABE_CHANAGE_TRAY,this.onResponseChangeTray);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ASTROLABE_MOUNT,this.onResponseUpgradeMount);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ASTROLABE_DEMOUNT,this.onResponseUpgradeDeMount);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ASTROLABE_BUY,this.onResponseBuy);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ASTROLABE_TAKE,this.onResponseTake);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ASTROLABE_RESET_TALEN_AST,this.onResponseReset);
      }
      
      public function get currentTrayId() : int
      {
         return this._currentTrayId;
      }
      
      public function init() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ASTROLABE_INIT,new SocketCallback(NetConst.RE_ASTROLABE_INIT));
      }
      
      public function upgradeMain() : void
      {
         if(MainData.getInstance().astrolabeData.mainLevel == MainData.getInstance().astrolabeData.mainMaxLevel)
         {
            PopUpCenter.alertWin(Globalization.getString("Astrolabe.maxLevel"));
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ASTROLABE_UPGRADE_MAIN,new SocketCallback(NetConst.RE_ASTROLABE_UPGRADE_MAIN));
      }
      
      public function upgradeDower(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ASTROLABE_UPGRADE_DOWER,new SocketCallback(NetConst.RE_ASTROLABE_UPGRADE_DOWER,[param2]),param2);
      }
      
      public function changeTray(param1:int, param2:Boolean) : void
      {
         if(param1 == AstrolabeConst.MAIN_ID)
         {
            MainData.getInstance().astrolabeData.currentViewTrayId = this._currentTrayId = AstrolabeConst.MAIN_ID;
            this.facade.sendNotification(NoticeConst.SC_ASTROLABE_CHANAGE_TRAY,{"currentId":param1});
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ASTROLABE_CHANAGE_TRAY,new SocketCallback(NetConst.RE_ASTROLABE_CHANAGE_TRAY,[param1]),param1);
      }
      
      public function mount() : void
      {
         if(MainData.getInstance().astrolabeData.currentTrayId == this._currentTrayId)
         {
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ASTROLABE_MOUNT,new SocketCallback(NetConst.RE_ASTROLABE_MOUNT,[this._currentTrayId]),this._currentTrayId);
      }
      
      public function demount() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ASTROLABE_DEMOUNT,new SocketCallback(NetConst.RE_ASTROLABE_DEMOUNT,[this._currentTrayId]),this._currentTrayId);
      }
      
      public function buy(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ASTROLABE_BUY,new SocketCallback(NetConst.RE_ASTROLABE_BUY,[param1]),param1);
      }
      
      public function take() : void
      {
         if(!MainData.getInstance().astrolabeData.couldTake)
         {
            return;
         }
         MainData.getInstance().astrolabeData.couldTake = false;
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ASTROLABE_TAKE,new SocketCallback(NetConst.RE_ASTROLABE_TAKE));
      }
      
      public function reset(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ASTROLABE_RESET_TALEN_AST,new SocketCallback(NetConst.RE_ASTROLABE_RESET_TALEN_AST,[this._currentTrayId,param1]),this._currentTrayId,param1.index);
      }
      
      private function onResponseInit(param1:SocketDataEvent) : void
      {
         MainData.getInstance().astrolabeData.parseInit(param1.data);
         MainData.getInstance().astrolabeData.currentViewTrayId = this._currentTrayId = AstrolabeConst.MAIN_ID;
         this.facade.sendNotification(NoticeConst.SC_ASTROLABE_INIT);
         this.facade.sendNotification(NoticeConst.SC_ASTROLABE_CHANAGE_TRAY,{"currentId":AstrolabeConst.MAIN_ID});
      }
      
      private function onResponseChangeTray(param1:SocketDataEvent) : void
      {
         var _loc2_:AstrolabeNode = null;
         var _loc7_:* = undefined;
         var _loc8_:Object = null;
         var _loc9_:Item = null;
         var _loc3_:Object = param1.data.cons_lev;
         var _loc4_:Object = param1.data.cons_status;
         MainData.getInstance().astrolabeData.currentViewTrayId = this._currentTrayId = param1.callbackParames[0];
         var _loc5_:Boolean = Boolean(MainData.getInstance().astrolabeData.hadOpenDower());
         MainData.getInstance().astrolabeData.activeSkill = param1.data.skill_stat == AstrolabeConst.SKILL_ACTIVE;
         MainData.getInstance().astrolabeData.updateStartsLevel(_loc3_);
         MainData.getInstance().astrolabeData.updateStarts(_loc4_);
         var _loc6_:Object = param1.data.baginfo;
         if(_loc6_)
         {
            for(_loc7_ in _loc6_)
            {
               _loc8_ = _loc6_[_loc7_];
               _loc9_ = ItemFactory.creatItem(_loc8_);
               if(MainData.getInstance().bagData.available)
               {
                  MainData.getInstance().bagData.setGridItem(_loc7_,_loc9_);
               }
            }
         }
         this.facade.sendNotification(NoticeConst.SC_ASTROLABE_CHANAGE_TRAY,{"currentId":this._currentTrayId});
         if(_loc5_ != MainData.getInstance().astrolabeData.hadOpenDower())
         {
            this.facade.sendNotification(NoticeConst.ASTROLABE_OPEN_NEW_DOWER);
         }
      }
      
      private function onResponseUpgradeMain(param1:SocketDataEvent) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:AstrolabeNode = null;
         var _loc2_:* = param1.data;
         var _loc3_:int = int(AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel).step);
         var _loc4_:int = int(AstrolabeUtill.getStepBuyLV(param1.data.basic_ast_lev).step);
         MainData.getInstance().astrolabeData.mainLevel = param1.data.basic_ast_lev;
         MainData.getInstance().astrolabeData.stone = param1.data.stone_num;
         var _loc7_:Object = param1.data.activeStart;
         var _loc8_:Object = param1.data.activeTray;
         var _loc9_:Boolean = Boolean(MainData.getInstance().astrolabeData.hadOpenDower());
         var _loc10_:Array = this.searchOpenTray(_loc8_);
         MainData.getInstance().astrolabeData.updateStarts(_loc7_);
         MainData.getInstance().astrolabeData.updateTrays(_loc8_);
         MainData.getInstance().astrolabeData.couldTake = param1.data.can_get_exp != 0;
         var _loc11_:String = MainData.getInstance().astrolabeData.mainIDGroupAll[MainData.getInstance().astrolabeData.mainLevel - 1];
         MainData.getInstance().astrolabeData.mainAttrAdd = _loc11_;
         this.facade.sendNotification(NoticeConst.SC_ASTROLABE_UPGRADE_MAIN,{
            "currentId":this._currentTrayId,
            "upgradeStep":_loc3_ != _loc4_,
            "newTray":_loc10_
         });
         if(_loc10_.length)
         {
            this.facade.sendNotification(NoticeConst.ASTROLABE_TRAY_ACTIVE,_loc10_);
         }
         if(_loc9_ != MainData.getInstance().astrolabeData.hadOpenDower())
         {
            this.facade.sendNotification(NoticeConst.ASTROLABE_OPEN_NEW_DOWER);
         }
      }
      
      private function onResponseUpgradeDower(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data.activeStart;
         var _loc3_:Object = param1.data.activeTray;
         var _loc4_:AstrolabeNode = MainData.getInstance().astrolabeData.starts[param1.callbackParames[0]];
         _loc4_.level = param1.data.newLevel;
         var _loc5_:Boolean = Boolean(MainData.getInstance().astrolabeData.hadOpenDower());
         var _loc6_:Array = this.searchOpenTray(_loc3_);
         MainData.getInstance().astrolabeData.activeSkill = param1.data.skill_stat == AstrolabeConst.SKILL_ACTIVE;
         MainData.getInstance().astrolabeData.updateStarts(_loc2_);
         MainData.getInstance().astrolabeData.updateTrays(_loc3_);
         MainData.getInstance().astrolabeData.stone = param1.data.stone_num;
         if(MainData.getInstance().astrolabeData.giftAddAll[String(this._currentTrayId)] == null)
         {
            MainData.getInstance().astrolabeData.initCurrentGift(String(this._currentTrayId));
         }
         else
         {
            MainData.getInstance().astrolabeData.giftAttrAdd = MainData.getInstance().astrolabeData.starts[param1.callbackParames[0]] as AstrolabeNode;
         }
         this.facade.sendNotification(NoticeConst.SC_ASTROLABE_UPGRADE_DOWER,{
            "currentId":this._currentTrayId,
            "currentStartId":param1.callbackParames[0],
            "newTray":_loc6_,
            "showUpdate":true
         });
         if(_loc6_.length)
         {
            this.facade.sendNotification(NoticeConst.ASTROLABE_TRAY_ACTIVE,_loc6_);
         }
         if(_loc5_ != MainData.getInstance().astrolabeData.hadOpenDower())
         {
            this.facade.sendNotification(NoticeConst.ASTROLABE_OPEN_NEW_DOWER);
         }
      }
      
      private function onResponseUpgradeMount(param1:SocketDataEvent) : void
      {
         MainData.getInstance().astrolabeData.currentTrayId = param1.callbackParames[0] as int;
         this.facade.sendNotification(NoticeConst.SC_ASTROLABE_MOUNT,param1.callbackParames[0]);
      }
      
      private function onResponseUpgradeDeMount(param1:SocketDataEvent) : void
      {
         MainData.getInstance().astrolabeData.currentTrayId = 0;
         this.facade.sendNotification(NoticeConst.SC_ASTROLABE_DEMOUNT,0);
      }
      
      private function onResponseBuy(param1:SocketDataEvent) : void
      {
         if(!param1.data)
         {
            return;
         }
         MainData.getInstance().astrolabeData.bellyCount = param1.data.belly_count;
         MainData.getInstance().astrolabeData.stone = param1.data.stone_num;
         MainData.getInstance().astrolabeData.goldCount = param1.data.vip_count;
         switch(param1.callbackParames[0])
         {
            case 0:
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - int(XmlManager.starstone.starstone.@bellyCost);
               break;
            case 1:
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(XmlManager.starstone.starstone.@goldCost);
               break;
            case 3:
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(XmlManager.starstone.starstone.@advCost);
               break;
            case 4:
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(XmlManager.starstone.starstone.@platinumCost);
         }
         this.facade.sendNotification(NoticeConst.SC_ASTROLABE_BUY,param1.callbackParames[0]);
      }
      
      private function onResponseTake(param1:SocketDataEvent) : void
      {
         if(param1.data == null)
         {
            return;
         }
         var _loc2_:int = param1.data.add_exp - MainData.getInstance().groupData.roleModle.exp;
         var _loc3_:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("Astrolabe.button.take3"),param1.data.add_exp),
            "point":_loc3_
         });
         MainData.getInstance().groupData.addRoleHeroExpTo(param1.data.cur_exp,param1.data.curuserlevel);
         MainData.getInstance().astrolabeData.couldTake = false;
         this.facade.sendNotification(NoticeConst.SC_ASTROLABE_TAKE);
      }
      
      private function searchOpenTray(param1:Object) : Array
      {
         var _loc3_:* = undefined;
         var _loc4_:AstrolabeNode = null;
         var _loc2_:Array = [];
         if(param1)
         {
            for(_loc3_ in param1)
            {
               _loc4_ = MainData.getInstance().astrolabeData.trays[_loc3_][0];
               if(_loc4_.state == AstrolabeConst.NOT_ACTIVE && _loc4_.state != param1[_loc3_])
               {
                  _loc2_.push(_loc3_);
               }
            }
         }
         return _loc2_;
      }
      
      public function getMainAttr(param1:Dictionary) : Array
      {
         return this.getAttr(param1);
      }
      
      public function getGiftAttr(param1:String) : Array
      {
         if(MainData.getInstance().astrolabeData.giftAddAll[param1] == null)
         {
            MainData.getInstance().astrolabeData.initCurrentGift(param1);
         }
         return this.getAttr(MainData.getInstance().astrolabeData.giftAddAll[param1]);
      }
      
      public function getAttr(param1:Dictionary) : Array
      {
         var sortOnOrder:Function;
         var attrData:Vector.<String> = null;
         var value:String = null;
         var keyName:String = null;
         var aOrder:Number = NaN;
         var bOrder:Number = NaN;
         var allAttr:Dictionary = param1;
         var data:Array = [];
         var attrByID:Dictionary = MainData.getInstance().astrolabeData.attrByID;
         var i:int = 0;
         for(keyName in allAttr)
         {
            if(keyName != "dicValues")
            {
               value = allAttr[keyName];
               attrData = attrByID[keyName];
               if(int(attrData[2]))
               {
                  value += TextStyle.CHAR_PERCENT;
               }
               value = TextStyle.CHAR_PLUS + value;
               data[i] = [attrData[1],value,attrData[4],attrData[6]];
               i++;
            }
         }
         if(data.length)
         {
            sortOnOrder = function(param1:Array, param2:Array):Number
            {
               aOrder = Number(param1[3]);
               bOrder = Number(param2[3]);
               if(aOrder > bOrder)
               {
                  return 1;
               }
               if(aOrder < bOrder)
               {
                  return -1;
               }
               return 0;
            };
            data.sort(sortOnOrder);
         }
         return data;
      }
      
      private function onResponseReset(param1:SocketDataEvent) : void
      {
         var first:AstrolabeNode = null;
         var bagInfo:Object = null;
         var key:* = undefined;
         var name:String = null;
         var np:Point = null;
         var item:Object = null;
         var it:Item = null;
         var data:SocketDataEvent = param1;
         MainData.getInstance().astrolabeData.stone = MainData.getInstance().astrolabeData.stone + data.data.addstone;
         MainData.getInstance().astrolabeData.updateStarts(data.data.consstatus);
         MainData.getInstance().astrolabeData.resetStartsToZero(data.data.consstatus);
         MainData.getInstance().astrolabeData.initCurrentGift(String(data.callbackParames[0]));
         first = MainData.getInstance().astrolabeData.trays[data.callbackParames[0]][0] as AstrolabeNode;
         sendNotification(NoticeConst.SC_ASTROLABE_UPGRADE_DOWER,{
            "currentId":this._currentTrayId,
            "currentStartId":first.id,
            "newTray":[],
            "showUpdate":false
         });
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - data.callbackParames[1].needGold;
         bagInfo = data.data.baginfo;
         for(key in bagInfo)
         {
            item = bagInfo[key];
            it = ItemFactory.creatItem(item);
            if(MainData.getInstance().bagData.available)
            {
               MainData.getInstance().bagData.setGridItem(key,it);
            }
         }
         name = XmlManager.trayDower.elements().(@giftastID == data.callbackParames[0])[0].@name;
         np = new Point((Core.stgW >> 1) - 152,(Core.stgH >> 1) - 15);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("Astrolabe.label.resetOk"),name,data.data.addstone),
            "point":np
         });
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ASTROLABE_INIT,this.onResponseInit);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ASTROLABE_UPGRADE_MAIN,this.onResponseUpgradeMain);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ASTROLABE_UPGRADE_DOWER,this.onResponseUpgradeDower);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ASTROLABE_CHANAGE_TRAY,this.onResponseChangeTray);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ASTROLABE_MOUNT,this.onResponseUpgradeMount);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ASTROLABE_DEMOUNT,this.onResponseUpgradeDeMount);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ASTROLABE_BUY,this.onResponseBuy);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ASTROLABE_TAKE,this.onResponseTake);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ASTROLABE_RESET_TALEN_AST,this.onResponseReset);
         super.onRemove();
      }
   }
}

