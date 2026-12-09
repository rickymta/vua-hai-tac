package mmo.ui.control.consumeGuild
{
   import flash.events.MouseEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import util.Globalization;
   
   public class ConsumeGuildAction extends ConsumeGuildWindow
   {
      
      public function ConsumeGuildAction(param1:Function = null)
      {
         var _loc2_:String = Globalization.getString("movetips.1");
         var _loc3_:String = Globalization.getString("movetips.2");
         var _loc4_:String = Globalization.getString("movetips.3");
         var _loc5_:String = Globalization.getString("movetips.4");
         super(_loc2_,_loc3_,_loc4_,_loc5_,param1);
         this.guildBtn1.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this.guildBtn2.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case guildBtn1:
               this.guildHandler(NoticeConst.BUY_ACTION,null);
               break;
            case guildBtn2:
               this.guildHandler(NoticeConst.ONLINE_GIVE_GOLD,false);
         }
      }
      
      protected function guildHandler(param1:String, param2:Object) : void
      {
         AppFacade.instance.sendNotification(param1,param2);
         this.close();
      }
   }
}

