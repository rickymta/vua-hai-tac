package teamguildchallenge.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import teamguildchallenge.proxy.TeamGuildChallengeProxy;
   import teamguildchallenge.view.TeamChallengeChangeOrderWindow;
   
   public class TeamChallengeChangeOrderMediator extends PirateMediator
   {
      
      public static const NAME:String = "teamguildchallenge.mediator.TeamChallengeChangeOrderMediator";
      
      private var _ui:TeamChallengeChangeOrderWindow;
      
      private var users:Array;
      
      public function TeamChallengeChangeOrderMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._ui = param1 as TeamChallengeChangeOrderWindow;
         this._ui.showHander = this.showHander;
         this._ui.addEventListener("onTeamChallengeChangeOrder",this.onChange);
         this._ui.btn.addEventListener(MouseEvent.CLICK,this.onClick);
         this._ui.cancleBtn.addEventListener(MouseEvent.CLICK,this.onCancle);
      }
      
      protected function onCancle(param1:MouseEvent) : void
      {
         this._ui.close();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_TEAM_GUILDWAR_CHANGE_ORDER,this.users);
      }
      
      protected function onChange(param1:Event) : void
      {
      }
      
      private function showHander(param1:Object = null) : void
      {
         var _loc2_:* = undefined;
         this.users = [];
         for each(_loc2_ in this.proxy.users)
         {
            this.users.push(_loc2_);
         }
         this.proxy.usersForOprate = this.users;
         this._ui.list.clearAll();
         this._ui.list.addItems(this.users);
      }
      
      public function get proxy() : TeamGuildChallengeProxy
      {
         return facade.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_TEAM_GUILDWAR_CHANGE_ORDER];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:TeamGuildChallengeProxy = facade.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.RE_TEAM_GUILDWAR_CHANGE_ORDER:
               this._ui.close();
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this._ui = null;
      }
   }
}

