package experienceplate.proxy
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
   
   public class ExperiencePlateProxy extends Proxy
   {
      
      public static var NAME:String = "ExperiencePlateProxy";
      
      public var rouletteIndex:int = -1;
      
      public var freeTimes:int;
      
      public var goldTimes:int;
      
      public var useFree:Boolean;
      
      public var dontAlertGold:Boolean;
      
      public var reachmaxlevel:Boolean;
      
      public function ExperiencePlateProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXPERIENCE_PLATE_INIT,this.onInit);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXPERIENCE_PLATE_START,this.onStart);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXPERIENCE_PLATE_RECIEVE_EXP,this.onRecieve);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXPERIENCE_PLATE_BATCH,this.onBatch);
      }
      
      private function onBatch(param1:SocketDataEvent) : void
      {
         var _loc2_:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         this.reachmaxlevel = param1.data.reachmaxlevel;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("experienceplate.24"),param1.data.exp),
            "point":_loc2_
         });
         this.freeTimes = param1.data.freecount;
         this.goldTimes = param1.data.count;
         this.useFree = false;
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.costgold;
         MainData.getInstance().groupData.addRoleHeroExpTo(param1.data.cur_exp,param1.data.curuserlevel);
         sendNotification(NoticeConst.RE_EXPERIENCE_PLATE_BATCH,param1.data);
      }
      
      private function onRecieve(param1:SocketDataEvent) : void
      {
         var _loc2_:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         this.reachmaxlevel = param1.data.reachmaxlevel;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("experienceplate.24"),param1.data.exp),
            "point":_loc2_
         });
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.costgold;
         MainData.getInstance().groupData.addRoleHeroExpTo(param1.data.cur_exp,param1.data.curuserlevel);
         sendNotification(NoticeConst.RE_EXPERIENCE_PLATE_RECIEVE_EXP,param1.data);
      }
      
      private function onStart(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.costgold;
         sendNotification(NoticeConst.RE_EXPERIENCE_PLATE_START,param1.data);
      }
      
      private function onInit(param1:SocketDataEvent) : void
      {
         this.reachmaxlevel = param1.data.reachmaxlevel;
         sendNotification(NoticeConst.RE_EXPERIENCE_PLATE_INIT,param1.data);
      }
      
      public function init() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXPERIENCE_PLATE_INIT,new SocketCallback(NetConst.RE_EXPERIENCE_PLATE_INIT));
      }
      
      public function start() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXPERIENCE_PLATE_START,new SocketCallback(NetConst.RE_EXPERIENCE_PLATE_START));
      }
      
      public function recieveExp(param1:int) : void
      {
         var _loc2_:String = XmlManager.roulette.elements()[0].@timesGold.toString();
         var _loc3_:Array = _loc2_.split(",");
         var _loc4_:int = int(_loc3_[param1].split("|")[0]);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXPERIENCE_PLATE_RECIEVE_EXP,new SocketCallback(NetConst.RE_EXPERIENCE_PLATE_RECIEVE_EXP,[param1]),_loc4_);
      }
      
      public function batch(param1:int, param2:int) : void
      {
         var _loc3_:String = XmlManager.roulette.elements()[0].@timesGold.toString();
         var _loc4_:Array = _loc3_.split(",");
         var _loc5_:int = int(_loc4_[param1].split("|")[0]);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXPERIENCE_PLATE_BATCH,new SocketCallback(NetConst.RE_EXPERIENCE_PLATE_BATCH,[param1,param2]),_loc5_,param2);
      }
   }
}

