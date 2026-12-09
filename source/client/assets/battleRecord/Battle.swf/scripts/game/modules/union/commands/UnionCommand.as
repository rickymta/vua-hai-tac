package game.modules.union.commands
{
   import game.modules.union.proxys.UnionProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UnionCommand extends SimpleCommand
   {
      
      public static const NAME:String = "UnionCommand";
      
      public function UnionCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         if(!AppFacade.instance.hasProxy(UnionProxy.NAME))
         {
            AppFacade.instance.registerProxy(new UnionProxy());
         }
         var _loc2_:UnionProxy = facade.retrieveProxy(UnionProxy.NAME) as UnionProxy;
         switch(param1.getName())
         {
            case NoticeConst.GET_UNIONLIST:
               _loc2_.getUnionList(param1.getBody() as Array);
               break;
            case NoticeConst.GET_UNION_APPLY_LIST:
               _loc2_.getApplyUnionList();
               break;
            case NoticeConst.GET_UNION_INFO_BYID:
               _loc2_.getUinonInfo(int(param1.getBody()));
               break;
            case NoticeConst.CREATE_UNION:
               _loc2_.createUnion(param1.getBody().toString());
               break;
            case NoticeConst.APPLY_UNION:
               _loc2_.applyUnion(int(param1.getBody()));
               break;
            case NoticeConst.GET_APPLY_LIST:
               _loc2_.applyList(param1.getBody() as Array);
               break;
            case NoticeConst.GET_UNIONINFO:
               _loc2_.getUnionInfo();
               break;
            case NoticeConst.UNION_UPDATEPOST:
               _loc2_.updatePost(param1.getBody().toString());
               break;
            case NoticeConst.UNION_UPDATESLOGAN:
               _loc2_.updateSlogan(param1.getBody().toString());
               break;
            case NoticeConst.UNION_AGREE:
               _loc2_.agree(int(param1.getBody()));
               break;
            case NoticeConst.UNION_REFUSE:
               _loc2_.refuse(int(param1.getBody()));
               break;
            case NoticeConst.GET_UNION_MEMBERLIST:
               _loc2_.getUnionMember(param1.getBody() as Array);
               break;
            case NoticeConst.UNION_BUYMEMBERNUM:
               _loc2_.buyMemberNum(int(param1.getBody()));
               break;
            case NoticeConst.UNION_BUY_EMBLEM:
               _loc2_.buyEmblem(int(param1.getBody()));
               break;
            case NoticeConst.UNION_SETDEFAULTEMBLEM:
               _loc2_.setDefaultEmblem(int(param1.getBody()));
               break;
            case NoticeConst.UNION_KICKMEMBER:
               _loc2_.kickMember(int(param1.getBody()));
               break;
            case NoticeConst.UNION_TRANSFER_LEADER:
               _loc2_.transferLeader(param1.getBody() as Array);
               break;
            case NoticeConst.UNION_CANCEL_VICE_LEADER:
               _loc2_.cancelViceLeader(int(param1.getBody()));
               break;
            case NoticeConst.UNION_SET_VICE_LEADER:
               _loc2_.setlViceLeader(int(param1.getBody()));
               break;
            case NoticeConst.UNION_QUIT:
               _loc2_.quit(param1.getBody().toString());
               break;
            case NoticeConst.UNION_GETGUILDBYNAME:
               _loc2_.getUnionByName(param1.getBody() as Array);
               break;
            case NoticeConst.UNAPPLY_UNION:
               _loc2_.unApplyUnion(int(param1.getBody()));
               break;
            case NoticeConst.UNION_QUIT_BYLEADER:
               _loc2_.quitUnionByLeader(param1.getBody().toString());
               break;
            case NoticeConst.UNION_IMPEACH:
               _loc2_.impeach();
               break;
            case NoticeConst.RESETPASSWORD:
               _loc2_.resetPassword(param1.getBody() as Array);
               break;
            case NoticeConst.CS_UNION_NAME_CHANGE:
               _loc3_ = param1.getBody();
               _loc4_ = int(_loc3_.type);
               _loc5_ = _loc3_.nName;
               _loc6_ = int(_loc3_.gNum);
               _loc2_.changeUnionName(_loc4_,_loc5_,_loc6_);
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
   }
}

