package elementSys.command
{
   import elementSys.proxy.ElementProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ElementCommand extends SimpleCommand
   {
      
      public function ElementCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:ElementProxy = this.facade.retrieveProxy(ElementProxy.NAME) as ElementProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_ELEMENTSYSTEM_INFO:
               _loc3_.getElementSysInfo();
         }
      }
   }
}

