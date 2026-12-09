package game.modules.user.command
{
   import game.modules.user.model.HeroEquipItemProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LeanNewSkillCommand extends SimpleCommand
   {
      
      public function LeanNewSkillCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:HeroEquipItemProxy = this.facade.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
         switch(param1.getName())
         {
            case NoticeConst.HERO_LEARN_NEW_SKILL:
               _loc2_.sendLearnRageSkillCommand(param1.getBody());
         }
      }
   }
}

