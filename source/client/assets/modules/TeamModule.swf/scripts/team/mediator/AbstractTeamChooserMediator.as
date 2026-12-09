package team.mediator
{
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.mvc.NoticeConst;
   import team.events.CopyLegionEvent;
   import team.proxy.AbstractTeamChooserProxy;
   import team.ui.AbstractTeamChooserWindow;
   
   public class AbstractTeamChooserMediator extends PirateMediator
   {
      
      private var data:Object;
      
      protected var autoJoinTeamId:int = 0;
      
      protected var autoJoinRoomId:int = 0;
      
      public function AbstractTeamChooserMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         var _loc3_:AbstractTeamChooserWindow = param2 as AbstractTeamChooserWindow;
         _loc3_.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         _loc3_.addEventListener(CopyLegionEvent.ENTER_ROOM,this.onEnterRoom);
         _loc3_.showHander = this.showHandler;
         _loc3_.visible = false;
      }
      
      protected function onEnterRoom(param1:CopyLegionEvent) : void
      {
         sendNotification(NoticeConst.ENTER_TEAM_ROOM,{
            "roomID":param1.roomId,
            "proxy":this.proxy
         });
      }
      
      protected function showHandler(param1:Object) : void
      {
         this.data = param1;
         if(param1 == null || !param1.hasOwnProperty("autoJoinRoomId"))
         {
            (viewComponent as AbstractTeamChooserWindow).alpha = 1;
            (viewComponent as AbstractTeamChooserWindow).mouseChildren = true;
            (viewComponent as AbstractTeamChooserWindow).mouseEnabled = true;
         }
         else
         {
            this.autoJoinTeamId = param1.hasOwnProperty("autoJoinTeamId") ? int(param1.autoJoinTeamId) : 0;
            this.autoJoinRoomId = param1.autoJoinRoomId;
         }
      }
      
      public function get proxy() : AbstractTeamChooserProxy
      {
         throw new Error("this method must be overrided!");
      }
      
      protected function get teamChooserWindow() : AbstractTeamChooserWindow
      {
         return viewComponent as AbstractTeamChooserWindow;
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.setContent(param1.currentPage);
      }
      
      protected function setContent(param1:uint) : void
      {
         this.teamChooserWindow.copyLCui.pageNav.visible = true;
         this.teamChooserWindow.copyLCui.pageNav.currentPage = param1;
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

