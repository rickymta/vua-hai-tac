package game.modules.mail.proxys
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class MailProxy extends Proxy
   {
      
      public static const NAME:String = "MailProxy";
      
      private var mailID:int;
      
      public function MailProxy()
      {
         super(NAME);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_NEWMAIL,this.newMailResult);
      }
      
      private function newMailResult(param1:SocketDataEvent) : void
      {
         this.sendNotification(NoticeConst.SET_NEWMAIL);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.newMail});
      }
      
      public function sendMail(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_SENDMAIL,this.sendMailResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.SC_SENDMAIL,new SocketCallback(NetConst.SC_SENDMAIL),param1[0],param1[1],param1[2]);
      }
      
      private function sendMailResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("send mail error !");
         }
         this.sendNotification(NoticeConst.SC_SEND_MAIL,param1.data);
      }
      
      public function getMailBoxList(param1:Array) : void
      {
         if(param1[0] == 0)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_MAILBOX_LIST,this.getMailBoxListResult);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_MAILBOX_LIST,new SocketCallback(NetConst.CS_GET_MAILBOX_LIST),param1[1],param1[2]);
         }
         else if(param1[0] == 1)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_PLAYER_LIST,this.getMailBoxListResult);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_PLAYER_LIST,new SocketCallback(NetConst.CS_GET_PLAYER_LIST),param1[1],param1[2]);
         }
         else if(param1[0] == 2)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_BATTLE_LIST,this.getMailBoxListResult);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BATTLE_LIST,new SocketCallback(NetConst.CS_GET_BATTLE_LIST),param1[1],param1[2]);
         }
         else if(param1[0] == 3)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_SYS_LIST,this.getMailBoxListResult);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_SYS_LIST,new SocketCallback(NetConst.CS_GET_SYS_LIST),param1[1],param1[2]);
         }
         else if(param1[0] == 4)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_SYS_ITEM_LIST,this.getMailBoxListResult);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_SYS_ITEM_LIST,new SocketCallback(NetConst.CS_GET_SYS_ITEM_LIST),param1[1],param1[2]);
         }
      }
      
      private function getMailBoxListResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get mail list error!");
         }
         sendNotification(NoticeConst.SET_MAILBOXLIST,param1.data);
      }
      
      public function deleteMailBox(param1:int) : void
      {
         switch(param1)
         {
            case 1:
               BabelTimeSocket.getInstance().regCallback(NetConst.CS_DELETE_MAIL_BOX,this.deleteMailBoxResult);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DELETE_MAIL_BOX,new SocketCallback(NetConst.CS_DELETE_MAIL_BOX));
               break;
            case 2:
               BabelTimeSocket.getInstance().regCallback(NetConst.CS_DELETE_MAIL_PLAYER,this.deleteMailBoxResult);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DELETE_MAIL_PLAYER,new SocketCallback(NetConst.CS_DELETE_MAIL_PLAYER));
               break;
            case 3:
               BabelTimeSocket.getInstance().regCallback(NetConst.CS_DELETE_MAIL_BATTLE,this.deleteMailBoxResult);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DELETE_MAIL_BATTLE,new SocketCallback(NetConst.CS_DELETE_MAIL_BATTLE));
               break;
            case 4:
               BabelTimeSocket.getInstance().regCallback(NetConst.CS_DELETE_MAIL_SYSTEM,this.deleteMailBoxResult);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DELETE_MAIL_SYSTEM,new SocketCallback(NetConst.CS_DELETE_MAIL_SYSTEM));
         }
      }
      
      private function deleteMailBoxResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("delete mail error !");
         }
         this.sendNotification(NoticeConst.SC_DELETE_MAIL);
      }
      
      public function deleteMail(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_DELETE_MAIL,this.deleteMailResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DELETE_MAIL,new SocketCallback(NetConst.CS_DELETE_MAIL),param1);
      }
      
      private function deleteMailResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("delete mail error !");
         }
         this.sendNotification(NoticeConst.SC_DELETE_MAIL);
      }
      
      public function readMail(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_READ_MAIL,this.readMailResult);
         this.mailID = param1;
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_READ_MAIL,new SocketCallback(NetConst.CS_READ_MAIL),param1);
      }
      
      private function readMailResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("read mail error !");
         }
         param1.data.mailID = this.mailID;
         this.sendNotification(NoticeConst.SET_MAILINFO,param1.data);
      }
      
      public function getMailGoods(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_MAIL_GOODS,this.getMailGoodsResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_MAIL_GOODS,new SocketCallback(NetConst.CS_GET_MAIL_GOODS,[param1[1]]),param1[0],param1[1]);
      }
      
      public function getMailAllGoods(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_MAIL_ALL_GOODS,this.getMailGoodsResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_MAIL_ALL_GOODS,new SocketCallback(NetConst.CS_GET_MAIL_ALL_GOODS,param1[1]),param1[0],param1[1]);
      }
      
      private function getMailGoodsResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get mial goods error !");
         }
         if(param1.data.fetch_success)
         {
            this.sendNotification(NoticeConst.SET_MAILGOODS,[param1.data,param1.callbackParames]);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("mail.33")});
            this.sendNotification(NoticeConst.SET_MAILGOODS,null);
         }
      }
   }
}

