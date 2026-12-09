package mail.mediators
{
   import game.modules.mail.commands.*;
   import game.modules.mail.proxys.*;
   import game.mvc.*;
   import mail.view.*;
   import org.puremvc.as3.interfaces.*;
   import org.puremvc.as3.patterns.mediator.*;
   
   public class MailMediator extends Mediator
   {
      
      public static const NAME:String = "MailMediator";
      
      public function MailMediator(param1:Object = null)
      {
         super(NAME,viewComponent);
         this.viewComponent = param1;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SEND_MAIL,NoticeConst.SET_MAILBOXLIST,NoticeConst.SC_DELETE_MAIL,NoticeConst.SET_MAILINFO,NoticeConst.SET_MAILGOODS,NoticeConst.SET_MAILFRIEND,NoticeConst.SET_MAILUNIONMEMBER,NoticeConst.SET_NEWMAIL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SEND_MAIL:
               (viewComponent as MailWindow).sendResult(_loc2_);
               break;
            case NoticeConst.SET_MAILBOXLIST:
               (viewComponent as MailWindow).setMailList(_loc2_.list as Array,_loc2_.mail_number,_loc2_.lifetime);
               break;
            case NoticeConst.SC_DELETE_MAIL:
               (viewComponent as MailWindow).deletedMail();
               break;
            case NoticeConst.SET_MAILINFO:
               (viewComponent as MailWindow).setMailInfo(_loc2_);
               break;
            case NoticeConst.SET_MAILGOODS:
               (viewComponent as MailWindow).readMail(_loc2_);
               break;
            case NoticeConst.SET_MAILUNIONMEMBER:
               (viewComponent as MailWindow).setUnionMember(_loc2_);
               break;
            case NoticeConst.SET_NEWMAIL:
               (viewComponent as MailWindow).setNewMail();
               break;
            case NoticeConst.SET_MAILFRIEND:
               (viewComponent as MailWindow).setFriends();
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function~");
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(MailProxy.NAME))
         {
            facade.registerProxy(new MailProxy());
         }
         facade.registerCommand(NoticeConst.MAIL_SEND_MAIL,MailCommand);
         facade.registerCommand(NoticeConst.DELETE_MAIL_BOX,MailCommand);
         facade.registerCommand(NoticeConst.GET_MAILBOXLIST,MailCommand);
         facade.registerCommand(NoticeConst.DELETE_MAIL,MailCommand);
         facade.registerCommand(NoticeConst.READ_MAIL,MailCommand);
         facade.registerCommand(NoticeConst.GET_MAILGOODS,MailCommand);
         facade.registerCommand(NoticeConst.GET_ALL_MAILGOODS,MailCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.MAIL_SEND_MAIL);
         facade.removeCommand(NoticeConst.DELETE_MAIL_BOX);
         facade.removeCommand(NoticeConst.GET_MAILBOXLIST);
         facade.removeCommand(NoticeConst.DELETE_MAIL);
         facade.removeCommand(NoticeConst.READ_MAIL);
         facade.removeCommand(NoticeConst.GET_MAILGOODS);
         facade.removeCommand(NoticeConst.GET_ALL_MAILGOODS);
      }
   }
}

