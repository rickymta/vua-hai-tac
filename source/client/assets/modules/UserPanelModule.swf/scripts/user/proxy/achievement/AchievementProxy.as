package user.proxy.achievement
{
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.achievement.Achievement;
   import game.xmlParsers.achievement.AchievementManager;
   import game.xmlParsers.achievement.AchievementParentType;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class AchievementProxy extends Proxy
   {
      
      public static const NAME:String = "AchievementProxy";
      
      public var parentScoreMap:Object;
      
      private var _recentlyAchievementIDs:Array = new Array();
      
      private var _showAchievementIDs:Array = new Array();
      
      private var _modelParentTypeMap:Object;
      
      public var showAchievementCount:uint = 0;
      
      public var isCmdSetShowAchievementsOver:Boolean = true;
      
      private var willRefresh:Boolean = false;
      
      private var aid:int;
      
      public var isCmdDelShowAchievementsOver:Boolean = true;
      
      private var noFinish105AchieveIds:Array;
      
      public var subType105FinishState:Object = new Object();
      
      public function AchievementProxy()
      {
         super(NAME);
         this._modelParentTypeMap = new Object();
         var _loc1_:Vector.<AchievementParentType> = AchievementManager.getAllAchievementParentType();
         var _loc2_:uint = _loc1_.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this._modelParentTypeMap[_loc1_[_loc3_].id.toString()] = new ModelParentType(_loc1_[_loc3_].name,_loc1_[_loc3_].id);
            _loc3_++;
         }
         this.noFinish105AchieveIds = AchievementManager.getAchievementIdsBySubTypeId(105);
      }
      
      public function getAchievementTotalScore() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         for each(_loc2_ in this.parentScoreMap)
         {
            _loc1_ += _loc2_;
         }
         return _loc1_;
      }
      
      public function set recentlyAchievementIDs(param1:Array) : void
      {
         var o:Object = null;
         var xml:XML = null;
         var value:Array = param1;
         this._recentlyAchievementIDs.splice(0,this._recentlyAchievementIDs.length);
         for each(o in value)
         {
            xml = XmlManager.achieve.children().(@id == o.achieve_id)[0];
            if(xml.@isHide != 1)
            {
               this._recentlyAchievementIDs.push(o.achieve_id);
            }
         }
      }
      
      public function get recentlyAchievementIDs() : Array
      {
         return this._recentlyAchievementIDs;
      }
      
      public function set showAchievementIDs(param1:Array) : void
      {
         var _loc2_:Object = null;
         this._showAchievementIDs.splice(0,this._showAchievementIDs.length);
         for each(_loc2_ in param1)
         {
            this._showAchievementIDs.push(_loc2_.achieve_id);
         }
         this.showAchievementCount = this._showAchievementIDs.length;
      }
      
      public function get showAchievementIDs() : Array
      {
         return this._showAchievementIDs;
      }
      
      public function removeShowAchievementIDsById(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc3_ in this._showAchievementIDs)
         {
            if(_loc3_ == param1)
            {
               this._showAchievementIDs.splice(_loc2_,1);
            }
            _loc2_++;
         }
      }
      
      public function disposeCacheObj() : void
      {
         this._recentlyAchievementIDs.splice(0,this._recentlyAchievementIDs.length);
         this._showAchievementIDs.splice(0,this._showAchievementIDs.length);
      }
      
      public function get modelParentTypeMap() : Object
      {
         return this._modelParentTypeMap;
      }
      
      public function setModelSubTypesContent(param1:Array, param2:int) : void
      {
         var _loc4_:ModelSubType = null;
         var _loc5_:ModelAchievementFinish = null;
         var _loc6_:Object = null;
         var _loc3_:ModelParentType = this._modelParentTypeMap[param2] as ModelParentType;
         for each(_loc4_ in _loc3_.modelSubTypeMap)
         {
            _loc4_.finishAchieves.splice(0,_loc4_.finishAchieves.length);
            _loc4_.startingAchieves.splice(0,_loc4_.startingAchieves.length);
         }
         for each(_loc6_ in param1)
         {
            _loc5_ = new ModelAchievementFinish(_loc6_.achieve_id,_loc6_.get_time,_loc6_.va_a_info,_loc6_.is_show,_loc6_.is_get);
            _loc4_ = _loc3_.modelSubTypeMap[AchievementManager.getSubTypeIdByAchievementId(_loc5_.id,param2)] as ModelSubType;
            if(_loc6_.is_get)
            {
               _loc4_.finishAchieves.push(_loc5_);
            }
            else
            {
               _loc4_.startingAchieves.push(_loc5_);
            }
         }
      }
      
      public function setHideAchievementModelParentTypeContent(param1:Array) : void
      {
         var _loc2_:Vector.<ModelAchievementFinish> = null;
         var _loc3_:ModelAchievementFinish = null;
         var _loc5_:ModelSubType = null;
         var _loc6_:Object = null;
         var _loc7_:int = 0;
         var _loc4_:ModelParentType = this.modelParentTypeMap[6] as ModelParentType;
         for each(_loc5_ in _loc4_.modelSubTypeMap)
         {
            _loc5_.finishAchieves.splice(0,_loc5_.finishAchieves.length);
            _loc5_.startingAchieves.splice(0,_loc5_.startingAchieves.length);
         }
         for each(_loc6_ in param1)
         {
            _loc3_ = new ModelAchievementFinish(_loc6_.achieve_id,_loc6_.get_time,_loc6_.va_a_info,_loc6_.is_show,_loc6_.is_get);
            _loc7_ = int(AchievementManager.getAchievement(_loc3_.id).subType);
            if(_loc6_.is_get)
            {
               ModelSubType(_loc4_.modelSubTypeMap[_loc7_]).finishAchieves.push(_loc3_);
            }
            else
            {
               ModelSubType(_loc4_.modelSubTypeMap[_loc7_]).startingAchieves.push(_loc3_);
            }
         }
      }
      
      public function RegCbAndSendMsgCmdSetShowAchievements(param1:Object) : void
      {
         if(!this.isCmdSetShowAchievementsOver)
         {
            return;
         }
         var _loc2_:Object = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SET_SHOW_ACHIEVEMENTS,this.CallbackCmdSetShowAchievements);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SET_SHOW_ACHIEVEMENTS,new SocketCallback(NetConst.RE_SET_SHOW_ACHIEVEMENTS),_loc2_.id);
         this.isCmdSetShowAchievementsOver = false;
      }
      
      private function CallbackCmdSetShowAchievements(param1:SocketDataEvent) : void
      {
         this.showAchievementCount += 1;
         facade.sendNotification(NoticeConst.SC_SET_SHOW_ACHIEVEMENTS);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SET_SHOW_ACHIEVEMENTS,this.CallbackCmdSetShowAchievements);
         this.isCmdSetShowAchievementsOver = true;
      }
      
      public function RegCbAndSendMsgCmdDelShowAchievements(param1:Object) : void
      {
         if(!this.isCmdDelShowAchievementsOver)
         {
            return;
         }
         var _loc2_:Object = param1;
         this.aid = _loc2_.id;
         this.willRefresh = _loc2_.willRefresh as Boolean;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DEL_SHOW_ACHIEVEMENTS,this.CallbackCmdDelShowAchievements);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DEL_SHOW_ACHIEVEMENTS,new SocketCallback(NetConst.RE_DEL_SHOW_ACHIEVEMENTS),_loc2_.id);
         this.isCmdDelShowAchievementsOver = false;
      }
      
      private function CallbackCmdDelShowAchievements(param1:SocketDataEvent) : void
      {
         --this.showAchievementCount;
         if(this.willRefresh)
         {
            this.removeShowAchievementIDsById(this.aid);
         }
         facade.sendNotification(NoticeConst.SC_DEL_SHOW_ACHIEVEMENTS,this.willRefresh);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DEL_SHOW_ACHIEVEMENTS,this.CallbackCmdDelShowAchievements);
         this.isCmdDelShowAchievementsOver = true;
      }
      
      public function RegCbAndSendMsgCmdGetAchievementsByIDs(param1:Object) : void
      {
         var _loc4_:Array = null;
         var _loc2_:Object = param1;
         var _loc3_:int = int(_loc2_.parentTypeId);
         _loc4_ = AchievementManager.getAchievementIdsByParentTypeId(_loc3_);
         if(_loc4_.length == 0)
         {
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_ACHIEVEMENTS_BY_IDS,this.CallbackCmdGetAchievementsByIDs);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_ACHIEVEMENTS_BY_IDS,new SocketCallback(NetConst.RE_GET_ACHIEVEMENTS_BY_IDS,[_loc3_]),_loc4_);
      }
      
      private function CallbackCmdGetAchievementsByIDs(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0]);
         if(_loc2_ == 6)
         {
            this.setHideAchievementModelParentTypeContent(param1.data as Array);
         }
         else
         {
            this.setModelSubTypesContent(param1.data as Array,_loc2_);
         }
         facade.sendNotification(NoticeConst.SC_GET_ACHIEVEMENTS_BY_IDS,_loc2_);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_ACHIEVEMENTS_BY_IDS,this.CallbackCmdGetAchievementsByIDs);
      }
      
      public function RegCbAndSendMsgCmdGetLatestAchievements() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_LATEST_ACHIEVEMENTS,this.CallbackCmdGetLatestAchievements);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_LATEST_ACHIEVEMENTS,new SocketCallback(NetConst.RE_GET_LATEST_ACHIEVEMENTS),7);
      }
      
      private function CallbackCmdGetLatestAchievements(param1:SocketDataEvent) : void
      {
         this.recentlyAchievementIDs = param1.data as Array;
         facade.sendNotification(NoticeConst.SC_GET_LATEST_ACHIEVEMENTS);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_LATEST_ACHIEVEMENTS,this.CallbackCmdGetLatestAchievements);
      }
      
      public function RegCbAndSendMsgCmdGetShowAchievements() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_SHOW_ACHIEVEMENTS,this.CallbackCmdGetShowAchievements);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_SHOW_ACHIEVEMENTS,new SocketCallback(NetConst.RE_GET_SHOW_ACHIEVEMENTS));
      }
      
      private function CallbackCmdGetShowAchievements(param1:SocketDataEvent) : void
      {
         this.showAchievementIDs = param1.data as Array;
         facade.sendNotification(NoticeConst.SC_GET_SHOW_ACHIEVEMENTS);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_SHOW_ACHIEVEMENTS,this.CallbackCmdGetShowAchievements);
      }
      
      public function RegCbAndSendMsgCmdAchieveGetEnemiesDefeatNum() : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Array = new Array();
         var _loc3_:Object = new Object();
         for each(_loc4_ in this.noFinish105AchieveIds)
         {
            _loc2_ = int(AchievementManager.getAchievement(_loc4_).completeArray.split("|")[0]);
            _loc1_.push(_loc2_);
            _loc3_[_loc2_.toString()] = _loc4_;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACHIEVE_GET_ENEMIES_DEFEAT_NUM,this.CallbackCmdAchieveGetEnemiesDefeatNum);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETENEMIESDEFEATNUM,new SocketCallback(NetConst.RE_ACHIEVE_GET_ENEMIES_DEFEAT_NUM,[_loc3_]),_loc1_);
      }
      
      private function CallbackCmdAchieveGetEnemiesDefeatNum(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:Achievement = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Object = param1.callbackParames[0];
         for(_loc3_ in param1.data)
         {
            _loc4_ = int(_loc2_[_loc3_]);
            _loc5_ = AchievementManager.getAchievement(_loc4_);
            _loc6_ = int(_loc5_.completeMaxValue);
            _loc7_ = int(param1.data[_loc3_]);
            if(_loc7_ >= _loc6_)
            {
               this.removeFinish105AchieveId(_loc4_);
               delete this.subType105FinishState[_loc4_];
            }
            else if(_loc7_ > 0)
            {
               this.subType105FinishState[_loc4_] = _loc7_;
            }
         }
         facade.sendNotification(NoticeConst.SC_ACHIEVE_GET_ENEMIESDEFEATNUM);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACHIEVE_GET_ENEMIES_DEFEAT_NUM,this.CallbackCmdAchieveGetEnemiesDefeatNum);
      }
      
      private function removeFinish105AchieveId(param1:int) : void
      {
         var _loc2_:uint = this.noFinish105AchieveIds.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.noFinish105AchieveIds[_loc3_] == param1)
            {
               this.noFinish105AchieveIds.splice(_loc3_,1);
               return;
            }
            _loc3_++;
         }
      }
   }
}

