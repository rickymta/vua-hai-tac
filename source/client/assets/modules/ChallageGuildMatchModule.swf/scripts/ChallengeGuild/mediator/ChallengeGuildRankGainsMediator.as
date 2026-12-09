package ChallengeGuild.mediator
{
   import ChallengeGuild.command.ChallengeGuildGainsCommand;
   import ChallengeGuild.proxy.ChallengeGuildGainsProxy;
   import ChallengeGuild.view.ChallengeGuildRankGains;
   import game.data.PirateMediator;
   import game.manager.AssetManager;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class ChallengeGuildRankGainsMediator extends PirateMediator
   {
      
      public static const NAME:String = "ChallengeGuildRankGainsMediator";
      
      private var promotionData:Object;
      
      public function ChallengeGuildRankGainsMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         if(param1.hasOwnProperty("type") && param1.type == "team")
         {
            this.getView().setTitleImageData(AssetManager.getImgData("TeamChallengeIcon118"));
            this.getView().txt2.text = Globalization.getString("TeamChallengeModule.25");
            this.getView().initTeamDatas(param1.datas);
            return;
         }
         sendNotification(NoticeConst.CS_CHALLENGEWORSHIPMYGAINS);
         this.promotionData = param1;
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
               _loc2_ = param1.getBody();
               this.getView().showData(_loc2_,this.promotionData);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new ChallengeGuildGainsProxy());
         facade.registerCommand(NoticeConst.CS_CHALLENGEWORSHIPMYGAINS,ChallengeGuildGainsCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(ChallengeGuildGainsProxy.NAME);
         facade.removeCommand(NoticeConst.CS_CHALLENGEWORSHIPMYGAINS);
      }
      
      public function getView() : ChallengeGuildRankGains
      {
         return this.viewComponent as ChallengeGuildRankGains;
      }
   }
}

