package game.modules.world.view.tips
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.window.TipsWindow;
   import util.Globalization;
   
   public class MobilityTipsWindow extends TipsWindow
   {
      
      public function MobilityTipsWindow()
      {
         super(Globalization.getString("movetips.1"),Globalization.getString("movetips.2"));
         this.btn1.text = Globalization.getString("movetips.3");
         this.btn2.text = Globalization.getString("movetips.4");
         this.btn1.addEventListener(MouseEvent.CLICK,this.buyMobility);
         this.btn2.addEventListener(MouseEvent.CLICK,this.openVip);
      }
      
      private function buyMobility(param1:Event) : void
      {
         this.close();
         AppFacade.instance.sendNotification(NoticeConst.BUY_ACTION);
      }
      
      private function openVip(param1:Event) : void
      {
         this.close();
         AppFacade.instance.sendNotification(NoticeConst.ONLINE_GIVE_GOLD,false);
      }
   }
}

