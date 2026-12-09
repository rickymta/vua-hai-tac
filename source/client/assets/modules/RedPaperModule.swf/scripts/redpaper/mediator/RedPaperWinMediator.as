package redpaper.mediator
{
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import redpaper.command.RedPaperCommand;
   import redpaper.proxy.RedPaperProxy;
   import redpaper.view.RedPaperSendWin;
   import util.Globalization;
   
   public class RedPaperWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "RedPaperWinMediator";
      
      public function RedPaperWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.redPaperWin.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_REDPAPER_SENDWIN_INFO);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_REDPAPER_SENDWIN_INFO,NoticeConst.RED_PAPER_SELECTFRIEND,NoticeConst.REAMOVE_REDPAPER_FRIEND,NoticeConst.SC_SENDRED_PAPAER,NoticeConst.SC_REDPAPER_GOLDREWARD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_REDPAPER_SENDWIN_INFO:
               this.redPaperWin.updataSendUI(_loc2_);
               break;
            case NoticeConst.RED_PAPER_SELECTFRIEND:
               _loc3_ = int(this.redPaperWin.friendUidList.length);
               if(_loc3_ > this.redPaperWin.maxPaperNum)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("redPaper.39"),
                     "textFormat":TextFormatLib.red_12px
                  });
                  return;
               }
               _loc4_ = this.redPaperWin.friendUidList.indexOf(int(_loc2_.uId));
               if(this.redPaperWin.friendUidList.indexOf(int(_loc2_.uId)) == -1)
               {
                  this.redPaperWin.friendUidList.push(int(_loc2_.uId));
                  this.redPaperWin.sendFriendListArr.push(_loc2_);
                  this.redPaperWin.refreshAddFriendUI();
               }
               break;
            case NoticeConst.REAMOVE_REDPAPER_FRIEND:
               _loc5_ = this.redPaperWin.friendUidList.indexOf(int(_loc2_));
               this.redPaperWin.friendUidList.splice(_loc5_,1);
               this.redPaperWin.sendFriendListArr.splice(_loc5_,1);
               this.redPaperWin.refreshAddFriendUI();
               break;
            case NoticeConst.SC_SENDRED_PAPAER:
               this.redPaperWin.resetTxtInput();
               this.redPaperWin.sysRadio.isCheck = true;
               this.redPaperWin.sendChannelType = 1;
               this.redPaperWin.currentMaxGold -= int(_loc2_);
               this.redPaperWin.availLb.text = Globalization.getString("redPaper.23") + this.redPaperWin.currentMaxGold;
               break;
            case NoticeConst.SC_REDPAPER_GOLDREWARD:
               this.redPaperWin.btnMove(_loc2_);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_REDPAPER_SENDWIN_INFO,RedPaperCommand);
         facade.registerCommand(NoticeConst.CS_SENDRED_PAPAER,RedPaperCommand);
         facade.registerCommand(NoticeConst.CS_REDPAPER_GOLDREWARD,RedPaperCommand);
         facade.registerProxy(new RedPaperProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_REDPAPER_SENDWIN_INFO);
         facade.removeCommand(NoticeConst.CS_SENDRED_PAPAER);
         facade.removeCommand(NoticeConst.CS_REDPAPER_GOLDREWARD);
         facade.removeProxy(RedPaperProxy.NAME);
      }
      
      public function get redPaperWin() : RedPaperSendWin
      {
         return getViewComponent() as RedPaperSendWin;
      }
   }
}

