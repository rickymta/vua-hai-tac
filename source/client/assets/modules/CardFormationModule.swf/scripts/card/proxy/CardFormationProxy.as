package card.proxy
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CardFormationProxy extends Proxy
   {
      
      public static const NAME:String = "card.proxy.CardFormationProxy";
      
      private var myselfReady:Boolean;
      
      public function CardFormationProxy(param1:Object = null)
      {
         super(NAME,param1);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback("re.poker.opponentReady",this.opponentReadyHandler);
      }
      
      public function mySelfReady() : void
      {
         this.myselfReady = true;
      }
      
      private function opponentReadyHandler(param1:SocketDataEvent) : void
      {
         var mc:MovieClip = null;
         var e:SocketDataEvent = param1;
         sendNotification(NoticeConst.SC_CARDFORMATION_OPPREADY);
         if(this.myselfReady)
         {
            return;
         }
         mc = AssetManager.getMc("card.OpponentReady");
         mc.x = Core.stgW / 2;
         mc.y = (Core.stgH - mc.height) / 2;
         Core.mainView.addChild(mc);
         mc.addFrameScript(mc.totalFrames - 1,function readyHandler():*
         {
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
            mc = null;
         });
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).removeCallback("",this.opponentReadyHandler);
         super.onRemove();
      }
   }
}

