package game.modules.groupwar.waroperation.model
{
   import game.modules.groupwar.utils.GL;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.RetState;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "game.modules.groupwar.waroperation.model.ServiceProxy";
      
      public function ServiceProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._regSocketCallback();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.refresh,this._refresh);
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.fightResult,this._fightResult);
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.reJoin,this._reJoin);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.refresh,this._refresh);
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.fightResult,this._fightResult);
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.reJoin,this._reJoin);
      }
      
      private function _refresh(param1:SocketDataEvent) : void
      {
         if(param1.data.attacker != null && param1.data.defender != null)
         {
            sendNotification(NoticeConst.GROUP_WAR_RESOURCE,[param1.data.attacker.resource,param1.data.defender.resource]);
         }
         var _loc2_:Object = param1.data.field;
         if(Boolean(_loc2_.touchdown) && Boolean(_loc2_.touchdown.length))
         {
            sendNotification(NoticeConst.GROUP_WAR_OPERATION_ROLE_DELETE,[0,_loc2_.touchdown]);
         }
         if(Boolean(_loc2_.leave) && Boolean(_loc2_.leave.length))
         {
            sendNotification(NoticeConst.GROUP_WAR_OPERATION_ROLE_DELETE,[1,_loc2_.leave]);
         }
         sendNotification(NoticeConst.GROUP_WAR_OPERATION_ROLE_REFRESH,_loc2_);
      }
      
      private function _fightResult(param1:SocketDataEvent) : void
      {
         var _loc2_:String = TextStyle.CHAR_UNDERLINE + String(param1.data.loserType) + TextStyle.CHAR_UNDERLINE + String(param1.data.loserId);
         var _loc3_:String = TextStyle.CHAR_UNDERLINE + String(param1.data.winnerType) + TextStyle.CHAR_UNDERLINE + String(param1.data.winnerId);
         sendNotification(NoticeConst.GROUP_WAR_OPERATION_ROLE_DELETE,[2,[_loc2_,_loc3_,param1.data.winStreak]]);
         sendNotification(NoticeConst.GROUP_WAR_REPORT,param1.data);
      }
      
      public function join(param1:int, param2:Number, param3:Number) : void
      {
         BabelTimeSocket.getInstance().sendMessage(this._dataProxy.noteVO.join,new SocketCallback(this._dataProxy.noteVO.reJoin,[param2,param3]),this._dataProxy.fightVO.battleID,param1);
      }
      
      private function _reJoin(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         this._dataProxy.fightVO.serverRespondTime = 0;
         switch(param1.data.ret)
         {
            case RetState.OK:
               sendNotification(NoticeConst.GROUP_WAR_MY_STATE,[1,Globalization.getString(GL.PORTALS_ENTERED),0]);
               sendNotification(NoticeConst.GROUP_WAR_TOP,param1.data.topN);
               sendNotification(NoticeConst.GROUP_WAR_ATTR,[param1.data.reward,true]);
               _loc2_ = Globalization.getString(GL.PORTALS_ENTER_OK);
               _loc3_ = param1.callbackParames as Array;
               _loc3_[2] = TimeManager.setTimezoneOffset(param1.data.outTime * 1000).time;
               if(!this._dataProxy.fightVO.outState)
               {
                  sendNotification(NoticeConst.GROUP_WAR_OUT_CD,_loc3_);
               }
               break;
            case RetState.FULL:
               _loc2_ = Globalization.getString(GL.PORTALS_FULL);
               break;
            case RetState.BATTLING:
               _loc2_ = Globalization.getString(GL.PORTALS_ENTERED);
               this._dataProxy.setNowPortalsState(_loc2_);
               break;
            case RetState.CD_TIME:
               _loc2_ = Globalization.getString(GL.JOIN_CD_TIP);
               sendNotification(NoticeConst.GROUP_WAR_MY_STATE,[2,_loc2_,TimeManager.getInstance().getTime() + param1.data.cdtime * 1000]);
               break;
            case RetState.WAIT_TIME:
               _loc2_ = Globalization.getString(GL.READY_JOIN_CD_TIP);
               sendNotification(NoticeConst.GROUP_WAR_MY_STATE,[3,_loc2_,TimeManager.getInstance().getTime() + param1.data.waitTime * 1000]);
               break;
            case RetState.LACK_HP:
               _loc2_ = Globalization.getString(GL.PORTALS_LACK_HP);
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc2_,
            "textFormat":TextFormatLib.format_0x00FF00_14px,
            "runTime":0.5,
            "delay":3,
            "queue":true,
            "offsetY":-5
         });
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
   }
}

