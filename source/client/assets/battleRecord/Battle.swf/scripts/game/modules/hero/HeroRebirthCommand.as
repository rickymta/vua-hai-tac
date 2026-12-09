package game.modules.hero
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HeroRebirthCommand extends SimpleCommand
   {
      
      public function HeroRebirthCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody());
         var _loc3_:HeroInfoProxy = facade.retrieveProxy(HeroInfoProxy.NAME) as HeroInfoProxy;
         _loc3_.heroRebirth(_loc2_);
      }
   }
}

