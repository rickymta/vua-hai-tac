package rank.mediators
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import rank.commands.RankCommand;
   import rank.proxys.RankProxy;
   import rank.view.RankWindow;
   
   public class RankMediator extends Mediator
   {
      
      public static const NAME:String = "RankMediator";
      
      private var _viewComponent:RankWindow;
      
      public function RankMediator(param1:RankWindow = null)
      {
         super(NAME);
         this._viewComponent = param1;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SET_RANK,NoticeConst.SC_SET_RANK_USERINFO,NoticeConst.SC_SET_RANK_MYRANK];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SET_RANK:
               this._viewComponent.setRankData(_loc2_ as Array);
               break;
            case NoticeConst.SC_SET_RANK_USERINFO:
               this._viewComponent.setRankUserInfo(_loc2_);
               break;
            case NoticeConst.SC_SET_RANK_MYRANK:
               this._viewComponent.setMyRank(_loc2_);
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(RankProxy.NAME))
         {
            facade.registerProxy(new RankProxy());
         }
         facade.registerCommand(NoticeConst.CS_GET_RANK,RankCommand);
         facade.registerCommand(NoticeConst.CS_GET_RANK_USERINFO,RankCommand);
         facade.registerCommand(NoticeConst.CS_GET_RANK_MYRANK,RankCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GET_RANK);
         facade.removeCommand(NoticeConst.CS_GET_RANK_USERINFO);
         facade.removeCommand(NoticeConst.CS_GET_RANK_MYRANK);
      }
   }
}

