package peakedness.mvc.proxy
{
   import flash.utils.Dictionary;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import peakedness.mvc.view.win.PersonSlot;
   
   public class PeakednessFormationProxy extends Proxy
   {
      
      public static const NAME:String = "peakedness.mvc.proxy.PeakednessFormationProxy";
      
      public function PeakednessFormationProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_FORMATION_GETINFO,this.onGetInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_FORMATION_GETINFO,new SocketCallback(NetConst.RE_PEAKEDNESS_FORMATION_GETINFO));
      }
      
      private function onGetInfoCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_FORMATION_GETINFO,this.onGetInfoCallBack);
            sendNotification(NoticeConst.SC_PEAKEDNESS_FORMATION_GETINFO,_loc2_);
         }
      }
      
      public function setFormation(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         for(_loc3_ in param1.formation)
         {
            if(((param1.formation as Dictionary)[_loc3_] as PersonSlot).hero)
            {
               _loc4_ = int(((param1.formation as Dictionary)[_loc3_] as PersonSlot).hero.hid);
               _loc2_.push(_loc4_);
            }
            else
            {
               _loc2_.push(0);
            }
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_FORMATION_SETFORMATION,this.onSetFormationCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_FORMATION_SETFORMATION,new SocketCallback(NetConst.RE_PEAKEDNESS_FORMATION_SETFORMATION),_loc2_);
      }
      
      private function onSetFormationCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_FORMATION_SETFORMATION,this.onSetFormationCallBack);
            sendNotification(NoticeConst.SC_PEAKEDNESS_FORMATION_SETFORMATION,_loc2_);
         }
      }
   }
}

