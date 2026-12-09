package elves.mediators
{
   import elves.view.ElvesWindow;
   import game.modules.elves.commands.ElvesCommand;
   import game.modules.elves.proxys.ElvesProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ElvesMediator extends Mediator
   {
      
      public static const NAME:String = "ElvesMediator";
      
      private var _viewComponent:ElvesWindow;
      
      public function ElvesMediator(param1:ElvesWindow = null)
      {
         super(NAME);
         this._viewComponent = param1;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.ELVES_SETSTATE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.ELVES_SETSTATE:
               this._viewComponent.updatePanel();
               return;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function~");
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(ElvesProxy.NAME))
         {
            facade.registerProxy(new ElvesProxy());
         }
         facade.registerCommand(NoticeConst.ELVES_ICSTIME,ElvesCommand);
         facade.registerCommand(NoticeConst.ELVES_ICSTIME_ALL,ElvesCommand);
         facade.registerCommand(NoticeConst.ELVES_UPDATEMODEL,ElvesCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.ELVES_ICSTIME);
         facade.removeCommand(NoticeConst.ELVES_ICSTIME_ALL);
         facade.removeCommand(NoticeConst.ELVES_UPDATEMODEL);
      }
   }
}

