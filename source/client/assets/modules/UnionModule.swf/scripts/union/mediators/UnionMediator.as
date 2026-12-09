package union.mediators
{
   import game.data.MainData;
   import game.modules.union.commands.MemberInfoCommand;
   import game.modules.union.commands.UnionCommand;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import union.view.UnionNameChangeWin;
   import union.view.UnionWindow;
   
   public class UnionMediator extends Mediator
   {
      
      public static const NAME:String = "UnionMediator";
      
      private var unionWindos:UnionWindow;
      
      public function UnionMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.unionWindos = param1 as UnionWindow;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SET_UNIONLIST,NoticeConst.SET_UNIONAPPLYLIST,NoticeConst.SET_UNION_INFO_BYID,NoticeConst.CREATE_UNION_RESULT,NoticeConst.SET_APPLY_List,NoticeConst.SET_UNIONINFO,NoticeConst.UNION_UPDATEREQUEST,NoticeConst.SET_UNION_MEMBERLIST,NoticeConst.SET_BUYMEMBERNUM,NoticeConst.UNION_UPDATEMEMBER,NoticeConst.UNION_QUIT_RESULT,NoticeConst.UNION_APPLY_RESULT,NoticeConst.UNION_POSITION,NoticeConst.JOINUNION,NoticeConst.UNION_SET_JOB,NoticeConst.SC_GUILD_CONTRIBUTEGOLD,NoticeConst.QUIT_BYLEADER,NoticeConst.UNION_NAME_CHANGE,NoticeConst.SC_UNION_NAME_CHANGE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SET_UNIONLIST:
               this.unionWindos.setWorldUnionList(_loc2_.data,_loc2_.count);
               break;
            case NoticeConst.SET_UNIONAPPLYLIST:
               this.unionWindos.setApplyUnionList(_loc2_ as Array);
               break;
            case NoticeConst.SET_UNION_INFO_BYID:
               this.unionWindos.setUnionInfoByID(_loc2_);
               break;
            case NoticeConst.CREATE_UNION_RESULT:
               sendNotification(NoticeConst.GET_UNION_APPLY_LIST);
               this.unionWindos.createUnionResult();
               this.unionWindos.setActive(true);
               sendNotification(NoticeConst.GET_APPLY_LIST,[0,13]);
               sendNotification(NoticeConst.GET_UNIONINFO);
               sendNotification(NoticeConst.GET_UNION_MEMBERLIST,[0,8]);
               sendNotification(NoticeConst.CS_GUILD_GETMEMEBER);
               break;
            case NoticeConst.SET_APPLY_List:
               this.unionWindos.setApplyList(_loc2_.data as Array,_loc2_.count);
               break;
            case NoticeConst.SET_UNIONINFO:
               this.unionWindos.setUnionInfo(_loc2_);
               break;
            case NoticeConst.UNION_UPDATEREQUEST:
               this.unionWindos.updateRequest();
               break;
            case NoticeConst.SET_UNION_MEMBERLIST:
               this.unionWindos.updateMemberList(_loc2_.data,_loc2_.count);
               break;
            case NoticeConst.SET_BUYMEMBERNUM:
               this.unionWindos.updateMemberMax();
               break;
            case NoticeConst.UNION_UPDATEMEMBER:
               this.unionWindos.updateMember();
               break;
            case NoticeConst.UNION_QUIT_RESULT:
               this.unionWindos.setActive(false);
               sendNotification(NoticeConst.GET_UNION_APPLY_LIST);
               break;
            case NoticeConst.UNION_APPLY_RESULT:
               this.unionWindos.applyResult();
               break;
            case NoticeConst.UNION_POSITION:
               this.unionWindos.setPosition(int(_loc2_.role_type));
               this.unionWindos.setGoldDonate(_loc2_.last_gold_time);
               break;
            case NoticeConst.JOINUNION:
               sendNotification(NoticeConst.GET_UNION_APPLY_LIST);
               this.unionWindos.setActive(true);
               sendNotification(NoticeConst.GET_UNIONINFO);
               sendNotification(NoticeConst.GET_UNION_MEMBERLIST,[0,8]);
               sendNotification(NoticeConst.CS_GUILD_GETMEMEBER);
               break;
            case NoticeConst.UNION_SET_JOB:
               this.unionWindos.setPosition(int((_loc2_ as Array)[0]));
               break;
            case NoticeConst.SC_GUILD_CONTRIBUTEGOLD:
               this.unionWindos.updateMember();
               sendNotification(NoticeConst.GET_UNIONINFO);
               break;
            case NoticeConst.QUIT_BYLEADER:
               this.unionWindos.setActive(false);
               sendNotification(NoticeConst.GET_UNION_APPLY_LIST);
               break;
            case NoticeConst.UNION_NAME_CHANGE:
               sendNotification(NoticeConst.CS_UNION_NAME_CHANGE,_loc2_);
               break;
            case NoticeConst.SC_UNION_NAME_CHANGE:
               PopUpCenter.removePopUp(UnionNameChangeWin.NAME);
               this.unionWindos.unionNameRefresh(String(_loc2_));
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "]function");
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.GET_UNIONLIST,UnionCommand);
         facade.registerCommand(NoticeConst.GET_UNION_APPLY_LIST,UnionCommand);
         facade.registerCommand(NoticeConst.GET_UNION_INFO_BYID,UnionCommand);
         facade.registerCommand(NoticeConst.CREATE_UNION,UnionCommand);
         facade.registerCommand(NoticeConst.APPLY_UNION,UnionCommand);
         facade.registerCommand(NoticeConst.GET_APPLY_LIST,UnionCommand);
         facade.registerCommand(NoticeConst.GET_UNIONINFO,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_UPDATEPOST,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_UPDATESLOGAN,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_AGREE,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_REFUSE,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_BUYMEMBERNUM,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_BUY_EMBLEM,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_SETDEFAULTEMBLEM,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_KICKMEMBER,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_TRANSFER_LEADER,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_SET_VICE_LEADER,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_CANCEL_VICE_LEADER,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_QUIT,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_GETGUILDBYNAME,UnionCommand);
         facade.registerCommand(NoticeConst.CS_GUILD_GETMEMEBER,MemberInfoCommand);
         facade.registerCommand(NoticeConst.UNAPPLY_UNION,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_QUIT_BYLEADER,UnionCommand);
         facade.registerCommand(NoticeConst.UNION_IMPEACH,UnionCommand);
         facade.registerCommand(NoticeConst.RESETPASSWORD,UnionCommand);
         facade.registerCommand(NoticeConst.CS_UNION_NAME_CHANGE,UnionCommand);
         this.unionWindos.showHander = this.showHander;
      }
      
      private function showHander(param1:Object) : void
      {
         this.unionWindos.visible = false;
         this.unionWindos.setActive(false);
         if(MainData.getInstance().userData.guild_id != 0)
         {
            this.unionWindos.setActive(true);
            sendNotification(NoticeConst.CS_GUILD_GETMEMEBER);
            sendNotification(NoticeConst.GET_UNIONINFO);
            sendNotification(NoticeConst.GET_UNION_MEMBERLIST,[0,8]);
         }
         else
         {
            sendNotification(NoticeConst.GET_UNION_APPLY_LIST);
         }
         if(param1 != null)
         {
            if(param1.hasOwnProperty("indexID") && Boolean(param1.indexID))
            {
               this.unionWindos.refreshUnionSkillComp();
               this.unionWindos.setSelectIndex(int(param1.indexID));
            }
            else
            {
               this.unionWindos.setSelectIndex(2);
            }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.GET_UNIONLIST);
         facade.removeCommand(NoticeConst.GET_UNION_APPLY_LIST);
         facade.removeCommand(NoticeConst.GET_UNION_INFO_BYID);
         facade.removeCommand(NoticeConst.CREATE_UNION);
         facade.removeCommand(NoticeConst.APPLY_UNION);
         facade.removeCommand(NoticeConst.GET_APPLY_LIST);
         facade.removeCommand(NoticeConst.UNION_UPDATEPOST);
         facade.removeCommand(NoticeConst.UNION_UPDATESLOGAN);
         facade.removeCommand(NoticeConst.UNION_AGREE);
         facade.removeCommand(NoticeConst.UNION_REFUSE);
         facade.removeCommand(NoticeConst.GET_UNION_MEMBERLIST);
         facade.removeCommand(NoticeConst.UNION_BUYMEMBERNUM);
         facade.removeCommand(NoticeConst.UNION_BUY_EMBLEM);
         facade.removeCommand(NoticeConst.UNION_SETDEFAULTEMBLEM);
         facade.removeCommand(NoticeConst.UNION_KICKMEMBER);
         facade.removeCommand(NoticeConst.UNION_TRANSFER_LEADER);
         facade.removeCommand(NoticeConst.UNION_SET_VICE_LEADER);
         facade.removeCommand(NoticeConst.UNION_CANCEL_VICE_LEADER);
         facade.removeCommand(NoticeConst.UNION_QUIT);
         facade.removeCommand(NoticeConst.UNION_GETGUILDBYNAME);
         facade.removeCommand(NoticeConst.CS_GUILD_GETMEMEBER);
         facade.removeCommand(NoticeConst.UNAPPLY_UNION);
         facade.removeCommand(NoticeConst.UNION_QUIT_BYLEADER);
         facade.removeCommand(NoticeConst.UNION_IMPEACH);
         facade.removeCommand(NoticeConst.RESETPASSWORD);
         facade.removeCommand(NoticeConst.CS_UNION_NAME_CHANGE);
      }
   }
}

