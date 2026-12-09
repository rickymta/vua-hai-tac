package bloodwar.proxy
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.AlertWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.openModule;
   
   public class BloodWarProxy extends Proxy
   {
      
      public static var NAME:String = "BloodWarProxy";
      
      public var remainCount:int;
      
      public var currentLevel:int;
      
      public var currentStar:int;
      
      public var maxLevel:int;
      
      public var maxStar:int;
      
      public var users:Array;
      
      public var userDic:Dictionary;
      
      public var currentPlace:int;
      
      public var finish:Boolean = false;
      
      public var attackAddon:int = 0;
      
      public var defrencekAddon:int = 0;
      
      public var bloodAddon:int = 0;
      
      public var energyAddon:int = 0;
      
      public var teamId:int;
      
      public var remainStar:int;
      
      public const pagePer:int = 3;
      
      public var currentPage:int = 1;
      
      public var userCount:int = 0;
      
      public var champnion:Object;
      
      public var rankUsers:Array;
      
      public var takeCount:int = 0;
      
      public var couldBuyTakeCount:int = 0;
      
      public var allocaData:Object;
      
      public var currentAmies:Array;
      
      public var starDic:Dictionary = new Dictionary();
      
      public var takeing:Boolean = false;
      
      public var showContinueState:Boolean = false;
      
      public var windowMustOpen:Boolean = false;
      
      public var fighting:Boolean = false;
      
      public var conf:XML;
      
      private const _msgs:Array = [];
      
      public var couldBuyFailCount:uint;
      
      public var shouldShowAttr:Boolean;
      
      public var attrData:Object;
      
      public var shouldShowAttrOnly:Boolean;
      
      public var skipFight:Boolean;
      
      public var tempFightAlertText:String;
      
      public function BloodWarProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:XML = null;
         var _loc4_:Array = null;
         var _loc5_:* = undefined;
         var _loc6_:Array = null;
         super(NAME,param2);
         for each(_loc3_ in XmlManager.blood.blood)
         {
            _loc4_ = _loc3_.@levelStars.toString().split(",");
            for each(_loc5_ in _loc4_)
            {
               _loc6_ = _loc5_.split("|");
               this.starDic[int(_loc6_[0])] = int(_loc6_[1]);
            }
            this.conf = _loc3_;
         }
         this.userDic = new Dictionary();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_TEAM_FIGHT_INIT,this.onInitResponse);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_WAR_SERVER_RANK,this.onRank);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_WAR_START,this.onStart);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_WAR_ATTRIBUTE,this.onAlloca);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_WAR_TAKE_STAR,this.onTakeStar);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_BUT_TAKE_COUNT,this.onBuyTakeCount);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_BUY_FAIL_COUNT,this.onBuyFailCount);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_BUY_FAIL_COUNT2,this.onBuyFailCountResponse);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_WAR_RECHALLENGE,this.onRechallege);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_WAR_CHANGE_PATNER,this.onChangePatner);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_LEAVE,this.onSomeoneExit);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_WAR_CHANGE_FORMATION,this.onChangeFormation);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_WAR_READY,this.onReady);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_END_OPRATION,this.onEndOpration);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_END_BATTLE_EXCEPTION,this.onBattleException);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_WAR_NOTIFY,this.onNotify);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_ALLOCA_ALL,this.onAllocaAll);
      }
      
      private function onBattleException(param1:SocketDataEvent) : void
      {
         var evt:SocketDataEvent = param1;
         var alertWin:AlertWindow = new AlertWindow(Globalization.getString("bloodwar.82"),function():void
         {
            sendNotification(NoticeConst.CLOSE_BLOOD_WAR);
         },true);
         PopUpCenter.addPopUp("bloodException",alertWin,true,true);
      }
      
      private function onNotify(param1:SocketDataEvent) : void
      {
         var _loc2_:* = param1.data[0];
         sendNotification(NoticeConst.SC_BLOOD_WAR_NOTIFY,_loc2_);
      }
      
      private function onEndOpration(param1:SocketDataEvent) : void
      {
         this.windowMustOpen = false;
         var _loc2_:int = int(param1.data[0]);
         openModule(ModuleName.BLOOD_WAR_SUCCESS_WINDOW,true,null,true,true);
      }
      
      private function onBuyFailCountResponse(param1:SocketDataEvent) : void
      {
         if(param1.data.errcode == 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("75"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
         }
         else if(param1.data.errcode == 2)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("76"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
         }
         else
         {
            MainData.getInstance().userData.gold_num = param1.data.gold;
         }
      }
      
      private function onAllocaAll(param1:SocketDataEvent) : void
      {
         this.windowMustOpen = false;
         this.remainStar -= param1.data.cost;
         param1.data.allattr.length > 0 && (this.attackAddon = param1.data.allattr[0]);
         param1.data.allattr.length > 1 && (this.defrencekAddon = param1.data.allattr[1]);
         param1.data.allattr.length > 2 && (this.bloodAddon = param1.data.allattr[2]);
         param1.data.allattr.length > 3 && (this.energyAddon = param1.data.allattr[3]);
         this.showContinueState = false;
         sendNotification(NoticeConst.SC_BLOOD_WAR_ATTRIBUTE,param1.data);
      }
      
      private function onReady(param1:SocketDataEvent) : void
      {
         var _loc2_:String = StringUtil.substitute(Globalization.getString("bloodwar.61"),param1.data.uname);
         this._msgs.push({
            "text":"<font size=\'12\' color=\'#FFB932\'>" + _loc2_ + "</font>",
            "type":1
         });
         sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS);
      }
      
      public function get msgs() : Array
      {
         return this._msgs;
      }
      
      private function onSomeoneExit(param1:SocketDataEvent) : void
      {
         if(this.takeing || this.finish)
         {
            return;
         }
         this.clearBuffInfo();
         sendNotification(NoticeConst.SC_BLOOD_WAR_SOMEONE_EXIT,param1.data);
      }
      
      private function onChangePatner(param1:SocketDataEvent) : void
      {
      }
      
      private function onChangeFormation(param1:SocketDataEvent) : void
      {
         var _loc2_:String = StringUtil.substitute(Globalization.getString("bloodwar.60"));
         this._msgs.push({
            "text":"<font size=\'12\' color=\'#FFB932\'>" + _loc2_ + "</font>",
            "type":1
         });
         sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS);
      }
      
      private function onRechallege(param1:SocketDataEvent) : void
      {
         this.clearBuffInfo();
         param1.data;
         sendNotification(NoticeConst.BLOOD_WAR_INIT,{"teamId":this.teamId});
      }
      
      private function onBuyFailCount(param1:SocketDataEvent) : void
      {
         this.clearBuffInfo();
         ++this.remainCount;
         --this.couldBuyFailCount;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("bloodwar.68"),
            "point":new Point((Core.stgW >> 1) - 20,Core.stgH >> 1)
         });
         if(this.fighting)
         {
            this.shouldShowAttrOnly = true;
            return;
         }
         sendNotification(NoticeConst.RE_BLOOD_BUY_FAIL_COUNT);
      }
      
      private function onBuyTakeCount(param1:SocketDataEvent) : void
      {
         this.takeCount = param1.data.receive_count;
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("bloodwar.77"),
            "point":new Point((Core.stgW >> 1) - 20,Core.stgH >> 1)
         });
         --this.couldBuyTakeCount;
         sendNotification(NoticeConst.RE_BLOOD_BUT_TAKE_COUNT);
      }
      
      private function onTakeStar(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.RE_BLOOD_WAR_TAKE_STAR,param1.callbackParames[0]);
      }
      
      private function onAlloca(param1:SocketDataEvent) : void
      {
         var xml:XML = null;
         var langArr2:Array = null;
         var leader:Object = null;
         var selectName:String = null;
         var star:int = 0;
         var txt:String = null;
         var evt:SocketDataEvent = param1;
         this.clearBuffInfo();
         this.windowMustOpen = false;
         this.remainStar -= evt.data.cost;
         evt.data.allattr.length > 0 && (this.attackAddon = evt.data.allattr[0]);
         evt.data.allattr.length > 1 && (this.defrencekAddon = evt.data.allattr[1]);
         evt.data.allattr.length > 2 && (this.bloodAddon = evt.data.allattr[2]);
         evt.data.allattr.length > 3 && (this.energyAddon = evt.data.allattr[3]);
         xml = XmlManager.blood_properties.blood_properties.(@id == evt.data.cur_arr)[0];
         langArr2 = [Globalization.getString("bloodwar.44"),Globalization.getString("bloodwar.45"),Globalization.getString("bloodwar.46"),Globalization.getString("bloodwar.47")];
         leader = this.getLeader();
         selectName = langArr2[int(xml.@viewTpye)];
         star = int(evt.data.cost);
         txt = StringUtil.substitute(Globalization.getString("bloodwar.59"),leader.uname,selectName,star);
         this._msgs.push({
            "text":"<font size=\'12\' color=\'#FFB932\'>" + txt + "</font>",
            "type":1
         });
         sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS);
         this.allocaData = null;
         sendNotification(NoticeConst.SC_BLOOD_WAR_ATTRIBUTE,evt.data);
      }
      
      private function onStart(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc8_:* = undefined;
         var _loc9_:Object = null;
         var _loc10_:Item = null;
         this.clearBuffInfo();
         this.allocaData = param1.data;
         var _loc2_:int = int(this.starDic[param1.data.hardlv]);
         if(!param1.data.success)
         {
            --this.remainCount;
            _loc3_ = StringUtil.substitute(Globalization.getString("bloodwar.58"),this.currentLevel,_loc2_,param1.data.brid);
            this._msgs.push({
               "text":"<font size=\'12\' color=\'#FFB932\'>" + _loc3_ + "</font>",
               "type":1
            });
            sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS);
            _loc3_ = StringUtil.substitute(Globalization.getString("bloodwar.58b"),this.currentLevel,_loc2_);
            this.tempFightAlertText = "<font size=\'12\' color=\'#FFB932\'>" + _loc3_ + "</font>";
            sendNotification(NoticeConst.SC_BLOOD_WAR_START,param1.data);
            return;
         }
         this.maxLevel = Math.max(this.maxLevel,this.currentLevel);
         var _loc4_:int = this.lastLevel();
         if(this.currentLevel == _loc4_)
         {
            this.finish = true;
            this.maxLevel = this.lastLevel();
         }
         this.currentLevel = Math.min(this.currentLevel + 1,_loc4_);
         this.currentStar += param1.data.income;
         this.remainStar += param1.data.income;
         this.maxStar = Math.max(this.maxStar,this.currentStar);
         this.currentAmies = [];
         if(param1.data.amyids)
         {
            for(_loc6_ in param1.data.amyids)
            {
               _loc5_ = param1.data.amyids[_loc6_];
               this.currentAmies.push({
                  "level":int(_loc6_),
                  "armyId":int(_loc5_)
               });
            }
         }
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1.data.belly;
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + param1.data.experience;
         MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + param1.data.prestige;
         var _loc7_:Object = param1.data.baginfo;
         for(_loc8_ in _loc7_)
         {
            _loc9_ = _loc7_[_loc8_];
            _loc10_ = ItemFactory.creatItem(_loc9_);
            if(MainData.getInstance().bagData.available)
            {
               MainData.getInstance().bagData.setGridItem(_loc8_,_loc10_);
            }
         }
         sendNotification(NoticeConst.SC_BLOOD_WAR_START,param1.data);
         _loc3_ = StringUtil.substitute(Globalization.getString("bloodwar.57"),this.finish ? this.maxLevel : this.currentLevel - 1,_loc2_,param1.data.brid);
         this._msgs.push({
            "text":"<font size=\'12\' color=\'#FFB932\'>" + _loc3_ + "</font>",
            "type":1
         });
         sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS);
         _loc3_ = StringUtil.substitute(Globalization.getString("bloodwar.57b"),this.finish ? this.maxLevel : this.currentLevel - 1,_loc2_);
         this.tempFightAlertText = "<font size=\'12\' color=\'#FFB932\'>" + _loc3_ + "</font>";
      }
      
      private function onRank(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:Array = param1.data.users;
         this.currentPage = param1.callbackParames[0];
         if(this.currentPage == 1)
         {
            this.champnion = _loc2_.shift();
         }
         this.rankUsers = _loc2_;
         var _loc3_:int = 0;
         for each(_loc4_ in this.rankUsers)
         {
            _loc4_.index = (this.currentPage - 1) * 3 + ++_loc3_ + 1;
         }
         this.userCount = param1.data.count - 1;
         this.currentPlace = param1.data.selfrank;
         sendNotification(NoticeConst.RE_BLOOD_WAR_SERVER_RANK);
      }
      
      private function onInitResponse(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         this.takeing = false;
         this.finish = false;
         this.currentLevel = param1.data.cur_lv;
         this.remainStar = this.currentStar = this.currentLevel == 1 ? int(param1.data.cur_star) : int(param1.data.remainstar);
         this.maxLevel = param1.data.max_lv;
         this.maxStar = param1.data.max_star;
         this.remainCount = param1.data.remain_fail_count;
         this.showContinueState = this.currentLevel != 1;
         this.maxStar = Math.max(this.maxStar,this.currentStar);
         this.takeCount = param1.data.receive_count;
         this.couldBuyTakeCount = param1.data.buy_count;
         this.couldBuyFailCount = this.conf.@buyFailPrice.toString().split("|").length;
         this.windowMustOpen = false;
         this.currentAmies = [];
         for(_loc3_ in param1.data.armyids)
         {
            _loc2_ = param1.data.armyids[_loc3_];
            this.currentAmies.push({
               "level":int(_loc3_),
               "armyId":int(_loc2_)
            });
         }
         for(_loc3_ in this.userDic)
         {
            delete this.userDic[_loc3_];
         }
         this.users = [];
         for(_loc3_ in param1.data.uidlist)
         {
            _loc2_ = param1.data.uidlist[_loc3_];
            _loc2_.uid = _loc3_;
            _loc2_.leader = this.teamId == _loc3_;
            this.users.push(_loc2_);
            this.userDic[_loc3_] = _loc2_;
         }
         this.attackAddon = 0;
         this.defrencekAddon = 0;
         this.bloodAddon = 0;
         this.energyAddon = 0;
         this._msgs.length = 0;
         sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS);
         sendNotification(NoticeConst.RE_BLOOD_WAR_INIT,param1.data);
         this.rank(1);
      }
      
      public function init(param1:int) : void
      {
         this.teamId = param1;
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_WAR_INIT,new SocketCallback(NetConst.RE_TOWN_TEAM_FIGHT_INIT),param1);
      }
      
      public function rank(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_WAR_SERVER_RANK,new SocketCallback(NetConst.RE_BLOOD_WAR_SERVER_RANK,[param1]),param1 - 1);
      }
      
      public function start(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_WAR_START,new SocketCallback(NetConst.NO_NEED_RESPONSE),this.currentLevel,param1 + 1);
      }
      
      public function alloca(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_WAR_ATTRIBUTE,new SocketCallback(NetConst.NO_NEED_RESPONSE),param1);
      }
      
      public function reChallenge() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_WAR_RECHALLENGE,new SocketCallback(NetConst.NO_NEED_RESPONSE));
      }
      
      public function buyFailCount() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_BUY_FAIL_COUNT,new SocketCallback(NetConst.RE_BLOOD_BUY_FAIL_COUNT2));
      }
      
      public function buyTakeCount(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_BUT_TAKE_COUNT,new SocketCallback(NetConst.RE_BLOOD_BUT_TAKE_COUNT,[param1]),1);
      }
      
      public function takeStar(param1:Point) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_WAR_TAKE_STAR,new SocketCallback(NetConst.RE_BLOOD_WAR_TAKE_STAR,[param1]));
      }
      
      public function lastLevel() : int
      {
         return XmlManager.blood_ponits.blood_ponits.length();
      }
      
      public function findNextAllocaLevel() : int
      {
         var xmlList:XMLList = null;
         var cur:XML = null;
         xmlList = XmlManager.blood_ponits.blood_ponits.(@id > currentLevel - 1);
         for each(cur in xmlList)
         {
            if(String(cur.@properties) != "")
            {
               return int(cur.@id);
            }
         }
         return -1;
      }
      
      public function findNextRewardLevel() : int
      {
         var xmlList:XMLList = null;
         var cur:XML = null;
         xmlList = XmlManager.blood_ponits.blood_ponits.(@id > currentLevel - 1);
         for each(cur in xmlList)
         {
            if(String(cur.@addStars) != "")
            {
               return int(cur.@id);
            }
         }
         return -1;
      }
      
      public function getLeader() : Object
      {
         var _loc1_:Object = null;
         for each(_loc1_ in this.users)
         {
            if(_loc1_.leader)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function allocaAll() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_ALLOCA_ALL,new SocketCallback(NetConst.NO_NEED_RESPONSE));
      }
      
      private function clearBuffInfo() : void
      {
         this.shouldShowAttr = false;
         this.attrData = null;
         this.shouldShowAttrOnly = false;
      }
      
      public function bloodEndOpration(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_END_OPRATION,new SocketCallback(NetConst.NO_NEED_RESPONSE),param1);
      }
      
      public function bloodNotify(param1:*) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_WAR_NOTIFY,new SocketCallback(NetConst.NO_NEED_RESPONSE),param1);
      }
   }
}

