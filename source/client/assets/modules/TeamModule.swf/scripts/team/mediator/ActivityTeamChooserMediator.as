package team.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyTeam;
   import org.puremvc.as3.interfaces.INotification;
   import team.proxy.AbstractTeamChooserProxy;
   import team.proxy.ActivityTeamChooserProxy;
   import team.ui.ActivityTeamChooserWindow;
   import util.Globalization;
   
   public class ActivityTeamChooserMediator extends AbstractTeamChooserMediator
   {
      
      public static const NAME:String = "ActiveTeamChooserMediatro";
      
      public function ActivityTeamChooserMediator(param1:Object = null)
      {
         super(NAME,param1);
         var _loc2_:ActivityTeamChooserWindow = param1 as ActivityTeamChooserWindow;
         _loc2_.mopupBtn.addEventListener(MouseEvent.CLICK,this.onMopupBtn);
         _loc2_.goldAttackBtn.addEventListener(MouseEvent.CLICK,this.onGoldAttackBtn);
      }
      
      protected function onGoldAttackBtn(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_TEAM_START_BY_GOLD);
      }
      
      protected function onMopupBtn(param1:Event) : void
      {
         this.enterMopupTeamRoom();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_COPY_GETACTIVITYGROUPARMYDEFEATNUM];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ActivityTeamChooserProxy = facade.retrieveProxy(ActivityTeamChooserProxy.NAME) as ActivityTeamChooserProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_COPY_GETACTIVITYGROUPARMYDEFEATNUM:
               if(param1.getBody())
               {
                  if(int(param1.getBody()) == -1)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.32")});
                     teamChooserWindow.close();
                  }
               }
               else
               {
                  this.setContent(_loc2_.page);
                  teamChooserWindow.visible = true;
               }
         }
      }
      
      override protected function setContent(param1:uint) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:CopyTeam = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         super.setContent(param1);
         var _loc2_:ActivityTeamChooserProxy = facade.retrieveProxy(ActivityTeamChooserProxy.NAME) as ActivityTeamChooserProxy;
         _loc2_.lastOpenPage = param1;
         _loc2_.page = param1;
         teamChooserWindow.setPageNavPageCount(_loc2_.activityInfos.length);
         teamChooserWindow.setCopyList(_loc2_.activityInfos,param1);
         if(this.autoJoinTeamId != 0 && this.autoJoinRoomId != 0)
         {
            _loc3_ = false;
            _loc5_ = int(_loc2_.activityInfos.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc4_ = CopyManager.getCopyTeam(_loc2_.activityInfos[_loc6_].armyId);
               if(_loc4_.id == this.autoJoinRoomId)
               {
                  _loc3_ = true;
                  break;
               }
               _loc6_++;
            }
            if(!_loc3_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.80")});
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_ActivityTeamChooserWindow,ModuleParams.act_Close));
               MainData.getInstance().userData.autoJoinTeamLock = false;
               return;
            }
            sendNotification(NoticeConst.ENTER_TEAM_ROOM,{
               "roomID":autoJoinRoomId,
               "proxy":_loc2_,
               "autoJoinTeamId":autoJoinTeamId
            });
         }
      }
      
      override protected function showHandler(param1:Object) : void
      {
         super.showHandler(param1);
         this.proxy.page = Boolean(param1) && param1.hasOwnProperty("goLastOpenPage") ? this.proxy.lastOpenPage : 1;
         sendNotification(NoticeConst.CS_TEAM_GETACTIVITYGROUPARMYDEFEATNUM,{"autoJoinTeamId":this.autoJoinTeamId});
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function get proxy() : AbstractTeamChooserProxy
      {
         return facade.retrieveProxy(ActivityTeamChooserProxy.NAME) as AbstractTeamChooserProxy;
      }
      
      public function enterMopupTeamRoom() : void
      {
         var _loc1_:ModuleParams = new ModuleParams(ModuleName.module_mopup_Team,ModuleParams.act_Open);
         _loc1_.isCenter = true;
         _loc1_.data = {"isActivity":true};
         sendNotification(NoticeConst.HANDLE_MODULE,_loc1_);
      }
   }
}

