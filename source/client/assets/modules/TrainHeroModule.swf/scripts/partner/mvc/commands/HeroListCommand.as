package partner.mvc.commands
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import partner.mvc.proxy.HeroListProxy;
   
   public class HeroListCommand extends SimpleCommand
   {
      
      public function HeroListCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:HeroListProxy = facade.retrieveProxy(HeroListProxy.NAME) as HeroListProxy;
         _loc3_.trainingHero(_loc2_.hid,_loc2_.model,_loc2_.time);
      }
   }
}

