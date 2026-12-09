package game.modules.world.mediator
{
   import game.data.PirateMediator;
   import game.modules.world.view.QuarryInfoWindow;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class QuarryInfoWindowMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.world.mediator.QuarryInfoWindowMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      public function QuarryInfoWindowMediator(param1:QuarryInfoWindow)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.PORT_EXTEND_RESOURCE_TIME_BY_GOLD_OK];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.PORT_EXTEND_RESOURCE_TIME_BY_GOLD_OK:
               if(Boolean(this.comp) && this.comp.isShow)
               {
                  this.comp.btnProlong.visible = false;
                  this.comp.timers.nextTime += param1.getBody()[0];
                  this.comp.close();
               }
         }
      }
      
      public function get comp() : QuarryInfoWindow
      {
         return viewComponent as QuarryInfoWindow;
      }
   }
}

