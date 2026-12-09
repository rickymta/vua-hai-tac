package rollprestige.proxy
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class RollPrestigeProxy extends Proxy
   {
      
      public static var NAME:String = "RollPrestigeProxy";
      
      public var rouletteIndex:int = -1;
      
      public var freeTimes:int;
      
      public var goldTimes:int;
      
      public var dontAlertGold:Boolean;
      
      public var reachmaxlevel:Boolean;
      
      public var cachePrestige:Object;
      
      public var tempPrestige:int;
      
      public var useFree:Boolean;
      
      public function RollPrestigeProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ROLL_PRESTIGE_GET_INIT_INFO,this.onInit);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ROLL_PRESTIGE_START,this.onStart);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ROLL_PRESTIGE_RECIEVE_PRESTIGE,this.onRecieve);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ROLL_PRESTIGE_BATCH,this.onBatch);
      }
      
      private function onBatch(param1:SocketDataEvent) : void
      {
         var _loc2_:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         this.reachmaxlevel = false;
         param1.data.reachmaxlevel;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("rollprestige.24"),param1.data.prestige),
            "point":_loc2_
         });
         this.freeTimes = param1.data.freecount;
         this.goldTimes = param1.data.count;
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.costgold;
         this.tempPrestige = MainData.getInstance().userData.prestige_num + param1.data.prestige;
         sendNotification(NoticeConst.RE_ROLL_PRESTIGE_BATCH,param1.data);
      }
      
      public function recieve(param1:int) : void
      {
         var _loc2_:String = XmlManager.prestigeRoulette.elements()[0].@timesGold.toString();
         var _loc3_:Array = _loc2_.split(",");
         var _loc4_:int = int(_loc3_[param1].split("|")[0]);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ROLL_PRESTIGE_RECIEVE_PRESTIGE,new SocketCallback(NetConst.RE_ROLL_PRESTIGE_RECIEVE_PRESTIGE,[param1]),_loc4_);
      }
      
      private function onRecieve(param1:SocketDataEvent) : void
      {
         var _loc2_:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         this.reachmaxlevel = false;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("rollprestige.24"),param1.data.prestige),
            "point":_loc2_
         });
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.costgold;
         this.tempPrestige = MainData.getInstance().userData.prestige_num + param1.data.prestige;
         sendNotification(NoticeConst.RE_ROLL_PRESTIGE_RECIEVE_EXP,param1.data);
      }
      
      private function onStart(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.costgold;
         this.cachePrestige = param1.data.prestige;
         sendNotification(NoticeConst.RE_ROLL_PRESTIGE_START,param1.data);
      }
      
      private function onInit(param1:SocketDataEvent) : void
      {
         this.reachmaxlevel = false;
         sendNotification(NoticeConst.RE_ROLL_PRESTIGE_GET_INIT_INFO,param1.data);
      }
      
      public function init() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ROLL_PRESTIGE_GET_INIT_INFO,new SocketCallback(NetConst.RE_ROLL_PRESTIGE_GET_INIT_INFO));
      }
      
      public function start() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ROLL_PRESTIGE_START,new SocketCallback(NetConst.RE_ROLL_PRESTIGE_START));
      }
      
      public function batch(param1:int, param2:int) : void
      {
         var _loc3_:String = XmlManager.prestigeRoulette.elements()[0].@timesGold.toString();
         var _loc4_:Array = _loc3_.split(",");
         var _loc5_:int = int(_loc4_[param1].split("|")[0]);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ROLL_PRESTIGE_BATCH,new SocketCallback(NetConst.RE_ROLL_PRESTIGE_BATCH,[param1,param2]),_loc5_,param2);
      }
   }
}

