package game.modules.card.proxys
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.battle.BattleStringRequetDataOfCard;
   import game.manager.XmlManager;
   import game.modules.card.manager.CardManager;
   import game.modules.card.manager.GamesterStates;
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
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class CardProxy extends Proxy
   {
      
      public static const NAME:String = "CardProxy";
      
      private var timer:Timer;
      
      private var timerCallback:Function;
      
      private var userHead:Array = [11001,11002,11003,11004,11005,11006];
      
      private var userBody:Array = [5,2,1,4,6,3];
      
      public var brid:String;
      
      private var battleFinishString:String = "";
      
      private var retryCount:int;
      
      private var orderStr:String;
      
      private var _gold:int;
      
      private var _islandVal:int;
      
      private var nameMap:Object = {};
      
      public function CardProxy()
      {
         super(NAME);
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_SUCCESS,this.matchingSuccessResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_PERPARE,this.rivalReadyResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_READYSUCCESS,this.getCardResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_USERLOGOFF,this.userLogoffResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_READYTIMEOUT,this.readyTimeoutResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_BETOPERATION,this.betOperationResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_PROCESSINFO,this.processinfoResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_RECEIVECOMPETE,this.receiveCompeteResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_STARTFORMATION,this.startFormationResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_BETOPEN,this.betOpenResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_BATTLEFINISH,this.battleFinishResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_ABANDON,this.abandonResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.SC_CARD_EXCEPTIONFINISH,this.exceptionFinishResult);
      }
      
      private function exceptionFinishResult(param1:SocketDataEvent) : void
      {
         var event:SocketDataEvent = param1;
         if(Number(event.data[0]) == CardManager.getInstance().myself.uuid)
         {
            CardManager.getInstance().myself.bankChip = int(event.data[1]);
            CardManager.getInstance().myself.bankGold = int(event.data[2]);
         }
         else
         {
            CardManager.getInstance().myself.bankChip = int(event.data[4]);
            CardManager.getInstance().myself.bankGold = int(event.data[5]);
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_CARD_BATTLEFINISH);
         PopUpCenter.confirmWin2(Globalization.getString("card.81"),function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CARD_MATCHING);
         },null,Globalization.getString("Gl.180"),Globalization.getString("Gl.181"),true);
      }
      
      private function abandonResult(param1:SocketDataEvent) : void
      {
         var event:SocketDataEvent = param1;
         var str:String = "";
         if((event.data as Array).length < 8)
         {
            return;
         }
         if(Number(event.data[0]) == CardManager.getInstance().myself.uuid)
         {
            CardManager.getInstance().myself.bankChip = int(event.data[1]);
            CardManager.getInstance().myself.bankGold = int(event.data[2]);
            str = StringUtil.substitute(Globalization.getString("card.76"),event.data[10],event.data[6]);
         }
         else
         {
            CardManager.getInstance().myself.bankChip = int(event.data[4]);
            CardManager.getInstance().myself.bankGold = int(event.data[5]);
            str = StringUtil.substitute(Globalization.getString("card.75"),event.data[9],event.data[7],event.data[6] - event.data[8],event.data[8],event.data[6] + event.data[7] - event.data[8]);
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_CARD_BATTLEFINISH);
         PopUpCenter.confirmWin2(str,function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CARD_MATCHING);
         },null,Globalization.getString("Gl.180"),Globalization.getString("Gl.181"),true);
      }
      
      public function getBattleFinishString() : String
      {
         return this.battleFinishString;
      }
      
      private function battleFinishResult(param1:SocketDataEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.CARDFORMATION);
         _loc2_.action = ModuleParams.act_Close;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         var _loc3_:ModuleParams = new ModuleParams(ModuleName.CARDHEROINFO);
         _loc3_.action = ModuleParams.act_Close;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
         var _loc4_:BattleStringRequetDataOfCard = new BattleStringRequetDataOfCard();
         _loc4_.id = param1.data[0];
         this.brid = param1.data[0];
         _loc4_.serverid = Core.cardServer;
         if(Number(param1.data[7]) == CardManager.getInstance().myself.uuid)
         {
            this.setTeamNames(int(param1.data[0]),CardManager.getInstance().myself.name,CardManager.getInstance().opponent.name);
            _loc4_.selfLeaderName = CardManager.getInstance().myself.name;
            _loc4_.armyLeaderName = CardManager.getInstance().opponent.name;
         }
         else
         {
            this.setTeamNames(int(param1.data[0]),CardManager.getInstance().opponent.name,CardManager.getInstance().myself.name);
            _loc4_.selfLeaderName = CardManager.getInstance().opponent.name;
            _loc4_.armyLeaderName = CardManager.getInstance().myself.name;
         }
         _loc4_.showJumpBattleButton = true;
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_CARD_BATTLE,_loc4_);
         if(Number(param1.data[1]) == CardManager.getInstance().myself.uuid)
         {
            CardManager.getInstance().myself.bankChip = int(param1.data[2]);
            CardManager.getInstance().myself.bankGold = int(param1.data[3]);
         }
         else
         {
            CardManager.getInstance().myself.bankChip = int(param1.data[5]);
            CardManager.getInstance().myself.bankGold = int(param1.data[6]);
         }
      }
      
      private function betOpenResult(param1:SocketDataEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CARD_BETOPEN);
      }
      
      private function startFormationResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.data[1]);
         var _loc3_:Boolean = false;
         if(_loc2_ == CardManager.getInstance().myself.uuid)
         {
            _loc3_ = true;
         }
         else
         {
            _loc3_ = false;
         }
         AppFacade.instance.sendNotification(NoticeConst.CARD_FORMATION,[param1.data[0],_loc3_]);
      }
      
      private function receiveCompeteResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.data[0]);
         var _loc3_:Number = Number(param1.data[2]) - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ == CardManager.getInstance().myself.uuid)
         {
            CardManager.getInstance().myself.compete = int(param1.data[1]);
         }
         else
         {
            CardManager.getInstance().opponent.compete = int(param1.data[1]);
         }
         AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_COMPETEPRICE,_loc3_);
      }
      
      private function processinfoResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Player = new Player();
         var _loc3_:Player = new Player();
         _loc2_.id = CardManager.getInstance().myself.uuid;
         _loc2_.name = Globalization.getString("card.13");
         _loc3_.id = CardManager.getInstance().opponent.uuid;
         _loc3_.name = MainData.getInstance().userData.uname;
         _loc3_.name = CardManager.getInstance().opponent.name;
         this.getInfo(param1.data[0],param1.data[1],_loc2_,_loc3_);
      }
      
      private function betOperationResult(param1:SocketDataEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CARD_BETOPERATION,param1.data);
      }
      
      private function readyTimeoutResult(param1:SocketDataEvent) : void
      {
         var event:SocketDataEvent = param1;
         CardManager.getInstance().myself.isBanker = false;
         CardManager.getInstance().opponent.isBanker = false;
         CardManager.getInstance().myself.currentState = GamesterStates.OVER;
         CardManager.getInstance().opponent.currentState = GamesterStates.OVER;
         CardManager.getInstance().commonCard = [];
         CardManager.getInstance().myself.cardList = [];
         CardManager.getInstance().opponent.cardList = [];
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":"",
            "textFormat":TextFormatLib.format_0xFF0000_12px,
            "runTime":2
         });
         AppFacade.instance.sendNotification(NoticeConst.CARD_USERLOGOFF);
         PopUpCenter.confirmWin2(Globalization.getString("card.1"),function():void
         {
            matching();
         },null,Globalization.getString("confirm.1"),Globalization.getString("confirm.2"),true);
      }
      
      private function userLogoffResult(param1:SocketDataEvent) : void
      {
         var event:SocketDataEvent = param1;
         if(Number(event.data[0]) == CardManager.getInstance().myself.uuid)
         {
            CardManager.getInstance().myself.bankChip = int(event.data[1]);
            CardManager.getInstance().myself.bankGold = int(event.data[2]);
         }
         else
         {
            CardManager.getInstance().myself.bankChip = int(event.data[4]);
            CardManager.getInstance().myself.bankGold = int(event.data[5]);
         }
         CardManager.getInstance().myself.isBanker = false;
         CardManager.getInstance().opponent.isBanker = false;
         CardManager.getInstance().myself.currentState = GamesterStates.OVER;
         CardManager.getInstance().opponent.currentState = GamesterStates.OVER;
         CardManager.getInstance().commonCard = [];
         CardManager.getInstance().myself.cardList = [];
         CardManager.getInstance().opponent.cardList = [];
         PopUpCenter.confirmWin2(StringUtil.substitute(Globalization.getString("card.2"),event.data[7],event.data[6]),function():void
         {
            matching();
         },null,Globalization.getString("confirm.1"),Globalization.getString("confirm.2"),true);
         AppFacade.instance.sendNotification(NoticeConst.CARD_USERLOGOFF);
      }
      
      private function getCardResult(param1:SocketDataEvent) : void
      {
         if(int(param1.data.isowner) == 0)
         {
            CardManager.getInstance().opponent.isBanker = true;
            CardManager.getInstance().myself.isBanker = false;
         }
         else
         {
            CardManager.getInstance().opponent.isBanker = false;
            CardManager.getInstance().myself.isBanker = true;
         }
         CardManager.getInstance().myself.cardList = param1.data.mycard;
         CardManager.getInstance().commonCard = param1.data.commoncard;
         AppFacade.instance.sendNotification(NoticeConst.CARD_SETCARD);
      }
      
      private function rivalReadyResult(param1:SocketDataEvent) : void
      {
         CardManager.getInstance().opponent.currentState = GamesterStates.BEGIN;
         AppFacade.instance.sendNotification(NoticeConst.CARD_SETPERPARE);
      }
      
      private function matchingSuccessResult(param1:SocketDataEvent) : void
      {
         var xml:XML = null;
         var event:SocketDataEvent = param1;
         this.timer.reset();
         CardManager.getInstance().opponent.bodyID = event.data.htid;
         xml = XmlManager.cardName.card_name.(@id == event.data.nameid)[0];
         if(event.data.sex == "1")
         {
            CardManager.getInstance().opponent.name = xml.@maleName;
         }
         else
         {
            CardManager.getInstance().opponent.name = xml.@femaleName;
         }
         CardManager.getInstance().opponent.headID = event.data.htid;
         CardManager.getInstance().opponent.bodyID = this.userBody[this.userHead.indexOf(int(event.data.htid))];
         CardManager.getInstance().myself.headID = MainData.getInstance().groupData.roleModle.htid;
         CardManager.getInstance().myself.name = MainData.getInstance().groupData.roleModle.name;
         CardManager.getInstance().opponent.isBanker = false;
         CardManager.getInstance().myself.isBanker = false;
         CardManager.getInstance().opponent.compete = 0;
         CardManager.getInstance().myself.compete = 0;
         CardManager.getInstance().opponent.currentState = GamesterStates.PREPARE;
         CardManager.getInstance().myself.currentState = GamesterStates.PREPARE;
         AppFacade.instance.sendNotification(NoticeConst.SC_CARD_MATCHING_OK);
      }
      
      public function sendBet(param1:int, param2:int = 0) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_BET,this.sendBetResult);
         switch(param1)
         {
            case CardBetType.FANGQI:
            case CardBetType.GENZHU:
            case CardBetType.QUANXIA:
            case CardBetType.RANGPAI:
               BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_BET,new SocketCallback(NetConst.CS_CARD_BET,[param1]),param1,0);
               break;
            case CardBetType.JIAZHU:
               BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_BET,new SocketCallback(NetConst.CS_CARD_BET,[param1]),param1,param2);
         }
      }
      
      private function sendBetResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data.success == true)
         {
            switch(_loc2_)
            {
               case CardBetType.FANGQI:
               case CardBetType.GENZHU:
               case CardBetType.QUANXIA:
               case CardBetType.RANGPAI:
               case CardBetType.JIAZHU:
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "runTime":2
            });
         }
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         this.timer.reset();
         this.timerCallback(true);
      }
      
      public function matching() : void
      {
         var _loc1_:int = 0;
         if(CardManager.getInstance().myself.bankChip >= CardManager.getInstance().getAnte())
         {
            _loc1_ = CardManager.getInstance().getMaxPlay() - CardManager.getInstance().played;
            if(CardManager.getInstance().getMaxPlay() == 0 || _loc1_ > 0)
            {
               BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_MATCHING,this.matchingResult);
               BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_MATCHING,new SocketCallback(NetConst.CS_CARD_MATCHING));
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("card.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "runTime":2
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.5"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "runTime":2
            });
         }
      }
      
      private function matchingResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Number = NaN;
         if(param1.data.success == true)
         {
            CardManager.getInstance().myself.currentState = GamesterStates.MATCHING;
            AppFacade.instance.sendNotification(NoticeConst.SC_CARD_MATCHING);
            this.timer.delay = CardManager.getInstance().getMatchtime() * 1000;
            this.timer.reset();
            this.timer.start();
            this.timerCallback = this.cancelMatch;
         }
         else
         {
            if(!param1.data.activeopen)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("card.6")});
               return;
            }
            _loc2_ = Number(param1.data.cd) - TimeManager.getInstance().getTime() / 1000;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("card.7"),int(_loc2_ / 60 % 60),int(_loc2_ % 60)),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
         }
      }
      
      public function cancelMatch(param1:Boolean = false) : void
      {
         this.timer.reset();
         if(param1)
         {
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_CANCELMATCH,this.userCancelMatchResult);
         }
         else
         {
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_CANCELMATCH,this.cancelMatchResult);
         }
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_CANCELMATCH,new SocketCallback(NetConst.CS_CARD_CANCELMATCH));
      }
      
      private function cancelMatchResult(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).removeCallback(NetConst.CS_CARD_CANCELMATCH,this.cancelMatchResult);
         if(param1.data.success == true)
         {
            AppFacade.instance.sendNotification(NoticeConst.CARD_CANCELMATCH);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.8"),
               "textFormat":TextFormatLib.format_0x00FF00_12px,
               "runTime":2
            });
         }
      }
      
      private function userCancelMatchResult(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).removeCallback(NetConst.CS_CARD_CANCELMATCH,this.userCancelMatchResult);
         if(param1.data.success == true)
         {
            AppFacade.instance.sendNotification(NoticeConst.CARD_CANCELMATCH);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.9"),
               "textFormat":TextFormatLib.format_0x00FF00_12px,
               "runTime":2
            });
         }
      }
      
      public function perpare() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_PERPARE,this.perpareResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_PERPARE,new SocketCallback(NetConst.CS_CARD_PERPARE));
      }
      
      private function perpareResult(param1:SocketDataEvent) : void
      {
         if(param1.data.success == true)
         {
            CardManager.getInstance().myself.currentState = GamesterStates.BEGIN;
            AppFacade.instance.sendNotification(NoticeConst.CARD_SETPERPARE);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("card.10")});
         }
      }
      
      public function freezeCDEnd() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_FREEZECDEND,new SocketCallback(NetConst.CS_CARD_FREEZECDEND));
      }
      
      public function getProcessInfo() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_GETPROCESSINFO,this.getProcessInfoResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_GETPROCESSINFO,new SocketCallback(NetConst.CS_CARD_GETPROCESSINFO));
      }
      
      private function getProcessInfoResult(param1:SocketDataEvent) : void
      {
         var len:int;
         var my:Player;
         var op:Player;
         var i:int;
         var bodyList:Array = null;
         var bodyLen:int = 0;
         var z:int = 0;
         var xml:XML = null;
         var xml1:XML = null;
         var event:SocketDataEvent = param1;
         var list:Array = event.data as Array;
         list.reverse();
         len = int(list.length);
         my = new Player();
         op = new Player();
         i = 0;
         while(i < len)
         {
            if(int(list[i].header[0]) == CardManager.getInstance().myself.uuid)
            {
               xml = XmlManager.cardName.card_name.(@id == list[i].header[2])[0];
               my.id = list[i].header[0];
               my.name = Globalization.getString("card.13");
               op.id = list[i].header[3];
               op.name = xml.@maleName;
               if(list[i].header[1] == "1")
               {
                  op.name = xml.@maleName;
               }
               else
               {
                  op.name = xml.@femaleName;
               }
            }
            else
            {
               xml1 = XmlManager.cardName.card_name.(@id == list[i].header[5])[0];
               my.id = list[i].header[3];
               my.name = Globalization.getString("card.13");
               op.id = list[i].header[0];
               if(list[i].header[4] == "1")
               {
                  op.name = xml1.@maleName;
               }
               else
               {
                  op.name = xml1.@femaleName;
               }
            }
            bodyList = list[i].body as Array;
            bodyLen = int(bodyList.length);
            z = 0;
            while(z < bodyLen)
            {
               this.getInfo(int(bodyList[z][0]),bodyList[z][1],my,op);
               z++;
            }
            i++;
         }
      }
      
      private function getInfo(param1:int, param2:Array, param3:Player, param4:Player) : void
      {
         var _loc6_:String = null;
         var _loc7_:Boolean = false;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc5_:Number = Number(param2[0]);
         switch(param1)
         {
            case 1:
               AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.11"),param4.name)]);
               break;
            case 2:
               AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.12"),param4.name)]);
               break;
            case 3:
               if(param3.id == param2[1])
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.14"),CardManager.getInstance().getAnte(),param3.name)]);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.14"),CardManager.getInstance().getAnte(),param4.name)]);
               }
               break;
            case 4:
               if(param3.id == param2[1])
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.15"),param3.name,param2[2])]);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.15"),param4.name,param2[2])]);
               }
               break;
            case 5:
               if(param3.id == param2[1])
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.16"),param3.name,param2[2])]);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.16"),param4.name,param2[2])]);
               }
               break;
            case 6:
               if(param3.id == param2[1])
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.17"),param3.name,param4.name)]);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.17"),param4.name,param3.name)]);
               }
               break;
            case 7:
               if(param3.id == param2[1])
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.18"),param3.name)]);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.18"),param4.name)]);
               }
               break;
            case 8:
               AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,Globalization.getString("card.19")]);
               break;
            case 9:
               if(param3.id == param2[1])
               {
                  if(param2[2] > 0)
                  {
                     this.battleFinishString = StringUtil.substitute(Globalization.getString("card.20"),param2[2]);
                  }
                  else
                  {
                     this.battleFinishString = "";
                  }
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.21"),param2[2],param4.name,param2[4],param3.name)]);
               }
               else
               {
                  this.battleFinishString = "";
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.21"),param2[4],param4.name,param2[2],param4.name)]);
               }
               break;
            case 10:
               if(param2[2] == param3.id)
               {
                  _loc7_ = true;
               }
               else
               {
                  _loc7_ = false;
               }
               if(param2[3] == param3.id)
               {
                  this.setTeamNames(int(param2[1]),CardManager.getInstance().myself.name,param4.name);
               }
               else
               {
                  this.setTeamNames(int(param2[1]),param4.name,CardManager.getInstance().myself.name);
               }
               AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_BATTLE,[_loc5_,StringUtil.substitute(Globalization.getString("card.22"),param4.name),param2[1],_loc7_]);
               break;
            case 11:
               if(param3.id == param2[1])
               {
                  _loc8_ = StringUtil.substitute(Globalization.getString("card.23"),param2[6],param2[4],(int(param2[2]) + param2[3]) / 2 - param2[3],param2[3],param2[2]);
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,_loc8_]);
                  this.battleFinishString = _loc8_ + this.battleFinishString + Globalization.getString("card.24");
               }
               else
               {
                  _loc9_ = StringUtil.substitute(Globalization.getString("card.25"),param2[5],param2[4]);
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,_loc9_]);
                  this.battleFinishString = _loc9_ + this.battleFinishString + Globalization.getString("card.24");
               }
               break;
            case 12:
               if(param2.length < 9)
               {
                  return;
               }
               if(Number(param2[1]) == CardManager.getInstance().myself.uuid)
               {
                  _loc6_ = StringUtil.substitute(Globalization.getString("card.78"),param2[7]);
               }
               else
               {
                  _loc6_ = StringUtil.substitute(Globalization.getString("card.77"),param2[8],param2[7] - param2[9],param2[9],param2[7] + param2[8] - param2[9]);
               }
               AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,_loc6_]);
               break;
            case 13:
               if(param3.id == param2[1])
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.27"),param3.name,param2[2])]);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.27"),param4.name,param2[2])]);
               }
               break;
            case 14:
               if(param2[1] == param3.id)
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.28"),param3.name)]);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.CARD_UPDATE_INFO,[_loc5_,StringUtil.substitute(Globalization.getString("card.28"),param4.name)]);
               }
         }
      }
      
      public function competePrice(param1:int) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_COMPETEPRICE,this.competePriceResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_COMPETEPRICE,new SocketCallback(NetConst.CS_CARD_COMPETEPRICE,[param1]),param1);
      }
      
      private function competePriceResult(param1:SocketDataEvent) : void
      {
         if(param1.data.success)
         {
            CardManager.getInstance().myself.bankGold = CardManager.getInstance().myself.bankGold - int(param1.callbackParames[0]);
         }
      }
      
      public function competeOK() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_COMPETEOK,this.competeOKResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_COMPETEOK,new SocketCallback(NetConst.CS_CARD_COMPETEOK));
      }
      
      private function competeOKResult(param1:SocketDataEvent) : void
      {
         if(param1.data == "true")
         {
         }
      }
      
      public function getTodayFreeReward() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_GETTODAYFREEREWARD,this.getTodayFreeRewardResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_GETTODAYFREEREWARD,new SocketCallback(NetConst.CS_CARD_GETTODAYFREEREWARD));
      }
      
      private function getTodayFreeRewardResult(param1:SocketDataEvent) : void
      {
         if(param1.data.success)
         {
            CardManager.getInstance().myself.bankGold = CardManager.getInstance().myself.bankGold + param1.data.gold;
            CardManager.getInstance().myself.bankChip = CardManager.getInstance().myself.bankChip + param1.data.island_val;
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.32"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
         }
      }
      
      public function bill2poker(param1:int, param2:int) : void
      {
         if(param1 + CardManager.getInstance().myself.bankGold >= 300000 || param2 + CardManager.getInstance().myself.bankChip >= 2000000)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.82"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
            return;
         }
         this._gold = param1;
         this._islandVal = param2;
         this.retryCount = 0;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_BILL2POKER,this.bill2pokerResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_BILL2POKER,new SocketCallback(NetConst.CS_CARD_BILL2POKER),param1,param2);
      }
      
      private function bill2pokerResult(param1:SocketDataEvent) : void
      {
         this.orderStr = String(param1.data);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_CHECKBILL2POKER,this.bill2pokerCheckResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_CHECKBILL2POKER,new SocketCallback(NetConst.CS_CARD_CHECKBILL2POKER),this.orderStr);
      }
      
      private function bill2pokerCheckResult(param1:SocketDataEvent) : void
      {
         ++this.retryCount;
         if(param1.data == "ok")
         {
            CardManager.getInstance().myself.bankGold = CardManager.getInstance().myself.bankGold + this._gold;
            CardManager.getInstance().myself.bankChip = CardManager.getInstance().myself.bankChip + this._islandVal;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this._gold;
            CardManager.getInstance().unbindChip = CardManager.getInstance().unbindChip - this._islandVal;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("card.30"),this._islandVal,this._gold),
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":2
            });
         }
         else if(param1.data == "retry")
         {
            if(this.retryCount < 3)
            {
               BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_CHECKBILL2POKER,this.bill2pokerCheckResult);
               BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_CHECKBILL2POKER,new SocketCallback(NetConst.CS_CARD_CHECKBILL2POKER),this.orderStr);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("card.29"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px,
                  "runTime":2
               });
            }
         }
         else if(param1.data == "fail")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.29"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
         }
      }
      
      public function bill2game(param1:int, param2:int) : void
      {
         this._gold = param1;
         this._islandVal = param2;
         this.retryCount = 0;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_BILL2GAME,this.bill2gameResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_BILL2GAME,new SocketCallback(NetConst.CS_CARD_BILL2GAME),param1,param2);
      }
      
      private function bill2gameResult(param1:SocketDataEvent) : void
      {
         this.orderStr = String(param1.data);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_CHECKBILL2GAME,this.bill2gameCheckResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_CHECKBILL2GAME,new SocketCallback(NetConst.CS_CARD_CHECKBILL2GAME),this.orderStr);
      }
      
      private function bill2gameCheckResult(param1:SocketDataEvent) : void
      {
         ++this.retryCount;
         if(param1.data == "ok")
         {
            CardManager.getInstance().myself.bankGold = CardManager.getInstance().myself.bankGold - this._gold;
            CardManager.getInstance().myself.bankChip = CardManager.getInstance().myself.bankChip - this._islandVal;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + this._gold;
            CardManager.getInstance().unbindChip = CardManager.getInstance().unbindChip + this._islandVal;
            CardManager.getInstance().withdraw_island_val = CardManager.getInstance().withdraw_island_val + this._islandVal;
            CardManager.getInstance().withdraw_gold = CardManager.getInstance().withdraw_gold + this._gold;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("card.31"),this._islandVal,this._gold),
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":2
            });
         }
         else if(param1.data == "retry")
         {
            if(this.retryCount < 3)
            {
               BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARD_CHECKBILL2GAME,this.bill2gameCheckResult);
               BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARD_CHECKBILL2GAME,new SocketCallback(NetConst.CS_CARD_CHECKBILL2GAME),this.orderStr);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("card.33"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px,
                  "runTime":2
               });
            }
         }
         else if(param1.data == "fail")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.33"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
         }
      }
      
      private function setTeamNames(param1:int, param2:String, param3:String) : void
      {
         this.nameMap[param1] = [param2,param3];
      }
      
      public function getTeamNames(param1:uint) : Array
      {
         return this.nameMap[param1];
      }
   }
}

