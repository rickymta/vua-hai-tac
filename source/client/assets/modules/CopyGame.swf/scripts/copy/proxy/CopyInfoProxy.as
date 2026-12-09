package copy.proxy
{
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.copy.CopyInfo;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.AbstractCopy;
   import game.xmlParsers.copy.Army;
   import game.xmlParsers.copy.Copy;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyPrize;
   import game.xmlParsers.copy.TeamConfigManager;
   import mmo.ui.control.PopUpCenter;
   import util.Globalization;
   import util.array.deleteTheSameElementInArray;
   
   public class CopyInfoProxy extends AbstractCopyInfoProxy
   {
      
      public static const NAME:String = "CopyDataProxy";
      
      private var _lastCopyID:int = -1;
      
      private var _copyInfo:CopyInfo;
      
      private var _attackableArmies:Array;
      
      public function CopyInfoProxy()
      {
         super(NAME);
         socket.regCallback(NetConst.CS_COPYTEAM_PRIZE,this.getCopyTeamPrize);
      }
      
      private function getCopyTeamPrize(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         var _loc3_:int = int(_loc2_.copyID);
         var _loc4_:int = int(_loc2_.prizeID);
         if(_loc3_ == this.copyID)
         {
            this._copyInfo.addNewPrizeID(_loc4_);
            this._copyInfo.curGetStar += CopyPrize.instance.getCopyPrizeScroes(_loc4_);
         }
      }
      
      override public function get pass() : Boolean
      {
         return this._copyInfo.passed;
      }
      
      override public function get progress() : Number
      {
         return this._copyInfo.progress;
      }
      
      override public function get buriedCopyOpen() : Boolean
      {
         return this._copyInfo.buriedCopyOpen;
      }
      
      override public function isCommonCopy() : Boolean
      {
         return copy.type == "0";
      }
      
      override public function get copyID() : int
      {
         return this._copyInfo.copyID;
      }
      
      override public function get raidTimes() : int
      {
         return this._copyInfo.raidTimes;
      }
      
      override public function getDefeatArmies() : Array
      {
         return this._copyInfo.defeatArmyIDs;
      }
      
      public function get lastCopyID() : int
      {
         return this._lastCopyID;
      }
      
      override public function setData(param1:Object) : void
      {
         if(this._copyInfo)
         {
            this._lastCopyID = this._copyInfo.copyID;
         }
         this._copyInfo = param1 as CopyInfo;
         super.setData(param1);
         MainData.getInstance().copyData.bindSetter("currentRpEnemies",this.refreshRpEnemy);
      }
      
      private function refreshRpEnemy(param1:Object) : void
      {
         sendNotification(NoticeConst.REFRESH_RPENEMY,param1);
      }
      
      public function get defeatAndppearArmies() : Array
      {
         var filterfun:Function = null;
         filterfun = function(param1:*, param2:int, param3:Array):Boolean
         {
            var element:* = param1;
            var index:int = param2;
            var arr:Array = param3;
            try
            {
               return Boolean(CopyManager.getCopyTeam(element));
            }
            catch(err:Error)
            {
               return !CopyManager.getArmy(element).disappearedAfterDefeat;
            }
         };
         var arr:Array = this.getDefeatArmies().slice();
         return arr.filter(filterfun);
      }
      
      public function getArmyIDByIndex(param1:int) : int
      {
         return CopyManager.getCopy(this.copyID).armies[param1];
      }
      
      public function get attackableArmies() : Array
      {
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:Army = null;
         var _loc1_:Array = this.getDefeatArmies();
         var _loc2_:Array = _loc1_.slice();
         var _loc3_:int = int(_loc1_.length);
         var _loc4_:Copy = CopyManager.getCopy(this.copyID);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc9_ = CopyManager.getArmy(_loc1_[_loc5_]).armiesBehinde;
            _loc10_ = int(_loc9_.length);
            _loc11_ = 0;
            while(_loc11_ < _loc10_)
            {
               _loc12_ = CopyManager.getArmy(_loc9_[_loc11_]) as Army;
               if(_loc2_.indexOf(_loc12_.id) == -1)
               {
                  if(_loc12_.taskNeed == 0)
                  {
                     _loc2_.push(_loc9_[_loc11_]);
                  }
                  else if(MainData.getInstance().taskData.hasExecutingTask(_loc12_.taskNeed))
                  {
                     _loc2_.push(_loc9_[_loc11_]);
                  }
               }
               _loc11_++;
            }
            _loc5_++;
         }
         var _loc6_:Array = _loc4_.armies;
         var _loc7_:int = int(_loc6_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc7_)
         {
            _loc12_ = CopyManager.getArmy(_loc6_[_loc5_]);
            if(_loc2_.indexOf(_loc12_) == -1)
            {
               if(_loc12_.armiesBefore.length == 0)
               {
                  if(_loc12_.taskNeed == 0)
                  {
                     _loc2_.push(_loc6_[_loc5_]);
                  }
                  else if(MainData.getInstance().taskData.hasTask(_loc12_.taskNeed))
                  {
                     _loc2_.push(_loc6_[_loc5_]);
                  }
               }
            }
            _loc5_++;
         }
         return deleteTheSameElementInArray(_loc2_);
      }
      
      public function attackArmy(param1:*) : void
      {
         socket.regCallback(NetConst.RE_COPY_ATTACK,this.attackArmyComplete);
         socket.sendMessage.apply(null,[NetConst.CS_COPY_ATTACK,new SocketCallback(NetConst.RE_COPY_ATTACK,[param1[1]])].concat(param1));
      }
      
      private function attackArmyComplete(param1:SocketDataEvent) : void
      {
         socket.removeCallback(NetConst.RE_COPY_ATTACK,this.attackArmyComplete);
         this.parseData(param1.callbackParames[0],param1.data);
      }
      
      override protected function parseData(param1:int, param2:Object) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         if(param2.hasOwnProperty("prizeIDs"))
         {
            _loc3_ = param2.prizeIDs;
            for each(_loc4_ in _loc3_)
            {
               this._copyInfo.addNewPrizeID(_loc4_);
               this._copyInfo.curGetStar += CopyPrize.instance.getCopyPrizeScroes(_loc4_);
            }
         }
         super.parseData(param1,param2);
         if(isFirstPass)
         {
         }
      }
      
      override protected function handleAppraisal(param1:int, param2:int) : void
      {
         if(!checkWinByAppraisal(param1))
         {
            return;
         }
         var _loc3_:int = int(CopyInfo(getData()).defeatArmy(param2,param1));
         if(_loc3_)
         {
            MainData.getInstance().copyData.canEnterCopyIDs.push(_loc3_);
         }
      }
      
      public function enterCopy(param1:int) : void
      {
         currentCopyID = param1;
         this.getCopyInfo(param1);
      }
      
      public function getCopyInfo(param1:int) : void
      {
         socket.regCallback(NetConst.RE_COPY_GETCOPYINFO,this.getCopyInfoBack);
         socket.sendMessage(NetConst.CS_COPY_GETCOPYINFO,new SocketCallback(NetConst.RE_COPY_GETCOPYINFO),param1);
      }
      
      public function getCopyInfoBack(param1:SocketDataEvent) : void
      {
         socket.removeCallback(NetConst.RE_COPY_GETCOPYINFO,this.getCopyInfoBack);
         if(param1.data.copyInfo == false)
         {
            PopUpCenter.alertWin(Globalization.getString("copy.48"));
         }
         else
         {
            MainData.getInstance().copyData.currentCopyID = param1.data.copyInfo.copy_id;
            MainData.getInstance().copyData.addCopy(param1.data.copyInfo.copy_id,param1.data);
            this.setData(MainData.getInstance().copyData.getCurrentCopyInfo());
            sendEnterMsg();
         }
      }
      
      override protected function get _copy() : AbstractCopy
      {
         return CopyManager.getCopy(currentCopyID) as Copy;
      }
      
      override protected function get reEnterCopyMsg() : String
      {
         return NetConst.RE_COPY_ENTERCOPY;
      }
      
      override protected function get csEnterCopyMsg() : String
      {
         return NetConst.CS_COPY_ENTERCOPY;
      }
      
      override protected function get gameScene() : int
      {
         return GameScene.COPY;
      }
      
      override protected function get closeModuleName() : String
      {
         return ModuleName.COPY_CHOOSER;
      }
      
      private function get isPass() : Boolean
      {
         return this._copyInfo.passed;
      }
      
      public function needGuide() : Boolean
      {
         return this.copyID == 1 && Boolean(MainData.getInstance().taskData.hasExecutingTask(17));
      }
      
      public function enterTeamModule(param1:int) : void
      {
         MainData.getInstance().userData.autoJoinTeamLock = true;
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_CopyLegionChoose,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.isModel = false;
         _loc2_.data = {"autoJoinRoomId":param1};
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function CallbackTeamGetGroupArmyDefeatNum(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETGROUPARMYDEFEATNUM,this.CallbackTeamGetGroupArmyDefeatNum);
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_Team,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.data = {
            "roomId":param1.callbackParames[0],
            "current":param1.data,
            "max":TeamConfigManager.getCopyTeamTotalAttackTimes(),
            "isActivity":false
         };
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
   }
}

