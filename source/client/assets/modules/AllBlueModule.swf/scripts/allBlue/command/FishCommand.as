package allBlue.command
{
   import allBlue.proxy.MyFishProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FishCommand extends SimpleCommand
   {
      
      public function FishCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:MyFishProxy = facade.retrieveProxy(MyFishProxy.NAME) as MyFishProxy;
         _loc3_.handlerCommand(param1.getName(),_loc2_);
      }
   }
}

