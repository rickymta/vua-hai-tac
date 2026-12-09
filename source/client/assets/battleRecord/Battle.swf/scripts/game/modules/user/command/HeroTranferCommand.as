package game.modules.user.command
{
   import game.modules.user.model.HeroEquipItemProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public final class HeroTranferCommand extends SimpleCommand
   {
      
      public function HeroTranferCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:HeroEquipItemProxy = null;
         switch(param1.getName())
         {
            case NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO:
               _loc2_ = this.facade.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
               _loc2_.sendHeroTranfer(param1.getBody());
         }
      }
   }
}

