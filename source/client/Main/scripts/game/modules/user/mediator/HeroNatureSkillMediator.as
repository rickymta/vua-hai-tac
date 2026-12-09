package game.modules.user.mediator
{
   import game.data.PirateMediator;
   import game.modules.user.command.HeroNatureSkillCommand;
   import game.modules.user.model.HeroNatureSkillProxy;
   import game.modules.user.view.HeroNatureSkillWin;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HeroNatureSkillMediator extends PirateMediator
   {
      
      public static const NAME:String = "HeroNatureSkillMediator";
      
      public function HeroNatureSkillMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_HERO_NATURE_SKILL_TIMES,param1.heroId);
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerProxy(new HeroNatureSkillProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_HERO_NATURE_SKILL_TIMES,HeroNatureSkillCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_HERO_NATURE_SKILL_UP,HeroNatureSkillCommand);
      }
      
      override public function onRemove() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_HERO_NATURE_SKILL_TIMES,NoticeConst.SC_HERO_NATURE_SKILL_UP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_HERO_NATURE_SKILL_TIMES:
               this.getView().setSucc(_loc2_.failcount);
               break;
            case NoticeConst.SC_HERO_NATURE_SKILL_UP:
               this.getView().upDateHeroData(_loc2_.newlevel);
               this.getView().setSucc(_loc2_.failcount);
         }
      }
      
      public function getView() : HeroNatureSkillWin
      {
         return this.viewComponent as HeroNatureSkillWin;
      }
   }
}

