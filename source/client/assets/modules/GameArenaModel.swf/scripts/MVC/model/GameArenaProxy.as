package MVC.model
{
   import MVC.view.GameArenaMainMediator;
   import arenaConst.ArenaConst;
   import arenaConst.ArenaNetConst;
   import flash.events.Event;
   import game.Environment;
   import game.data.MainData;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import netVO.BattleRequestVOOfArena;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.ObjectPropertyChecker;
   
   public class GameArenaProxy extends Proxy
   {
      
      public static const NAME:String = "GameArenaProxy";
      
      private var battleCallBackData:Array;
      
      public function GameArenaProxy()
      {
         super(NAME);
      }
      
      private function transBroadCast(param1:Object) : String
      {
         var _loc2_:MessageReceive = new MessageReceive(null);
         return _loc2_.getMessageContent(param1);
      }
      
      public function enter() : void
      {
         BabelTimeSocket.getInstance().sendMessage(ArenaNetConst.CS_ENTER_ARENA,new SocketCallback(ArenaNetConst.CS_ENTER_ARENA));
      }
      
      protected function onConnect(param1:Event) : void
      {
         BabelTimeSocket.getInstance().sendMessage(ArenaNetConst.CS_ENTER_ARENA,new SocketCallback(ArenaNetConst.CS_ENTER_ARENA));
      }
      
      public function requestBattle(param1:uint, param2:uint, param3:uint = 0, param4:Boolean = false) : void
      {
         var _loc5_:uint = 0;
         if(param4 == false)
         {
            _loc5_ = 0;
         }
         var _loc6_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         BabelTimeSocket.getInstance().sendMessage(ArenaNetConst.CS_CHALLENGEONEPLAYER,new SocketCallback(ArenaNetConst.CS_CHALLENGEONEPLAYER,[param1,param2,param3,_loc5_]),param1,param2,param3,_loc5_);
      }
      
      public function quit() : void
      {
         BabelTimeSocket.getInstance().sendMessage(ArenaNetConst.CS_REQUEST_LEVEL,new SocketCallback(ArenaNetConst.CS_REQUEST_LEVEL));
      }
      
      public function getPositionList() : void
      {
         BabelTimeSocket.getInstance().sendMessage(ArenaNetConst.CS_GETPOSITIONLIST,new SocketCallback(ArenaNetConst.CS_GETPOSITIONLIST));
      }
      
      public function getLuckyList(param1:Boolean = true) : void
      {
         BabelTimeSocket.getInstance().sendMessage(ArenaNetConst.CS_GETREWARDLUCKYLIST,new SocketCallback(ArenaNetConst.CS_GETREWARDLUCKYLIST,[param1]));
      }
      
      public function clearCD(param1:BattleRequestVOOfArena = null) : void
      {
         BabelTimeSocket.getInstance().sendMessage(ArenaNetConst.CS_CLEARCDTIME,new SocketCallback(ArenaNetConst.CS_CLEARCDTIME,[param1]));
      }
      
      public function buyBattleTime(param1:BattleRequestVOOfArena = null) : void
      {
         BabelTimeSocket.getInstance().sendMessage(ArenaNetConst.CS_BUYADDEDCHALLENGE,new SocketCallback(ArenaNetConst.CS_BUYADDEDCHALLENGE,[1,param1]),1);
      }
      
      public function refresh() : void
      {
         BabelTimeSocket.getInstance().sendMessage(ArenaNetConst.CS_REFRESH_ARRENA,new SocketCallback(ArenaNetConst.CS_REFRESH_ARRENA));
      }
      
      public function requestRefreshArenaPLayerList() : void
      {
         BabelTimeSocket.getInstance().sendMessage(ArenaNetConst.CS_REFRESH_ARENA_PLAYER_LIST,new SocketCallback(ArenaNetConst.CS_REFRESH_ARENA_PLAYER_LIST));
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.CS_ENTER_ARENA,this.handleEnterArenaCallBack);
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.CS_CLEARCDTIME,this.handleClearCDCallBack);
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.CS_GETPOSITIONLIST,this.handleGetPositionCallBack);
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.CS_GETREWARDLUCKYLIST,this.handleLucklistCallBack);
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.CS_BUYADDEDCHALLENGE,this.handleBuyBattleNumber);
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.CS_CHALLENGEONEPLAYER,this.handleRequestBattle);
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.CS_REQUEST_LEVEL,this.handleRequestEND);
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.SC_ARENA_REFRESH,this.handleArenaDataRefresh);
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.SC_ARENA_BROADCAST,this.handleArenaBroadcast);
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.CS_REFRESH_ARRENA,this.handleArenaRefresh);
         BabelTimeSocket.getInstance().regCallback(ArenaNetConst.CS_REFRESH_ARENA_PLAYER_LIST,this.handleArenaPlayerListRefresh);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.CS_ENTER_ARENA,this.handleEnterArenaCallBack);
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.CS_CLEARCDTIME,this.handleClearCDCallBack);
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.CS_GETPOSITIONLIST,this.handleGetPositionCallBack);
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.CS_GETREWARDLUCKYLIST,this.handleLucklistCallBack);
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.CS_BUYADDEDCHALLENGE,this.handleBuyBattleNumber);
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.CS_CHALLENGEONEPLAYER,this.handleRequestBattle);
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.CS_REQUEST_LEVEL,this.handleRequestEND);
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.SC_ARENA_REFRESH,this.handleArenaDataRefresh);
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.SC_ARENA_BROADCAST,this.handleArenaBroadcast);
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.CS_REFRESH_ARRENA,this.handleArenaRefresh);
         BabelTimeSocket.getInstance().removeCallback(ArenaNetConst.CS_REFRESH_ARENA_PLAYER_LIST,this.handleArenaPlayerListRefresh);
      }
      
      private function handleArenaPlayerListRefresh(param1:SocketDataEvent) : void
      {
         var _loc2_:ArenaMainDataProxy = null;
         if(param1.error == "ok" && param1.data.ret == "ok")
         {
            _loc2_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
            if(_loc2_ != null)
            {
               _loc2_.arenaModel.refershPlayerList(param1.data.opponents as Array);
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - Environment.REFRESH_ARENA_PLAYERLIST_PRICE;
               this.sendNotification(ArenaConst.ARENA_REFRESH_ARENA_UI);
            }
            else
            {
               PopUpCenter.alertWin("进入竞技场失败:ArenaMainDataProxy未注册");
            }
         }
      }
      
      private function handleArenaRefresh(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:ArenaMainDataProxy = null;
         var _loc5_:String = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = _loc2_.res.broadcast;
            if(_loc3_ != null && _loc3_["message_text"] != null)
            {
               _loc5_ = this.transBroadCast(_loc3_);
               if(_loc5_ != null && _loc5_ != "")
               {
                  this.sendNotification(ArenaConst.REFRESH_BROADCAST,_loc5_);
               }
            }
            _loc4_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
            if(_loc4_ != null)
            {
               _loc4_.arenaModel.protypedata = _loc2_.res;
               this.sendNotification(ArenaConst.ARENA_REFRESH_ARENA_UI);
            }
            else
            {
               PopUpCenter.alertWin("进入竞技场失败:ArenaMainDataProxy未注册");
            }
            return;
         }
         throw new Error("::bug id : 2012-3-14 23:24:51");
      }
      
      private function handleArenaBroadcast(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = this.transBroadCast(_loc2_);
            if(_loc3_ != null && _loc3_ != "")
            {
               this.sendNotification(ArenaConst.REFRESH_BROADCAST,_loc3_);
            }
            return;
         }
         throw new Error("::bug id : 2012-3-14 20:45:34");
      }
      
      private function handleArenaDataRefresh(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:ArenaMainDataProxy = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(Boolean(_loc2_) && ObjectPropertyChecker.checkObjectProperties(_loc2_,["arena_msg","opponents"]))
            {
               _loc3_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
               if(_loc3_ != null)
               {
                  _loc3_.arenaModel.refreshArenaDataFromServer(_loc2_);
                  this.sendNotification(ArenaConst.ARENA_REFRESH_ARENA_UI);
               }
               else
               {
                  PopUpCenter.alertWin("竞技场->前端错误->ArenaMainDataProxy不存在::bug id : 2012-1-13 14:34:33");
               }
            }
            else if(_loc2_)
            {
               PopUpCenter.alertWin("竞技场->后端错误->数据不完整->" + _loc2_.toString() + ";不包含:" + ObjectPropertyChecker.getObjectNoneProperties(_loc2_,["arena_msg","oppoents"]).toString() + "::bug id : 2012-1-13 14:35:27");
            }
            else
            {
               PopUpCenter.alertWin("竞技场->后端错误->数据不完整->socket arenaDataRefresh数据为空::bug id : 2012-1-13 14:35:27");
            }
            this.sendNotification(ArenaConst.ARENA_REQUEST_LUCKY_LIST_SUC_REFRESH_UI);
         }
      }
      
      private function handleRequestEND(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            this.sendNotification(ArenaConst.QUIT_ARENA);
         }
      }
      
      private function handleRequestBattle(param1:SocketDataEvent) : void
      {
         var _loc2_:ArenaMainDataProxy = null;
         var _loc3_:GameArenaMainMediator = null;
         if(param1.error == "ok")
         {
            this.battleCallBackData = param1.callbackParames as Array;
            if(param1.data.ret == "ok")
            {
               GuideManager.getInstance().nextStep(Step.ARENA);
               _loc2_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
               _loc3_ = AppFacade.instance.retrieveMediator(GameArenaMainMediator.NAME) as GameArenaMainMediator;
               if(_loc2_ != null)
               {
                  _loc2_.arenaModel.refreshBattleResult(param1.data);
                  this.sendNotification(ArenaConst.ARENA_BATTLE_ANIMATION_START);
               }
            }
            else if(param1.data.ret == "position_err")
            {
               PopUpCenter.alertWin(Globalization.getString("arena.13"),null,this.onRefresh,true);
            }
            else if(param1.data.ret == "opponents_err" || param1.data.ret == "oppenent_err")
            {
               PopUpCenter.confirmWin(Globalization.getString("arena.14"),this.onFightConfirmOK,this.onFightConfirmCancle,0,true);
            }
            this.sendNotification(ArenaConst.ARENA_REQUEST_LUCKY_LIST_SUC_REFRESH_UI);
         }
      }
      
      private function onRefresh() : void
      {
         this.refresh();
      }
      
      private function callBattle(param1:BattleRequestVOOfArena) : void
      {
         var _loc2_:ArenaMainDataProxy = null;
         if(param1)
         {
            _loc2_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
            if(_loc2_ != null)
            {
               if(_loc2_.arenaModel.isBattleInCD)
               {
                  AppFacade.instance.sendNotification(ArenaConst.SHOW_UI_ARENA_CD_TIME_ASK_WINDOW,param1);
               }
               else if(_loc2_.arenaModel.playNum <= 0)
               {
                  AppFacade.instance.sendNotification(ArenaConst.SHOW_UI_BUY_ARENA_BATTLE_NUMBER,param1);
               }
               else if(_loc2_.arenaModel.isInReward)
               {
                  AppFacade.instance.sendNotification(ArenaConst.SHOW_UI_IN_REWARD_TIME);
               }
               else if(MainData.getInstance().ownFormationsData.curFormationHasHero())
               {
                  AppFacade.instance.sendNotification(ArenaConst.ARENA_REQUEST_BATTLE,param1);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("arena.15"),
                     "textFormat":TextFormatLib.red_14px
                  });
               }
            }
         }
      }
      
      private function onFightConfirmOK() : void
      {
         if(Boolean(this.battleCallBackData) && this.battleCallBackData.length == 4)
         {
            this.battleCallBackData[1] = 0;
            this.requestBattle(this.battleCallBackData[0],0);
            return;
         }
         throw new Error("::bug id : 2012-3-12 23:23:50");
      }
      
      private function onFightConfirmCancle() : void
      {
         this.refresh();
      }
      
      private function handleBuyBattleNumber(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:uint = 0;
         var _loc5_:BattleRequestVOOfArena = null;
         var _loc2_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(param1.error == "ok")
         {
            if(Boolean(param1.data) && Boolean(param1.data.ret == "ok") && Boolean(_loc2_))
            {
               _loc3_ = int(param1.data.cost);
               _loc4_ = uint(param1.callbackParames[0]);
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
               _loc2_.arenaModel.gold = MainData.getInstance().userData.gold_num;
               _loc2_.arenaModel.playNum += 1;
               if(MainData.getInstance().userData.can_arena_num != _loc2_.arenaModel.playNum)
               {
                  MainData.getInstance().userData.can_arena_num = _loc2_.arenaModel.playNum;
               }
               if(_loc2_.arenaModel.canBugNum >= 1)
               {
                  --_loc2_.arenaModel.canBugNum;
               }
               else
               {
                  _loc2_.arenaModel.canBugNum = 0;
               }
               this.sendNotification(ArenaConst.ARENA_REFRESH_ARENA_UI);
               if(Boolean(param1.callbackParames as Array) && (param1.callbackParames as Array)[1] != null)
               {
                  _loc5_ = (param1.callbackParames as Array)[1] as BattleRequestVOOfArena;
                  if(_loc5_)
                  {
                     this.callBattle(_loc5_);
                  }
               }
            }
            else
            {
               PopUpCenter.alertWin("添加失败,详细信息 :" + param1.data.toString());
            }
         }
      }
      
      private function handleClearCDCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:ArenaMainDataProxy = null;
         var _loc3_:int = 0;
         var _loc4_:BattleRequestVOOfArena = null;
         if(param1.error == "ok")
         {
            _loc2_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
            if(Boolean(param1.data) && Boolean(param1.data.ret == "ok") && Boolean(_loc2_))
            {
               _loc3_ = int(param1.data.cost);
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
               _loc2_.arenaModel.gold = MainData.getInstance().userData.gold_num;
               _loc2_.arenaModel.lastCoolDownTime = 0;
               MainData.getInstance().userData.arena_cdtime = 0;
               _loc2_.arenaModel.coolDownTime = 0;
               this.sendNotification(ArenaConst.ARENA_REFRESH_ARENA_UI);
               if(Boolean(param1.callbackParames as Array) && (param1.callbackParames as Array)[0] != null)
               {
                  _loc4_ = (param1.callbackParames as Array)[0] as BattleRequestVOOfArena;
                  if(_loc4_)
                  {
                     this.callBattle(_loc4_);
                  }
               }
            }
         }
      }
      
      private function handleLucklistCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:ArenaMainDataProxy = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
            _loc3_.luckList.data = param1.data;
            if(Boolean(param1.callbackParames) && param1.callbackParames[0] == true)
            {
               this.sendNotification(ArenaConst.ARENA_REQUEST_LUCKY_LIST_SUC);
               this.sendNotification(ArenaConst.ARENA_REQUEST_LUCKY_LIST_SUC_REFRESH_UI);
            }
            else
            {
               this.sendNotification(ArenaConst.ARENA_REQUEST_LUCKY_LIST_SUC_REFRESH_UI);
            }
         }
      }
      
      private function handleGetPositionCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:ArenaMainDataProxy = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
            _loc3_.postionList.data = param1.data as Array;
            this.sendNotification(ArenaConst.ARENA_REQUEST_POSITION_LIST_SUC);
         }
      }
      
      private function handleEnterArenaCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:ArenaMainDataProxy = null;
         var _loc5_:String = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = _loc2_.res.broadcast;
            if(_loc3_ != null && _loc3_["message_text"] != null)
            {
               _loc5_ = this.transBroadCast(_loc3_);
               if(_loc5_ != null && _loc5_ != "")
               {
                  this.sendNotification(ArenaConst.REFRESH_BROADCAST,_loc5_);
               }
            }
            this.getLuckyList(false);
            _loc4_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
            if(_loc4_ != null)
            {
               _loc4_.arenaModel.protypedata = _loc2_.res;
               this.sendNotification(ArenaConst.ARENA_ENTER_SUCCESS);
            }
            else
            {
               PopUpCenter.alertWin("进入竞技场失败:ArenaMainDataProxy未注册");
            }
         }
         else
         {
            PopUpCenter.alertWin(Globalization.getString("arena.16") + ":" + param1.error);
         }
      }
   }
}

