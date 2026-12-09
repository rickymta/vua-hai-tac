package ChallengeGuild.mediator
{
   import ChallengeGuild.command.ChallengeGuildGainsCommand;
   import ChallengeGuild.proxy.ChallengeGuildGainsProxy;
   import ChallengeGuild.view.ChallengeGuildGains;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChallengeGuildGainsMediator extends PirateMediator
   {
      
      public static const NAME:String = "ChallengeGuildGainsMediator";
      
      public function ChallengeGuildGainsMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_CHALLENGEWORSHIPMYGAINS);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CHALLENGEWORSHIPMYGAINS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_CHALLENGEWORSHIPMYGAINS:
               _loc2_ = param1.getBody() as Object;
               this.getView().showData(_loc2_);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new ChallengeGuildGainsProxy());
         facade.registerCommand(NoticeConst.CS_CHALLENGEWORSHIPMYGAINS,ChallengeGuildGainsCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator(ChallengeGuildGainsProxy.NAME);
         facade.removeCommand(NoticeConst.CS_CHALLENGEWORSHIPMYGAINS);
      }
      
      public function getView() : ChallengeGuildGains
      {
         return this.viewComponent as ChallengeGuildGains;
      }
   }
}

