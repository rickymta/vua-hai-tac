package redpaper.mediator
{
   import game.data.*;
   import game.modules.friend.commands.*;
   import game.modules.friend.proxys.*;
   import game.mvc.*;
   import org.puremvc.as3.interfaces.*;
   import redpaper.command.GrapRedCommand;
   import redpaper.proxy.GrapRedProxy;
   import redpaper.view.GrapRedPaperWin;
   
   public class GrapRedPaperMediator extends PirateMediator
   {
      
      public static const NAME:String = "GrapRedPaperMediator";
      
      private var grapWin:GrapRedPaperWin;
      
      public function GrapRedPaperMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.grapWin = param1 as GrapRedPaperWin;
         this.grapWin.showHander = this.showWindow_Handler;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GETMY_REDPAPER_INFO];
      }
      
      private function showWindow_Handler(param1:Object = null) : void
      {
         this.grapWin._tabBar.selectedIndex = 0;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_GETMY_REDPAPER_INFO:
               _loc3_ = _loc2_.backData;
               _loc4_ = int(_loc2_.tab);
               this.grapWin.setPaperWin(_loc3_,_loc4_);
               return;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new GrapRedProxy());
         facade.registerCommand(NoticeConst.CS_GETMY_REDPAPER_INFO,GrapRedCommand);
         facade.registerCommand(NoticeConst.CS_SENDREDPAPER_AGAIN,GrapRedCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GETMY_REDPAPER_INFO);
         facade.removeCommand(NoticeConst.CS_SENDREDPAPER_AGAIN);
         facade.removeProxy(GrapRedProxy.NAME);
      }
   }
}

