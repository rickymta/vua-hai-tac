package user.mediator
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import user.commands.UnameChangeCommand;
   import user.view.UnameChangeWindow;
   import util.Globalization;
   
   public class UnameChangeMediator extends PirateMediator
   {
      
      public static const NAME:String = "UnameChangeMediator";
      
      public function UnameChangeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.unameWindow.confirmBtn.addEventListener(MouseEvent.CLICK,this.confirmHandler);
      }
      
      public function get unameWindow() : UnameChangeWindow
      {
         return viewComponent as UnameChangeWindow;
      }
      
      private function confirmHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().serviceChallengeData.id);
         var _loc3_:String = ServiceChallengeState.getQualifierProcessState(_loc2_);
         var _loc4_:String = ServiceChallengeState.getWhichChallengeState(_loc2_);
         if(_loc4_ == ServiceChallengeState.STATE_CROSSSERVICE)
         {
            if(_loc3_ == ServiceChallengeState.STATE_1)
            {
               this.showTips(Globalization.getString("changeName.11"),TextFormatLib.format_0xFF0000_14px);
               return;
            }
         }
         if(this.unameWindow.newNameTxt.text == "")
         {
            this.showTips(Globalization.getString("changeName.12"),TextFormatLib.format_0xFF0000_14px);
            return;
         }
         if(this.unameWindow.changeType == 1)
         {
            if(this.unameWindow.needCostNumPro > this.unameWindow.ownNumPro)
            {
               this.showTips(Globalization.getString("changeName.13"),TextFormatLib.format_0xFF0000_14px);
               return;
            }
         }
         else if(this.unameWindow.costNumGold > MainData.getInstance().userData.gold_num)
         {
            this.showTips(Globalization.getString("changeName.14"),TextFormatLib.format_0xFF0000_14px);
            return;
         }
         var _loc5_:String = StringUtil.substitute(Globalization.getString("changeName.22"),this.unameWindow.newNameTxt.text);
         PopUpCenter.confirmWin("    " + _loc5_,this.okFunction,null,0,true);
      }
      
      private function okFunction() : void
      {
         var _loc1_:int = this.unameWindow.changeType;
         var _loc2_:String = this.unameWindow.newNameTxt.text;
         var _loc3_:int = this.unameWindow.costNumGold;
         sendNotification(NoticeConst.CS_CHANGE_NAME,{
            "type":_loc1_,
            "nName":_loc2_,
            "gNum":_loc3_
         });
      }
      
      private function showTips(param1:String, param2:TextFormat) : void
      {
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":param1,
            "textFormat":param2
         });
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_CHANGE_NAME,UnameChangeCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_CHANGE_NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.OPEN_CHANGENAMEWINDOW,NoticeConst.CHANGE_NAME_BACK];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = null;
         switch(param1.getName())
         {
            case NoticeConst.OPEN_CHANGENAMEWINDOW:
               this.unameWindow.initUI();
               break;
            case NoticeConst.CHANGE_NAME_BACK:
               this.unameWindow.close();
               _loc2_ = Globalization.getString("changeName.15");
               this.showTips(_loc2_,TextFormatLib.format_0x00FF00_14px);
         }
      }
   }
}

