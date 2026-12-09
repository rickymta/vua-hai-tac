package bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.model
{
   import bloodybattlepreparemodule.utils.GL;
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.model.ServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      public function ServiceProxy()
      {
         super(NAME);
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._regSocketCallback();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_LEAVE,this._formationLeaveRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_READY,this._readyRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_CANCEL_READY,this._cancelReadyRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_FORMATION,this._formationRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_CHANGE_FORMATION,this._changeFormationRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_CHANGE,this._changeRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_ENTER,this._enterRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_READY,this._readySC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_CANCEL_READY,this._cancelReadySC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_CHANGE_FORMATION,this._changeFormationSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_LEAVE,this._formationLeaveSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_CHANGE,this._changeSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_ENTER,this._enterSC);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_LEAVE,this._formationLeaveRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_READY,this._readyRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_CANCEL_READY,this._cancelReadyRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_FORMATION,this._formationRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_CHANGE_FORMATION,this._changeFormationRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_CHANGE,this._changeRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_ENTER,this._enterRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_BLOOD_READY,this._readySC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_BLOOD_CANCEL_READY,this._cancelReadySC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_BLOOD_CHANGE_FORMATION,this._changeFormationSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_BLOOD_LEAVE,this._formationLeaveSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_BLOOD_CHANGE,this._changeSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_BLOOD_ENTER,this._enterSC);
      }
      
      public function formationLeave() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_LEAVE,new SocketCallback(NetConst.RE_BLOOD_LEAVE));
      }
      
      private function _formationLeaveRE(param1:SocketDataEvent) : void
      {
      }
      
      public function ready(param1:Array) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_READY,new SocketCallback(NetConst.RE_BLOOD_READY),param1);
      }
      
      private function _readyRE(param1:SocketDataEvent) : void
      {
         if(param1.data == "repeat")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":GL.NO_REPEAT_HERO_TIP,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function cancelReady() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_CANCEL_READY,new SocketCallback(NetConst.RE_BLOOD_CANCEL_READY));
      }
      
      private function _cancelReadyRE(param1:SocketDataEvent) : void
      {
         if(param1.data == "formation")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":GL.CANCEL_READY_HERO_ERR,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function formation(param1:Array) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_FORMATION,new SocketCallback(NetConst.RE_BLOOD_FORMATION),param1);
      }
      
      private function _formationRE(param1:SocketDataEvent) : void
      {
         if(param1.data == "notready")
         {
            this.cancelReady();
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":GL.FORMATION_READY_TIP,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function formationUpdate(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:Array = this._dataProxy.dataVO.formationHids.slice();
         _loc5_[param2] = param3;
         _loc5_[param4] = param1;
         this.changeFormation(_loc5_);
      }
      
      public function changeFormation(param1:Array) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_CHANGE_FORMATION,new SocketCallback(NetConst.RE_BLOOD_CHANGE_FORMATION),param1);
      }
      
      private function _changeFormationRE(param1:SocketDataEvent) : void
      {
      }
      
      public function change() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_CHANGE,new SocketCallback(NetConst.RE_BLOOD_CHANGE));
      }
      
      private function _changeRE(param1:SocketDataEvent) : void
      {
      }
      
      public function enter() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_ENTER,new SocketCallback(NetConst.RE_BLOOD_ENTER));
      }
      
      private function _enterRE(param1:SocketDataEvent) : void
      {
      }
      
      private function _readySC(param1:SocketDataEvent) : void
      {
         this._dataProxy.ready(param1.data.uid,param1.data.uname,param1.data.heros);
         var _loc2_:int = int(MainData.getInstance().userData.uid);
         if(param1.data.uid == _loc2_)
         {
            this._dataProxy.dataVO.myReadyHeros = null;
            this._dataProxy.dataVO.myReadyHerosHid = null;
            if(_loc2_ == this._dataProxy.dataVO.team.id && this._dataProxy.dataVO.team.members.length == 1)
            {
               this.formation(this._dataProxy.initFormation());
            }
         }
      }
      
      private function _cancelReadySC(param1:SocketDataEvent) : void
      {
         this._dataProxy.cancelReady(int(param1.data[0]));
      }
      
      private function _changeFormationSC(param1:SocketDataEvent) : void
      {
         this._dataProxy.formation(param1.data as Array);
      }
      
      private function _formationLeaveSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.BLOODY_BATTLE_LEAVE,param1.data[0]);
      }
      
      private function _changeSC(param1:SocketDataEvent) : void
      {
         this._dataProxy.dataVO.inFormation = false;
         sendNotification(NoticeConst.BLOODY_BATTLE_IN_FORMATION);
         if(this._dataProxy.dataVO.isLeader && this._dataProxy.dataVO.team.members.length == 1)
         {
            this.cancelReady();
         }
      }
      
      private function _enterSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.BLOODY_BATTLE_ENTER);
      }
   }
}

