package game.modules.user.command
{
   import game.modules.user.model.HeroEquipItemProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EquipNewSkillCommand extends SimpleCommand
   {
      
      public function EquipNewSkillCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:HeroEquipItemProxy = this.facade.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
         switch(param1.getName())
         {
            case NoticeConst.HERO_LEARN_EQUIP_SKILL:
               _loc2_.sendEquipRageSkillCommand(param1.getBody());
         }
      }
   }
}

