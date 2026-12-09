package game.modules.world.proxys
{
   import flash.utils.Dictionary;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.battle.BattleModuleParams;
   import game.data.group.HeroDetailData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.world.mediator.WorldResourcesSceneMediator;
   import game.modules.world.model.FestivalsVO;
   import game.modules.world.utils.WordMapUtil;
   import game.modules.world.view.OrderWindow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.holiday.HolidayActivity;
   import game.xmlParsers.holiday.HolidayActivityManager;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class WorldProxy extends Proxy
   {
      
      public static var NAME:String = "World_WorldProxy";
      
      private var _prolongConfig:Vector.<Vector.<String>>;
      
      private var _newWorldMineNeedLevel:int;
      
      private var _newWorldMineStartTime:Array;
      
      private var _newWorldMineEndTime:Array;
      
      public var festivals:Dictionary;
      
      public var festivalsShowTime:Number;
      
      public var festivalsHideTime:Number;
      
      protected var dishName:String;
      
      public function WorldProxy()
      {
         super(NAME);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_RESOURCE,this.reResourceInfoList);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_ENTERPORT,this.enterPortResponse);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_ENTERPORTRESOURCE,this.enterResRespnse);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_PORTBERTHINFO,this.reShipList);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_VASSAL_GETINFOBYUID,this.reGetSlaveInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_SELFBERTHINFO,this.reShipListSelf);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_MOVEINTPORT,this.reMoveInPort);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MAP_MAPINFO,this.reMapInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CITY_MOVEINTOWN,this.reMoveInTown);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_UPDATEMSG,this.reUpateMsg);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KITCHEN_GETUSERKITCHENINFO + "world",this.reGetUserKitchenInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KITCHEN_GETUSERORDERINFO + "world",this.reGetUserOrderInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KITCHEN_CLEARCDBYGOLD + "world",this.reClearCDByGold);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDRESOURCE_SIGNUP + "world",this.returnSignUpRes);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDRESOURCE_GIVEUP + "world",this.returnGiveUpRes);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_SETGROUP,this.returnGroup);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDRESOURCE_UPDATERES,this.updateWorldRes);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETENEMIESDEFEATNUM + "world",this.returngetEnemiesDefeatNum);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_UPDATESHIP,this.updateShip);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_UPDATERES,this.updateRes);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_GETPORT,this.returnCurPort);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KITCHEN_PLACEORDER + "world",this.rePlaceOrder);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_ATTACKRESOURCE,this.returnAttackResource);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_ATTACK_PORT,this.returnAttack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_SELFRESOURCEINFO,this.returnSelfRes);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_GIVENUPRESOURCE,this.returnFreePortRes);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_GETPORT + "_goMyPort",this.returnGoMyPort);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_GETPORT + "_goMyRes",this.returnGoMyRes);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_EXCAVATERESOURCE,this.returnExcavateResource);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_PLUNDERRESOURCE,this.returnPlunderResource);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_GETPLUNDERINFO,this.returnGetPlunderInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_RESETPLUNDERCDBYGOLD,this.returnResetPlunderCdByGold);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_EXTEND_RESOURCE_TIME_BY_GOLD,this.extendResourceTimeByGold);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_FESTIVALS,this._reFestivals);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PORT_OCCUPY,this.attackBoatHandler);
         this._prolongConfig = this._getProlongConfig();
         this._enterNewWorldMineConfig();
      }
      
      public function getFestivals(param1:int) : void
      {
         var _loc2_:HolidayActivity = HolidayActivityManager.getInstance().getActiveHoliday();
         if(Boolean(_loc2_) && _loc2_.res_kaiqi)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_FESTIVALS,new SocketCallback(NetConst.RE_PORT_FESTIVALS),param1);
         }
         else
         {
            this.festivals = null;
            this.festivalsShowTime = 0;
            this.festivalsHideTime = 0;
         }
      }
      
      private function _reFestivals(param1:SocketDataEvent) : void
      {
         var _loc2_:FestivalsVO = null;
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:Date = null;
         if(Boolean(param1.data) && Boolean(param1.data is Array) && param1.data.length != 0)
         {
            this.festivals = new Dictionary();
            for each(_loc3_ in param1.data)
            {
               _loc2_ = new FestivalsVO();
               for(_loc4_ in _loc3_)
               {
                  if(_loc4_ == "start_time" || _loc4_ == "end_time")
                  {
                     _loc5_ = TimeManager.setTimezoneOffset(_loc3_[_loc4_] * 1000);
                     _loc2_[_loc4_] = _loc5_.time;
                  }
                  else
                  {
                     _loc2_[_loc4_] = _loc3_[_loc4_];
                  }
               }
               this.festivals[_loc2_.page_id + "res" + _loc2_.resource_id] = _loc2_;
            }
            this.festivalsShowTime = _loc2_.start_time;
            this.festivalsHideTime = _loc2_.end_time;
         }
         else
         {
            this.festivals = null;
            this.festivalsShowTime = 0;
            this.festivalsHideTime = 0;
         }
      }
      
      private function _enterNewWorldMineConfig() : void
      {
         var _loc1_:XML = XmlManager.npc_res.npc_res[0];
         this._newWorldMineNeedLevel = int(_loc1_.@needLevel);
         this._newWorldMineStartTime = this._hoursMinSecToUTC(String(_loc1_.@startTime));
         this._newWorldMineEndTime = this._hoursMinSecToUTC(String(_loc1_.@endTime));
      }
      
      private function _hoursMinSecToUTC(param1:String) : Array
      {
         var _loc2_:String = param1.substring(0,2);
         var _loc3_:String = param1.substring(2,4);
         var _loc4_:String = param1.substring(4,6);
         var _loc5_:Date = new Date();
         _loc5_.setTime(TimeManager.getInstance().getTime());
         _loc5_.setHours(_loc2_,_loc3_,_loc4_);
         return [_loc2_ + ":" + _loc3_ + ":" + _loc4_,_loc5_.time];
      }
      
      private function _getProlongConfig() : Vector.<Vector.<String>>
      {
         var _loc4_:Vector.<String> = null;
         var _loc5_:XML = null;
         var _loc1_:XMLList = XmlManager.portresaddtime.portresaddtime;
         var _loc2_:int = _loc1_.length();
         var _loc3_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>(_loc2_,true);
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_)
         {
            _loc5_ = _loc1_[_loc6_];
            _loc4_ = Vector.<String>([String(_loc5_.@grade),String(_loc5_.@gold),String(_loc5_.@execution),String(Number(_loc5_.@time) / 3600),String(_loc5_.@vip)]);
            _loc4_.fixed = true;
            _loc3_[_loc6_] = _loc4_;
            _loc6_++;
         }
         return _loc3_;
      }
      
      private function returnResetPlunderCdByGold(param1:SocketDataEvent) : void
      {
         if(!param1.data.reset_success)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.197"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.gold;
         this.changePlunder(0,WordMapUtil.plunder_time);
      }
      
      private function changePlunder(param1:Number, param2:Number) : void
      {
         WordMapUtil.plunder_cd = TimeManager.setTimezoneOffset(param1 * 1000).time / 1000 >> 0;
         WordMapUtil.plunder_time = param2;
         sendNotification(NoticeConst.RESOURCEINFO_CHANGE);
         sendNotification(NoticeConst.SC_PORT_RESETPLUNDERCDBYGOLD);
      }
      
      private function returnGetPlunderInfo(param1:SocketDataEvent) : void
      {
         this.changePlunder(param1.data.plunder_cd,param1.data.plunder_time);
      }
      
      private function returnPlunderResource(param1:SocketDataEvent) : void
      {
         var _loc4_:String = null;
         var _loc5_:BattleModuleParams = null;
         var _loc2_:Object = param1.data;
         sendNotification(NoticeConst.CS_PORT_GETPLUNDERINFO);
         if(!_loc2_.plunder_success && !_loc2_.is_battle)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.193"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         var _loc3_:Number = _loc2_.belly - MainData.getInstance().userData.belly_num;
         MainData.getInstance().userData.belly_num = _loc2_.belly;
         if(_loc3_ > 0)
         {
            _loc4_ = "<font color=\'#00ff00\'>" + StringUtil.substitute(Globalization.getString("Gl.194"),_loc3_) + "</font>";
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc4_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         if(_loc2_.is_battle)
         {
            _loc5_ = new BattleModuleParams();
            _loc5_.battleString = _loc2_.client;
            _loc5_.isChallenged = true;
            sendNotification(NoticeConst.ENTER_BATTLE,_loc5_);
         }
      }
      
      private function extendResourceTimeByGold(param1:SocketDataEvent) : void
      {
         if(param1.data == 1)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - Number(param1.callbackParames[0]);
            MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution - int(param1.callbackParames[1]);
            sendNotification(NoticeConst.PORT_EXTEND_RESOURCE_TIME_BY_GOLD_OK,[param1.callbackParames[2] * 3600,param1.callbackParames[3]]);
         }
      }
      
      private function returnExcavateResource(param1:SocketDataEvent) : void
      {
         if(!param1.data)
         {
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("Gl.195"),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
         sendNotification(NoticeConst.SC_PORT_EXCAVATERESOURCE);
      }
      
      private function returnGoMyPort(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.curSeaPort = int(param1.data);
         if(!MainData.getInstance().userData.curSeaPort)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.96") + MainData.getInstance().userData.curSeaPort});
            return;
         }
         this.openPort(MainData.getInstance().userData.curSeaPort);
      }
      
      private function returnGoMyRes(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.curSeaPort = int(param1.data);
         if(!MainData.getInstance().userData.curSeaPort)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.96") + MainData.getInstance().userData.curSeaPort});
            return;
         }
         sendNotification(NoticeConst.ENTER_WORLDRES,MainData.getInstance().userData.curSeaPort);
      }
      
      public function excavateResource(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_EXCAVATERESOURCE,new SocketCallback(NetConst.RE_PORT_EXCAVATERESOURCE),param1,param2,param3);
      }
      
      public function plunderResource(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_PLUNDERRESOURCE,new SocketCallback(NetConst.RE_PORT_PLUNDERRESOURCE),param1,param2,param3);
      }
      
      public function getPlunderInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_GETPLUNDERINFO,new SocketCallback(NetConst.RE_PORT_GETPLUNDERINFO));
      }
      
      public function resetPlunderCdByGold() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_RESETPLUNDERCDBYGOLD,new SocketCallback(NetConst.RE_PORT_RESETPLUNDERCDBYGOLD));
      }
      
      private function openPort(param1:int) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:Object = WordMapUtil.isChildPort(param1);
         if(_loc3_)
         {
            _loc2_ = new ModuleParams(ModuleName.module_GroupPortCampWindow,ModuleParams.act_Open);
            _loc2_.isCenter = true;
            _loc2_.isModel = false;
            _loc2_.data = {
               "id":_loc3_,
               "isLook":true
            };
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
         else
         {
            _loc2_ = new ModuleParams(ModuleName.module_PortCampWindow,ModuleParams.act_Open);
            _loc2_.isCenter = true;
            _loc2_.isModel = false;
            _loc2_.data = {
               "id":param1,
               "isLook":true
            };
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
      }
      
      private function returnFreePortRes(param1:SocketDataEvent) : void
      {
         if(param1.data.giveup_success == true)
         {
            MainData.getInstance().userData.belly_num = param1.data.belly;
            sendNotification(NoticeConst.SC_PORT_GIVENUPRESOURCE,param1.callbackParames);
         }
      }
      
      public function freePortRes(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_GIVENUPRESOURCE,new SocketCallback(NetConst.RE_PORT_GIVENUPRESOURCE,[param2,param1,param3]),param1,param2,param3);
      }
      
      private function returnSelfRes(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:* = 0;
         sendNotification(NoticeConst.SC_PORT_SELFRESOURCEINFO,param1.data);
         if(!AppFacade.instance.hasMediator(WorldResourcesSceneMediator.NAME))
         {
            _loc2_ = param1.data;
            _loc3_ = [];
            _loc4_ = WordMapUtil.getMaxResDataForPrestige(MainData.getInstance().userData.prestige_num);
            _loc5_ = int(_loc4_[1]);
            _loc6_ = int(_loc4_[0]);
            _loc7_ = 0;
            while(_loc7_ < _loc5_)
            {
               if(_loc2_[_loc7_])
               {
                  _loc3_[_loc3_.length] = [_loc2_[_loc7_].page_id,_loc2_[_loc7_].port_id,_loc2_[_loc7_].resource_id,_loc2_[_loc7_].due_time];
               }
               _loc7_++;
            }
            _loc7_ = int(_loc3_.length - 1);
            while(_loc7_ > -1)
            {
               MainData.getInstance().resourceHoldState.updateDueTime(_loc3_[_loc7_][0],_loc3_[_loc7_][1],_loc3_[_loc7_][2],_loc3_[_loc7_][3]);
               _loc7_--;
            }
            if(_loc3_.length == 0)
            {
               MainData.getInstance().resourceHoldState.due_times = [];
            }
         }
      }
      
      public function selfRes() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_SELFRESOURCEINFO,new SocketCallback(NetConst.RE_PORT_SELFRESOURCEINFO));
      }
      
      private function returnCurPort(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.curSeaPort = int(param1.data);
      }
      
      private function returnAttackResource(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc5_:* = undefined;
         var _loc6_:game.items.framework.items.Item = null;
         var _loc7_:Object = null;
         var _loc8_:HeroDetailData = null;
         var _loc2_:Object = param1.data;
         switch(_loc2_.error_code)
         {
            case 10001:
               _loc3_ = Globalization.getString("Globalization.235");
               break;
            case 10002:
               _loc3_ = Globalization.getString("Globalization.236");
               break;
            case 10003:
               _loc3_ = Globalization.getString("Gl.97");
               break;
            case 10004:
               _loc3_ = Globalization.getString("Gl.98");
               break;
            case 10100:
               _loc3_ = "attack error 10100";
         }
         if(_loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc3_});
            return;
         }
         if(_loc2_.bag)
         {
            _loc4_ = _loc2_.bag;
            for(_loc5_ in _loc4_)
            {
               _loc6_ = ItemFactory.creatItem(_loc4_[_loc5_]);
               MainData.getInstance().bagData.getBagByGridIndex(_loc5_).addGrid(_loc5_,_loc6_);
            }
         }
         if(MainData.getInstance().groupData.available)
         {
            for(_loc7_ in _loc2_.cur_hp)
            {
               _loc8_ = MainData.getInstance().groupData.indexHeroByHtid(int(_loc7_));
               if(_loc8_)
               {
                  _loc8_.curHp = _loc2_.cur_hp[_loc7_];
               }
            }
         }
         if(param1.callbackParames[0])
         {
            if(MainData.getInstance().userData.resource_execution)
            {
               --MainData.getInstance().userData.resource_execution;
            }
            else
            {
               MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution - param1.callbackParames[0];
            }
         }
         MainData.getInstance().userData.blood_package = _loc2_.blood_package;
         MainData.getInstance().userData.fight_cdtime = MainData.getInstance().userData.fight_cdtime + 5;
         sendNotification(NoticeConst.ENTER_BATTLE,_loc2_.fight_ret);
      }
      
      public function attackResource(param1:int, param2:int, param3:int, param4:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_ATTACKRESOURCE,new SocketCallback(NetConst.RE_PORT_ATTACKRESOURCE,[param4]),param1,param2,param3);
      }
      
      private function returnAttack(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc5_:* = undefined;
         var _loc6_:game.items.framework.items.Item = null;
         var _loc7_:Object = null;
         var _loc8_:HeroDetailData = null;
         var _loc2_:Object = param1.data;
         switch(_loc2_.error_code)
         {
            case 10002:
               _loc3_ = Globalization.getString("Globalization.236");
               break;
            case 10001:
               _loc3_ = Globalization.getString("Globalization.237");
               break;
            case 10003:
               _loc3_ = Globalization.getString("Gl.97");
               break;
            case 10004:
               _loc3_ = Globalization.getString("Gl.99");
               break;
            case 10100:
               _loc3_ = "attack error 10100";
         }
         if(_loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc3_});
            return;
         }
         if(_loc2_.bag)
         {
            _loc4_ = _loc2_.bag;
            for(_loc5_ in _loc4_)
            {
               _loc6_ = ItemFactory.creatItem(_loc4_[_loc5_]);
               MainData.getInstance().bagData.getBagByGridIndex(_loc5_).addGrid(_loc5_,_loc6_);
            }
         }
         if(MainData.getInstance().groupData.available)
         {
            for(_loc7_ in _loc2_.cur_hp)
            {
               _loc8_ = MainData.getInstance().groupData.indexHeroByHtid(int(_loc7_));
               if(_loc8_)
               {
                  _loc8_.curHp = _loc2_.cur_hp[_loc7_];
               }
            }
         }
         if(MainData.getInstance().userData.attack_execution)
         {
            --MainData.getInstance().userData.attack_execution;
         }
         else
         {
            --MainData.getInstance().userData.cur_execution;
         }
         MainData.getInstance().userData.atk_value = _loc2_.atk_value;
         MainData.getInstance().userData.prestige_num = _loc2_.prestige;
         MainData.getInstance().userData.blood_package = _loc2_.blood_package;
         MainData.getInstance().userData.protect_cdtime = TimeManager.setTimezoneOffset(_loc2_.protect_cdtime * 1000).time / 1000 >> 0;
         MainData.getInstance().userData.fight_cdtime = TimeManager.setTimezoneOffset(_loc2_.fight_cdtime * 1000).time / 1000 >> 0;
         sendNotification(NoticeConst.ENTER_BATTLE,_loc2_.fight_ret);
      }
      
      public function attack(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_ATTACK,new SocketCallback(NetConst.RE_USER_ATTACK_PORT),param1);
      }
      
      public function getCurPort() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_GETPORT,new SocketCallback(NetConst.RE_PORT_GETPORT));
      }
      
      public function goMyPort() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_GETPORT,new SocketCallback(NetConst.RE_PORT_GETPORT + "_goMyPort"));
      }
      
      public function goMyRes() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_GETPORT,new SocketCallback(NetConst.RE_PORT_GETPORT + "_goMyRes"));
      }
      
      public function getEnemiesDefeatNum(param1:Array) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETENEMIESDEFEATNUM,new SocketCallback(NetConst.RE_COPY_GETENEMIESDEFEATNUM + "world"),param1);
      }
      
      private function returngetEnemiesDefeatNum(param1:SocketDataEvent) : void
      {
         this.sendNotification(NoticeConst.SC_WORLD_GETENEMIESDEFATNUM,param1.data);
      }
      
      private function updateWorldRes(param1:SocketDataEvent) : void
      {
         this.sendNotification(NoticeConst.SC_WORLD_UPDATEWORLDRES,param1.data);
      }
      
      private function returnGroup(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.group_id = int(param1.data.group_id);
         var _loc2_:int = int(param1.data.gold);
         if(_loc2_)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + _loc2_;
         }
         this.sendNotification(NoticeConst.SC_WORLD_SETGROUP,param1.callbackParames[0]);
      }
      
      public function setGroup(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_SETGROUP,new SocketCallback(NetConst.RE_USER_SETGROUP,[param2]),param1);
      }
      
      private function returnGiveUpRes(param1:SocketDataEvent) : void
      {
         this.sendNotification(NoticeConst.SC_PORT_RESGIVEUP,param1.data);
      }
      
      private function returnSignUpRes(param1:SocketDataEvent) : void
      {
         this.sendNotification(NoticeConst.SC_PORT_RESSIGNUP,param1.data);
      }
      
      public function giveUpRes(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDRESOURCE_GIVEUP,new SocketCallback(NetConst.RE_WORLDRESOURCE_GIVEUP + "world"),param1);
      }
      
      public function signUpRes(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDRESOURCE_SIGNUP,new SocketCallback(NetConst.RE_WORLDRESOURCE_SIGNUP + "world"),param1);
      }
      
      private function rePlaceOrder(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         if(param1.data == "not")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.238")});
            return;
         }
         if(param1.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.239")});
            return;
         }
         _loc2_ = StringUtil.substitute(Globalization.getString("Globalization.240"),param1.data.num,this.dishName,param1.data.userBelly);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc2_});
         MainData.getInstance().kitchenData.order_times = param1.data.ordertimes;
         MainData.getInstance().kitchenData.order_accumulate = param1.data.orderAcc;
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1.data.userBelly;
         param1.data.cdTime = TimeManager.setTimezoneOffset(param1.data.cdTime * 1000).time / 1000;
         sendNotification(NoticeConst.SC_PORT_PLACEORDER,param1.data);
      }
      
      public function placeOrder(param1:int, param2:int) : void
      {
         this.dishName = XmlManager.dishConf[param2].@name;
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KITCHEN_PLACEORDER,new SocketCallback(NetConst.RE_KITCHEN_PLACEORDER + "world"),param1,param2);
      }
      
      private function reClearCDByGold(param1:SocketDataEvent) : void
      {
         if(param1.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.241")});
            OrderWindow.autoOrderItem = null;
            return;
         }
         var _loc2_:int = int(param1.data);
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
         sendNotification(NoticeConst.SC_PORT_CLEARORDERCD);
      }
      
      public function clearCDByGold() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KITCHEN_CLEARCDBYGOLD,new SocketCallback(NetConst.RE_KITCHEN_CLEARCDBYGOLD + "world"),"order");
      }
      
      private function reGetUserOrderInfo(param1:SocketDataEvent) : void
      {
         if(param1.data.uid == MainData.getInstance().userData.uid)
         {
            MainData.getInstance().kitchenData.order_times = param1.data.order_times;
            MainData.getInstance().kitchenData.be_order_times = param1.data.be_order_times;
            MainData.getInstance().kitchenData.order_accumulate = param1.data.order_accumulate;
         }
         param1.data.order_cd_time = TimeManager.setTimezoneOffset(param1.data.order_cd_time * 1000).time / 1000;
         sendNotification(NoticeConst.SC_PORT_LOOKORDERIFNO,param1.data);
      }
      
      public function getUserOrderInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KITCHEN_GETUSERORDERINFO,new SocketCallback(NetConst.RE_KITCHEN_GETUSERORDERINFO + "world"),param1);
      }
      
      private function reGetUserKitchenInfo(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_PORT_LOOKKITCHENINFO,param1.data);
      }
      
      public function getUserKitchenInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KITCHEN_GETUSERKITCHENINFO,new SocketCallback(NetConst.RE_KITCHEN_GETUSERKITCHENINFO + "world"),param1);
      }
      
      private function reUpateMsg(param1:SocketDataEvent) : void
      {
         this.sendNotification(NoticeConst.SC_USER_UPDATEMSG,param1.data);
      }
      
      public function updateMsg(param1:String) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_UPDATEMSG,new SocketCallback(NetConst.RE_USER_UPDATEMSG),param1);
      }
      
      public function getMapInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MAP_MAPINFO,new SocketCallback(NetConst.RE_MAP_MAPINFO));
      }
      
      private function reMapInfo(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         if(param1.error != "ok")
         {
            trace("reMapInfo");
            return;
         }
         var _loc2_:Object = param1.data;
         MainData.getInstance().userData.moveCdTimes = _loc2_.move_cd;
         MainData.getInstance().userData.curSeaPort = _loc2_.port_id;
         for each(_loc3_ in _loc2_["enter_town_list"])
         {
            MainData.getInstance().cityData.addNewTownIDToLisit(int(_loc3_));
         }
         AppFacade.instance.sendNotification(NoticeConst.SC_MAP_MAPINFO,_loc2_);
      }
      
      private function reShipListSelf(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_PORT_SHIPLISTFORME,param1.data);
      }
      
      private function reGetSlaveInfo(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_PORT_LOOKSHIP,param1.data);
      }
      
      public function attackBoat(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_OCCUPY,new SocketCallback(NetConst.RE_PORT_OCCUPY),param1);
      }
      
      private function attackBoatHandler(param1:SocketDataEvent) : void
      {
         if(param1.error = "ok")
         {
            sendNotification(NoticeConst.ENTER_BATTLE,param1.data.fight_ret);
         }
      }
      
      public function getSlaveInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_VASSAL_GETINFOBYUID,new SocketCallback(NetConst.RE_WORLD_VASSAL_GETINFOBYUID),param1);
      }
      
      private function reMoveInPort(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            trace("reMoveInPort");
            return;
         }
         if(param1.data.move_success == false)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.242")});
            return;
         }
         MainData.getInstance().userData.belly_num = param1.data.belly;
         MainData.getInstance().userData.curSeaPort = param1.callbackParames[0];
         sendNotification(NoticeConst.SC_PORT_MOVEINPORT);
      }
      
      public function moveInPort(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_MOVEINPORT,new SocketCallback(NetConst.RE_PORT_MOVEINTPORT,[param1]),param1);
      }
      
      public function moveInTown(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CITY_MOVEINTOWN,new SocketCallback(NetConst.RE_CITY_MOVEINTOWN,[param1]),param1);
      }
      
      private function reMoveInTown(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            return;
         }
         if(param1.data.movein_success == false)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.242")});
            return;
         }
         if(param1.data.hasOwnProperty("belly"))
         {
            MainData.getInstance().userData.belly_num = param1.data.belly;
         }
         var _loc2_:int = int(param1.callbackParames[0]);
         MainData.getInstance().userData.curSeaPort = WordMapUtil.getDefaultPort(_loc2_);
         AppFacade.instance.sendNotification(NoticeConst.SC_CITY_MOVEINTOWN,param1.callbackParames[0]);
      }
      
      private function updateShip(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_PORT_UPDATESHIP,param1.data);
      }
      
      private function updateRes(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_PORT_UPDATERES,param1.data);
         if(!AppFacade.instance.hasMediator(WorldResourcesSceneMediator.NAME) && param1.data.resource_info is Array && (param1.data.resource_info as Array).length == 0)
         {
            this.selfRes();
         }
      }
      
      private function reResourceInfoList(param1:SocketDataEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.SC_PORT_RESOURCELIST,param1.data);
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_SELFRESOURCEINFO);
      }
      
      private function reShipList(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_PORT_SHIPLIST,param1.data);
      }
      
      public function getResourceInfoList(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_RESOURCE,new SocketCallback(NetConst.RE_PORT_RESOURCE),param1,param2);
      }
      
      public function getShipList(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_PORTBERTHINFO,new SocketCallback(NetConst.RE_PORT_PORTBERTHINFO),param1,param2);
      }
      
      public function getShipListForMe() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_SELFBERTHINFO,new SocketCallback(NetConst.RE_PORT_SELFBERTHINFO));
      }
      
      private function enterPortResponse(param1:SocketDataEvent) : void
      {
         GameScene.switchToScene(GameScene.PORT,param1.callbackParames[0]);
      }
      
      private function enterResRespnse(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CS_PORT_GETPLUNDERINFO);
         GameScene.switchToScene(GameScene.RESAREA,[param1.callbackParames[0],param1.data]);
         this.getFestivals(param1.callbackParames[0]);
      }
      
      public function enterPort(param1:int, param2:Boolean) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_ENTERPORT,new SocketCallback(NetConst.RE_PORT_ENTERPORT,[{
            "portid":param1,
            "isme":param2
         }]),param1);
      }
      
      public function enterRes(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_ENTERPORTRESOURCE,new SocketCallback(NetConst.RE_PORT_ENTERPORTRESOURCE,[param1]),param1);
      }
      
      public function getExtendResourceTimeByGold(param1:int, param2:int, param3:int, param4:int, param5:Number, param6:int, param7:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PORT_EXTEND_RESOURCE_TIME_BY_GOLD,new SocketCallback(NetConst.RE_PORT_EXTEND_RESOURCE_TIME_BY_GOLD,[param5,param6,param7,param3]),param1,param2,param3,param4);
      }
      
      public function get prolongConfig() : Vector.<Vector.<String>>
      {
         return this._prolongConfig;
      }
      
      public function get newWorldMineNeedLevel() : int
      {
         return this._newWorldMineNeedLevel;
      }
      
      public function get newWorldMineStartTime() : Array
      {
         return this._newWorldMineStartTime;
      }
      
      public function get newWorldMineEndTime() : Array
      {
         return this._newWorldMineEndTime;
      }
   }
}

