package rank.commands
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import rank.proxys.RankProxy;
   
   public class RankCommand extends SimpleCommand
   {
      
      public static const NAME:String = "RankCommand";
      
      public function RankCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!AppFacade.instance.hasProxy(RankProxy.NAME))
         {
            AppFacade.instance.registerProxy(new RankProxy());
         }
         var _loc2_:RankProxy = facade.retrieveProxy(RankProxy.NAME) as RankProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_RANK:
               _loc2_.getRank(int(_loc3_[0]),int(_loc3_[1]),int(_loc3_[2]));
               break;
            case NoticeConst.CS_GET_RANK_USERINFO:
               _loc2_.getUserInfo(int(_loc3_));
               break;
            case NoticeConst.CS_GET_RANK_MYRANK:
               _loc2_.getMyRank(int(_loc3_));
               break;
            default:
               throw new Error("don\'t found [" + param1.getName()) + "] function";
         }
      }
   }
}

