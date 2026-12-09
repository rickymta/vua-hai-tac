package team.proxy
{
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.TeamConfigManager;
   
   public class ActivityTeamChooserProxy extends AbstractTeamChooserProxy
   {
      
      public static const NAME:String = "ActivityTeamChooserProxy";
      
      public var activityInfos:Array;
      
      public var activityInfoObj:Object;
      
      public function ActivityTeamChooserProxy(param1:Object = null)
      {
         super(NAME,param1);
         this.activityInfos = [];
      }
      
      public function getActivityTeamTimes(param1:int) : int
      {
         return this.activityInfoObj[param1];
      }
      
      public function RegCbAndSendMsgLCGetGroupArmyDefeatNumActivityCommand(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETACTIVITYGROUPARMYDEFEATNUM,this.CallbackLCGetGroupArmyDefeatNumActivityCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETACTIVITYGROUPARMYDEFEATNUM,new SocketCallback(NetConst.RE_COPY_GETACTIVITYGROUPARMYDEFEATNUM));
      }
      
      private function CallbackLCGetGroupArmyDefeatNumActivityCommand(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         this.activityInfoObj = param1.data;
         this.activityInfos.length = 0;
         if(int(param1.data) != -1)
         {
            for(_loc2_ in param1.data)
            {
               this.activityInfos.push(new ActivityInfo(int(_loc2_),param1.data[_loc2_]));
            }
            sendNotification(NoticeConst.SC_COPY_GETACTIVITYGROUPARMYDEFEATNUM);
            sendNotification(NoticeConst.TEAM_COPY_TEAMS_OK);
         }
         else
         {
            sendNotification(NoticeConst.SC_COPY_GETACTIVITYGROUPARMYDEFEATNUM,-1);
         }
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETACTIVITYGROUPARMYDEFEATNUM,this.CallbackLCGetGroupArmyDefeatNumActivityCommand);
      }
      
      override public function enterTeamRoom(param1:int, param2:Boolean = false, param3:int = 0) : void
      {
         super.enterTeamRoom(param1);
         var _loc4_:ModuleParams = new ModuleParams(ModuleName.module_Team,ModuleParams.act_Open);
         _loc4_.isCenter = true;
         _loc4_.data = {
            "roomId":param1,
            "current":this.activityInfoObj[param1],
            "max":TeamConfigManager.getActivityTeamTotalAttackTimes(),
            "isActivity":true,
            "autoJoinTeamId":param3
         };
         sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
      }
   }
}

