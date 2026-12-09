package ordeal.mvc.proxy
{
   import flash.utils.Dictionary;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.TrialLevelData;
   import ordeal.mvc.view.ui.formation.FormationBattleSlot;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PertnerOrdealFightProxy extends Proxy
   {
      
      public static const NAME:String = "ordeal.mvc.proxy.PertnerOrdealFightProxy";
      
      public function PertnerOrdealFightProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function initFight(param1:Object) : void
      {
         var _loc2_:int = LevelInfo.getInstance().level;
         var _loc3_:TrialLevelData = LevelInfo.getInstance().pertnerData.trialLevels[_loc2_];
         sendNotification(NoticeConst.SC_PERTNERORDEAL_FIGHT_INIT,_loc3_);
      }
      
      public function fight(param1:Object) : void
      {
         var _loc4_:FormationBattleSlot = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:Dictionary = param1.formation;
         for each(_loc4_ in _loc3_)
         {
            _loc2_.push(_loc4_.hero != null ? _loc4_.hero.hid : 0);
         }
         _loc5_ = param1.level + 1;
         _loc6_ = int(param1.monsterId);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_DOBATTLE,this.onDobattleCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PERTNERORDEAL_PARTNERTRIAL_DOBATTLE,new SocketCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_DOBATTLE),_loc2_,_loc5_,_loc6_);
      }
      
      private function onDobattleCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_DOBATTLE,this.onDobattleCallBack);
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            sendNotification(NoticeConst.SC_PERTNERORDEAL_FIGHT,_loc2_);
         }
      }
   }
}

