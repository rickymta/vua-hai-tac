package matchBall.command
{
   import game.mvc.NoticeConst;
   import matchBall.proxy.MatchBallProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MatchBallCommand extends SimpleCommand
   {
      
      public function MatchBallCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc2_ = param1.getBody();
         var _loc3_:MatchBallProxy = this.facade.retrieveProxy(MatchBallProxy.NAME) as MatchBallProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_EXCHANGE_BALL:
               _loc3_.exchangeBall(_loc2_.itid,_loc2_.itNum);
               break;
            case NoticeConst.CS_GET_MATCH_BALL_INFO:
               _loc3_.getMatchBallInfo();
               break;
            case NoticeConst.CS_TO_MOVE_MATCH_BALL:
               _loc3_.moveBall(_loc2_.findex,_loc2_.sindex);
               break;
            case NoticeConst.CS_TO_ENDCUR_MATCHGAME:
               _loc3_.burnBall(_loc2_);
               break;
            case NoticeConst.CS_FRESHELEMENT_BALLGAME:
               _loc4_ = int(_loc2_.type);
               _loc5_ = int(_loc2_.cost);
               _loc3_.refreshBall(_loc4_,_loc5_);
         }
      }
   }
}

