package crossTeamModule.TeamName.mvc
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class CreateTeamMediator extends PirateMediator
   {
      
      public static const NAME:String = "CreateTeamMediator";
      
      public function CreateTeamMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.unameWindow.confirmBtn.addEventListener(MouseEvent.CLICK,this.confirmHandler);
         this.unameWindow.cancelBtn.addEventListener(MouseEvent.CLICK,this.onCancelHandler);
      }
      
      public function get unameWindow() : CreateTeamWindow
      {
         return viewComponent as CreateTeamWindow;
      }
      
      private function onCancelHandler(param1:MouseEvent) : void
      {
         this.unameWindow.close();
      }
      
      private function confirmHandler(param1:MouseEvent) : void
      {
         if(this.unameWindow.newNameTxt.text == "")
         {
            this.showTips(Globalization.getString("crossServerTeam.26"),TextFormatLib.format_0xFF0000_14px);
            return;
         }
         var _loc2_:String = this.unameWindow.newNameTxt.text;
         var _loc3_:String = StringUtil.trim(_loc2_);
         if(_loc3_ == "")
         {
            this.showTips(Globalization.getString("crossServerTeam.26"),TextFormatLib.format_0xFF0000_14px);
            return;
         }
         var _loc4_:String = StringUtil.substitute(Globalization.getString("crossServerTeam.4"),this.unameWindow.newNameTxt.text);
         PopUpCenter.confirmWin("    " + _loc4_,this.okFunction,null,0,true);
      }
      
      private function okFunction() : void
      {
         var _loc1_:String = this.unameWindow.newNameTxt.text;
         sendNotification(NoticeConst.CREATE_CROSS_TEAM_NAME,_loc1_);
         this.unameWindow.close();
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

