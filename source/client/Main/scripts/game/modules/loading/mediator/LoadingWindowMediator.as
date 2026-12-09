package game.modules.loading.mediator
{
   import game.data.PirateMediator;
   import game.modules.loading.view.LoadingWindow;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LoadingWindowMediator extends PirateMediator
   {
      
      public static const NAME:String = "LoadingWindowMediator";
      
      private var _window:LoadingWindow;
      
      public function LoadingWindowMediator(param1:LoadingWindow)
      {
         super(NAME);
         this._window = param1;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.LOADING_START,NoticeConst.LOADING_END,NoticeConst.LOADING_CONTEXT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.LOADING_START:
               this._window.start();
               break;
            case NoticeConst.LOADING_END:
               this._window.loaded();
               break;
            case NoticeConst.LOADING_CONTEXT:
               this._window.setContext(_loc2_ as Array);
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function~");
         }
      }
   }
}

