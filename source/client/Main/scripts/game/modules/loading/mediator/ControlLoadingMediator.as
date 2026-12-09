package game.modules.loading.mediator
{
   import game.data.PirateMediator;
   import game.modules.loading.view.ControlLoading;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ControlLoadingMediator extends PirateMediator
   {
      
      public static const NAME:String = "ControlLoadingMediator";
      
      private var _window:ControlLoading;
      
      public function ControlLoadingMediator(param1:ControlLoading)
      {
         super(NAME);
         this._window = param1;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CONTROL_LOADING_START,NoticeConst.CONTROL_LOADING_END,NoticeConst.CONTROL_LOADING_CONTEXT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CONTROL_LOADING_START:
               this._window.start();
               break;
            case NoticeConst.CONTROL_LOADING_END:
               this._window.loaded();
               break;
            case NoticeConst.CONTROL_LOADING_CONTEXT:
               this._window.setContext(_loc2_ as Array);
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function~");
         }
      }
   }
}

