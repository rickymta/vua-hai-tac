package blacksmith.command
{
   import blacksmith.proxy.GemSmithProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GemSmithCommand extends SimpleCommand
   {
      
      public function GemSmithCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!facade.retrieveProxy(GemSmithProxy.NAME))
         {
            facade.registerProxy(new GemSmithProxy());
         }
         var _loc2_:GemSmithProxy = facade.retrieveProxy(GemSmithProxy.NAME) as GemSmithProxy;
         _loc2_.handNotice(param1.getName(),param1.getBody());
      }
   }
}

