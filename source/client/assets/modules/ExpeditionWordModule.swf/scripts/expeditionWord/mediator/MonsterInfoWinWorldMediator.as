package expeditionWord.mediator
{
   import expeditionWord.command.ExpeditionWordCommand;
   import expeditionWord.proxy.ExpeditionWordProxy;
   import expeditionWord.view.MonsterInfoWinWorld;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MonsterInfoWinWorldMediator extends PirateMediator
   {
      
      public static const NAME:String = "MonsterInfoWinWorldMediator";
      
      private var formatObj:Object = [];
      
      private var level:int;
      
      private var myHeroInfo:Object;
      
      public function MonsterInfoWinWorldMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.comp().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         this.level = int(param1.bigLevel);
         var _loc2_:Object = param1.data;
         this.formatObj = _loc2_.myFormation;
         this.myHeroInfo = _loc2_.myBatInfo;
         this.comp().setLeftHeroFormationInfo(this.formatObj,this.myHeroInfo);
         this.comp().setBossHeroFormationInfo(_loc2_.armyFormation,_loc2_.armyName,_loc2_.armyFightForce,this.level,_loc2_.retry,_loc2_.challenge);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CS_EXPEDITIONWORLDFORMAT,NoticeConst.SC_CHANGFORMATHEROS,NoticeConst.CS_STARTPKWORLDTION,NoticeConst.CLOSE_MONSTER_INFOWIN_WORLD_WIN];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.CS_EXPEDITIONWORLDFORMAT:
               _loc2_ = param1.getBody();
               this.formatObj[_loc2_[1]] = _loc2_[2];
               this.formatObj[_loc2_[3]] = _loc2_[0];
               sendNotification(NoticeConst.CS_CHANGFORMATHEROS,this.formatObj);
               break;
            case NoticeConst.SC_CHANGFORMATHEROS:
               _loc2_ = param1.getBody();
               this.comp().setLeftHeroFormationInfo(this.formatObj,this.myHeroInfo);
               break;
            case NoticeConst.CLOSE_MONSTER_INFOWIN_WORLD_WIN:
               this.comp().close();
         }
      }
      
      override public function onRemove() : void
      {
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new ExpeditionWordProxy());
         facade.registerCommand(NoticeConst.CS_CHANGFORMATHEROS,ExpeditionWordCommand);
         facade.registerCommand(NoticeConst.CS_STARTPKWORLDTION,ExpeditionWordCommand);
      }
      
      public function comp() : MonsterInfoWinWorld
      {
         return this.viewComponent as MonsterInfoWinWorld;
      }
   }
}

