package dailySign.command
{
   import dailySign.proxy.SignProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class DaySignCommand extends SimpleCommand
   {
      
      public function DaySignCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SignProxy = facade.retrieveProxy(SignProxy.NAME) as SignProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_SIGN_PANEL_INIT:
               _loc2_.getSignInfo();
               break;
            case NoticeConst.CS_SIGN_DAY:
               _loc2_.getSign();
               break;
            case NoticeConst.CS_PLUS_SIGN:
               _loc2_.plusSign(_loc3_);
               break;
            case NoticeConst.CS_SIGN_REWARD:
               _loc2_.gainReward(_loc3_);
         }
      }
   }
}

