package halloffame.command
{
   import game.mvc.NoticeConst;
   import halloffame.proxy.HallOfFameProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HallOfFameCommand extends SimpleCommand
   {
      
      public function HallOfFameCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         _loc2_ = param1.getBody();
         var _loc3_:HallOfFameProxy = this.facade.retrieveProxy(HallOfFameProxy.NAME) as HallOfFameProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_TOGET_HALLOFFAMEINFO:
               _loc4_ = int(_loc2_.typeId);
               _loc5_ = int(_loc2_.pageNum);
               _loc3_.getHallOfFameInfo(_loc4_,_loc5_);
               break;
            case NoticeConst.CS_HALLOFFAME_DETAILINFO:
               _loc6_ = int(_loc2_.pid);
               _loc7_ = int(_loc2_.server_id);
               _loc8_ = _loc2_.uname;
               _loc9_ = int(_loc2_.htid);
               _loc10_ = int(_loc2_.dressid);
               _loc3_.getHallOfFameDetailInfo(_loc6_,_loc7_,_loc8_,_loc9_,_loc10_);
         }
      }
   }
}

