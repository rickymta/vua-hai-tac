package attackteam.mvc.mediator
{
   import attackteam.mvc.command.AttackTeamCommand;
   import attackteam.mvc.proxy.AttackTeamFormatProxy;
   import attackteam.mvc.view.AttackTeamFormationWindow;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AttackTeamFormationMediator extends PirateMediator
   {
      
      public static const NAME:String = "AttackTeamFormationMediator";
      
      public function AttackTeamFormationMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_ATTACKTEAMFORMATINFO);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_ATTACKTEAMFORMATINFO:
               _loc2_ = param1.getBody();
               _loc3_ = _loc2_.team;
               this.getView().setData(_loc3_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ATTACKTEAMFORMATINFO];
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerProxy(new AttackTeamFormatProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_ATTACKTEAMFORMATINFO,AttackTeamCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_ATTACKSAVETEAMFORMAT,AttackTeamCommand);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeProxy(AttackTeamFormatProxy.NAME);
         AppFacade.instance.removeCommand(NoticeConst.CS_ATTACKTEAMFORMATINFO);
         AppFacade.instance.removeCommand(NoticeConst.CS_ATTACKSAVETEAMFORMAT);
      }
      
      public function getView() : AttackTeamFormationWindow
      {
         return this.viewComponent as AttackTeamFormationWindow;
      }
   }
}

