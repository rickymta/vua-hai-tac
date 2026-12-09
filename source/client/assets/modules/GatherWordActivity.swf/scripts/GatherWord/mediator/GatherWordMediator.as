package GatherWord.mediator
{
   import GatherWord.command.GatherWordCommand;
   import GatherWord.proxy.GatherWodrProxy;
   import GatherWord.view.GatherWordWindow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.ModelUtilities;
   
   public class GatherWordMediator extends Mediator
   {
      
      public static const NAME:String = "GatherWordMediator";
      
      public var costStr:String;
      
      public function GatherWordMediator(param1:* = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         var _loc2_:Array = ModelUtilities.timeStringToArray(param1.@opentime);
         var _loc3_:Array = ModelUtilities.timeStringToArray(param1.@endtime);
         this.getView().gatherState.txt.htmlText = param1.@descTitle + "\n" + param1.@descBody + "\n<p align=\"right\">" + param1.@descFooter + "</p>";
         this.getView().gatherState.setTime(param1.@timeInfo);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new GatherWodrProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_GATHERWORDACTIVITY,GatherWordCommand);
      }
      
      override public function onRemove() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GATHERWORDACTIVITY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_GATHERWORDACTIVITY:
               this.getView().refreshUI();
         }
      }
      
      public function getView() : GatherWordWindow
      {
         return this.viewComponent as GatherWordWindow;
      }
   }
}

