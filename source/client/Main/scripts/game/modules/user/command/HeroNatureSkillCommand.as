package game.modules.user.command
{
   import game.modules.user.model.HeroNatureSkillProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HeroNatureSkillCommand extends SimpleCommand
   {
      
      public function HeroNatureSkillCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:HeroNatureSkillProxy = this.facade.retrieveProxy(HeroNatureSkillProxy.NAME) as HeroNatureSkillProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_HERO_NATURE_SKILL_TIMES:
               _loc2_.getFailTimes(int(param1.getBody()));
               break;
            case NoticeConst.CS_HERO_NATURE_SKILL_UP:
               _loc2_.heroUp(int(param1.getBody()));
         }
      }
   }
}

