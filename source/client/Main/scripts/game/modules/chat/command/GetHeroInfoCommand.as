package game.modules.chat.command
{
   import game.modules.chat.proxy.GetHeroInfoProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GetHeroInfoCommand extends SimpleCommand
   {
      
      public function GetHeroInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GetHeroInfoProxy = facade.retrieveProxy(GetHeroInfoProxy.NAME) as GetHeroInfoProxy;
         var _loc3_:Array = param1.getBody() as Array;
         _loc2_.getHeroInfo(_loc3_[1],_loc3_[0]);
      }
   }
}

