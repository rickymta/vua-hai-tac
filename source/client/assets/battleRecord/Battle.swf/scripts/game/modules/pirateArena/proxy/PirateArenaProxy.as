package game.modules.pirateArena.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.pirateArena.RankInFo;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class PirateArenaProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.pirateArena.proxy.PirateArenaProxy";
      
      public function PirateArenaProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.BULLFIGHTARENAGETRANKLIST,this.returnRankInFo);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.RE_BULLFIGHTARENA_OVER,this.returnActivityOver);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).removeCallback(NetConst.BULLFIGHTARENAGETRANKLIST,this.returnRankInFo);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).removeCallback(NetConst.RE_BULLFIGHTARENA_OVER,this.returnActivityOver);
      }
      
      public function sendRankInFo() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).sendMessage(NetConst.BULLFIGHTARENAGETRANKLIST,new SocketCallback(NetConst.BULLFIGHTARENAGETRANKLIST));
      }
      
      private function returnRankInFo(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            this.handlerRankData(param1.data);
         }
      }
      
      public function handlerRankData(param1:Object) : void
      {
         var _loc2_:RankInFo = null;
         PirateArenaManager.creditsList.length = 0;
         PirateArenaManager.winstreakList.length = 0;
         PirateArenaManager.myRankIntegralNum = 0;
         PirateArenaManager.myRankIntegral = 0;
         PirateArenaManager.myRyNum = 0;
         PirateArenaManager.mySuccessRankNum = 0;
         PirateArenaManager.mySuccessNum = 0;
         var _loc3_:int = 0;
         var _loc4_:int = int(param1.creditsList.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = new RankInFo();
            _loc2_.isIntegral = true;
            _loc2_.id = param1.creditsList[_loc3_].uuid;
            _loc2_.rankNum = _loc3_ + 1;
            _loc2_.rankName = param1.creditsList[_loc3_].uname + ".s" + param1.creditsList[_loc3_].server_id;
            _loc2_.rankIntegral = param1.creditsList[_loc3_].credits;
            _loc2_.serverName = param1.creditsList[_loc3_].uname + "\n" + Globalization.getString("ServiceChallenge.84") + param1.creditsList[_loc3_].server_name + ".s" + param1.creditsList[_loc3_].server_id;
            PirateArenaManager.creditsList.push(_loc2_);
            if(PirateArenaManager.instance.pirateArenaUid == param1.creditsList[_loc3_].uuid)
            {
               PirateArenaManager.myRankIntegralNum = _loc2_.rankNum;
               PirateArenaManager.myRankIntegral = param1.creditsList[_loc3_].credits;
               PirateArenaManager.myRyNum = param1.creditsList[_loc3_].once_honor;
            }
            _loc3_++;
         }
         _loc4_ = int(param1.winstreakList.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = new RankInFo();
            _loc2_.isIntegral = false;
            _loc2_.id = param1.winstreakList[_loc3_].uuid;
            _loc2_.rankNum = _loc3_ + 1;
            _loc2_.rankName = param1.winstreakList[_loc3_].uname + ".s" + param1.winstreakList[_loc3_].server_id;
            _loc2_.rankSuccessNum = param1.winstreakList[_loc3_].win_streak;
            _loc2_.serverName = param1.winstreakList[_loc3_].uname + "\n" + Globalization.getString("ServiceChallenge.84") + param1.winstreakList[_loc3_].server_name + ".s" + param1.winstreakList[_loc3_].server_id;
            PirateArenaManager.winstreakList.push(_loc2_);
            if(PirateArenaManager.instance.pirateArenaUid == param1.winstreakList[_loc3_].uuid)
            {
               PirateArenaManager.mySuccessRankNum = _loc2_.rankNum;
               PirateArenaManager.mySuccessNum = _loc2_.rankSuccessNum;
            }
            _loc3_++;
         }
         sendNotification(NoticeConst.RE_FIGHTINGRANK_INIT);
      }
      
      public function escArenas() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).sendMessage(NetConst.CS_LEAVE_PIRATE_ARENA,new SocketCallback(""));
      }
      
      public function clearCD(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CLEARREVIVECD,this.returnClearCD);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CLEARREVIVECD,new SocketCallback(NetConst.RE_CLEARREVIVECD),param1);
      }
      
      private function returnClearCD(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:game.items.framework.items.Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CLEARREVIVECD,this.returnClearCD);
         if(param1.error == "ok")
         {
            if(param1.data.gold)
            {
               MainData.getInstance().userData.gold_num = param1.data.gold;
            }
            _loc2_ = param1.data.item;
            for(_loc3_ in _loc2_)
            {
               _loc4_ = ItemFactory.creatItem(_loc2_[_loc3_]);
               MainData.getInstance().bagData.setGridItem(_loc3_,_loc4_);
            }
            sendNotification(NoticeConst.PIRATEARENACD_OVER);
         }
      }
      
      public function Inspire() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_INSPIRE,this.returnInspire);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_INSPIRE,new SocketCallback(NetConst.RE_INSPIRE));
      }
      
      private function returnInspire(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_INSPIRE,this.returnInspire);
         if(param1.error == "ok")
         {
            PirateArenaManager._InspireLevel = param1.data.level;
            _loc2_ = {};
            _loc3_ = Number(XmlManager.arena.elements().@encourageAttack);
            _loc4_ = Number(XmlManager.arena.elements().@encourageDefence);
            _loc5_ = Number(XmlManager.arena.elements().@encourageBlood);
            _loc2_.gj = param1.data.level * _loc3_ / 10000;
            _loc2_.fy = param1.data.level * _loc4_ / 10000;
            _loc2_.sm = param1.data.level * _loc5_ / 10000;
            MainData.getInstance().userData.gold_num = param1.data.gold;
            sendNotification(NoticeConst.RETURN_INSPIRE,_loc2_);
         }
      }
      
      public function getInspireLevel() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BULLFIGHTARENA_GETINSPIRELEVEL,this.returnInspireLevel);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BULLFIGHTARENA_GETINSPIRELEVEL,new SocketCallback(NetConst.RE_BULLFIGHTARENA_GETINSPIRELEVEL));
      }
      
      private function returnInspireLevel(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BULLFIGHTARENA_GETINSPIRELEVEL,this.returnInspireLevel);
         if(param1.error == "ok")
         {
            PirateArenaManager._InspireLevel = param1.data;
            _loc2_ = {};
            _loc3_ = Number(XmlManager.arena.elements().@encourageAttack);
            _loc4_ = Number(XmlManager.arena.elements().@encourageDefence);
            _loc5_ = Number(XmlManager.arena.elements().@encourageBlood);
            _loc2_.gj = param1.data * _loc3_ / 10000;
            _loc2_.fy = param1.data * _loc4_ / 10000;
            _loc2_.sm = param1.data * _loc5_ / 10000;
            sendNotification(NoticeConst.RETURN_INSPIRE,_loc2_);
         }
      }
      
      public function activityOver() : void
      {
      }
      
      private function returnActivityOver(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            PirateArenaManager.myKillNum = 0;
            PirateArenaManager.overRyNum = 0;
            PirateArenaManager.myRankIntegralNum = 0;
            if(param1.data.kill_num)
            {
               PirateArenaManager.myKillNum = param1.data.kill_num;
            }
            if(param1.data.honor)
            {
               PirateArenaManager.overRyNum = param1.data.honor;
            }
            if(param1.data.rank)
            {
               PirateArenaManager.myRankIntegralNum = param1.data.rank;
            }
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_INTEGRALSETTLEMENT,0,null,true,true));
            PirateArenaManager.isAutoAttack = false;
            sendNotification(NoticeConst.CS_PIRATE_ARENA_AUTO_TIMER,false);
         }
         else
         {
            sendNotification(NoticeConst.UPDATE_PIRATEARENA_OVERTIME,param1.data.endtime);
         }
      }
      
      public function changeFormation() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BULLFIGHTARENACHANGEFORMATION,this.returnChangeFormation);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BULLFIGHTARENACHANGEFORMATION,new SocketCallback(NetConst.RE_BULLFIGHTARENACHANGEFORMATION));
      }
      
      private function returnChangeFormation(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BULLFIGHTARENACHANGEFORMATION,this.returnChangeFormation);
         if(param1.error == "ok")
         {
         }
      }
   }
}

