package gemExplore.command
{
   import gemExplore.proxy.GemExploreProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GemExploreCommand extends SimpleCommand
   {
      
      public function GemExploreCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!facade.hasProxy(GemExploreProxy.NAME))
         {
            facade.registerProxy(new GemExploreProxy());
         }
         var _loc2_:GemExploreProxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         _loc2_.handlerCommand(param1.getName(),param1.getBody());
      }
   }
}

