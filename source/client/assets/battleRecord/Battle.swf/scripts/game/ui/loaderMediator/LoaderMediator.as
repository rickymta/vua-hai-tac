package game.ui.loaderMediator
{
   import game.mvc.NoticeConst;
   import game.ui.uiloader.UIloader;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class LoaderMediator extends Mediator
   {
      
      public static const NAME:String = "LoaderMediator";
      
      private var _window:UIloader;
      
      public function LoaderMediator(param1:UIloader = null)
      {
         this._window = param1;
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.REMOVE_LOADING,NoticeConst.RE_LOADING,NoticeConst.VISIBLE_LOADING];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.REMOVE_LOADING:
               if(this._window != null)
               {
                  this._window.removeLoading();
                  this._window.dispose();
                  this._window.parent.removeChild(this._window);
                  this._window = null;
               }
               break;
            case NoticeConst.RE_LOADING:
               if(this._window != null)
               {
                  this._window.reLoading(_loc2_[0] as Array,_loc2_[1] as Function);
               }
               break;
            case NoticeConst.VISIBLE_LOADING:
               if(this._window != null)
               {
                  this._window.setVisible(_loc2_ as Boolean);
               }
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function~");
         }
      }
   }
}

