package peakedness.mvc.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PeakednessHireProxy extends Proxy
   {
      
      public static const NAME:String = "peakedness.mvc.proxy.PeakednessHireProxy";
      
      public function PeakednessHireProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function buyNewSlot(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_BUYNEWSLOT,this.onBuyNewSlotCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_BUYNEWSLOT,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_BUYNEWSLOT));
      }
      
      private function onBuyNewSlotCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_BUYNEWSLOT,this.onBuyNewSlotCallBack);
         sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_BUYNEWSLOT,_loc2_);
      }
      
      public function getGuildHeroInfo(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_GETGUILDHEROINFO,this.onGetGuildHeroInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_GETGUILDHEROINFO,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_GETGUILDHEROINFO));
      }
      
      private function onGetGuildHeroInfoCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_GETGUILDHEROINFO,this.onGetGuildHeroInfoCallBack);
         sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_GETGUILDHEROINFO,_loc2_);
      }
      
      public function getHeroDetailInfo(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHERODETAILINFO,this.onGetHeroDetailInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_GETHERODETAILINFO,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHERODETAILINFO));
      }
      
      private function onGetHeroDetailInfoCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHERODETAILINFO,this.onGetHeroDetailInfoCallBack);
         sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_GETHERODETAILINFO,_loc2_);
      }
      
      public function getHeroReward(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHEROREWARD,this.onGetHeroRewardCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_GETHEROREWARD,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHEROREWARD));
      }
      
      private function onGetHeroRewardCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHEROREWARD,this.onGetHeroRewardCallBack);
         sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_GETHEROREWARD,_loc2_);
      }
      
      public function getUserUploadInfo(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,this.onGetUserUploadInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_GETUSERUPLOADINFO));
      }
      
      private function onGetUserUploadInfoCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,this.onGetUserUploadInfoCallBack);
         sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,_loc2_);
      }
      
      public function rentHero(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_RENTHERO,this.onRentHeroCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_RENTHERO,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_RENTHERO));
      }
      
      private function onRentHeroCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_RENTHERO,this.onRentHeroCallBack);
         sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_RENTHERO,_loc2_);
      }
      
      public function replaceHero(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_REPLACEHERO,this.onReplaceHeroCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_REPLACEHERO,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_REPLACEHERO));
      }
      
      private function onReplaceHeroCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_REPLACEHERO,this.onReplaceHeroCallBack);
         sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_REPLACEHERO,_loc2_);
      }
      
      public function setMessage(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_SETMESSAGE,this.onSetMessageCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_SETMESSAGE,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_SETMESSAGE));
      }
      
      private function onSetMessageCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_SETMESSAGE,this.onSetMessageCallBack);
         sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_SETMESSAGE,_loc2_);
      }
   }
}

