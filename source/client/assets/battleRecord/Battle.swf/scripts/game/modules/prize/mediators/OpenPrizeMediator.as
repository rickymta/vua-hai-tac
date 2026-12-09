package game.modules.prize.mediators
{
   import game.modules.prize.commands.OpenPrizeCommand;
   import game.modules.prize.proxys.OpenPrizeProxy;
   import game.modules.prize.view.OpenPrizeWindow;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class OpenPrizeMediator extends Mediator
   {
      
      public static const NAME:String = "OpenPrizeMediator";
      
      public var _viewComponent:OpenPrizeWindow;
      
      public function OpenPrizeMediator(param1:OpenPrizeWindow)
      {
         super(NAME);
         this._viewComponent = param1;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SET_PRIZE_STATUS:
               this._viewComponent.setPrizeCount(_loc2_);
               return;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SET_PRIZE_STATUS];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.GET_PRIZE_STATUS,OpenPrizeCommand);
         facade.registerCommand(NoticeConst.FETCH_PRIZE,OpenPrizeCommand);
         facade.registerProxy(new OpenPrizeProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.GET_PRIZE_STATUS);
         facade.removeCommand(NoticeConst.FETCH_PRIZE);
         facade.removeProxy(OpenPrizeProxy.NAME);
      }
   }
}

