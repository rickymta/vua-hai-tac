package objectInfo.mvc.mediator
{
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.mvc.NoticeConst;
   import objectInfo.mvc.view.SeeObjectInfoWin;
   import objectInfo.mvc.view.SeeUserInfoPanel;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SeeObjectInfoMediator extends Mediator
   {
      
      public static const NAME:String = "objectInfo.mvc.mediator.UserInfoMediator";
      
      public function SeeObjectInfoMediator(param1:Object = null)
      {
         super(NAME,param1);
         SeeObjectInfoWin(param1).showHander = this.showHandler;
         SeeUserInfoPanel(param1.userPane).addEventListener(SeeUserInfoPanel.ADDFRIEND,this.addFriendHandler);
         SeeUserInfoPanel(param1.userPane).addEventListener(SeeUserInfoPanel.ADDSHIELD,this.addShieldHandler);
         SeeUserInfoPanel(param1.userPane).addEventListener(SeeUserInfoPanel.SENDCHAT,this.sendChatHandler);
         SeeUserInfoPanel(param1.userPane).addEventListener(SeeUserInfoPanel.SEE_GUILDINFO,this.seeGuildInfoHandler);
      }
      
      protected function seeGuildInfoHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_GUILD_GETGUILDINFOBYID,param1.data);
      }
      
      private function showHandler(param1:Object) : void
      {
         if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step8))
         {
            SeeUserInfoPanel(viewComponent.userPane).userInfoMC.btn_addFriend.visible = false;
            SeeUserInfoPanel(viewComponent.userPane).userInfoMC.btn_shield.visible = false;
         }
         else
         {
            SeeUserInfoPanel(viewComponent.userPane).userInfoMC.btn_addFriend.visible = true;
            SeeUserInfoPanel(viewComponent.userPane).userInfoMC.btn_shield.visible = true;
         }
      }
      
      private function sendChatHandler(param1:DataEvent) : void
      {
         var _loc2_:String = param1.data.split("_")[0];
         var _loc3_:String = param1.data.split("_")[1];
         sendNotification(NoticeConst.CHAT_PRIVATECHAT,[_loc2_,_loc3_]);
      }
      
      private function addShieldHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.ADD_BLACK,param1.data);
      }
      
      private function addFriendHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.ADD_FRIEND_BYID,param1.data);
      }
   }
}

