package game.modules.mail.commands
{
   import game.data.MainData;
   import game.modules.mail.proxys.MailProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class MailCommand extends SimpleCommand
   {
      
      public static const NAME:String = "MailCommand";
      
      private var notiArr:Array;
      
      public function MailCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         if(!AppFacade.instance.hasProxy(MailProxy.NAME))
         {
            AppFacade.instance.registerProxy(new MailProxy());
         }
         var _loc2_:MailProxy = facade.retrieveProxy(MailProxy.NAME) as MailProxy;
         switch(param1.getName())
         {
            case NoticeConst.MAIL_SEND_MAIL:
               this.notiArr = param1.getBody() as Array;
               _loc3_ = {};
               _loc3_.name = this.notiArr[0];
               _loc3_.callBack = this.getIDByNameResult;
               AppFacade.instance.sendNotification(NoticeConst.CS_USER_GETUSERID,_loc3_);
               break;
            case NoticeConst.GET_MAILBOXLIST:
               _loc2_.getMailBoxList(param1.getBody() as Array);
               break;
            case NoticeConst.DELETE_MAIL_BOX:
               _loc2_.deleteMailBox(int(param1.getBody()));
               break;
            case NoticeConst.DELETE_MAIL:
               _loc2_.deleteMail(int(param1.getBody()));
               break;
            case NoticeConst.READ_MAIL:
               _loc2_.readMail(int(param1.getBody()));
               break;
            case NoticeConst.GET_MAILGOODS:
               _loc2_.getMailGoods(param1.getBody() as Array);
               break;
            case NoticeConst.GET_ALL_MAILGOODS:
               _loc2_.getMailAllGoods(param1.getBody() as Array);
         }
      }
      
      private function getIDByNameResult(param1:int) : void
      {
         if(!AppFacade.instance.hasProxy(MailProxy.NAME))
         {
            AppFacade.instance.registerProxy(new MailProxy());
         }
         var _loc2_:MailProxy = facade.retrieveProxy(MailProxy.NAME) as MailProxy;
         if(param1 == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("mail.31")});
            return;
         }
         if(param1 == MainData.getInstance().userData.uid)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("mail.32")});
            return;
         }
         this.notiArr[0] = param1;
         _loc2_.sendMail(this.notiArr);
      }
      
      private function sendMailResult(param1:*) : void
      {
         this.sendNotification(NoticeConst.SC_SEND_MAIL,param1);
      }
   }
}

