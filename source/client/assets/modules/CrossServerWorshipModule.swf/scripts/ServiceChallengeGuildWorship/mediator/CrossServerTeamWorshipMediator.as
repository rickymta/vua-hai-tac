package ServiceChallengeGuildWorship.mediator
{
   import ServiceChallengeGuildWorship.command.CrossServerChallengeGuildWorshipCommand;
   import ServiceChallengeGuildWorship.proxy.CrossServiceChallengeGuildWorshipProxy;
   import ServiceChallengeGuildWorship.view.CrossServerTeamWorshipWindow;
   import ServiceChallengeGuildWorship.view.CrossServerWorshipPerson;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.model.player.PlayerType;
   import game.modules.serviceChallenge.ServiceChallengeType;
   import game.modules.serviceChallenge.command.ServerChallengeCommand;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class CrossServerTeamWorshipMediator extends PirateMediator
   {
      
      public static const NAME:String = "CrossServerTeamWorshipMediator";
      
      private var teamMembersArr:Array = [];
      
      public function CrossServerTeamWorshipMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHandler = this.show;
         this.getView().dayWorshipBtn.addEventListener(MouseEvent.CLICK,this.dayWorshipHandler);
      }
      
      public function show() : void
      {
         var _loc1_:int = int(MainData.getInstance().teamChallengeData.getViewid());
         this.getView().setPkNum(_loc1_);
         sendNotification(NoticeConst.CS_CROSSTEAM_WORSHIPGETINFO);
         sendNotification(NoticeConst.CS_GET_STRIDE_WORSHIP_PERDAY,ServiceChallengeType.TEAM_CHALLENGE);
      }
      
      private function dayWorshipHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_STRIDE_WORSHIP_PERDAY,ServiceChallengeType.TEAM_CHALLENGE);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new CrossServiceChallengeGuildWorshipProxy());
         AppFacade.instance.registerMultiCommand(CrossServerChallengeGuildWorshipCommand,NoticeConst.CS_CROSSTEAM_WORSHIPGETINFO);
         AppFacade.instance.registerCommand(NoticeConst.CS_GET_STRIDE_WORSHIP_PERDAY,ServerChallengeCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_STRIDE_WORSHIP_PERDAY,ServerChallengeCommand);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_CROSSTEAM_WORSHIPGETINFO);
         AppFacade.instance.removeCommand(NoticeConst.CS_GET_STRIDE_WORSHIP_PERDAY);
         AppFacade.instance.removeCommand(NoticeConst.CS_STRIDE_WORSHIP_PERDAY);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CROSSTEAM_WORSHIPCHANGELEAVE,NoticeConst.SC_CROSSTEAM_WORSHIPGETINFO,NoticeConst.STAGE_RESIZE,NoticeConst.SC_GET_STRIDE_WORSHIP_PERDAY,NoticeConst.SC_STRIDE_WORSHIP_PERDAY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var data:Array = null;
         var dataob:Object = null;
         var ob:Object = null;
         var teamRoleArr:Array = null;
         var objj:Object = null;
         var typeId:int = 0;
         var isDaySing:Boolean = false;
         var obtj:Object = null;
         var td:int = 0;
         var isGet:Boolean = false;
         var t:* = undefined;
         var bj:Object = null;
         var mm:int = 0;
         var firstArr:Array = null;
         var i:int = 0;
         var ClassReference:Class = null;
         var info:PlayerInfo = null;
         var cur:* = undefined;
         var role:Object = null;
         var firstIcon:UISkin = null;
         var curSId:int = 0;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case NoticeConst.SC_CROSSTEAM_WORSHIPCHANGELEAVE:
               data = notification.getBody() as Array;
               CrossServerWorshipPerson(this.getView().personItem).setLeaveInfo(data[0]);
               break;
            case NoticeConst.SC_CROSSTEAM_WORSHIPGETINFO:
               dataob = notification.getBody();
               ob = new Object();
               teamRoleArr = [];
               ob.msg = dataob.msg;
               ob.server_name = dataob.server_name;
               ob.team_name = dataob.team_name;
               this.getView().serverId = dataob.server_id;
               for(t in dataob.team_members)
               {
                  this.teamMembersArr.push(dataob.team_members[t].uid);
                  bj = new Object();
                  bj.uid = dataob.team_members[t].uid;
                  bj.uname = dataob.team_members[t].uname;
                  bj.utid = dataob.team_members[t].utid;
                  teamRoleArr.push(bj);
                  this.getView().teamMemArr.push(dataob.team_members[t].uid);
               }
               mm = 0;
               while(mm < teamRoleArr.length)
               {
                  if(int(teamRoleArr[mm].uid) == int(dataob.team_leader_id))
                  {
                     firstArr = teamRoleArr.splice(mm,1);
                     teamRoleArr.unshift(firstArr[0]);
                  }
                  mm++;
               }
               i = 0;
               while(i < teamRoleArr.length)
               {
                  ClassReference = getDefinitionByName("train.map.player.HeroRole") as Class;
                  info = new PlayerInfo();
                  cur = teamRoleArr[i];
                  info.uid = cur.uid;
                  info.uniqueId = info.uid.toString();
                  info.type = PlayerType.human;
                  info.name = cur.uname;
                  info.typeid = XmlManager.roleConf.role.(@id == cur.utid)[0].@imgID;
                  info.roleTemplateID = cur.htid;
                  role = new ClassReference();
                  role.info = info;
                  role.head.setTxtColor(16772489);
                  role.initRole(info.typeid,info.roleTemplateID,info.dress,-1,1);
                  role.x = 445 + i * 200;
                  role.y = 325 + i * 25;
                  if(i == teamRoleArr.length - 1)
                  {
                     role.x += 40;
                     role.y += 20;
                  }
                  this.getView().addChild(role as DisplayObject);
                  if(i == 0)
                  {
                     firstIcon = UIManager.getUISkin("crossLeaderHat");
                     this.getView().addChild(firstIcon);
                     firstIcon.x = role.x;
                     firstIcon.y = role.y - 180;
                  }
                  i++;
               }
               CrossServerWorshipPerson(this.getView().personItem).setData(ob,0);
               if(dataob)
               {
                  curSId = int(MainData.getInstance().teamChallengeData.serverId);
                  if(dataob.team_leader_id == MainData.getInstance().userData.uid && this.getView().serverId == curSId)
                  {
                     this.getView().worshipBtn.visible = false;
                     CrossServerWorshipPerson(this.getView().personItem).changeBtn.visible = true;
                  }
                  else
                  {
                     this.getView().worshipBtn.visible = true;
                     CrossServerWorshipPerson(this.getView().personItem).changeBtn.visible = false;
                  }
               }
               break;
            case NoticeConst.STAGE_RESIZE:
               this.getView().stageResize();
               break;
            case NoticeConst.SC_GET_STRIDE_WORSHIP_PERDAY:
               objj = notification.getBody();
               typeId = int(objj.type);
               isDaySing = Boolean(objj.isGet);
               if(typeId == int(ServiceChallengeType.TEAM_CHALLENGE))
               {
                  if(!isDaySing)
                  {
                     this.getView().dayWorshipBtn.setToolTip(Globalization.getString("ServiceChallenge.92"));
                     this.getView().dayWorshipBtn.filters = [];
                  }
                  else
                  {
                     this.getView().dayWorshipBtn.setToolTip(Globalization.getString("ServiceChallenge.91"));
                     this.getView().dayWorshipBtn.filters = [FilterLib.enbaleFilter];
                     this.getView().dayWorshipBtn.removeEventListener(MouseEvent.CLICK,this.dayWorshipHandler);
                  }
               }
               break;
            case NoticeConst.SC_STRIDE_WORSHIP_PERDAY:
               obtj = notification.getBody();
               td = int(obtj.type);
               isGet = Boolean(obtj.isGet);
               if(td == int(ServiceChallengeType.TEAM_CHALLENGE))
               {
                  if(isGet)
                  {
                     this.getView().dayWorshipBtn.setToolTip(Globalization.getString("ServiceChallenge.91"));
                     this.getView().dayWorshipBtn.removeEventListener(MouseEvent.CLICK,this.dayWorshipHandler);
                     this.getView().dayWorshipBtn.filters = [FilterLib.enbaleFilter];
                  }
                  else
                  {
                     this.getView().dayWorshipBtn.setToolTip(Globalization.getString("ServiceChallenge.92"));
                     this.getView().dayWorshipBtn.filters = [];
                  }
               }
         }
      }
      
      public function getView() : CrossServerTeamWorshipWindow
      {
         return this.viewComponent as CrossServerTeamWorshipWindow;
      }
   }
}

