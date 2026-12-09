package union.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import union.proxy.UnionTechProxy;
   
   public class UnionTechCommand extends SimpleCommand
   {
      
      public function UnionTechCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Object = null;
         var _loc2_:UnionTechProxy = this.facade.retrieveProxy(UnionTechProxy.NAME) as UnionTechProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_UNIONTECHINFO:
               _loc2_.getUnionTechInfo();
               break;
            case NoticeConst.CS_UNIONTECH_LVLUP:
               _loc3_ = param1.getBody() as Array;
               _loc2_.unionTechLvUp(_loc3_[0],_loc3_[1]);
               break;
            case NoticeConst.CS_BUY_UNIONSKILL_POINT:
               _loc4_ = param1.getBody();
               _loc2_.buyUnionTechPt(_loc4_.type,_loc4_.num,_loc4_.addPt);
               break;
            case NoticeConst.CS_GET_BUYPOINTUNION_INFO:
               _loc2_.getUnionSkillPt();
         }
      }
   }
}

