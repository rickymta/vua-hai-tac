package team.proxy
{
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.TeamConfigManager;
   
   public class NormalTeamChooserProxy extends AbstractTeamChooserProxy
   {
      
      public static const NAME:String = "NormalTeamChooserProxy";
      
      private var _canOpenAttackCopyArmyIds:Array;
      
      public var residueHitTimes:int;
      
      private var autoJoinTeamId:int;
      
      public function NormalTeamChooserProxy()
      {
         super(NAME);
         this._canOpenAttackCopyArmyIds = [];
      }
      
      private function setCanOpenAttackCopyArmyIds(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         this._canOpenAttackCopyArmyIds.splice(0,this._canOpenAttackCopyArmyIds.length);
         for(_loc3_ in param1)
         {
            if(param1[_loc3_] > 0)
            {
               this._canOpenAttackCopyArmyIds.push(int(_loc3_));
               _loc2_.push({"armyId":int(_loc3_)});
            }
         }
         sendNotification(NoticeConst.TEAM_COPY_TEAMS_OK);
      }
      
      public function get canOpenAttackCopyArmyIds() : Array
      {
         this._canOpenAttackCopyArmyIds.sort(this.sortOn,Array.NUMERIC);
         return this._canOpenAttackCopyArmyIds;
      }
      
      private function sortOn(param1:int, param2:int) : int
      {
         if(param1 < param2)
         {
            return 1;
         }
         if(param1 == param2)
         {
            return 0;
         }
         if(param1 > param2)
         {
            return -1;
         }
         return 0;
      }
      
      public function RegCbAndSendMsgLCGetEnemiesDefeatNumCommand(param1:int) : void
      {
         var _loc2_:Array = CopyManager.getCopyArmyIdsByNumLimitType(1);
         this.autoJoinTeamId = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETENEMIESDEFEATNUM,this.CallbackLCGetEnemiesDefeatNumCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETENEMIESDEFEATNUM,new SocketCallback(NetConst.RE_COPY_GETENEMIESDEFEATNUM),_loc2_);
      }
      
      private function CallbackLCGetEnemiesDefeatNumCommand(param1:SocketDataEvent) : void
      {
         this.setCanOpenAttackCopyArmyIds(param1.data);
         sendNotification(NoticeConst.SC_COPY_RESPONSE_ENEMIES_DEFEAT);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETENEMIESDEFEATNUM,this.CallbackLCGetEnemiesDefeatNumCommand);
      }
      
      override public function enterTeamRoom(param1:int, param2:Boolean = false, param3:int = 0) : void
      {
         super.enterTeamRoom(param1,param2,param3);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETGROUPARMYDEFEATNUM,this.CallbackTeamGetGroupArmyDefeatNum);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETCOMMONGROUPARMYDEFEATNUM,new SocketCallback(NetConst.RE_COPY_GETGROUPARMYDEFEATNUM,[param2,param3]));
      }
      
      private function CallbackTeamGetGroupArmyDefeatNum(param1:SocketDataEvent) : void
      {
         this.residueHitTimes = int(param1.data);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETGROUPARMYDEFEATNUM,this.CallbackTeamGetGroupArmyDefeatNum);
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_Team,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.data = {
            "roomId":roomID,
            "current":this.residueHitTimes,
            "max":TeamConfigManager.getCopyTeamTotalAttackTimes(),
            "isActivity":false,
            "lastFlag":param1.callbackParames[0],
            "autoJoinTeamId":param1.callbackParames[1]
         };
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
   }
}

