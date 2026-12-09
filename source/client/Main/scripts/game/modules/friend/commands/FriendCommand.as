package game.modules.friend.commands
{
   import game.data.MainData;
   import game.modules.friend.proxys.FriendProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class FriendCommand extends SimpleCommand
   {
      
      public static const NAME:String = "FriendCommand";
      
      public function FriendCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         if(!AppFacade.instance.hasProxy(FriendProxy.NAME))
         {
            AppFacade.instance.registerProxy(new FriendProxy());
         }
         var _loc2_:FriendProxy = this.facade.retrieveProxy(FriendProxy.NAME) as FriendProxy;
         switch(param1.getName())
         {
            case NoticeConst.ADD_BLACK:
               if(this.isExist(int(param1.getBody()),MainData.getInstance().friendData.blackList))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.alreadyBlack});
                  return;
               }
               if(int(param1.getBody()) == MainData.getInstance().userData.uid)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("activity.20")});
                  return;
               }
               _loc2_.addBlack(int(param1.getBody()));
               break;
            case NoticeConst.ADD_FRIEND:
               _loc3_ = {};
               _loc3_.name = String(param1.getBody());
               _loc3_.callBack = this.getIDByNameResult;
               AppFacade.instance.sendNotification(NoticeConst.CS_USER_GETUSERID,_loc3_);
               break;
            case NoticeConst.DELETE_FRIEND:
               _loc2_.deleteFriend(int(param1.getBody()));
               break;
            case NoticeConst.ADD_FRIEND_BYID:
               _loc4_ = int(param1.getBody());
               if(_loc4_ == 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.mingchengbucunzai});
               }
               else if(_loc4_ == MainData.getInstance().userData.uid)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.addYourSelfErr});
               }
               else
               {
                  if(this.isExist(_loc4_,MainData.getInstance().friendData.friendList))
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.alreadyFriend});
                     return;
                  }
                  _loc2_.addFriend(_loc4_);
               }
               break;
            case NoticeConst.GETORDERBYID:
               _loc5_ = param1.getBody() as Array;
               _loc2_.getorderByID(_loc5_[1],_loc5_[0]);
               break;
            case NoticeConst.FRIEND_RECOMMEND:
               _loc6_ = param1.getBody() as Array;
               _loc2_.getRecommend(_loc6_[0],_loc6_[1]);
               break;
            case NoticeConst.ADD_FRIENDBYRECOMMEND:
               _loc6_ = param1.getBody() as Array;
               _loc2_.addfriendbyrecommend(_loc6_);
               break;
            case NoticeConst.CS_GETFRIENDINFO:
               _loc2_.getFriendInfo();
         }
      }
      
      private function isExist(param1:int, param2:Array) : Boolean
      {
         var _loc3_:int = int(param2.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(param2[_loc4_].fuid == param1)
            {
               return true;
            }
            _loc4_ += 1;
         }
         return false;
      }
      
      private function getIDByNameResult(param1:int) : void
      {
         var _loc2_:FriendProxy = this.facade.retrieveProxy(FriendProxy.NAME) as FriendProxy;
         if(param1 == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.mingchengbucunzai});
         }
         else if(param1 == MainData.getInstance().userData.uid)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.addYourSelfErr});
         }
         else
         {
            if(this.isExist(param1,MainData.getInstance().friendData.friendList))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.alreadyFriend});
               return;
            }
            _loc2_.addFriend(param1);
         }
      }
   }
}

