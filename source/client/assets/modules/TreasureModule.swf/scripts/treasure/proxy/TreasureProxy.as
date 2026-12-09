package treasure.proxy
{
   import game.data.MainData;
   import game.data.user.UserData;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.exchange.IntegralExchangeManager;
   import game.xmlParsers.holiday.HolidayActivityManager;
   import game.xmlParsers.treasure.Treasure;
   import game.xmlParsers.treasure.TreasureConfigManager;
   import game.xmlParsers.treasure.TreasureLevel;
   import game.xmlParsers.treasure.TreasureLevelManager;
   import game.xmlParsers.treasure.TreasureManager;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class TreasureProxy extends Proxy
   {
      
      public static const NAME:String = "TreasureProxy";
      
      private var arr:Array = [];
      
      private var _isExperienceRefreshOver:Boolean = false;
      
      private var _treasureRetureModelMap:Object;
      
      private var _myTreasureModel:MyTreasureModel;
      
      private var isCmdClearRobCdtimeSending:Boolean = false;
      
      private var _autoRob:Boolean = false;
      
      private var _uid:int = -1;
      
      private var isCmdRefreshSending:Boolean = false;
      
      private var _type:int = 1;
      
      public function TreasureProxy()
      {
         super(NAME);
         this._myTreasureModel = new MyTreasureModel();
         this._treasureRetureModelMap = new Object();
      }
      
      public function regCallBacks() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ROBNPC,this.reRobNpcMsg);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ROB,this.reRobMsg);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TREASURESCENEUPDATE,this.TreasureSceneUpdate);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TREASURESHIPUPDATE,this.TreasureShipUpdate);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_MYBOAT_ARRIVED,this.treasureArrived);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_GETNPC_TREASUREBOTA,this.getTreasureNpcBoat);
      }
      
      public function get isExperienceRefreshOver() : Boolean
      {
         return this.myTreasureModel.expRefreshTimes >= TreasureConfigManager.getExperienceRefreshTimesByLevel(MainData.getInstance().groupData.roleModle.level);
      }
      
      public function get isGoldEnough() : Boolean
      {
         return MainData.getInstance().userData.gold_num >= VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getTreasureRefreshGold();
      }
      
      public function get refreshWildCostExperience() : int
      {
         var _loc1_:TreasureLevel = TreasureLevelManager.getTreasureLevelById(this.myTreasureModel.treasureLevel);
         return this.getRefreshCostExpByTidsAndOpenIndex(_loc1_.hatIds,this.myTreasureModel.wildOpenIndex);
      }
      
      public function get refreshOceanCostExperience() : int
      {
         var _loc1_:TreasureLevel = TreasureLevelManager.getTreasureLevelById(this.myTreasureModel.treasureLevel);
         return this.getRefreshCostExpByTidsAndOpenIndex(_loc1_.cloakIds,this.myTreasureModel.oceanOpenIndex);
      }
      
      private function getRefreshCostExpByTidsAndOpenIndex(param1:Array, param2:int) : int
      {
         var _loc3_:int = int(param1[param2 + 1]);
         return int(TreasureManager.getTreasure(_loc3_).refreshCostExperience);
      }
      
      private function getTreasureNpcBoat(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         if(!param1.data.npc_boat)
         {
            return;
         }
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < param1.data.npc_boat.length)
         {
            _loc3_.push(param1.data.npc_boat[_loc4_].npc_boat_id);
            _loc4_++;
         }
         var _loc5_:int = int(XmlManager.npctreasureXml.children().length());
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = XmlManager.npctreasureXml.npctreasure[_loc6_].attribute("id");
            if(_loc7_ != "")
            {
               _loc8_ = XmlManager.npctreasureXml.npctreasure[_loc6_].attribute("boat_ids");
               _loc9_ = _loc8_.split(",");
               _loc2_ = int(_loc9_[0]);
            }
            _loc6_++;
         }
         if(param1.data.npc_boat.length > 0)
         {
            if(_loc3_.indexOf(_loc2_) != -1)
            {
               sendNotification(NoticeConst.ADD_BLACK_TIP,{
                  "key":"BlackBoatNpcTip",
                  "x":630,
                  "y":200
               });
               if(_loc3_.length > 1)
               {
                  sendNotification(NoticeConst.SC_SHOW_NPC_BOAT);
               }
            }
            else
            {
               sendNotification(NoticeConst.SC_SHOW_NPC_BOAT);
            }
            sendNotification(NoticeConst.SC_SHOW_NPC_BOAT);
         }
         else
         {
            sendNotification(NoticeConst.HIDE_TIP);
            sendNotification(NoticeConst.HIDE_BLACK_TIP);
         }
         this.sendNotification(NoticeConst.NPC_TREASUYRE_DATA,param1.data);
      }
      
      public function getNpcInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURENPCGETTREASURENPC,this.getInfoNpc);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURENPCGETTREASURENPC,new SocketCallback(NetConst.RE_TREASURENPCGETTREASURENPC));
      }
      
      public function robNpcInfo(param1:int, param2:Boolean) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_NPCROB,this.getNpcRobInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_NPCROB,new SocketCallback(NetConst.RE_TREASURE_NPCROB,[param2]),param1);
      }
      
      private function getNpcRobInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_NPCROB,this.getNpcRobInfo);
         var _loc2_:Boolean = Boolean(param1.callbackParames[0]);
         if(param1.data.ret == "ok")
         {
            this.sendNotification(NoticeConst.IS_BLACKBOAT_WIN,param1.data);
            if(param1.data.issuccess)
            {
               this.updateBlackBag(param1.data.reward);
            }
            this.sendNotification(NoticeConst.ENTER_BATTLE,param1.data.fightRet);
            this.updateBagInfo(param1.data.grid);
            this.updateBellyPrestige(param1.data.belly,param1.data.prestige);
            if(_loc2_)
            {
               --this.myTreasureModel.black_rob_cnt;
            }
            else
            {
               --this.myTreasureModel.robNpcTims;
            }
            this.sendNotification(NoticeConst.SC_TREASURE_GETINFO);
         }
      }
      
      private function getInfoNpc(param1:SocketDataEvent) : void
      {
         this.sendNotification(NoticeConst.SC_TREASURE_GET_NPC_INFO,param1.data);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURENPCGETTREASURENPC,this.getInfoNpc);
      }
      
      private function updateBlackBag(param1:Object) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Object = null;
         var _loc5_:Item = null;
         param1.belly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + uint(param1.belly));
         param1.experience && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + uint(param1.experience));
         param1.gold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + uint(param1.gold));
         param1.execute && (MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + uint(param1.execute));
         param1.prestige && (MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + uint(param1.prestige));
         var _loc2_:Object = param1.equip.item;
         for(_loc3_ in _loc2_)
         {
            _loc4_ = _loc2_[_loc3_];
            _loc5_ = ItemFactory.creatItem(_loc4_,true,true);
            MainData.getInstance().bagData.setGridItem(_loc3_,_loc5_);
         }
      }
      
      public function getTreasureById(param1:int) : Treasure
      {
         var _loc2_:TreasureLevel = TreasureLevelManager.getTreasureLevelById(this._myTreasureModel.treasureLevel);
         if(param1 == 1)
         {
            return TreasureManager.getTreasure(_loc2_.cloakIds[this._myTreasureModel.wildOpenIndex]);
         }
         return TreasureManager.getTreasure(_loc2_.hatIds[this._myTreasureModel.oceanOpenIndex]);
      }
      
      public function isTopLevelByLine(param1:int) : Boolean
      {
         var _loc2_:TreasureLevel = TreasureLevelManager.getTreasureLevelById(this._myTreasureModel.treasureLevel);
         var _loc3_:int = int(MainData.getInstance().groupData.roleModle.level);
         if(param1 == 1)
         {
            if(this._myTreasureModel.wildOpenIndex >= this._myTreasureModel.wildMapCount - 1)
            {
               return true;
            }
            if(_loc3_ < TreasureManager.getTreasure(_loc2_.cloakIds[this._myTreasureModel.wildOpenIndex + 1]).openLevel)
            {
               return true;
            }
            return false;
         }
         if(this._myTreasureModel.oceanOpenIndex >= this._myTreasureModel.oceanMapCount - 1)
         {
            return true;
         }
         if(_loc3_ < TreasureManager.getTreasure(_loc2_.hatIds[this._myTreasureModel.oceanOpenIndex + 1]).openLevel)
         {
            return true;
         }
         return false;
      }
      
      private function TreasureShipUpdate(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_TREASURE_SHIP_START);
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - param1.data.expCost;
      }
      
      private function TreasureSceneUpdate(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.data[0]);
         var _loc3_:Boolean = param1.data[1] == 1;
         var _loc4_:Object = param1.data[2];
         if(_loc3_)
         {
            _loc4_.sub_profit = 0;
            this._treasureRetureModelMap[_loc2_] = this.createTrm(_loc4_);
            sendNotification(NoticeConst.TREASURE_SCENE_NEW_RETURN,this._treasureRetureModelMap[_loc2_]);
         }
         else
         {
            delete this._treasureRetureModelMap[_loc2_];
            sendNotification(NoticeConst.TREASURE_SCENE_RETURN_OVER,_loc2_);
         }
      }
      
      private function treasureArrived(param1:SocketDataEvent) : void
      {
         if(this._treasureRetureModelMap[MainData.getInstance().userData.uid])
         {
            delete this._treasureRetureModelMap[MainData.getInstance().userData.uid];
            sendNotification(NoticeConst.TREASURE_MY_RETURN_OVER);
         }
      }
      
      public function updateBagInfo(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc2_:Object = null;
         for(_loc3_ in param1)
         {
            if(MainData.getInstance().bagData.available)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc3_),ItemFactory.creatItem(param1[_loc3_]));
            }
         }
      }
      
      private function reRobMsg(param1:SocketDataEvent) : void
      {
         var _loc2_:TreasureReturnModel = this._treasureRetureModelMap[param1.data[2]];
         if(_loc2_)
         {
            ++_loc2_.robbedTimes;
            _loc2_.robbedIncome = param1.data[7];
            if(_loc2_.robbedTimes >= 2)
            {
               _loc2_.robIncome = 0;
            }
         }
         this.sendNotification(NoticeConst.ROB_HAPPEN,{
            "reportRobStr":this.getReportRobStr(param1.data),
            "robbedUid":param1.data[2]
         });
      }
      
      private function reRobNpcMsg(param1:SocketDataEvent) : void
      {
         var xml:XML = null;
         var str:String = null;
         var data:Object = null;
         var tips:String = null;
         var items:Object = null;
         var item:* = undefined;
         var itemObj:Object = null;
         var curItem:Item = null;
         var e:SocketDataEvent = param1;
         if(int(e.data[2]) == 7)
         {
            if(e.data[5])
            {
               data = e.data[5];
               tips = "";
               data.belly && (tips = tips + (" " + Globalization.beili + " +" + data.belly));
               data.experience && (tips = tips + (" " + Globalization.yueli + " +" + data.experience));
               data.gold && (tips = tips + (" " + Globalization.jinbi + " +" + data.gold));
               data.execute && (tips = tips + (" " + Globalization.xingdongli + " +" + data.execute));
               data.prestige && (tips = tips + (" " + Globalization.shengwang + " +" + data.prestige));
               data.element && (tips = tips + (" " + Globalization.getString("abysscopy.24") + "+" + data.element));
               data.energy && (tips = tips + (" " + Globalization.getString("abysscopy.25") + "+" + data.energy));
               items = e.data[5].equip.item;
               for(item in items)
               {
                  itemObj = items[item];
                  curItem = ItemFactory.creatItem(itemObj,false,false);
                  tips += " " + curItem.name;
               }
               xml = XmlManager.getXml("npcboat").elements().(@id == e.data[2])[0];
               str = StringUtil.substitute(Globalization.getString("treasureBlackNPC.1"),e.data[1],xml.@npc_name,tips);
            }
         }
         else
         {
            xml = XmlManager.getXml("npcboat").elements().(@id == e.data[2])[0];
            str = StringUtil.substitute(Globalization.getString("treasureNPC.1"),e.data[1],xml.@npc_name,e.data[3],e.data[4]);
         }
         if(this.arr.indexOf(str) == -1)
         {
            this.arr.push(str);
            this.sendNotification(NoticeConst.ROBNPC_HAPPEN,str);
         }
      }
      
      private function getReportRobStr(param1:Object) : String
      {
         var _loc2_:int = int(param1[4]);
         var _loc3_:String = "#" + ItemQualityInfo.getQualityColor(TreasureManager.getTreasure(_loc2_).treasureLevel).toString(16);
         return StringUtil.substitute(Globalization.chenggongdajie,param1[0],param1[1],param1[2],param1[3],TreasureManager.getTreasure(_loc2_).name,param1[5],param1[6],_loc3_);
      }
      
      public function clearAllCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ROBNPC,this.reRobNpcMsg);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ROB,this.reRobMsg);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TREASURESCENEUPDATE,this.TreasureSceneUpdate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TREASURESHIPUPDATE,this.TreasureShipUpdate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_MYBOAT_ARRIVED,this.treasureArrived);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_GETNPC_TREASUREBOTA,this.getTreasureNpcBoat);
      }
      
      public function get treasureRetureModelMap() : Object
      {
         return this._treasureRetureModelMap;
      }
      
      public function get myTreasureModel() : MyTreasureModel
      {
         return this._myTreasureModel;
      }
      
      public function setMyTreasureModelContent(param1:Object) : void
      {
         var _loc2_:uint = uint(param1.experience_refresh_num);
         var _loc3_:TreasureLevel = TreasureLevelManager.getTreasureLevelById(int(param1.cur_treasure_level));
         this._myTreasureModel.treasureLevel = int(param1.cur_treasure_level);
         this._myTreasureModel.returnBeginTime = TimeManager.setTimezoneOffset(param1.return_begin_time * 1000).time;
         this._myTreasureModel.endTime = TimeManager.setTimezoneOffset(param1.return_end_time * 1000).time;
         this._myTreasureModel.isReturn = param1.is_return == 0;
         this._myTreasureModel.rebbedTimes = param1.be_robbed_num;
         this._myTreasureModel.robCdTime = TimeManager.setTimezoneOffset(param1.rob_cdtime * 1000).time;
         this._myTreasureModel.expRefreshTimes = _loc2_;
         this._myTreasureModel.wildOpenIndex = param1.line[1].cur_pos;
         this._myTreasureModel.oceanOpenIndex = param1.line[2].cur_pos;
         this._myTreasureModel.robNumber = param1.rob_num;
         this._myTreasureModel.robNpcTims = param1.npc_rob_cnt;
         this._myTreasureModel.wildMapCount = _loc3_.cloakIds.length;
         this._myTreasureModel.oceanMapCount = _loc3_.hatIds.length;
         this._myTreasureModel.huntTimes = param1.hunt_num;
         this._myTreasureModel.residueHuntTimes = param1.hunt_aviable_num;
         this._myTreasureModel.goldFefreshTimes = param1.gold_refresh_num;
         this._myTreasureModel.purple_score = param1.purple_score;
         this._myTreasureModel.red_score = param1.red_score;
         this._myTreasureModel.black_rob_cnt = param1.sepcialnpc_rob_cnt;
      }
      
      private function createTrm(param1:Object) : TreasureReturnModel
      {
         var _loc2_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc3_:Number = this.getRobIncome(_loc2_ - uint(param1.level));
         var _loc4_:int = int(uint(param1.using_map_id));
         return new TreasureReturnModel(param1.uid,param1.uname,param1.level,param1.guild_name,_loc4_,param1.be_robbed_num,TimeManager.setTimezoneOffset(param1.return_begin_time * 1000).time,TimeManager.setTimezoneOffset(param1.return_end_time * 1000).time,param1.sub_profit,_loc3_,param1.guild_id);
      }
      
      public function updateBellyPrestige(param1:uint, param2:uint) : void
      {
         var _loc3_:UserData = MainData.getInstance().userData;
         if(_loc3_.available)
         {
            _loc3_.belly_num += param1;
            _loc3_.prestige_num += param2;
         }
      }
      
      public function updateGold(param1:uint) : void
      {
         var _loc2_:UserData = MainData.getInstance().userData;
         if(_loc2_.available)
         {
            _loc2_.gold_num -= param1;
         }
      }
      
      public function setTreasureRetureModelInfo(param1:Array) : void
      {
         var _loc2_:Object = null;
         if(param1.length != 0)
         {
            for each(_loc2_ in param1)
            {
               this._treasureRetureModelMap[_loc2_.uid.toString()] = this.createTrm(_loc2_);
            }
         }
      }
      
      private function getRobIncome(param1:int) : Number
      {
         var _loc2_:Array = TreasureConfigManager.robLevels;
         var _loc3_:Array = TreasureConfigManager.robValues;
         if(param1 < 0)
         {
            return 0.1;
         }
         var _loc4_:Number = 0;
         var _loc5_:uint = _loc2_.length;
         var _loc6_:uint = 0;
         while(_loc6_ < _loc5_)
         {
            if(param1 <= _loc2_[_loc6_])
            {
               return _loc3_[_loc6_];
            }
            if(_loc4_ == 0)
            {
            }
            _loc6_++;
         }
         return 0;
      }
      
      public function clearModelObjects() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this._treasureRetureModelMap)
         {
            delete this._treasureRetureModelMap[_loc1_];
         }
      }
      
      public function RegCbAndSendMsgCmdClearRobCdtime(param1:Object) : void
      {
         if(this.isCmdClearRobCdtimeSending)
         {
            return;
         }
         var _loc2_:Object = param1;
         this._autoRob = false;
         this._uid = -1;
         if(_loc2_)
         {
            this._autoRob = Boolean(_loc2_.autoRob);
            this._uid = int(_loc2_.uid);
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_CLEAR_ROBCDTIME,this.CallbackCmdClearRobCdtime);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_CLEAR_ROBCDTIME,new SocketCallback(NetConst.RE_TREASURE_CLEAR_ROBCDTIME));
         this.isCmdClearRobCdtimeSending = true;
      }
      
      private function CallbackCmdClearRobCdtime(param1:SocketDataEvent) : void
      {
         this.updateGold(param1.data.gold);
         facade.sendNotification(NoticeConst.SC_TREASURE_CLEAR_ROBCDTIME,{
            "autoRob":this._autoRob,
            "uid":this._uid
         });
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_CLEAR_ROBCDTIME,this.CallbackCmdClearRobCdtime);
         this.isCmdClearRobCdtimeSending = false;
      }
      
      public function RegCbAndSendMsgCmdEnterReturnScene() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_RETURN_SCENE,this.CallbackCmdEnterReturnScene);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_RETURN_SCENE,new SocketCallback(NetConst.RE_ENTER_RETURN_SCENE));
      }
      
      private function CallbackCmdEnterReturnScene(param1:SocketDataEvent) : void
      {
         this.setTreasureRetureModelInfo(param1.data as Array);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ENTER_RETURN_SCENE,this.CallbackCmdEnterReturnScene);
         facade.sendNotification(NoticeConst.SC_TREASURE_ENTER_RETURN_SCENE);
      }
      
      public function RegCbAndSendMsgCmdGetTreasureInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_GETINFO,this.CallbackCmdGetTreasureInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_GETINFO,new SocketCallback(NetConst.RE_TREASURE_GETINFO));
      }
      
      private function CallbackCmdGetTreasureInfo(param1:SocketDataEvent) : void
      {
         this.setMyTreasureModelContent(param1.data);
         facade.sendNotification(NoticeConst.SC_TREASURE_GETINFO);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_GETINFO,this.CallbackCmdGetTreasureInfo);
      }
      
      public function findGem(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_AUTOHUNT,this.returnShipInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_AUTOHUNT,new SocketCallback(NetConst.RE_TREASURE_AUTOHUNT),param1.uid,param1.id);
      }
      
      private function returnShipInfo(param1:SocketDataEvent) : void
      {
      }
      
      public function stopGem() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_STOPAUTOHUNT,this.returnInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_STOPAUTOHUNT,new SocketCallback(NetConst.RE_TREASURE_STOPAUTOHUNT));
      }
      
      private function returnInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_STOPAUTOHUNT,this.returnInfo);
      }
      
      public function getShipInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_SHIP_INFO,this.treasureShipInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_SHIP_INFO,new SocketCallback(NetConst.RE_TREASURE_SHIP_INFO));
      }
      
      private function treasureShipInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_SHIP_INFO,this.treasureShipInfo);
         sendNotification(NoticeConst.SC_TREASURE_SHIP_INFO,param1.data);
      }
      
      public function RegCbAndSendMsgCmdHunt(param1:Object) : void
      {
         var _loc2_:Object = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_HUNT,this.CallbackCmdHunt);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_HUNT,new SocketCallback(NetConst.RE_TREASURE_HUNT,[_loc2_.pos]),_loc2_.line,_loc2_.pos);
      }
      
      private function CallbackCmdHunt(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = _loc2_ + 2;
         var _loc4_:Array = IntegralExchangeManager.instance.teasureIntegralByQuality(_loc3_);
         if(_loc4_)
         {
            if(HolidayActivityManager.getInstance().isActive() > 0)
            {
               this._myTreasureModel.red_score += Math.ceil(_loc4_[1] * (1 + HolidayActivityManager.getInstance().getActiveHoliday().xunbao_red / 10000));
               this._myTreasureModel.purple_score += Math.ceil(_loc4_[2] * (1 + HolidayActivityManager.getInstance().getActiveHoliday().xunbao / 10000));
            }
            else
            {
               this._myTreasureModel.purple_score += int(_loc4_[2]);
               this._myTreasureModel.red_score += int(_loc4_[1]);
            }
         }
         facade.sendNotification(NoticeConst.SC_TREASURE_HUNT_START);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_HUNT,this.CallbackCmdHunt);
      }
      
      public function RegCbAndSendMsgCmdHuntReturnByGold() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_HUNTRETURNBYGOLD,this.CallbackCmdHuntReturnByGold);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_HUNTRETURNBYGOLD,new SocketCallback(NetConst.RE_TREASURE_HUNTRETURNBYGOLD));
      }
      
      private function CallbackCmdHuntReturnByGold(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            this.updateGold(param1.data.gold);
            this.updateBellyPrestige(param1.data.belly,param1.data.prestige);
            this.updateBagInfo(param1.data.grid);
         }
         facade.sendNotification(NoticeConst.SC_TREASURE_HUNTRETURNBYGOLD,param1.data.ret);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_HUNTRETURNBYGOLD,this.CallbackCmdHuntReturnByGold);
      }
      
      public function RegCbAndSendMsgCmdLeaveReturnScene() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LEAVE_RETURN_SCENE,this.CallbackCmdLeaveReturnScene);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LEAVE_RETURN_SCENE,new SocketCallback(NetConst.RE_LEAVE_RETURN_SCENE));
      }
      
      private function CallbackCmdLeaveReturnScene(param1:SocketDataEvent) : void
      {
         this.sendNotification(NoticeConst.SC_LEAVE_RETURN_SCENE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LEAVE_RETURN_SCENE,this.CallbackCmdLeaveReturnScene);
      }
      
      public function RegCbAndSendMsgCmdRefresh(param1:Object) : void
      {
         if(this.isCmdRefreshSending)
         {
            return;
         }
         var _loc2_:Object = param1;
         this._type = int(_loc2_.type);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_REFRESH,this.CallbackCmdRefresh);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_REFRESH,new SocketCallback(NetConst.RE_TREASURE_REFRESH),this._type);
         this.isCmdRefreshSending = true;
      }
      
      private function CallbackCmdRefresh(param1:SocketDataEvent) : void
      {
         facade.sendNotification(NoticeConst.SC_TREASURE_REFRESH,{
            "openNext":param1.data.openNext,
            "type":this._type
         });
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_REFRESH,this.CallbackCmdRefresh);
         this.isCmdRefreshSending = false;
      }
      
      public function RegCbAndSendMsgCmdReGetTreasureInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_GETINFO,this.CallbackCmdReGetTreasureInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_GETINFO,new SocketCallback(NetConst.RE_TREASURE_GETINFO));
      }
      
      private function CallbackCmdReGetTreasureInfo(param1:SocketDataEvent) : void
      {
         this.setMyTreasureModelContent(param1.data);
         facade.sendNotification(NoticeConst.SC_TREASURE_RE_GETINFO);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_GETINFO,this.CallbackCmdReGetTreasureInfo);
      }
      
      public function RegCbAndSendMsgCmdRob(param1:Object) : void
      {
         var _loc2_:Object = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_ROB,this.CallbackCmdRob);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_ROB,new SocketCallback(NetConst.RE_TREASURE_ROB),_loc2_);
      }
      
      private function CallbackCmdRob(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            this.sendNotification(NoticeConst.ENTER_BATTLE,param1.data.fightRet);
            if(param1.data.res == 1)
            {
               this.updateBellyPrestige(uint(param1.data.belly),uint(param1.data.prestige));
            }
            this.updateBagInfo(param1.data.grid);
         }
         facade.sendNotification(NoticeConst.SC_TREASURE_ROB,{
            "win":param1.data.res,
            "ret":param1.data.ret.toString(),
            "robOverTime":TimeManager.setTimezoneOffset(param1.data.rob_cdtime * 1000).time
         });
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_ROB,this.CallbackCmdRob);
      }
      
      public function goldOpenMap(param1:Object) : void
      {
         if(this.isCmdRefreshSending)
         {
            return;
         }
         this.isCmdRefreshSending = true;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_OPENGOLDMAP,this.goldOpenMapHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_OPENGOLDMAP,new SocketCallback(NetConst.RE_TREASURE_OPENGOLDMAP,[param1]),param1.line,param1.pos);
      }
      
      private function goldOpenMapHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_OPENGOLDMAP,this.goldOpenMapHandler);
         if(param1.data == "ok")
         {
            _loc2_ = param1.callbackParames[0];
            _loc3_ = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getOpenMapNeedGold());
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            sendNotification(NoticeConst.SC_TEASURE_OPENMAPBYGOLD,_loc2_);
         }
         this.isCmdRefreshSending = false;
      }
      
      public function buyBlackBoat(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CS_BUY_BLACKBOAT,this.buyBlackHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BUY_BLACKBOAT,new SocketCallback(NetConst.RE_CS_BUY_BLACKBOAT,[param1]),7);
      }
      
      private function buyBlackHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:Object = null;
         var _loc8_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CS_BUY_BLACKBOAT,this.buyBlackHandler);
         if(param1.data != null)
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            if(param1.data.reward)
            {
               _loc3_ = param1.data.reward;
               _loc4_ = "";
               _loc3_.belly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(_loc3_.belly));
               _loc4_ = _loc4_ + ("\n" + Globalization.beili + " +" + _loc3_.belly);
               _loc3_.belly && (_loc4_);
               _loc3_.experience && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(_loc3_.experience));
               _loc4_ = _loc4_ + ("\n" + Globalization.yueli + " +" + _loc3_.experience);
               _loc3_.experience && (_loc4_);
               _loc3_.gold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(_loc3_.gold));
               _loc4_ = _loc4_ + ("\n" + Globalization.jinbi + " +" + _loc3_.gold);
               _loc3_.gold && (_loc4_);
               _loc3_.execute && (MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(_loc3_.execute));
               _loc4_ = _loc4_ + ("\n" + Globalization.xingdongli + " +" + _loc3_.execute);
               _loc3_.execute && (_loc4_);
               _loc3_.prestige && (MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(_loc3_.prestige));
               _loc4_ = _loc4_ + ("\n" + Globalization.shengwang + " +" + _loc3_.prestige);
               _loc3_.prestige && (_loc4_);
               _loc4_ = _loc4_ + ("\n" + Globalization.getString("abysscopy.24") + "+" + _loc3_.element);
               _loc3_.element && (_loc4_);
               _loc4_ = _loc4_ + ("\n" + Globalization.getString("abysscopy.25") + "+" + _loc3_.energy);
               _loc3_.energy && (_loc4_);
               _loc5_ = param1.data.baginfo;
               for(_loc6_ in _loc5_)
               {
                  _loc7_ = _loc5_[_loc6_];
                  _loc8_ = ItemFactory.creatItem(_loc7_,true,true);
                  _loc4_ += "\n" + _loc8_.name;
                  MainData.getInstance().bagData.setGridItem(_loc6_,_loc8_);
               }
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipment.11") + _loc4_,
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.RE_BUY_BLACKBOAT);
         }
      }
   }
}

